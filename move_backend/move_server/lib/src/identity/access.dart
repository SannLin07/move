import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' as auth;
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';

const platformAdministratorScope = Scope('move.platform.admin');

Never fail(String code) => throw MoveException(code: code);

UuidValue signedInUser(Session session) =>
    session.authenticated?.authUserId ?? fail('unauthenticated');

bool isPlatformAdministrator(Session session) =>
    session.authenticated?.scopes.contains(platformAdministratorScope) ?? false;

Future<UserProfile> currentProfile(
  Session session,
  Transaction transaction, {
  bool lockAccount = false,
}) async {
  final userId = signedInUser(session);
  Future<UserProfile?> load() => UserProfile.db.findFirstRow(
    session,
    where: (table) => table.authUserId.equals(userId),
    transaction: transaction,
  );

  if (!lockAccount) {
    final existing = await load();
    if (existing != null) return existing;
  }
  final account = await auth.AuthUser.db.findById(
    session,
    userId,
    transaction: transaction,
    lockMode: LockMode.forUpdate,
  );
  if (account == null || account.blocked) fail('forbidden');
  final existing = await load();
  if (existing != null) return existing;

  final email = await EmailAccount.db.findFirstRow(
    session,
    where: (table) => table.authUserId.equals(userId),
    transaction: transaction,
  );
  if (email == null) fail('verifiedEmailRequired');
  final now = DateTime.now().toUtc();
  final address = email.email.toLowerCase();
  final localPart = address.split('@').first;
  final profile = await UserProfile.db.insertRow(
    session,
    UserProfile(
      authUserId: userId,
      email: address,
      displayName: String.fromCharCodes(localPart.runes.take(80)),
      locale: 'en',
      planningTimezone: 'UTC',
      createdAt: now,
      updatedAt: now,
    ),
    transaction: transaction,
  );
  final workspace = await Organization.db.insertRow(
    session,
    Organization(
      name: 'Personal',
      description: '',
      kind: OrganizationKind.personal,
      active: true,
      personalOwnerId: profile.id!,
      createdAt: now,
      updatedAt: now,
    ),
    transaction: transaction,
  );
  await OrganizationSettings.db.insertRow(
    session,
    OrganizationSettings(
      organizationId: workspace.id!,
      planningTimezone: 'UTC',
      memberInfoVisible: false,
      createdAt: now,
      updatedAt: now,
    ),
    transaction: transaction,
  );
  await OrganizationMembership.db.insertRow(
    session,
    OrganizationMembership(
      organizationId: workspace.id!,
      userProfileId: profile.id!,
      role: OrganizationRole.owner,
      status: MembershipStatus.active,
      createdAt: now,
      updatedAt: now,
    ),
    transaction: transaction,
  );
  return profile;
}

void audit(Session session, String action, {UuidValue? organizationId}) {
  session.log(
    'MOVE $action actor=${signedInUser(session)}'
    '${organizationId == null ? '' : ' organization=$organizationId'}',
  );
}
