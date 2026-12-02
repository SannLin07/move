import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../identity/access.dart';
import '../identity/input.dart';
import '../organizations/organization_access.dart';
import 'team_access.dart';

class WorkoutPlansEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<WorkoutPublication>> listPlans(
    Session session,
    UuidValue org, {
    required bool includeArchived,
    required int offset,
  }) => session.db.transaction((txn) async {
    final access = await coach(session, txn, org);
    final roots = await WorkoutPlan.db.find(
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
        _summary(root, await currentPlanVersion(session, txn, root), access),
    ];
  });

  Future<List<WorkoutPublication>> planHistory(
    Session session,
    UuidValue org,
    UuidValue planId, {
    required int offset,
  }) => session.db.transaction((txn) async {
    final access = await coach(session, txn, org);
    final root = await planRoot(session, txn, org, planId);
    final history = await WorkoutPlanVersion.db.find(
      session,
      where: (row) =>
          row.organizationId.equals(org) & row.sourceId.equals(planId),
      orderBy: (row) => row.number.desc(),
      limit: pageSize,
      offset: pageOffset(offset),
      transaction: txn,
    );
    return history.map((version) => _summary(root, version, access)).toList();
  });

  Future<PlanRevision> planDetails(
    Session session,
    UuidValue org,
    UuidValue versionId,
  ) => session.db.transaction((txn) async {
    await coach(session, txn, org);
    final version = await planVersion(session, txn, org, versionId);
    return PlanRevision(
      id: version.id!,
      version: version.number,
      title: version.title,
      notes: version.notes,
      publishedAt: version.publishedAt,
      slots: [
        for (final record in await planItems(session, txn, org, versionId))
          PlanSlot(
            slotId: record.slotId,
            dayOffset: record.dayOffset,
            title: record.title,
            templateVersionId: record.templateVersionId,
          ),
      ],
    );
  });

  Future<WorkoutPublication> publishPlan(
    Session session,
    UuidValue org,
    UuidValue? planId,
    int expectedVersion,
    String title,
    String notes,
    List<PlanSlot> slots,
  ) => session.db.transaction((txn) async {
    final access = await coach(session, txn, org, write: true);
    final previous = planId == null
        ? null
        : await planRoot(session, txn, org, planId);
    if (previous != null && !canManage(access, previous.authorMembershipId)) {
      fail('forbidden');
    }
    if (previous?.archived == true) fail('workoutArchived');
    expectedWorkoutRevision(previous?.version ?? 0, expectedVersion);
    validatePlanSlots(slots);
    final versions = await _availableTemplates(session, txn, org, slots);
    final name = requiredText(title, 80);
    final now = DateTime.now().toUtc();
    final root = WorkoutPlan(
      id: planId,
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
        ? await WorkoutPlan.db.insertRow(session, root, transaction: txn)
        : await WorkoutPlan.db.updateRow(session, root, transaction: txn);
    final version = await WorkoutPlanVersion.db.insertRow(
      session,
      WorkoutPlanVersion(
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
    await WorkoutPlanItem.db.insert(session, [
      for (final (index, slot) in slots.indexed)
        WorkoutPlanItem(
          organizationId: org,
          versionId: version.id!,
          slotId: slot.slotId,
          templateVersionId: slot.templateVersionId,
          dayOffset: slot.dayOffset,
          position: index,
          title: slot.templateVersionId == null
              ? requiredText(slot.title, 80)
              : versions[slot.templateVersionId]!.title,
        ),
    ], transaction: txn);
    audit(session, 'workout.plan_published', organizationId: org);
    return _summary(saved, version, access);
  });

  Future<void> archivePlan(
    Session session,
    UuidValue org,
    UuidValue id,
    int version,
    bool archived,
  ) => session.db.transaction((txn) async {
    final access = await coach(session, txn, org, write: true);
    final root = await planRoot(session, txn, org, id);
    if (!canManage(access, root.authorMembershipId)) fail('forbidden');
    expectedWorkoutRevision(root.version, version);
    await WorkoutPlan.db.updateRow(
      session,
      root.copyWith(archived: archived, updatedAt: DateTime.now().toUtc()),
      transaction: txn,
    );
    audit(session, 'workout.plan_archive_changed', organizationId: org);
  });
}

void validatePlanSlots(List<PlanSlot> slots) {
  if (slots.isEmpty || slots.length > 60) fail('invalidPlanSlots');
  final ids = <UuidValue>{};
  final days = <int>{};
  final restDays = <int>{};
  for (final slot in slots) {
    validateIdentifier(slot.slotId);
    if (!ids.add(slot.slotId) ||
        slot.dayOffset < 0 ||
        slot.dayOffset > 365 ||
        restDays.contains(slot.dayOffset) ||
        slot.templateVersionId == null && days.contains(slot.dayOffset)) {
      fail('invalidPlanSlots');
    }
    days.add(slot.dayOffset);
    if (slot.templateVersionId == null) restDays.add(slot.dayOffset);
  }
}

Future<Map<UuidValue?, WorkoutTemplateVersion>> _availableTemplates(
  Session session,
  Transaction txn,
  UuidValue org,
  List<PlanSlot> items,
) async {
  final ids = {
    for (final slot in items)
      if (slot.templateVersionId case final UuidValue id) id,
  };
  if (ids.isEmpty) return {};
  for (final id in ids) {
    validateIdentifier(id);
  }
  final versions = await WorkoutTemplateVersion.db.find(
    session,
    where: (row) => row.organizationId.equals(org) & row.id.inSet(ids),
    transaction: txn,
  );
  if (versions.length != ids.length) fail('forbidden');
  final roots = await WorkoutTemplate.db.find(
    session,
    where: (row) =>
        row.organizationId.equals(org) &
        row.id.inSet(versions.map((row) => row.sourceId).toSet()) &
        row.archived.equals(false),
    transaction: txn,
  );
  final active = roots.map((row) => row.id).toSet();
  if (versions.any((row) => !active.contains(row.sourceId))) {
    fail('workoutArchived');
  }
  return {for (final row in versions) row.id: row};
}

Future<WorkoutPlan> planRoot(
  Session session,
  Transaction txn,
  UuidValue org,
  UuidValue id,
) async {
  validateIdentifier(id);
  return await WorkoutPlan.db.findFirstRow(
        session,
        where: (row) => row.organizationId.equals(org) & row.id.equals(id),
        transaction: txn,
      ) ??
      fail('forbidden');
}

Future<WorkoutPlanVersion> planVersion(
  Session session,
  Transaction txn,
  UuidValue org,
  UuidValue id,
) async {
  validateIdentifier(id);
  return await WorkoutPlanVersion.db.findFirstRow(
        session,
        where: (row) => row.organizationId.equals(org) & row.id.equals(id),
        transaction: txn,
      ) ??
      fail('forbidden');
}

Future<WorkoutPlanVersion> currentPlanVersion(
  Session session,
  Transaction txn,
  WorkoutPlan root,
) async =>
    await WorkoutPlanVersion.db.findFirstRow(
      session,
      where: (row) =>
          row.organizationId.equals(root.organizationId) &
          row.sourceId.equals(root.id) &
          row.number.equals(root.version),
      transaction: txn,
    ) ??
    fail('unavailable');

Future<List<WorkoutPlanItem>> planItems(
  Session session,
  Transaction txn,
  UuidValue org,
  UuidValue versionId,
) => WorkoutPlanItem.db.find(
  session,
  where: (row) =>
      row.organizationId.equals(org) & row.versionId.equals(versionId),
  orderByList: (row) => [row.dayOffset, row.position],
  transaction: txn,
);

WorkoutPublication _summary(
  WorkoutPlan root,
  WorkoutPlanVersion version,
  OrganizationAccess access,
) => WorkoutPublication(
  id: root.id!,
  versionId: version.id!,
  title: version.title,
  version: version.number,
  archived: root.archived,
  editable: canManage(access, root.authorMembershipId),
);
