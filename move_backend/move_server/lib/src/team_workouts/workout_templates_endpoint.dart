import 'package:move_workout_core/workout.dart' as domain;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../identity/access.dart';
import '../identity/input.dart';
import '../organizations/organization_access.dart';
import 'team_access.dart';

class WorkoutTemplatesEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<WorkoutPublication>> listTemplates(
    Session session,
    UuidValue org, {
    required bool includeArchived,
    required int offset,
  }) => session.db.transaction((txn) async {
    final access = await coach(session, txn, org);
    final roots = await WorkoutTemplate.db.find(
      session,
      where: (row) =>
          row.organizationId.equals(org) &
          (includeArchived ? Constant.bool(true) : row.archived.equals(false)),
      orderByList: (row) => [row.title, row.id],
      limit: pageSize,
      offset: pageOffset(offset),
      transaction: txn,
    );
    return [
      for (final root in roots)
        _summary(
          root,
          await currentTemplateVersion(session, txn, root),
          access,
        ),
    ];
  });

  Future<List<WorkoutPublication>> templateHistory(
    Session session,
    UuidValue org,
    UuidValue templateId, {
    required int offset,
  }) => session.db.transaction((txn) async {
    final access = await coach(session, txn, org);
    final root = await templateRoot(session, txn, org, templateId);
    final history = await WorkoutTemplateVersion.db.find(
      session,
      where: (row) =>
          row.organizationId.equals(org) & row.sourceId.equals(templateId),
      orderBy: (row) => row.number.desc(),
      limit: pageSize,
      offset: pageOffset(offset),
      transaction: txn,
    );
    return history.map((version) => _summary(root, version, access)).toList();
  });

  Future<TemplateRevision> templateDetails(
    Session session,
    UuidValue org,
    UuidValue versionId,
  ) => session.db.transaction((txn) async {
    await coach(session, txn, org);
    final version = await templateVersion(session, txn, org, versionId);
    return TemplateRevision(
      id: version.id!,
      version: version.number,
      title: version.title,
      notes: version.notes,
      publishedAt: version.publishedAt,
      exercises: [
        for (final record in await templateExercises(
          session,
          txn,
          org,
          versionId,
        ))
          prescriptionFromTemplate(record),
      ],
    );
  });

  Future<WorkoutPublication> publishTemplate(
    Session session,
    UuidValue org,
    UuidValue? templateId,
    int expectedVersion,
    String title,
    String notes,
    List<PrescriptionInput> exercises,
  ) => session.db.transaction((txn) async {
    final access = await coach(session, txn, org, write: true);
    final previous = templateId == null
        ? null
        : await templateRoot(session, txn, org, templateId);
    if (previous != null && !canManage(access, previous.authorMembershipId)) {
      fail('forbidden');
    }
    if (previous?.archived == true) fail('workoutArchived');
    expectedWorkoutRevision(previous?.version ?? 0, expectedVersion);
    if (exercises.isEmpty || exercises.length > 40) {
      fail('invalidWorkoutPrescription');
    }
    for (final line in exercises) {
      validateIdentifier(line.exerciseId);
      _validatePrescription(line);
    }
    final known = await Exercise.db.find(
      session,
      where: (row) =>
          row.organizationId.equals(org) &
          row.id.inSet(exercises.map((line) => line.exerciseId).toSet()) &
          row.archived.equals(false),
      transaction: txn,
    );
    final catalog = {for (final row in known) row.id: row};
    if (exercises.any((line) => !catalog.containsKey(line.exerciseId))) {
      fail('workoutExerciseUnavailable');
    }
    final name = requiredText(title, 80);
    final now = DateTime.now().toUtc();
    final root = WorkoutTemplate(
      id: templateId,
      organizationId: org,
      title: name,
      authorMembershipId: previous == null
          ? access.membership.id
          : previous.authorMembershipId,
      version: expectedVersion + 1,
      archived: false,
      updatedAt: now,
    );
    final saved = previous == null
        ? await WorkoutTemplate.db.insertRow(session, root, transaction: txn)
        : await WorkoutTemplate.db.updateRow(session, root, transaction: txn);
    final version = await WorkoutTemplateVersion.db.insertRow(
      session,
      WorkoutTemplateVersion(
        organizationId: org,
        sourceId: saved.id!,
        authorMembershipId: access.membership.id,
        number: saved.version,
        title: name,
        notes: workoutNotes(notes),
        publishedAt: now,
      ),
      transaction: txn,
    );
    await TemplateExercise.db.insert(session, [
      for (final (index, line) in exercises.indexed)
        _snapshot(org, version.id!, index, catalog[line.exerciseId]!, line),
    ], transaction: txn);
    audit(session, 'workout.template_published', organizationId: org);
    return _summary(saved, version, access);
  });

  Future<void> archiveTemplate(
    Session session,
    UuidValue org,
    UuidValue id,
    int version,
    bool archived,
  ) => session.db.transaction((txn) async {
    final access = await coach(session, txn, org, write: true);
    final root = await templateRoot(session, txn, org, id);
    if (!canManage(access, root.authorMembershipId)) fail('forbidden');
    expectedWorkoutRevision(root.version, version);
    await WorkoutTemplate.db.updateRow(
      session,
      root.copyWith(archived: archived, updatedAt: DateTime.now().toUtc()),
      transaction: txn,
    );
    audit(session, 'workout.template_archive_changed', organizationId: org);
  });
}

Future<WorkoutTemplate> templateRoot(
  Session session,
  Transaction txn,
  UuidValue org,
  UuidValue id,
) async {
  validateIdentifier(id);
  return await WorkoutTemplate.db.findFirstRow(
        session,
        where: (row) => row.organizationId.equals(org) & row.id.equals(id),
        transaction: txn,
      ) ??
      fail('forbidden');
}

Future<WorkoutTemplateVersion> templateVersion(
  Session session,
  Transaction txn,
  UuidValue org,
  UuidValue id,
) async {
  validateIdentifier(id);
  return await WorkoutTemplateVersion.db.findFirstRow(
        session,
        where: (row) => row.organizationId.equals(org) & row.id.equals(id),
        transaction: txn,
      ) ??
      fail('forbidden');
}

Future<WorkoutTemplateVersion> currentTemplateVersion(
  Session session,
  Transaction txn,
  WorkoutTemplate root,
) async =>
    await WorkoutTemplateVersion.db.findFirstRow(
      session,
      where: (row) =>
          row.organizationId.equals(root.organizationId) &
          row.sourceId.equals(root.id) &
          row.number.equals(root.version),
      transaction: txn,
    ) ??
    fail('unavailable');

Future<List<TemplateExercise>> templateExercises(
  Session session,
  Transaction txn,
  UuidValue org,
  UuidValue versionId,
) => TemplateExercise.db.find(
  session,
  where: (row) =>
      row.organizationId.equals(org) & row.versionId.equals(versionId),
  orderBy: (row) => row.position,
  transaction: txn,
);

PrescriptionView prescriptionFromTemplate(TemplateExercise row) =>
    PrescriptionView(
      exerciseId: row.exerciseId,
      name: row.name,
      instructions: row.instructions,
      equipment: row.equipment,
      mediaUrl: row.mediaUrl,
      sets: row.sets,
      target: row.target,
      unit: row.unit,
      restSeconds: row.restSeconds,
    );

void _validatePrescription(PrescriptionInput input) {
  final unit = domain.ExerciseUnit.values.asNameMap()[input.unit];
  if (unit == null ||
      !domain.Exercise(
        name: 'Exercise',
        sets: input.sets,
        target: input.target,
        restSeconds: input.restSeconds,
        unit: unit,
      ).isValid) {
    fail('invalidWorkoutPrescription');
  }
}

TemplateExercise _snapshot(
  UuidValue org,
  UuidValue version,
  int index,
  Exercise exercise,
  PrescriptionInput line,
) => TemplateExercise(
  organizationId: org,
  versionId: version,
  exerciseId: exercise.id!,
  position: index,
  name: exercise.name,
  instructions: exercise.instructions,
  equipment: exercise.equipment,
  mediaUrl: exercise.mediaUrl,
  sets: line.sets,
  target: line.target,
  unit: line.unit,
  restSeconds: line.restSeconds,
);

WorkoutPublication _summary(
  WorkoutTemplate root,
  WorkoutTemplateVersion version,
  OrganizationAccess access,
) => WorkoutPublication(
  id: root.id!,
  versionId: version.id!,
  title: version.title,
  version: version.number,
  archived: root.archived,
  editable: canManage(access, root.authorMembershipId),
);
