import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart'
    show DatabaseRateLimiter, RateLimiterConfig;
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';
import '../identity/access.dart';
import '../identity/input.dart';
import 'organization_access.dart';

final _random = Random.secure();
const _lifetime = Duration(days: 7);
final _tokenPattern = RegExp(r'^[a-zA-Z0-9_-]{43}$');

final _issueRate = DatabaseRateLimiter(
  RateLimiterConfig(
    domain: 'move',
    source: 'invitation_issue',
    maxAttempts: 100,
    timeframe: const Duration(hours: 1),
  ),
);
final _acceptRate = DatabaseRateLimiter(
  RateLimiterConfig(
    domain: 'move',
    source: 'invitation_accept',
    maxAttempts: 60,
    timeframe: const Duration(minutes: 10),
  ),
);

Future<void> _checkRate(Session session, DatabaseRateLimiter limiter) async {
  if (!await limiter.tryRecordAttempt(
    session,
    key: signedInUser(session).toString(),
  )) {
    fail('tooManyAttempts');
  }
}

String _hash(String token) => sha256.convert(utf8.encode(token)).toString();

InvitationStatus invitationStatus(OrganizationInvitation row, DateTime now) =>
    row.status == InvitationStatus.pending && !row.expiresAt.isAfter(now)
    ? InvitationStatus.expired
    : row.status;

class InvitationsEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<IssuedInvitation> invite(
    Session session,
    UuidValue organizationId,
    String email,
    OrganizationRole role,
  ) async {
    await _checkRate(session, _issueRate);
    return session.db.transaction((transaction) async {
      final access = await organizationAccess(
        session,
        transaction,
        organizationId,
        owner: true,
        team: true,
        write: true,
      );
      final address = emailAddress(email);
      final existing = await OrganizationInvitation.db.findFirstRow(
        session,
        where: (table) =>
            table.organizationId.equals(organizationId) &
            table.email.equals(address),
        transaction: transaction,
      );
      final now = DateTime.now().toUtc();
      if (existing != null &&
          invitationStatus(existing, now) == InvitationStatus.pending) {
        fail('duplicateInvitation');
      }
      return _issue(
        session,
        transaction,
        access.organization,
        address,
        role,
        now,
        existing,
      );
    });
  }

  Future<IssuedInvitation> resend(
    Session session,
    UuidValue organizationId,
    UuidValue invitationId,
  ) async {
    await _checkRate(session, _issueRate);
    return session.db.transaction((transaction) async {
      final access = await organizationAccess(
        session,
        transaction,
        organizationId,
        owner: true,
        team: true,
        write: true,
      );
      final previous = await _find(
        session,
        transaction,
        organizationId,
        invitationId,
      );
      final now = DateTime.now().toUtc();
      final status = invitationStatus(previous, now);
      if (status != InvitationStatus.pending &&
          status != InvitationStatus.expired) {
        fail('invitationUnavailable');
      }
      return _issue(
        session,
        transaction,
        access.organization,
        previous.email,
        previous.role,
        now,
        previous,
      );
    });
  }

  Future<List<InvitationView>> listInvitations(
    Session session,
    UuidValue organizationId, {
    int offset = 0,
  }) => session.db.transaction((transaction) async {
    final access = await organizationAccess(
      session,
      transaction,
      organizationId,
      owner: true,
      team: true,
      write: true,
    );
    final now = DateTime.now().toUtc();
    await OrganizationInvitation.db.updateWhere(
      session,
      columnValues: (table) => [
        table.status(InvitationStatus.expired),
        table.tokenHash(null),
        table.updatedAt(now),
      ],
      where: (table) =>
          table.organizationId.equals(organizationId) &
          table.status.equals(InvitationStatus.pending) &
          (table.expiresAt <= now),
      transaction: transaction,
    );
    final rows = await OrganizationInvitation.db.find(
      session,
      where: (table) => table.organizationId.equals(organizationId),
      orderBy: (table) => table.id,
      limit: pageSize,
      offset: pageOffset(offset),
      transaction: transaction,
    );
    return rows.map((row) => _view(row, access.organization, now)).toList();
  });

  Future<List<InvitationView>> listIncoming(
    Session session, {
    int offset = 0,
  }) => session.db.transaction((transaction) async {
    final email = await _verifiedEmail(session, transaction);
    final now = DateTime.now().toUtc();
    final rows = await OrganizationInvitation.db.find(
      session,
      where: (table) =>
          table.email.equals(email) &
          table.status.equals(InvitationStatus.pending) &
          (table.expiresAt > now),
      orderBy: (table) => table.id,
      limit: pageSize,
      offset: pageOffset(offset),
      transaction: transaction,
    );
    final result = <InvitationView>[];
    for (final row in rows) {
      final organization = await Organization.db.findById(
        session,
        row.organizationId,
        transaction: transaction,
      );
      if (organization != null &&
          organization.active &&
          organization.kind == OrganizationKind.team) {
        result.add(_view(row, organization, now));
      }
    }
    return result;
  });

  Future<void> cancel(
    Session session,
    UuidValue organizationId,
    UuidValue invitationId,
  ) => session.db.transaction((transaction) async {
    await organizationAccess(
      session,
      transaction,
      organizationId,
      owner: true,
      team: true,
      write: true,
    );
    final row = await _find(session, transaction, organizationId, invitationId);
    final now = DateTime.now().toUtc();
    if (row.status == InvitationStatus.cancelled) return;
    if (invitationStatus(row, now) != InvitationStatus.pending) {
      fail('invitationUnavailable');
    }
    await _setStatus(
      session,
      transaction,
      row,
      InvitationStatus.cancelled,
      now,
    );
    audit(session, 'invitation.cancelled', organizationId: organizationId);
  });

  Future<void> accept(
    Session session,
    UuidValue organizationId,
    String token,
  ) async {
    if (!_tokenPattern.hasMatch(token)) fail('invitationUnavailable');
    await _checkRate(session, _acceptRate);
    await session.db.transaction((transaction) async {
      final profile = await currentProfile(
        session,
        transaction,
        lockAccount: true,
      );
      final email = await _verifiedEmail(session, transaction);
      final organization = await _recipientOrganization(
        session,
        transaction,
        organizationId,
      );
      final row = await OrganizationInvitation.db.findFirstRow(
        session,
        where: (table) =>
            table.organizationId.equals(organizationId) &
            table.tokenHash.equals(_hash(token)) &
            table.email.equals(email),
        transaction: transaction,
      );
      if (row == null) fail('invitationUnavailable');
      final now = DateTime.now().toUtc();
      _requirePending(row, now);
      final previous = await _membership(
        session,
        transaction,
        organizationId,
        profile.id!,
      );
      if (previous != null && previous.status != MembershipStatus.removed) {
        fail('alreadyMember');
      }
      if (previous == null) {
        await OrganizationMembership.db.insertRow(
          session,
          OrganizationMembership(
            organizationId: organization.id!,
            userProfileId: profile.id!,
            role: row.role,
            status: MembershipStatus.active,
            createdAt: now,
            updatedAt: now,
          ),
          transaction: transaction,
        );
      } else {
        await OrganizationMembership.db.updateRow(
          session,
          previous.copyWith(
            role: row.role,
            status: MembershipStatus.active,
            updatedAt: now,
          ),
          transaction: transaction,
        );
      }
      await _setStatus(
        session,
        transaction,
        row,
        InvitationStatus.accepted,
        now,
      );
      audit(session, 'invitation.accepted', organizationId: organizationId);
    });
  }

  Future<void> reject(
    Session session,
    UuidValue organizationId,
    UuidValue invitationId,
  ) => session.db.transaction((transaction) async {
    final email = await _verifiedEmail(session, transaction);
    await _recipientOrganization(session, transaction, organizationId);
    final row = await _find(session, transaction, organizationId, invitationId);
    if (row.email != email) fail('invitationUnavailable');
    final now = DateTime.now().toUtc();
    _requirePending(row, now);
    await _setStatus(session, transaction, row, InvitationStatus.rejected, now);
    audit(session, 'invitation.rejected', organizationId: organizationId);
  });
}

Future<IssuedInvitation> _issue(
  Session session,
  Transaction transaction,
  Organization organization,
  String email,
  OrganizationRole role,
  DateTime now,
  OrganizationInvitation? existing,
) async {
  final account = await EmailAccount.db.findFirstRow(
    session,
    where: (table) => table.email.equals(email),
    transaction: transaction,
  );
  if (account != null) {
    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (table) => table.authUserId.equals(account.authUserId),
      transaction: transaction,
    );
    if (profile != null) {
      final membership = await _membership(
        session,
        transaction,
        organization.id!,
        profile.id!,
      );
      if (membership != null && membership.status != MembershipStatus.removed) {
        fail('alreadyMember');
      }
    }
  }
  final token = base64Url
      .encode(List.generate(32, (_) => _random.nextInt(256)))
      .replaceAll('=', '');
  final row = OrganizationInvitation(
    id: existing?.id,
    organizationId: organization.id!,
    email: email,
    role: role,
    status: InvitationStatus.pending,
    tokenHash: _hash(token),
    createdAt: existing?.createdAt ?? now,
    updatedAt: now,
    expiresAt: now.add(_lifetime),
  );
  final saved = existing == null
      ? await OrganizationInvitation.db.insertRow(
          session,
          row,
          transaction: transaction,
        )
      : await OrganizationInvitation.db.updateRow(
          session,
          row,
          transaction: transaction,
        );
  audit(
    session,
    existing == null ? 'invitation.created' : 'invitation.reissued',
    organizationId: organization.id,
  );
  return IssuedInvitation(
    invitation: _view(saved, organization, now),
    token: token,
  );
}

Future<String> _verifiedEmail(Session session, Transaction transaction) async {
  final address = await EmailAccount.db.findFirstRow(
    session,
    where: (table) => table.authUserId.equals(signedInUser(session)),
    transaction: transaction,
  );
  return address?.email.toLowerCase() ?? fail('verifiedEmailRequired');
}

Future<Organization> _recipientOrganization(
  Session session,
  Transaction transaction,
  UuidValue organizationId,
) async {
  validateIdentifier(organizationId, failure: 'invitationUnavailable');
  final organization = await Organization.db.findById(
    session,
    organizationId,
    transaction: transaction,
    lockMode: LockMode.forUpdate,
  );
  if (organization == null ||
      !organization.active ||
      organization.kind != OrganizationKind.team) {
    fail('invitationUnavailable');
  }
  return organization;
}

Future<OrganizationInvitation> _find(
  Session session,
  Transaction transaction,
  UuidValue organizationId,
  UuidValue invitationId,
) async {
  validateIdentifier(invitationId, failure: 'invitationUnavailable');
  final row = await OrganizationInvitation.db.findFirstRow(
    session,
    where: (table) =>
        table.organizationId.equals(organizationId) &
        table.id.equals(invitationId),
    transaction: transaction,
  );
  return row ?? fail('invitationUnavailable');
}

Future<OrganizationMembership?> _membership(
  Session session,
  Transaction transaction,
  UuidValue organizationId,
  UuidValue profileId,
) => OrganizationMembership.db.findFirstRow(
  session,
  where: (table) =>
      table.organizationId.equals(organizationId) &
      table.userProfileId.equals(profileId),
  transaction: transaction,
);

void _requirePending(OrganizationInvitation row, DateTime now) {
  final status = invitationStatus(row, now);
  if (status == InvitationStatus.expired) fail('invitationExpired');
  if (status != InvitationStatus.pending) fail('invitationUnavailable');
}

Future<void> _setStatus(
  Session session,
  Transaction transaction,
  OrganizationInvitation row,
  InvitationStatus status,
  DateTime now,
) async {
  await OrganizationInvitation.db.updateRow(
    session,
    row.copyWith(status: status, tokenHash: null, updatedAt: now),
    transaction: transaction,
  );
}

InvitationView _view(
  OrganizationInvitation row,
  Organization organization,
  DateTime now,
) => InvitationView(
  id: row.id!,
  organizationId: row.organizationId,
  organizationName: organization.name,
  email: row.email,
  role: row.role,
  status: invitationStatus(row, now),
  expiresAt: row.expiresAt,
);
