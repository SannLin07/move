import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../identity/access.dart';
import '../identity/input.dart';
import 'organization_access.dart';

class MembershipsEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<MemberView>> listMembers(
    Session session,
    UuidValue organizationId, {
    int offset = 0,
  }) => session.db.transaction((transaction) async {
    await organizationAccess(
      session,
      transaction,
      organizationId,
      owner: true,
      team: true,
    );
    final memberships = await OrganizationMembership.db.find(
      session,
      where: (table) => table.organizationId.equals(organizationId),
      orderBy: (table) => table.id,
      limit: pageSize,
      offset: pageOffset(offset),
      transaction: transaction,
    );
    return memberViews(session, transaction, memberships);
  });

  Future<void> changeRole(
    Session session,
    UuidValue organizationId,
    UuidValue membershipId,
    OrganizationRole role,
  ) => _change(session, organizationId, membershipId, role: role);

  Future<void> setStatus(
    Session session,
    UuidValue organizationId,
    UuidValue membershipId,
    MembershipStatus status,
  ) => _change(session, organizationId, membershipId, status: status);

  Future<void> _change(
    Session session,
    UuidValue organizationId,
    UuidValue membershipId, {
    OrganizationRole? role,
    MembershipStatus? status,
  }) => session.db.transaction((transaction) async {
    final access = await organizationAccess(
      session,
      transaction,
      organizationId,
      owner: true,
      team: true,
      write: true,
    );
    final row = await membershipIn(
      session,
      transaction,
      organizationId,
      membershipId,
    );
    if (row.id == access.membership.id) fail('selfChangeForbidden');
    if (row.status == MembershipStatus.removed) fail('membershipRemoved');
    final nextRole = role ?? row.role;
    final nextStatus = status ?? row.status;
    if (nextRole == row.role && nextStatus == row.status) return;
    if (row.role == OrganizationRole.owner &&
        row.status == MembershipStatus.active &&
        (nextRole != OrganizationRole.owner ||
            nextStatus != MembershipStatus.active)) {
      await requireOtherOwner(session, transaction, organizationId, row.id!);
    }
    await OrganizationMembership.db.updateRow(
      session,
      row.copyWith(
        role: nextRole,
        status: nextStatus,
        updatedAt: DateTime.now().toUtc(),
      ),
      transaction: transaction,
    );
    if (nextRole != row.role || nextStatus != MembershipStatus.active) {
      await TrainerMemberAssignment.db.deleteWhere(
        session,
        where: (table) =>
            table.organizationId.equals(organizationId) &
            (table.trainerMembershipId.equals(membershipId) |
                table.memberMembershipId.equals(membershipId)),
        transaction: transaction,
      );
    }
    audit(session, 'membership.updated', organizationId: organizationId);
  });
}

Future<void> requireOtherOwner(
  Session session,
  Transaction transaction,
  UuidValue organizationId,
  UuidValue ownerId,
) async {
  final another = await OrganizationMembership.db.findFirstRow(
    session,
    where: (table) =>
        table.organizationId.equals(organizationId) &
        table.role.equals(OrganizationRole.owner) &
        table.status.equals(MembershipStatus.active) &
        table.id.notEquals(ownerId),
    transaction: transaction,
  );
  if (another == null) fail('lastOwner');
}

Future<List<MemberView>> memberViews(
  Session session,
  Transaction transaction,
  List<OrganizationMembership> rows,
) async {
  if (rows.isEmpty) return [];
  final profiles = await UserProfile.db.find(
    session,
    where: (table) =>
        table.id.inSet(rows.map((row) => row.userProfileId).toSet()),
    transaction: transaction,
  );
  final byId = {for (final profile in profiles) profile.id: profile};
  return [
    for (final row in rows)
      if (byId[row.userProfileId] case final profile?)
        MemberView(
          membershipId: row.id!,
          displayName: profile.displayName,
          email: profile.email,
          role: row.role,
          status: row.status,
        ),
  ];
}
