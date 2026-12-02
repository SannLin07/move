import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../identity/access.dart';
import '../identity/input.dart';
import 'organization_access.dart';

class OrganizationsEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<WorkspaceView>> listWorkspaces(Session session) =>
      session.db.transaction((transaction) async {
        final profile = await currentProfile(session, transaction);
        final memberships = await OrganizationMembership.db.find(
          session,
          where: (table) =>
              table.userProfileId.equals(profile.id) &
              table.status.equals(MembershipStatus.active),
          transaction: transaction,
        );
        final result = <WorkspaceView>[];
        for (final membership in memberships) {
          final organization = await Organization.db.findById(
            session,
            membership.organizationId,
            transaction: transaction,
          );
          if (organization == null || !organization.active) continue;
          final settings = await settingsFor(
            session,
            transaction,
            organization.id!,
          );
          result.add(
            workspaceView(organization, settings, membership: membership),
          );
        }
        return result..sort((a, b) {
          final kind = a.kind.index.compareTo(b.kind.index);
          return kind == 0
              ? a.name.toLowerCase().compareTo(b.name.toLowerCase())
              : kind;
        });
      });

  Future<WorkspaceView> getWorkspace(
    Session session,
    UuidValue organizationId,
  ) => session.db.transaction((transaction) async {
    final access = await organizationAccess(
      session,
      transaction,
      organizationId,
    );
    final settings = await settingsFor(session, transaction, organizationId);
    return workspaceView(
      access.organization,
      settings,
      membership: access.membership,
      includeLogo: true,
    );
  });

  Future<WorkspaceView> createOrganization(
    Session session,
    String name,
    String description,
    String timezone,
  ) => session.db.transaction((transaction) async {
    final profile = await currentProfile(
      session,
      transaction,
      lockAccount: true,
    );
    final now = DateTime.now().toUtc();
    final organization = await Organization.db.insertRow(
      session,
      Organization(
        name: requiredText(name, 80),
        description: descriptionText(description),
        kind: OrganizationKind.team,
        active: true,
        createdAt: now,
        updatedAt: now,
      ),
      transaction: transaction,
    );
    final settings = await OrganizationSettings.db.insertRow(
      session,
      OrganizationSettings(
        organizationId: organization.id!,
        planningTimezone: planningTimezone(timezone),
        memberInfoVisible: false,
        createdAt: now,
        updatedAt: now,
      ),
      transaction: transaction,
    );
    final owner = await OrganizationMembership.db.insertRow(
      session,
      OrganizationMembership(
        organizationId: organization.id!,
        userProfileId: profile.id!,
        role: OrganizationRole.owner,
        status: MembershipStatus.active,
        createdAt: now,
        updatedAt: now,
      ),
      transaction: transaction,
    );
    audit(session, 'organization.created', organizationId: organization.id);
    return workspaceView(organization, settings, membership: owner);
  });

  Future<WorkspaceView> updateOrganization(
    Session session,
    UuidValue organizationId,
    String name,
    String description,
    String timezone,
    bool memberInfoVisible,
  ) => session.db.transaction((transaction) async {
    final access = await organizationAccess(
      session,
      transaction,
      organizationId,
      owner: true,
      team: true,
      write: true,
    );
    final now = DateTime.now().toUtc();
    final organization = await Organization.db.updateRow(
      session,
      access.organization.copyWith(
        name: requiredText(name, 80),
        description: descriptionText(description),
        updatedAt: now,
      ),
      transaction: transaction,
      columns: (table) => [table.name, table.description, table.updatedAt],
    );
    final settings = await settingsFor(session, transaction, organizationId);
    final updated = await OrganizationSettings.db.updateRow(
      session,
      settings.copyWith(
        planningTimezone: planningTimezone(timezone),
        memberInfoVisible: memberInfoVisible,
        updatedAt: now,
      ),
      transaction: transaction,
    );
    audit(session, 'organization.updated', organizationId: organizationId);
    return workspaceView(
      organization,
      updated,
      membership: access.membership,
      includeLogo: true,
    );
  });

  Future<void> setLogo(
    Session session,
    UuidValue organizationId,
    ByteData? bytes,
  ) => session.db.transaction((transaction) async {
    final access = await organizationAccess(
      session,
      transaction,
      organizationId,
      owner: true,
      team: true,
      write: true,
    );
    await Organization.db.updateRow(
      session,
      access.organization.copyWith(
        logo: validatedImage(bytes),
        updatedAt: DateTime.now().toUtc(),
      ),
      transaction: transaction,
      columns: (table) => [table.logo, table.updatedAt],
    );
    audit(session, 'organization.logo_updated', organizationId: organizationId);
  });

  Future<void> deactivateOrganization(
    Session session,
    UuidValue organizationId,
  ) => session.db.transaction((transaction) async {
    final access = await organizationAccess(
      session,
      transaction,
      organizationId,
      owner: true,
      team: true,
      write: true,
    );
    await deactivateTeam(session, transaction, access.organization);
  });
}

Future<void> deactivateTeam(
  Session session,
  Transaction transaction,
  Organization organization,
) async {
  final now = DateTime.now().toUtc();
  await Organization.db.updateRow(
    session,
    organization.copyWith(active: false, updatedAt: now),
    transaction: transaction,
    columns: (table) => [table.active, table.updatedAt],
  );
  await OrganizationInvitation.db.updateWhere(
    session,
    columnValues: (table) => [
      table.status(InvitationStatus.cancelled),
      table.tokenHash(null),
      table.updatedAt(now),
    ],
    where: (table) =>
        table.organizationId.equals(organization.id) &
        table.status.equals(InvitationStatus.pending),
    transaction: transaction,
  );
  audit(session, 'organization.deactivated', organizationId: organization.id);
}
