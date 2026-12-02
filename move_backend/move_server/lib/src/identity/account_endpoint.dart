import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' as auth;
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';
import '../organizations/memberships_endpoint.dart';
import '../organizations/organization_access.dart';
import 'access.dart';
import 'input.dart';

class AccountEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<AccountView> getMe(Session session) => session.db.transaction(
    (transaction) async =>
        _accountView(session, await currentProfile(session, transaction)),
  );

  Future<AccountView> updateProfile(
    Session session,
    String displayName,
    String locale,
    String timezone,
  ) => session.db.transaction((transaction) async {
    final profile = await currentProfile(
      session,
      transaction,
      lockAccount: true,
    );
    if (locale != 'en' && locale != 'my') fail('invalidLocale');
    final zone = planningTimezone(timezone);
    final now = DateTime.now().toUtc();
    final updated = await UserProfile.db.updateRow(
      session,
      profile.copyWith(
        displayName: requiredText(displayName, 80),
        locale: locale,
        planningTimezone: zone,
        updatedAt: now,
      ),
      transaction: transaction,
      columns: (table) => [
        table.displayName,
        table.locale,
        table.planningTimezone,
        table.updatedAt,
      ],
    );
    final personal = await Organization.db.findFirstRow(
      session,
      where: (table) => table.personalOwnerId.equals(profile.id),
      transaction: transaction,
    );
    if (personal != null) {
      final settings = await settingsFor(session, transaction, personal.id!);
      await OrganizationSettings.db.updateRow(
        session,
        settings.copyWith(planningTimezone: zone, updatedAt: now),
        transaction: transaction,
        columns: (table) => [table.planningTimezone, table.updatedAt],
      );
    }
    return _accountView(session, updated);
  });

  Future<AccountView> setProfileImage(Session session, ByteData? bytes) =>
      session.db.transaction((transaction) async {
        final profile = await currentProfile(
          session,
          transaction,
          lockAccount: true,
        );
        final updated = await UserProfile.db.updateRow(
          session,
          profile.copyWith(
            image: validatedImage(bytes),
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: transaction,
          columns: (table) => [table.image, table.updatedAt],
        );
        return _accountView(session, updated);
      });

  Future<void> deleteAccount(Session session, String password) async {
    final userId = signedInUser(session);
    if (password.isEmpty || password.length > 1024) fail('invalidCredentials');
    final account = await session.db.transaction(
      (transaction) => currentProfile(session, transaction),
    );
    try {
      final verified = await auth.AuthServices.getIdentityProvider<EmailIdp>()
          .utils
          .authentication
          .authenticate(
            session,
            email: account.email,
            password: password,
            transaction: null,
          );
      if (verified != userId) fail('invalidCredentials');
    } on EmailAuthenticationInvalidCredentialsException {
      fail('invalidCredentials');
    } on EmailAccountNotFoundException {
      fail('invalidCredentials');
    } on EmailAuthenticationTooManyAttemptsException {
      fail('tooManyAttempts');
    }

    await session.db.transaction((transaction) async {
      final profile = await currentProfile(
        session,
        transaction,
        lockAccount: true,
      );
      final memberships = await OrganizationMembership.db.find(
        session,
        where: (table) => table.userProfileId.equals(profile.id),
        orderBy: (table) => table.organizationId,
        transaction: transaction,
      );
      for (final membership in memberships) {
        final organization = await Organization.db.findById(
          session,
          membership.organizationId,
          transaction: transaction,
          lockMode: LockMode.forUpdate,
        );
        if (organization == null ||
            !organization.active ||
            organization.kind == OrganizationKind.personal) {
          continue;
        }
        final current = await membershipIn(
          session,
          transaction,
          organization.id!,
          membership.id!,
        );
        if (current.status == MembershipStatus.active &&
            current.role == OrganizationRole.owner) {
          await requireOtherOwner(
            session,
            transaction,
            organization.id!,
            current.id!,
          );
        }
      }
      // Invitation rows are keyed by email and have no auth-user foreign key.
      await OrganizationInvitation.db.deleteWhere(
        session,
        where: (table) => table.email.equals(profile.email),
        transaction: transaction,
      );
      await auth.AuthServices.instance.authUsers.delete(
        session,
        authUserId: userId,
        transaction: transaction,
      );
      audit(session, 'account.deleted');
    });
    session.clearWebAuthCookie();
    await session.messages.authenticationRevoked(
      userId.toString(),
      RevokedAuthenticationUser(),
    );
  }
}

AccountView _accountView(Session session, UserProfile profile) => AccountView(
  id: profile.id!,
  email: profile.email,
  displayName: profile.displayName,
  locale: profile.locale,
  planningTimezone: profile.planningTimezone,
  image: profile.image,
  platformAdministrator: isPlatformAdministrator(session),
);
