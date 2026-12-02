import 'package:move_workout_core/workout.dart' as domain;
import 'package:move_workout_core/workout_snapshot.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../identity/access.dart';
import '../organizations/organization_access.dart';
import '../workout_sync/workout_records.dart';
import 'team_access.dart';
import 'team_schedule_records.dart';

class TeamExecutionEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<TeamExecutionState> openWorkout(
    Session session,
    UuidValue org,
    UuidValue id,
  ) => session.db.transaction((txn) async {
    final access = await organizationAccess(session, txn, org, team: true);
    final row = await _memberAssignment(session, txn, access, id);
    return TeamExecutionState(
      revision: row.revision,
      payload: encodeWorkout(await _oneWorkout(session, txn, row)),
    );
  });

  Future<TeamExecutionState> saveProgress(
    Session session,
    UuidValue org,
    UuidValue id,
    int revision,
    String payload,
  ) => session.db.transaction((txn) async {
    final access = await organizationAccess(
      session,
      txn,
      org,
      team: true,
      write: true,
    );
    final row = await _memberAssignment(session, txn, access, id);
    final previous = await _oneWorkout(session, txn, row);
    final canonical = encodeWorkout(previous);
    if (payload == canonical) {
      return TeamExecutionState(revision: row.revision, payload: canonical);
    }
    expectedWorkoutRevision(row.revision, revision);
    final domain.Workout next;
    try {
      next = decodeWorkout(payload);
    } on FormatException {
      fail('invalidWorkoutPrescription');
    }
    if (next.id != id.toString() || !validWorkoutChange(previous, next)) {
      fail('invalidWorkoutTransition');
    }
    if (previous.status == domain.WorkoutStatus.scheduled) {
      if (next.status != domain.WorkoutStatus.inProgress ||
          next.setsDone != 0 ||
          next.setUntil != null ||
          next.restUntil != null ||
          row.day != planningToday(row.planningTimezone)) {
        fail('invalidWorkoutTransition');
      }
      final active = await WorkoutSession.db.findFirstRow(
        session,
        where: (item) =>
            item.organizationId.equals(org) &
            item.memberMembershipId.equals(row.membershipId) &
            item.active.equals(true),
        transaction: txn,
      );
      if (active != null) fail('teamActiveWorkout');
    } else if (previous.status == domain.WorkoutStatus.inProgress) {
      _checkStep(previous, next);
    } else {
      fail('invalidWorkoutTransition');
    }
    final updated = await WorkoutAssignment.db.updateRow(
      session,
      row.copyWith(
        status: next.status.name,
        revision: revision + 1,
        updatedAt: DateTime.now().toUtc(),
      ),
      transaction: txn,
    );
    await persistWorkoutExecution(
      session,
      txn,
      updated,
      previous,
      next,
      importing: false,
    );
    return TeamExecutionState(
      revision: updated.revision,
      payload: encodeWorkout(next),
    );
  });
}

void _checkStep(domain.Workout previous, domain.Workout next) {
  final added = next.setsDone - previous.setsDone;
  if (next.status != domain.WorkoutStatus.inProgress) {
    if (added != 0 || next.endedAt == null) fail('invalidWorkoutTransition');
    return;
  }
  if (added == 0) {
    if (next.setUntil != null) {
      final current = previous.nextExercise;
      if (previous.setUntil != null ||
          current == null ||
          previous.exercises[current].unit != domain.ExerciseUnit.seconds) {
        fail('invalidWorkoutTransition');
      }
    }
    return;
  }
  final current = previous.nextExercise;
  if (added != 1 ||
      current == null ||
      next.loggedSets[current] != previous.loggedSets[current] + 1 ||
      (previous.restUntil?.isAfter(DateTime.now().toUtc()) ?? false)) {
    fail('invalidWorkoutTransition');
  }
  if (previous.exercises[current].unit == domain.ExerciseUnit.seconds &&
      (previous.setUntil == null ||
          previous.setUntil!.isAfter(DateTime.now().toUtc()))) {
    fail('invalidWorkoutTransition');
  }
}

Future<WorkoutAssignment> _memberAssignment(
  Session session,
  Transaction txn,
  OrganizationAccess access,
  UuidValue id,
) async {
  if (access.membership.role != OrganizationRole.member) fail('forbidden');
  final row = await teamAssignment(session, txn, access.organization.id!, id);
  await workoutMember(session, txn, access, row.membershipId);
  return row;
}

Future<domain.Workout> _oneWorkout(
  Session session,
  Transaction txn,
  WorkoutAssignment row,
) async {
  final org = row.organizationId;
  final id = row.id!;
  final exercises = await AssignmentExercise.db.find(
    session,
    where: (item) =>
        item.organizationId.equals(org) & item.assignmentId.equals(id),
    orderBy: (item) => item.position,
    transaction: txn,
  );
  final execution = await WorkoutSession.db.findFirstRow(
    session,
    where: (item) =>
        item.organizationId.equals(org) & item.assignmentId.equals(id),
    transaction: txn,
  );
  final facts = execution == null
      ? <WorkoutSet>[]
      : await WorkoutSet.db.find(
          session,
          where: (item) =>
              item.organizationId.equals(org) &
              item.sessionId.equals(execution.id),
          transaction: txn,
        );
  final counts = <UuidValue, int>{};
  for (final fact in facts) {
    counts.update(fact.exerciseId, (current) => current + 1, ifAbsent: () => 1);
  }
  return domain.Workout(
    id: id.toString(),
    title: row.title,
    day: row.day,
    status: domain.WorkoutStatus.values.byName(scheduledStatus(row)),
    exercises: [
      for (final item in exercises)
        domain.Exercise(
          name: item.name,
          sets: item.sets,
          target: item.target,
          unit: domain.ExerciseUnit.values.byName(item.unit),
          restSeconds: item.restSeconds,
        ),
    ],
    loggedSets: [for (final item in exercises) counts[item.id] ?? 0],
    startedAt: execution?.startedAt,
    endedAt: execution?.endedAt,
    restUntil: execution?.restUntil,
    setUntil: execution?.setUntil,
  );
}
