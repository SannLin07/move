import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:move_workout_core/workout.dart';
import 'package:move_workout_core/workout_snapshot.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../identity/access.dart';
import '../identity/input.dart';
import '../organizations/organization_access.dart';
import 'workout_records.dart';

const _pageSize = 25;

class WorkoutSyncEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<WorkoutSyncPage> pullChanges(
    Session session,
    UuidValue profileId,
    UuidValue organizationId,
    UuidValue? cursor,
  ) => session.db.transaction((transaction) async {
    await _scope(session, transaction, profileId, organizationId);
    var sequence = 0;
    if (cursor != null) {
      validateIdentifier(cursor, failure: 'syncResetRequired');
      final previous = await ChangeEvent.db.findFirstRow(
        session,
        where: (row) =>
            row.organizationId.equals(organizationId) & row.id.equals(cursor),
        transaction: transaction,
      );
      if (previous == null) fail('syncResetRequired');
      sequence = previous.sequence;
    }
    final events = await ChangeEvent.db.find(
      session,
      where: (row) =>
          row.organizationId.equals(organizationId) & (row.sequence > sequence),
      orderBy: (row) => row.sequence,
      limit: _pageSize + 1,
      transaction: transaction,
    );
    final page = events.take(_pageSize).toList();
    return WorkoutSyncPage(
      cursor: page.lastOrNull?.id ?? cursor,
      hasMore: events.length > _pageSize,
      changes: [
        for (final row in page)
          WorkoutSyncChange(
            workoutId: row.workoutId,
            revision: row.revision,
            payload: row.payload,
          ),
      ],
    );
  });

  Future<List<WorkoutSyncResult>> pushCommands(
    Session session,
    UuidValue profileId,
    UuidValue organizationId,
    List<WorkoutSyncCommand> commands,
  ) async {
    if (commands.isEmpty || commands.length > 20) fail('invalidInput');
    if (commands.any(
      (command) => (command.payload?.length ?? 0) > maxWorkoutBytes,
    )) {
      fail('invalidInput');
    }
    final results = <WorkoutSyncResult>[];
    for (final command in commands) {
      results.add(
        await session.db.transaction((transaction) async {
          final access = await _scope(
            session,
            transaction,
            profileId,
            organizationId,
            write: true,
          );
          return _commit(session, transaction, access, command);
        }),
      );
    }
    return results;
  }
}

Future<OrganizationAccess> _scope(
  Session session,
  Transaction transaction,
  UuidValue profileId,
  UuidValue organizationId, {
  bool write = false,
}) async {
  if (Platform.environment['MOVE_PERSONAL_SYNC_ENABLED'] != 'true') {
    fail('syncDisabled');
  }
  final access = await organizationAccess(
    session,
    transaction,
    organizationId,
    owner: true,
    write: write,
    lockAccount: write,
  );
  if (access.organization.kind != OrganizationKind.personal ||
      access.organization.personalOwnerId != access.profile.id ||
      access.profile.id != profileId) {
    fail('forbidden');
  }
  return access;
}

Future<WorkoutSyncResult> _commit(
  Session session,
  Transaction transaction,
  OrganizationAccess access,
  WorkoutSyncCommand command,
) async {
  validateIdentifier(command.operationId);
  validateIdentifier(command.workoutId);
  final org = access.organization.id!;
  final hash = sha256
      .convert(
        utf8.encode(
          jsonEncode([
            command.workoutId.toString(),
            command.baseRevision,
            command.kind,
            command.payload,
          ]),
        ),
      )
      .toString();
  final receipt = await MutationReceipt.db.findFirstRow(
    session,
    where: (row) =>
        row.organizationId.equals(org) &
        row.operationId.equals(command.operationId),
    transaction: transaction,
  );
  WorkoutSyncResult result(String code, [int? revision]) => WorkoutSyncResult(
    operationId: command.operationId,
    code: code,
    revision: revision,
  );
  if (receipt != null) {
    return receipt.requestHash == hash
        ? result(receipt.result, receipt.revision)
        : result('operationReused');
  }

  final current = await WorkoutAssignment.db.findFirstRow(
    session,
    where: (row) =>
        row.organizationId.equals(org) &
        row.workoutId.equals(command.workoutId),
    transaction: transaction,
  );
  final previousEvent = current == null
      ? null
      : await ChangeEvent.db.findFirstRow(
          session,
          where: (row) =>
              row.assignmentId.equals(current.id) &
              row.revision.equals(current.revision),
          transaction: transaction,
        );
  final previous = previousEvent?.payload == null
      ? null
      : decodeWorkout(previousEvent!.payload!);
  Workout? next;
  String? rejection;
  final deleting = command.kind == 'delete';
  final importing = command.kind == 'import';
  if (deleting) {
    if (command.payload != null) rejection = 'invalidWorkout';
  } else if (importing || command.kind == 'save') {
    try {
      next = decodeWorkout(command.payload ?? '');
      if (next.id != command.workoutId.toString() || !consistentOutcome(next)) {
        rejection = 'invalidWorkout';
      }
    } on FormatException {
      rejection = 'invalidWorkout';
    }
  } else {
    rejection = 'invalidWorkout';
  }

  final equivalent =
      next != null &&
      previous != null &&
      encodeWorkout(next) == encodeWorkout(previous);
  var revision = current?.revision;
  if (rejection == null) {
    if (current?.deleted == true) {
      if (!deleting) rejection = 'deletedWorkout';
    } else if (equivalent) {
      // Legacy imports and concurrent identical set taps have the same effect.
    } else if (importing && current != null) {
      rejection = 'legacyConflict';
    } else if ((revision ?? 0) != command.baseRevision) {
      rejection = 'versionConflict';
    } else if (deleting && current == null) {
      // An empty scope has nothing to delete.
    } else if (!deleting &&
        !importing &&
        !validWorkoutChange(previous, next!)) {
      rejection = 'invalidTransition';
    } else {
      if (next?.status == WorkoutStatus.inProgress) {
        final active = await WorkoutAssignment.db.findFirstRow(
          session,
          where: (row) =>
              row.organizationId.equals(org) &
              row.status.equals(WorkoutStatus.inProgress.name) &
              row.deleted.equals(false) &
              row.workoutId.notEquals(command.workoutId),
          transaction: transaction,
        );
        if (active != null) rejection = 'activeWorkoutConflict';
      }
      if (rejection == null) {
        revision = (revision ?? 0) + 1;
        await persistWorkout(
          session,
          transaction,
          access,
          command.workoutId,
          current: current,
          previous: previous,
          next: next,
          revision: revision,
          importing: importing,
        );
      }
    }
  }
  final response = result(rejection ?? 'accepted', revision);
  await MutationReceipt.db.insertRow(
    session,
    MutationReceipt(
      organizationId: org,
      operationId: command.operationId,
      requestHash: hash,
      result: response.code,
      revision: response.revision,
    ),
    transaction: transaction,
  );
  return response;
}
