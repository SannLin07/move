import 'package:move_workout_core/workout.dart';
import 'package:move_workout_core/workout_snapshot.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../organizations/organization_access.dart';

Future<void> persistWorkout(
  Session session,
  Transaction transaction,
  OrganizationAccess access,
  UuidValue workoutId, {
  required WorkoutAssignment? current,
  required Workout? previous,
  required Workout? next,
  required int revision,
  required bool importing,
}) async {
  final org = access.organization.id!;
  final now = DateTime.now().toUtc();
  WorkoutAssignment assignment;
  if (next == null) {
    assignment = await WorkoutAssignment.db.updateRow(
      session,
      current!.copyWith(
        title: '',
        tutorial: null,
        deleted: true,
        revision: revision,
        updatedAt: now,
      ),
      transaction: transaction,
    );
    await ChangeEvent.db.updateWhere(
      session,
      where: (row) => row.assignmentId.equals(assignment.id),
      columnValues: (row) => [row.payload(null)],
      transaction: transaction,
    );
    await WorkoutSession.db.deleteWhere(
      session,
      where: (row) => row.assignmentId.equals(assignment.id),
      transaction: transaction,
    );
    await AssignmentExercise.db.deleteWhere(
      session,
      where: (row) => row.assignmentId.equals(assignment.id),
      transaction: transaction,
    );
  } else {
    final row = WorkoutAssignment(
      id: current?.id,
      organizationId: org,
      membershipId: access.membership.id!,
      workoutId: workoutId,
      title: next.title,
      day: next.day,
      status: next.status.name,
      planningTimezone:
          current?.planningTimezone ?? access.profile.planningTimezone,
      timezoneInferred: current?.timezoneInferred ?? importing,
      tutorial: next.tutorial?.toString(),
      revision: revision,
      deleted: false,
      updatedAt: now,
    );
    assignment = current == null
        ? await WorkoutAssignment.db.insertRow(
            session,
            row,
            transaction: transaction,
          )
        : await WorkoutAssignment.db.updateRow(
            session,
            row,
            transaction: transaction,
          );
    await _writeDetails(
      session,
      transaction,
      assignment,
      previous,
      next,
      importing,
    );
  }
  final head = await SyncScopeHead.db.findFirstRow(
    session,
    where: (row) => row.organizationId.equals(org),
    transaction: transaction,
  );
  // The tenant write lock is held for the entire transaction.
  final sequence = (head?.sequence ?? 0) + 1;
  if (head == null) {
    await SyncScopeHead.db.insertRow(
      session,
      SyncScopeHead(organizationId: org, sequence: sequence),
      transaction: transaction,
    );
  } else {
    await SyncScopeHead.db.updateRow(
      session,
      head.copyWith(sequence: sequence),
      transaction: transaction,
    );
  }
  await ChangeEvent.db.insertRow(
    session,
    ChangeEvent(
      organizationId: org,
      assignmentId: assignment.id!,
      workoutId: workoutId,
      sequence: sequence,
      revision: revision,
      payload: next == null ? null : encodeWorkout(next),
      recordedAt: now,
    ),
    transaction: transaction,
  );
}

Future<void> _writeDetails(
  Session session,
  Transaction transaction,
  WorkoutAssignment assignment,
  Workout? previous,
  Workout next,
  bool importing,
) async {
  final id = assignment.id!;
  final org = assignment.organizationId;
  final previousSession = previous != null && hasExecution(previous);
  if (!previousSession) {
    await AssignmentExercise.db.deleteWhere(
      session,
      where: (row) => row.assignmentId.equals(id),
      transaction: transaction,
    );
    if (next.exercises.isNotEmpty) {
      await AssignmentExercise.db.insert(session, [
        for (final (position, exercise) in next.exercises.indexed)
          AssignmentExercise(
            organizationId: org,
            assignmentId: id,
            position: position,
            name: exercise.name,
            sets: exercise.sets,
            target: exercise.target,
            unit: exercise.unit.name,
            restSeconds: exercise.restSeconds,
          ),
      ], transaction: transaction);
    }
  }
  await persistWorkoutExecution(
    session,
    transaction,
    assignment,
    previous,
    next,
    importing: importing,
  );
}

/// Updates execution facts without replacing the assignment's prescription snapshot.
Future<void> persistWorkoutExecution(
  Session session,
  Transaction transaction,
  WorkoutAssignment assignment,
  Workout? previous,
  Workout next, {
  required bool importing,
}) async {
  final id = assignment.id!;
  final org = assignment.organizationId;
  final workoutIdKey = assignment.workoutId;
  final previousSession = previous != null && hasExecution(previous);
  if (!hasExecution(next)) return;
  final existing = previousSession
      ? await WorkoutSession.db.findFirstRow(
          session,
          where: (row) => row.assignmentId.equals(id),
          transaction: transaction,
        )
      : null;
  final row = WorkoutSession(
    id: existing?.id,
    organizationId: org,
    assignmentId: id,
    memberMembershipId: assignment.membershipId,
    active: next.status == WorkoutStatus.inProgress,
    startedAt: next.startedAt,
    endedAt: next.endedAt,
    restUntil: next.restUntil,
    setUntil: next.setUntil,
  );
  final execution = existing == null
      ? await WorkoutSession.db.insertRow(
          session,
          row,
          transaction: transaction,
        )
      : await WorkoutSession.db.updateRow(
          session,
          row,
          transaction: transaction,
        );
  if (next.setsDone == (previous?.setsDone ?? 0)) return;
  final exercises = await AssignmentExercise.db.find(
    session,
    where: (row) => row.assignmentId.equals(id),
    transaction: transaction,
  );
  final sets = [
    for (final exercise in exercises)
      for (
        var ordinal = (previous?.loggedSets[exercise.position] ?? 0) + 1;
        ordinal <= next.loggedSets[exercise.position];
        ordinal++
      )
        WorkoutSet(
          id: const Uuid().v5obj(
            org.toString(),
            '$workoutIdKey/${exercise.position}/$ordinal',
          ),
          organizationId: org,
          assignmentId: id,
          sessionId: execution.id!,
          exerciseId: exercise.id!,
          ordinal: ordinal,
          legacy: importing,
        ),
  ];
  if (sets.isNotEmpty) {
    await WorkoutSet.db.insert(session, sets, transaction: transaction);
  }
}
