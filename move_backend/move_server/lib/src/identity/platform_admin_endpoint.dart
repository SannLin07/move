import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' as auth;
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';
import '../organizations/organization_access.dart';
import '../organizations/organizations_endpoint.dart';
import 'access.dart';
import 'input.dart';

class PlatformAdminEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  @override
  Set<Scope> get requiredScopes => {platformAdministratorScope};

  Future<PlatformOverview> overview(Session session) async {
    _requireAdmin(session);
    return PlatformOverview(
      organizationCount: await Organization.db.count(
        session,
        where: (table) => table.kind.equals(OrganizationKind.team),
      ),
      activeOrganizationCount: await Organization.db.count(
        session,
        where: (table) =>
            table.kind.equals(OrganizationKind.team) &
            table.active.equals(true),
      ),
      userCount: await auth.AuthUser.db.count(session),
    );
  }

  Future<List<WorkspaceView>> listOrganizations(
    Session session, {
    int offset = 0,
  }) => session.db.transaction((transaction) async {
    _requireAdmin(session);
    final rows = await Organization.db.find(
      session,
      where: (table) => table.kind.equals(OrganizationKind.team),
      orderBy: (table) => table.id,
      limit: pageSize,
      offset: pageOffset(offset),
      transaction: transaction,
    );
    return [
      for (final row in rows)
        workspaceView(
          row,
          await settingsFor(session, transaction, row.id!),
          administrator: true,
        ),
    ];
  });

  Future<void> deactivateOrganization(
    Session session,
    UuidValue organizationId,
  ) => session.db.transaction((transaction) async {
    _requireAdmin(session);
    validateIdentifier(organizationId);
    final organization = await Organization.db.findById(
      session,
      organizationId,
      transaction: transaction,
      lockMode: LockMode.forUpdate,
    );
    if (organization == null || organization.kind != OrganizationKind.team) {
      fail('forbidden');
    }
    if (organization.active) {
      await deactivateTeam(session, transaction, organization);
    }
  });

  Future<List<PlatformUserView>> listUsers(
    Session session, {
    int offset = 0,
  }) async {
    _requireAdmin(session);
    final users = await auth.AuthUser.db.find(
      session,
      orderBy: (table) => table.id,
      offset: pageOffset(offset),
      limit: pageSize,
    );
    if (users.isEmpty) return [];
    final ids = users.map((user) => user.id!).toSet();
    final profiles = await UserProfile.db.find(
      session,
      where: (table) => table.authUserId.inSet(ids),
    );
    final emails = await EmailAccount.db.find(
      session,
      where: (table) => table.authUserId.inSet(ids),
    );
    final byId = {for (final profile in profiles) profile.authUserId: profile};
    final byEmailId = {for (final row in emails) row.authUserId: row.email};
    return [
      for (final user in users)
        PlatformUserView(
          id: user.id!,
          displayName: byId[user.id]?.displayName ?? '',
          email: byEmailId[user.id] ?? '',
          blocked: user.blocked,
          administrator: user.scopeNames.contains(
            platformAdministratorScope.name,
          ),
        ),
    ];
  }

  Future<void> setUserBlocked(
    Session session,
    UuidValue authUserId,
    bool blocked,
  ) async {
    _requireAdmin(session);
    validateIdentifier(authUserId);
    if (authUserId == signedInUser(session)) fail('selfChangeForbidden');
    await session.db.transaction((transaction) async {
      final user = await auth.AuthUser.db.findById(
        session,
        authUserId,
        transaction: transaction,
        lockMode: LockMode.forUpdate,
      );
      if (user == null ||
          user.scopeNames.contains(platformAdministratorScope.name)) {
        fail('forbidden');
      }
      await auth.AuthServices.instance.authUsers.update(
        session,
        authUserId: authUserId,
        blocked: blocked,
        transaction: transaction,
      );
      if (blocked) {
        await auth.AuthServices.instance.tokenManager.revokeAllTokens(
          session,
          authUserId: authUserId,
          transaction: transaction,
        );
      }
      audit(
        session,
        blocked ? 'platform.user_blocked' : 'platform.user_unblocked',
      );
    });
    if (blocked) {
      await session.messages.authenticationRevoked(
        authUserId.toString(),
        RevokedAuthenticationUser(),
      );
    }
  }
}

void _requireAdmin(Session session) {
  if (!isPlatformAdministrator(session)) fail('forbidden');
}
