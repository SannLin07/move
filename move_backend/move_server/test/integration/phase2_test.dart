import 'dart:io';

import 'package:move_client/move_client.dart' as client;
import 'package:move_server/server.dart';
import 'package:move_server/src/generated/endpoints.dart';
import 'package:move_server/src/generated/protocol.dart';
import 'package:move_server/src/identity/access.dart';
import 'package:move_workout_core/workout.dart';
import 'package:move_workout_core/workout_snapshot.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as auth_client;
import 'package:serverpod_auth_idp_server/core.dart' as auth_server;
import 'package:serverpod_client/serverpod_client.dart' as wire;
import 'package:test/test.dart';

import 'phase4_scenario.dart';

const _password = 'Move-Test-Phrase!84';
const _newPassword = 'Updated-Move-Test!84';

void main() {
  late Serverpod pod;
  final codes = <String, String>{};
  final runId = DateTime.now().microsecondsSinceEpoch;
  var started = false;

  setUpAll(() async {
    pod = Serverpod(
      ['--mode', 'test', '--apply-migrations'],
      Protocol(),
      Endpoints(),
    );
    configureAuth(
      pod,
      delivery: (_, request, _, code) async {
        codes[request.toString()] = code;
      },
    );
    await pod.start();
    started = true;
  });

  tearDownAll(() async {
    if (started) await pod.shutdown(exitProcess: false);
  });

  client.Client openClient({_MemoryAuth? storage}) {
    final api = client.Client('http://127.0.0.1:9080/');
    api.authSessionManager = auth_client.ClientAuthSessionManager(
      storage: storage ?? _MemoryAuth(),
    );
    addTearDown(api.close);
    return api;
  }

  Future<auth_client.AuthSuccess> register(
    client.Client api,
    String email,
  ) async {
    final request = await api.emailIdp.startRegistration(email: email);
    final token = await api.emailIdp.verifyRegistrationCode(
      accountRequestId: request,
      verificationCode: codes.remove(request.toString())!,
    );
    final auth = await api.emailIdp.finishRegistration(
      registrationToken: token,
      password: _password,
    );
    await api.auth.updateSignedInUser(auth);
    return auth;
  }

  String address(String name) => '$name-$runId@example.test';

  test(
    'registration, login, restore, reset, logout and deleted account sessions',
    () async {
      final storage = _MemoryAuth();
      final api = openClient(storage: storage);
      final email = address('account');
      await expectLater(
        api.account.getMe(),
        throwsA(isA<wire.ServerpodClientUnauthorized>()),
      );
      final registration = await register(api, email);
      expect((await api.account.getMe()).email, email);
      final personal = (await api.organizations.listWorkspaces()).single;
      expect(personal.kind, client.OrganizationKind.personal);
      final updated = await api.account.updateProfile(
        'New name',
        'my',
        'Asia/Yangon',
      );
      expect((updated.locale, updated.planningTimezone), ('my', 'Asia/Yangon'));

      final restarted = openClient(storage: storage);
      await restarted.auth.initialize();
      expect(await restarted.auth.validateAuthentication(), isTrue);
      expect((await restarted.account.getMe()).id, updated.id);
      expect(await restarted.auth.signOutDevice(), isTrue);
      await api.auth.updateSignedInUser(registration);
      await expectLater(
        api.account.getMe(),
        throwsA(isA<wire.ServerpodClientUnauthorized>()),
      );

      await api.auth.updateSignedInUser(
        await api.emailIdp.login(email: email, password: _password),
      );
      final reset = await api.emailIdp.startPasswordReset(email: email);
      final token = await api.emailIdp.verifyPasswordResetCode(
        passwordResetRequestId: reset,
        verificationCode: codes.remove(reset.toString())!,
      );
      await api.emailIdp.finishPasswordReset(
        finishPasswordResetToken: token,
        newPassword: _newPassword,
      );
      final newSession = await api.emailIdp.login(
        email: email,
        password: _newPassword,
      );
      await api.auth.updateSignedInUser(newSession);
      await expectLater(
        api.account.deleteAccount(_password),
        _failure('invalidCredentials'),
      );
      await api.account.deleteAccount(_newPassword);
      await expectLater(
        api.account.getMe(),
        throwsA(isA<wire.ServerpodClientUnauthorized>()),
      );
    },
  );

  test(
    'owner, trainer, member, multiple workspaces and cross-tenant isolation',
    () async {
      final owner = openClient();
      final trainer = openClient();
      final member = openClient();
      final other = openClient();
      final trainerAddress = address('trainer');
      final memberAddress = address('member');
      final otherAddress = address('other');
      await register(owner, address('owner'));
      await register(trainer, trainerAddress);
      await register(member, memberAddress);
      await register(other, otherAddress);

      final team = await owner.organizations.createOrganization(
        'MOVE Team A',
        '',
        'UTC',
      );
      final secondTeam = await other.organizations.createOrganization(
        'MOVE Team B',
        '',
        'UTC',
      );
      expect(team.role, client.OrganizationRole.owner);
      await owner.organizations.updateOrganization(
        team.id,
        'Updated team',
        'Member information',
        'Asia/Yangon',
        true,
      );
      expect(
        (await owner.organizations.getWorkspace(team.id)).name,
        'Updated team',
      );
      await expectLater(
        owner.organizations.getWorkspace(secondTeam.id),
        _failure('forbidden'),
      );
      await expectLater(
        owner.organizations.getWorkspace(
          UuidValue.withValidation('00000000-0000-4000-8000-000000000000'),
        ),
        _failure('forbidden'),
      );

      final trainerInvite = await owner.invitations.invite(
        team.id,
        trainerAddress,
        client.OrganizationRole.trainer,
      );
      await expectLater(
        owner.invitations.invite(
          team.id,
          trainerAddress.toUpperCase(),
          client.OrganizationRole.owner,
        ),
        _failure('duplicateInvitation'),
      );
      await expectLater(
        member.invitations.accept(team.id, trainerInvite.token),
        _failure('invitationUnavailable'),
      );
      await expectLater(
        trainer.invitations.accept(secondTeam.id, trainerInvite.token),
        _failure('invitationUnavailable'),
      );
      await trainer.invitations.accept(team.id, trainerInvite.token);

      final memberInvite = await owner.invitations.invite(
        team.id,
        memberAddress,
        client.OrganizationRole.member,
      );
      await member.invitations.accept(team.id, memberInvite.token);
      final otherInvite = await owner.invitations.invite(
        team.id,
        otherAddress,
        client.OrganizationRole.member,
      );
      await other.invitations.accept(team.id, otherInvite.token);
      final roster = await owner.memberships.listMembers(team.id, offset: 0);
      final trainerMembership = roster.singleWhere(
        (row) => row.email == trainerAddress,
      );
      final memberMembership = roster.singleWhere(
        (row) => row.email == memberAddress,
      );
      final otherMembership = roster.singleWhere(
        (row) => row.email == otherAddress,
      );
      final otherTeamOwner = (await other.memberships.listMembers(
        secondTeam.id,
        offset: 0,
      )).single;
      await expectLater(
        owner.trainers.assignMember(
          team.id,
          trainerMembership.membershipId,
          otherTeamOwner.membershipId,
        ),
        _failure('forbidden'),
      );
      await expectLater(
        trainer.trainers.getAssignedMember(
          team.id,
          memberMembership.membershipId,
        ),
        _failure('forbidden'),
      );
      await owner.trainers.assignMember(
        team.id,
        trainerMembership.membershipId,
        memberMembership.membershipId,
      );
      expect(
        (await trainer.trainers.listAssignedMembers(
          team.id,
          offset: 0,
        )).single.membershipId,
        memberMembership.membershipId,
      );
      expect(
        (await trainer.trainers.getAssignedMember(
          team.id,
          memberMembership.membershipId,
        )).email,
        memberAddress,
      );
      await expectLater(
        trainer.trainers.getAssignedMember(
          team.id,
          otherMembership.membershipId,
        ),
        _failure('forbidden'),
      );
      await expectLater(
        trainer.memberships.listMembers(team.id, offset: 0),
        _failure('forbidden'),
      );
      await expectLater(
        member.memberships.changeRole(
          team.id,
          memberMembership.membershipId,
          client.OrganizationRole.owner,
        ),
        _failure('forbidden'),
      );
      await expectLater(
        owner.memberships.changeRole(
          team.id,
          team.membershipId!,
          client.OrganizationRole.member,
        ),
        _failure('selfChangeForbidden'),
      );
      expect(
        (await member.organizations.getWorkspace(team.id)).description,
        'Member information',
      );
      expect((await member.account.getMe()).email, memberAddress);
      expect(
        (await other.organizations.listWorkspaces()).map((row) => row.id),
        containsAll([team.id, secondTeam.id]),
      );

      await owner.memberships.setStatus(
        team.id,
        memberMembership.membershipId,
        client.MembershipStatus.suspended,
      );
      await expectLater(
        member.organizations.getWorkspace(team.id),
        _failure('forbidden'),
      );
      expect(
        await trainer.trainers.listAssignedMembers(team.id, offset: 0),
        isEmpty,
      );
      await owner.memberships.setStatus(
        team.id,
        memberMembership.membershipId,
        client.MembershipStatus.active,
      );
      expect(
        (await member.organizations.getWorkspace(team.id)).role,
        client.OrganizationRole.member,
      );
      await expectLater(
        owner.account.deleteAccount(_password),
        _failure('lastOwner'),
      );
    },
  );

  test(
    'invitation cancellation, expiration, rejection and token rotation',
    () async {
      final owner = openClient();
      final invitee = openClient();
      final email = address('invitee');
      await register(owner, address('invitations-owner'));
      await register(invitee, email);
      final team = await owner.organizations.createOrganization(
        'Invitations team',
        '',
        'UTC',
      );
      final first = await owner.invitations.invite(
        team.id,
        email,
        client.OrganizationRole.member,
      );
      await owner.invitations.cancel(team.id, first.invitation.id);
      await expectLater(
        invitee.invitations.accept(team.id, first.token),
        _failure('invitationUnavailable'),
      );

      final second = await owner.invitations.invite(
        team.id,
        email,
        client.OrganizationRole.member,
      );
      final session = await pod.createSession(enableLogging: false);
      try {
        await OrganizationInvitation.db.updateById(
          session,
          second.invitation.id,
          columnValues: (table) => [
            table.expiresAt(
              DateTime.now().toUtc().subtract(const Duration(seconds: 1)),
            ),
          ],
        );
      } finally {
        await session.close();
      }
      await expectLater(
        invitee.invitations.accept(team.id, second.token),
        _failure('invitationExpired'),
      );
      expect(
        (await owner.invitations.listInvitations(
          team.id,
          offset: 0,
        )).single.status,
        client.InvitationStatus.expired,
      );
      final third = await owner.invitations.resend(
        team.id,
        first.invitation.id,
      );
      final fourth = await owner.invitations.resend(
        team.id,
        first.invitation.id,
      );
      await expectLater(
        invitee.invitations.accept(team.id, third.token),
        _failure('invitationUnavailable'),
      );
      expect(
        (await invitee.invitations.listIncoming(offset: 0)).single.id,
        fourth.invitation.id,
      );
      await invitee.invitations.reject(team.id, fourth.invitation.id);
      await expectLater(
        invitee.invitations.accept(team.id, fourth.token),
        _failure('invitationUnavailable'),
      );
    },
  );

  test('platform scopes are separate from organization roles and user blocking revokes sessions', () async {
    final operator = openClient();
    final owner = openClient();
    final email = address('administrator');
    final operatorAuth = await register(operator, email);
    final ownerAuth = await register(owner, address('managed-owner'));
    final team = await owner.organizations.createOrganization(
      'Managed team',
      '',
      'UTC',
    );
    await expectLater(
      owner.platformAdmin.overview(),
      throwsA(
        anyOf(
          isA<wire.ServerpodClientForbidden>(),
          isA<wire.ServerpodClientUnauthorized>(),
        ),
      ),
    );
    final session = await pod.createSession(enableLogging: false);
    try {
      await auth_server.AuthServices.instance.authUsers.update(
        session,
        authUserId: operatorAuth.authUserId,
        scopes: {platformAdministratorScope},
      );
    } finally {
      await session.close();
    }
    await operator.auth.updateSignedInUser(
      await operator.emailIdp.login(email: email, password: _password),
    );
    expect((await operator.account.getMe()).platformAdministrator, isTrue);
    expect(
      (await operator.platformAdmin.overview()).organizationCount,
      greaterThanOrEqualTo(1),
    );
    await expectLater(
      operator.organizations.getWorkspace(team.id),
      _failure('forbidden'),
    );
    await operator.platformAdmin.deactivateOrganization(team.id);
    await expectLater(
      owner.organizations.getWorkspace(team.id),
      _failure('forbidden'),
    );
    await operator.platformAdmin.setUserBlocked(ownerAuth.authUserId, true);
    await expectLater(
      owner.account.getMe(),
      throwsA(isA<wire.ServerpodClientUnauthorized>()),
    );
  });
  test(
    'personal sync isolates scope and reconciles two generated clients',
    () async {
      final a = openClient();
      final b = openClient();
      final outsider = openClient();
      final email = address('workout-sync');
      await register(a, email);
      await register(outsider, address('workout-outsider'));
      await b.auth.updateSignedInUser(
        await b.emailIdp.login(email: email, password: _password),
      );
      final profile = (await a.account.getMe()).id;
      final scope = (await a.organizations.listWorkspaces()).single.id;
      final otherProfile = (await outsider.account.getMe()).id;
      final otherScope =
          (await outsider.organizations.listWorkspaces()).single.id;
      final team = await a.organizations.createOrganization(
        'Team scope',
        '',
        'UTC',
      );

      await expectLater(
        a.workoutSync.pullChanges(profile, team.id, null),
        _failure('forbidden'),
      );
      await expectLater(
        outsider.workoutSync.pullChanges(otherProfile, scope, null),
        _failure('forbidden'),
      );
      await expectLater(
        a.workoutSync.pullChanges(otherProfile, scope, null),
        _failure('forbidden'),
      );

      final id = const Uuid().v4obj();
      final imported = Workout(
        id: id.toString(),
        title: 'Imported plan',
        day: '2026-11-29',
        status: WorkoutStatus.scheduled,
        exercises: [starterExercises.first],
      );
      final entry = client.WorkoutSyncCommand(
        operationId: const Uuid().v4obj(),
        workoutId: id,
        baseRevision: 0,
        kind: 'import',
        payload: encodeWorkout(imported),
      );
      Future<client.WorkoutSyncResult> send(
        client.Client api,
        client.WorkoutSyncCommand command,
      ) async => (await api.workoutSync.pushCommands(profile, scope, [
        command,
      ])).single;

      expect((await send(a, entry)).revision, 1);
      expect((await send(a, entry)).revision, 1);
      final reissued = entry.copyWith(operationId: const Uuid().v4obj());
      expect((await send(b, reissued)).code, 'accepted');
      final cursor = (await b.workoutSync.pullChanges(
        profile,
        scope,
        null,
      )).cursor;
      expect(cursor, isNotNull);
      await expectLater(
        outsider.workoutSync.pullChanges(otherProfile, otherScope, cursor),
        _failure('syncResetRequired'),
      );

      final edit = Workout(
        id: id.toString(),
        title: 'Device A',
        day: imported.day,
        status: WorkoutStatus.scheduled,
        exercises: imported.exercises,
      );
      final editCommand = entry.copyWith(
        operationId: const Uuid().v4obj(),
        baseRevision: 1,
        kind: 'save',
        payload: encodeWorkout(edit),
      );
      expect((await send(a, editCommand)).revision, 2);
      expect(
        (await send(
          b,
          entry.copyWith(
            operationId: const Uuid().v4obj(),
            baseRevision: 1,
            kind: 'save',
            payload: encodeWorkout(
              Workout(
                id: id.toString(),
                title: 'Device B',
                day: imported.day,
                status: imported.status,
                exercises: imported.exercises,
              ),
            ),
          ),
        )).code,
        'versionConflict',
      );
      expect(
        (await send(a, editCommand.copyWith(payload: entry.payload))).code,
        'operationReused',
      );

      final active = edit.withProgress(
        status: WorkoutStatus.inProgress,
        startedAt: DateTime.utc(2026, 11, 29, 12),
      );
      expect(
        (await send(
          a,
          editCommand.copyWith(
            operationId: const Uuid().v4obj(),
            baseRevision: 2,
            payload: encodeWorkout(active),
          ),
        )).revision,
        3,
      );
      final competing = Workout(
        id: const Uuid().v4(),
        title: 'Another workout',
        day: imported.day,
        status: WorkoutStatus.inProgress,
        exercises: [starterExercises.first],
        startedAt: active.startedAt,
      );
      expect(
        (await send(
          b,
          client.WorkoutSyncCommand(
            operationId: const Uuid().v4obj(),
            workoutId: UuidValue.withValidation(competing.id),
            baseRevision: 0,
            kind: 'save',
            payload: encodeWorkout(competing),
          ),
        )).code,
        'activeWorkoutConflict',
      );

      final logged = active.withProgress(
        status: WorkoutStatus.inProgress,
        loggedSets: [1],
      );
      final loggedCommand = editCommand.copyWith(
        operationId: const Uuid().v4obj(),
        baseRevision: 3,
        payload: encodeWorkout(logged),
      );
      expect((await send(a, loggedCommand)).revision, 4);
      expect((await send(b, loggedCommand)).revision, 4);

      final dbSession = await pod.createSession(enableLogging: false);
      try {
        final row = (await WorkoutAssignment.db.findFirstRow(
          dbSession,
          where: (row) =>
              row.organizationId.equals(scope) & row.workoutId.equals(id),
        ))!;
        final sets = await WorkoutSet.db.find(
          dbSession,
          where: (set) => set.assignmentId.equals(row.id),
        );
        expect(sets.single.ordinal, 1);
        expect(sets.single.legacy, isFalse);
        await expectLater(
          WorkoutAssignment.db.insertRow(
            dbSession,
            row.copyWith(id: null, organizationId: otherScope),
          ),
          throwsA(
            isA<DatabaseQueryException>().having(
              (error) => error.code,
              'code',
              PgErrorCode.foreignKeyViolation,
            ),
          ),
        );
      } finally {
        await dbSession.close();
      }

      final partial = logged.withProgress(
        status: WorkoutStatus.partial,
        endedAt: active.startedAt!.add(const Duration(minutes: 3)),
      );
      expect(
        (await send(
          b,
          editCommand.copyWith(
            operationId: const Uuid().v4obj(),
            baseRevision: 4,
            payload: encodeWorkout(partial),
          ),
        )).revision,
        5,
      );
      final deletion = client.WorkoutSyncCommand(
        operationId: const Uuid().v4obj(),
        workoutId: id,
        baseRevision: 5,
        kind: 'delete',
      );
      expect((await send(a, deletion)).revision, 6);
      expect(
        (await send(
          b,
          reissued.copyWith(operationId: const Uuid().v4obj()),
        )).code,
        'deletedWorkout',
      );
      final replay = await b.workoutSync.pullChanges(profile, scope, cursor);
      expect(replay.changes.last.revision, 6);
      expect(replay.changes.every((row) => row.payload == null), isTrue);

      final historyId = const Uuid().v4obj();
      final history = Workout(
        id: historyId.toString(),
        title: 'Legacy completed session',
        day: '2026-10-17',
        status: WorkoutStatus.completed,
        exercises: [starterExercises.first],
        loggedSets: [2],
      );
      final legacy = entry.copyWith(
        operationId: const Uuid().v4obj(),
        workoutId: historyId,
        payload: encodeWorkout(history),
      );
      expect((await send(a, legacy)).revision, 1);
      expect(
        (await send(
          b,
          legacy.copyWith(operationId: const Uuid().v4obj()),
        )).revision,
        1,
      );
      final historySession = await pod.createSession(enableLogging: false);
      try {
        final stored = (await WorkoutAssignment.db.findFirstRow(
          historySession,
          where: (row) =>
              row.organizationId.equals(scope) &
              row.workoutId.equals(historyId),
        ))!;
        expect(stored.day, history.day);
        expect(stored.timezoneInferred, isTrue);
        final session = (await WorkoutSession.db.findFirstRow(
          historySession,
          where: (row) => row.assignmentId.equals(stored.id),
        ))!;
        expect(session.startedAt, isNull);
        final facts = await WorkoutSet.db.find(
          historySession,
          where: (row) => row.assignmentId.equals(stored.id),
        );
        expect(facts.map((row) => row.ordinal), unorderedEquals([1, 2]));
        expect(facts.every((row) => row.legacy), isTrue);
      } finally {
        await historySession.close();
      }
    },
    skip: Platform.environment['MOVE_PERSONAL_SYNC_ENABLED'] == 'true'
        ? false
        : 'Enable MOVE_PERSONAL_SYNC_ENABLED to run personal sync integration.',
  );
  test('team workout catalog, versioned programs, guided execution and tenant isolation', () async {
    final owner = openClient();
    final trainer = openClient();
    final member = openClient();
    final unlinked = openClient();
    final outsider = openClient();
    final identities = [
      (owner, 'team-catalog-owner'),
      (trainer, 'team-catalog-trainer'),
      (member, 'team-catalog-member'),
      (unlinked, 'team-catalog-unlinked'),
      (outsider, 'team-catalog-outsider'),
    ];
    for (final (api, name) in identities) {
      await register(api, address(name));
    }
    final org = (await owner.organizations.createOrganization(
      'Coaching team',
      '',
      'UTC',
    )).id;
    for (final (api, name) in identities.skip(1).take(3)) {
      final invite = await owner.invitations.invite(
        org,
        address(name),
        api == trainer
            ? client.OrganizationRole.trainer
            : client.OrganizationRole.member,
      );
      await api.invitations.accept(org, invite.token);
    }
    final members = await owner.memberships.listMembers(org, offset: 0);
    UuidValue id(String name) =>
        members.singleWhere((row) => row.email == address(name)).membershipId;
    final trainerId = id('team-catalog-trainer');
    final memberId = id('team-catalog-member');
    await owner.trainers.assignMember(org, trainerId, memberId);
    await verifyTeamTraining(
      coach: trainer,
      owner: owner,
      member: member,
      outsider: outsider,
      org: org,
      coachId: trainerId,
      memberId: memberId,
      unlinkedId: id('team-catalog-unlinked'),
    );
  });
}

Matcher _failure(String code) => throwsA(
  isA<client.MoveException>().having((error) => error.code, 'code', code),
);

class _MemoryAuth implements auth_client.ClientAuthSuccessStorage {
  auth_client.AuthSuccess? _value;

  @override
  Future<auth_client.AuthSuccess?> get() async => _value;

  @override
  Future<void> set(auth_client.AuthSuccess? data) async => _value = data;
}
