import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../identity/access.dart';
import '../identity/input.dart';
import '../organizations/organization_access.dart';
import 'team_access.dart';

class ExerciseLibraryEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<ExerciseCategoryView>> listCategories(
    Session session,
    UuidValue org, {
    required bool includeArchived,
    required int offset,
  }) => session.db.transaction((transaction) async {
    final access = await organizationAccess(
      session,
      transaction,
      org,
      team: true,
    );
    if (includeArchived && access.membership.role == OrganizationRole.member) {
      fail('forbidden');
    }
    final rows = await ExerciseCategory.db.find(
      session,
      where: (row) =>
          row.organizationId.equals(org) &
          (includeArchived ? Constant.bool(true) : row.archived.equals(false)),
      orderByList: (row) => [row.nameKey, row.id],
      offset: pageOffset(offset),
      limit: pageSize,
      transaction: transaction,
    );
    return rows.map(_categoryView).toList();
  });

  Future<ExerciseCategoryView> saveCategory(
    Session session,
    UuidValue org,
    UuidValue? id,
    int expectedRevision,
    String name,
    bool archived,
  ) => session.db.transaction((transaction) async {
    await coach(session, transaction, org, write: true);
    final title = requiredText(name, 70);
    final key = title.toLowerCase();
    final existing = id == null
        ? null
        : await _category(session, transaction, org, id);
    expectedWorkoutRevision(existing?.revision ?? 0, expectedRevision);
    final taken = await ExerciseCategory.db.findFirstRow(
      session,
      where: (row) => row.organizationId.equals(org) & row.nameKey.equals(key),
      transaction: transaction,
    );
    if (taken != null && taken.id != id) fail('categoryExists');
    if (archived && existing?.archived == false) {
      final used = await Exercise.db.count(
        session,
        where: (row) =>
            row.organizationId.equals(org) &
            row.categoryId.equals(id) &
            row.archived.equals(false),
        transaction: transaction,
      );
      if (used != 0) fail('categoryHasExercises');
    }
    final record = ExerciseCategory(
      id: id,
      organizationId: org,
      name: title,
      nameKey: key,
      archived: archived,
      revision: expectedRevision + 1,
    );
    final saved = id == null
        ? await ExerciseCategory.db.insertRow(
            session,
            record,
            transaction: transaction,
          )
        : await ExerciseCategory.db.updateRow(
            session,
            record,
            transaction: transaction,
          );
    audit(session, 'workout.category_saved', organizationId: org);
    return _categoryView(saved);
  });

  Future<List<ExerciseView>> listExercises(
    Session session,
    UuidValue org, {
    required UuidValue? categoryId,
    required bool includeArchived,
    required int offset,
  }) => session.db.transaction((transaction) async {
    final access = await organizationAccess(
      session,
      transaction,
      org,
      team: true,
    );
    if (includeArchived && access.membership.role == OrganizationRole.member) {
      fail('forbidden');
    }
    if (categoryId != null) {
      final category = await _category(session, transaction, org, categoryId);
      if (category.archived && !includeArchived) return [];
    }
    final rows = await Exercise.db.find(
      session,
      where: (row) =>
          row.organizationId.equals(org) &
          (includeArchived ? Constant.bool(true) : row.archived.equals(false)) &
          (categoryId == null
              ? Constant.bool(true)
              : row.categoryId.equals(categoryId)),
      orderByList: (row) => [row.name, row.id],
      offset: pageOffset(offset),
      limit: pageSize,
      transaction: transaction,
    );
    return [for (final item in rows) _exerciseView(item, access)];
  });

  Future<ExerciseView> saveExercise(
    Session session,
    UuidValue org,
    UuidValue? id,
    int expectedRevision,
    UuidValue? categoryId,
    String name,
    String instructions,
    String equipment,
    String? mediaUrl,
    bool archived,
  ) => session.db.transaction((transaction) async {
    final access = await coach(session, transaction, org, write: true);
    Exercise? existing;
    if (id != null) {
      validateIdentifier(id);
      existing = await Exercise.db.findFirstRow(
        session,
        where: (row) => row.organizationId.equals(org) & row.id.equals(id),
        transaction: transaction,
      );
      if (existing == null || !canManage(access, existing.authorMembershipId)) {
        fail('forbidden');
      }
    }
    expectedWorkoutRevision(existing?.revision ?? 0, expectedRevision);
    if (categoryId != null) {
      final category = await _category(session, transaction, org, categoryId);
      if (category.archived && !archived) fail('workoutArchived');
    }
    final record = Exercise(
      id: id,
      organizationId: org,
      categoryId: categoryId,
      authorMembershipId: existing == null
          ? access.membership.id
          : existing.authorMembershipId,
      name: requiredText(name, 80),
      instructions: workoutNotes(instructions),
      equipment: workoutNotes(equipment, maximum: 160),
      mediaUrl: exerciseMedia(mediaUrl),
      archived: archived,
      revision: expectedRevision + 1,
      updatedAt: DateTime.now().toUtc(),
    );
    final saved = id == null
        ? await Exercise.db.insertRow(session, record, transaction: transaction)
        : await Exercise.db.updateRow(
            session,
            record,
            transaction: transaction,
          );
    audit(session, 'workout.exercise_saved', organizationId: org);
    return _exerciseView(saved, access);
  });
}

Future<ExerciseCategory> _category(
  Session session,
  Transaction txn,
  UuidValue org,
  UuidValue id,
) async {
  validateIdentifier(id);
  return await ExerciseCategory.db.findFirstRow(
        session,
        where: (row) => row.organizationId.equals(org) & row.id.equals(id),
        transaction: txn,
      ) ??
      fail('forbidden');
}

ExerciseCategoryView _categoryView(ExerciseCategory row) =>
    ExerciseCategoryView(
      id: row.id!,
      name: row.name,
      archived: row.archived,
      revision: row.revision,
    );

ExerciseView _exerciseView(Exercise row, OrganizationAccess access) =>
    ExerciseView(
      id: row.id!,
      categoryId: row.categoryId,
      name: row.name,
      instructions: row.instructions,
      equipment: row.equipment,
      mediaUrl: row.mediaUrl,
      archived: row.archived,
      editable: canManage(access, row.authorMembershipId),
      revision: row.revision,
    );
