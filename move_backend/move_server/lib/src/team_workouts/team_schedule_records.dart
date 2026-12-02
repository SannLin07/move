import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../identity/access.dart';
import '../identity/input.dart';
import '../organizations/organization_access.dart';
import 'team_access.dart';
import 'workout_plans_endpoint.dart';
import 'workout_templates_endpoint.dart';

bool isUnstarted(WorkoutAssignment row) =>
    row.status == 'scheduled' || row.status == 'restDay';

String scheduledStatus(WorkoutAssignment row) =>
    row.status == 'scheduled' &&
        row.day.compareTo(planningToday(row.planningTimezone)) < 0
    ? 'missed'
    : row.status;

TeamWorkoutView scheduledView(
  OrganizationAccess access,
  WorkoutAssignment row, {
  List<PrescriptionView>? exercises,
}) => TeamWorkoutView(
  id: row.id!,
  memberId: row.membershipId,
  programId: row.programId,
  title: row.title,
  day: row.day,
  status: scheduledStatus(row),
  revision: row.revision,
  planningTimezone: row.planningTimezone,
  exercises: exercises,
  editable:
      canManage(access, row.assignedByMembershipId) &&
      isUnstarted(row) &&
      row.day.compareTo(planningToday(row.planningTimezone)) >= 0,
);

Future<WorkoutAssignment> teamAssignment(
  Session session,
  Transaction txn,
  UuidValue org,
  UuidValue id,
) async {
  validateIdentifier(id);
  return await WorkoutAssignment.db.findFirstRow(
        session,
        where: (row) =>
            row.organizationId.equals(org) &
            row.id.equals(id) &
            row.deleted.equals(false),
        transaction: txn,
      ) ??
      fail('forbidden');
}

Future<List<PrescriptionView>> assignedExercises(
  Session session,
  Transaction txn,
  UuidValue org,
  UuidValue id,
) async {
  final rows = await AssignmentExercise.db.find(
    session,
    where: (row) =>
        row.organizationId.equals(org) & row.assignmentId.equals(id),
    orderBy: (row) => row.position,
    transaction: txn,
  );
  return [
    for (final row in rows)
      PrescriptionView(
        exerciseId: row.exerciseId,
        name: row.name,
        instructions: row.instructions ?? '',
        equipment: row.equipment ?? '',
        mediaUrl: row.mediaUrl,
        sets: row.sets,
        target: row.target,
        unit: row.unit,
        restSeconds: row.restSeconds,
      ),
  ];
}

Future<ProgramView> programView(
  Session session,
  Transaction txn,
  OrganizationAccess access,
  WorkoutProgram program,
) async {
  final version = await planVersion(
    session,
    txn,
    program.organizationId,
    program.planVersionId,
  );
  final plan = await planRoot(
    session,
    txn,
    program.organizationId,
    program.planId,
  );
  return ProgramView(
    id: program.id!,
    planId: plan.id!,
    versionId: version.id!,
    version: version.number,
    latestVersion: plan.archived ? version.number : plan.version,
    title: version.title,
    memberId: program.memberMembershipId,
    planningTimezone: program.planningTimezone,
    startDay: program.startDay,
    revision: program.revision,
    editable: canManage(access, program.authorMembershipId),
  );
}

Future<WorkoutAssignment> materializeWorkout(
  Session session,
  Transaction txn,
  UuidValue org,
  UuidValue member,
  UuidValue? author, {
  required UuidValue workoutId,
  required String title,
  required String day,
  required String zone,
  required UuidValue? templateId,
  UuidValue? programId,
  UuidValue? slotId,
  WorkoutAssignment? existing,
  List<TemplateExercise>? snapshot,
}) async {
  final workout = WorkoutAssignment(
    id: existing?.id,
    organizationId: org,
    membershipId: member,
    workoutId: workoutId,
    assignedByMembershipId: author,
    templateVersionId: templateId,
    programId: programId,
    sourceSlotId: slotId,
    title: title,
    day: day,
    status: templateId == null ? 'restDay' : 'scheduled',
    planningTimezone: zone,
    timezoneInferred: false,
    revision: (existing?.revision ?? 0) + 1,
    deleted: false,
    updatedAt: DateTime.now().toUtc(),
  );
  final saved = existing == null
      ? await WorkoutAssignment.db.insertRow(session, workout, transaction: txn)
      : await WorkoutAssignment.db.updateRow(
          session,
          workout,
          transaction: txn,
        );
  if (existing != null && templateId == existing.templateVersionId) {
    return saved;
  }
  if (existing != null) {
    await AssignmentExercise.db.deleteWhere(
      session,
      where: (row) => row.assignmentId.equals(saved.id),
      transaction: txn,
    );
  }
  if (templateId == null) return saved;
  final rows =
      snapshot ?? await templateExercises(session, txn, org, templateId);
  await AssignmentExercise.db.insert(session, [
    for (final row in rows)
      AssignmentExercise(
        organizationId: org,
        assignmentId: saved.id!,
        exerciseId: row.exerciseId,
        position: row.position,
        name: row.name,
        instructions: row.instructions,
        equipment: row.equipment,
        mediaUrl: row.mediaUrl,
        sets: row.sets,
        target: row.target,
        unit: row.unit,
        restSeconds: row.restSeconds,
      ),
  ], transaction: txn);
  return saved;
}

Future<void> applyPlanSlots(
  Session session,
  Transaction txn,
  WorkoutProgram program,
  UuidValue versionId, {
  required bool isNew,
}) async {
  final org = program.organizationId;
  final items = await planItems(session, txn, org, versionId);
  final existing = isNew
      ? <WorkoutAssignment>[]
      : await WorkoutAssignment.db.find(
          session,
          where: (row) =>
              row.organizationId.equals(org) & row.programId.equals(program.id),
          transaction: txn,
        );
  final bySlot = {for (final row in existing) row.sourceSlotId: row};
  final today = planningToday(program.planningTimezone);
  final start = workoutDay(program.startDay);
  final applied = <UuidValue>{};
  final snapshots = <UuidValue, List<TemplateExercise>>{};
  bool canReplace(WorkoutAssignment row) =>
      row.day.compareTo(today) > 0 && isUnstarted(row);

  for (final item in items) {
    final current = bySlot[item.slotId];
    if (current != null && !canReplace(current)) continue;
    final day = dayStamp(start.add(Duration(days: item.dayOffset)));
    workoutDay(day);
    if (!isNew && day.compareTo(today) <= 0) continue;
    applied.add(item.slotId);
    final templateId = item.templateVersionId;
    if (current != null && current.deleted) {
      // A coach's explicit cancellation takes precedence over later plan edits.
      continue;
    }
    final pin = templateId == null
        ? null
        : snapshots[templateId] ??= await templateExercises(
            session,
            txn,
            org,
            templateId,
          );
    await materializeWorkout(
      session,
      txn,
      org,
      program.memberMembershipId,
      program.authorMembershipId,
      workoutId: const Uuid().v5obj(
        program.id!.toString(),
        item.slotId.toString(),
      ),
      title: item.title,
      day: day,
      zone: program.planningTimezone,
      templateId: templateId,
      programId: program.id,
      slotId: item.slotId,
      existing: current,
      snapshot: pin,
    );
  }
  for (final row in existing.where(
    (row) =>
        !row.deleted && !applied.contains(row.sourceSlotId) && canReplace(row),
  )) {
    await WorkoutAssignment.db.updateRow(
      session,
      row.copyWith(
        deleted: true,
        revision: row.revision + 1,
        updatedAt: DateTime.now().toUtc(),
      ),
      transaction: txn,
    );
  }
}
