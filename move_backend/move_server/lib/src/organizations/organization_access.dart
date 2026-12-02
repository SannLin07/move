import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../identity/access.dart';
import '../identity/input.dart';

typedef OrganizationAccess = ({
  Organization organization,
  OrganizationMembership membership,
  UserProfile profile,
});

Future<OrganizationAccess> organizationAccess(
  Session session,
  Transaction transaction,
  UuidValue organizationId, {
  bool owner = false,
  bool team = false,
  bool write = false,
  bool lockAccount = false,
}) async {
  validateIdentifier(organizationId);
  final profile = await currentProfile(
    session,
    transaction,
    lockAccount: lockAccount,
  );
  // Every membership mutation holds this same organization lock. Recheck
  // authorization after acquiring it, including for reads of member data.
  final organization = await Organization.db.findById(
    session,
    organizationId,
    transaction: transaction,
    lockMode: write ? LockMode.forUpdate : LockMode.forShare,
  );
  if (organization == null ||
      !organization.active ||
      (team && organization.kind != OrganizationKind.team)) {
    fail('forbidden');
  }
  final membership = await OrganizationMembership.db.findFirstRow(
    session,
    where: (table) =>
        table.organizationId.equals(organizationId) &
        table.userProfileId.equals(profile.id) &
        table.status.equals(MembershipStatus.active),
    transaction: transaction,
  );
  if (membership == null ||
      (owner && membership.role != OrganizationRole.owner)) {
    fail('forbidden');
  }
  return (organization: organization, membership: membership, profile: profile);
}

Future<OrganizationMembership> membershipIn(
  Session session,
  Transaction transaction,
  UuidValue organizationId,
  UuidValue membershipId,
) async {
  validateIdentifier(membershipId);
  final membership = await OrganizationMembership.db.findFirstRow(
    session,
    where: (table) =>
        table.organizationId.equals(organizationId) &
        table.id.equals(membershipId),
    transaction: transaction,
  );
  return membership ?? fail('forbidden');
}

Future<OrganizationSettings> settingsFor(
  Session session,
  Transaction transaction,
  UuidValue organizationId,
) async {
  final settings = await OrganizationSettings.db.findFirstRow(
    session,
    where: (table) => table.organizationId.equals(organizationId),
    transaction: transaction,
  );
  return settings ?? fail('unavailable');
}

WorkspaceView workspaceView(
  Organization row,
  OrganizationSettings settings, {
  OrganizationMembership? membership,
  bool includeLogo = false,
  bool administrator = false,
}) {
  final canReadDetails =
      row.kind == OrganizationKind.personal ||
      settings.memberInfoVisible ||
      administrator ||
      membership?.role != OrganizationRole.member;
  return WorkspaceView(
    id: row.id!,
    name: row.name,
    description: canReadDetails ? row.description : '',
    kind: row.kind,
    active: row.active,
    role: membership?.role,
    membershipId: membership?.id,
    planningTimezone: settings.planningTimezone,
    memberInfoVisible: settings.memberInfoVisible,
    logo: includeLogo && canReadDetails ? row.logo : null,
  );
}
