import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../identity/access.dart';
import '../identity/input.dart';
import '../organizations/organization_access.dart';
import 'team_access.dart';
import 'team_schedule_records.dart';
import 'workout_plans_endpoint.dart';
import 'workout_templates_endpoint.dart';

class TeamSchedulingEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<MemberView>> listCoachingMembers(
    Session session,
    UuidValue org, {
    required int offset,
  }) => session.db.transaction((txn) async {
    final access = await coach(session, txn, org);
    return coachingRoster(session, txn, access, offset);
  });

  Future<List<TeamWorkoutView>> listSchedule(
    Session session,
    UuidValue org,
    UuidValue? memberId, {
    required bool upcoming,
    required int offset,
  }) => session.db.transaction((txn) async {
    final access = await organizationAccess(session, txn, org, team: true);
    final member = await _target(session, txn, access, memberId);
    final school = await settingsFor(session, txn, org);
    final today = planningToday(school.planningTimezone);
    final rows = await WorkoutAssignment.db.find(
      session,
      where: (row) =>
          row.organizationId.equals(org) &
          row.membershipId.equals(member.id) &
          row.deleted.equals(false) &
          (upcoming
              ? (row.day >= today) | row.status.equals('inProgress')
              : Constant.bool(true)),
      orderByList: (row) => [upcoming ? row.day : row.day.desc(), row.id],
      limit: pageSize,
      offset: pageOffset(offset),
      transaction: txn,
    );
    return [for (final row in rows) scheduledView(access, row)];
  });

  Future<TeamWorkoutView> scheduledWorkout(
    Session session,
    UuidValue org,
    UuidValue id,
  ) => session.db.transaction((txn) async {
    final access = await organizationAccess(session, txn, org, team: true);
    final row = await teamAssignment(session, txn, org, id);
    await workoutMember(session, txn, access, row.membershipId);
    return scheduledView(
      access,
      row,
      exercises: await assignedExercises(session, txn, org, id),
    );
  });

  Future<TeamWorkoutView> scheduleWorkout(
    Session session,
    UuidValue org,
    UuidValue memberId,
    UuidValue versionId,
    String day,
    UuidValue requestId,
  ) => session.db.transaction((txn) async {
    final access = await coach(session, txn, org, write: true);
    await workoutMember(session, txn, access, memberId);
    validateIdentifier(requestId);
    final existing = await WorkoutAssignment.db.findFirstRow(
      session,
      where: (row) =>
          row.organizationId.equals(org) & row.workoutId.equals(requestId),
      transaction: txn,
    );
    if (existing != null) {
      if (existing.assignedByMembershipId != access.membership.id ||
          existing.membershipId != memberId ||
          existing.templateVersionId != versionId ||
          existing.day != day ||
          existing.programId != null ||
          existing.deleted) {
        fail('workoutVersionConflict');
      }
      return scheduledView(access, existing);
    }
    final version = await templateVersion(session, txn, org, versionId);
    final root = await templateRoot(session, txn, org, version.sourceId);
    if (root.archived) fail('workoutArchived');
    final settings = await settingsFor(session, txn, org);
    requireScheduleDate(day, settings.planningTimezone);
    final row = await materializeWorkout(
      session,
      txn,
      org,
      memberId,
      access.membership.id,
      workoutId: requestId,
      title: version.title,
      day: day,
      zone: settings.planningTimezone,
      templateId: versionId,
    );
    audit(session, 'workout.scheduled', organizationId: org);
    return scheduledView(access, row);
  });

  Future<void> reviseSchedule(
    Session session,
    UuidValue org,
    UuidValue id,
    int revision,
    String? newDay,
  ) => session.db.transaction((txn) async {
    final access = await coach(session, txn, org, write: true);
    final row = await teamAssignment(session, txn, org, id);
    await workoutMember(session, txn, access, row.membershipId);
    if (!canManage(access, row.assignedByMembershipId)) fail('forbidden');
    expectedWorkoutRevision(row.revision, revision);
    if (!isUnstarted(row) ||
        row.day.compareTo(planningToday(row.planningTimezone)) < 0) {
      fail('workoutScheduleLocked');
    }
    if (newDay != null) requireScheduleDate(newDay, row.planningTimezone);
    await WorkoutAssignment.db.updateRow(
      session,
      row.copyWith(
        day: newDay ?? row.day,
        deleted: newDay == null,
        revision: row.revision + 1,
        updatedAt: DateTime.now().toUtc(),
      ),
      transaction: txn,
    );
    audit(session, 'workout.schedule_revised', organizationId: org);
  });

  Future<List<ProgramView>> listPrograms(
    Session session,
    UuidValue org,
    UuidValue? memberId, {
    required int offset,
  }) => session.db.transaction((txn) async {
    final access = await organizationAccess(session, txn, org, team: true);
    final member = await _target(session, txn, access, memberId);
    final rows = await WorkoutProgram.db.find(
      session,
      where: (row) =>
          row.organizationId.equals(org) &
          row.memberMembershipId.equals(member.id),
      orderByList: (row) => [row.startDay.desc(), row.id],
      limit: pageSize,
      offset: pageOffset(offset),
      transaction: txn,
    );
    return [
      for (final row in rows) await programView(session, txn, access, row),
    ];
  });

  Future<ProgramView> assignPlan(
    Session session,
    UuidValue org,
    UuidValue memberId,
    UuidValue versionId,
    String startDay,
    UuidValue requestId,
  ) => session.db.transaction((txn) async {
    final access = await coach(session, txn, org, write: true);
    await workoutMember(session, txn, access, memberId);
    validateIdentifier(requestId);
    final existing = await WorkoutProgram.db.findFirstRow(
      session,
      where: (row) =>
          row.organizationId.equals(org) & row.requestId.equals(requestId),
      transaction: txn,
    );
    if (existing != null) {
      if (existing.authorMembershipId != access.membership.id ||
          existing.memberMembershipId != memberId ||
          existing.startDay != startDay ||
          existing.planVersionId != versionId) {
        fail('workoutVersionConflict');
      }
      return programView(session, txn, access, existing);
    }
    final version = await planVersion(session, txn, org, versionId);
    final root = await planRoot(session, txn, org, version.sourceId);
    if (root.archived) fail('workoutArchived');
    final settings = await settingsFor(session, txn, org);
    requireScheduleDate(startDay, settings.planningTimezone);
    final program = await WorkoutProgram.db.insertRow(
      session,
      WorkoutProgram(
        organizationId: org,
        memberMembershipId: memberId,
        planId: root.id!,
        planVersionId: version.id!,
        authorMembershipId: access.membership.id,
        requestId: requestId,
        startDay: startDay,
        planningTimezone: settings.planningTimezone,
        revision: 1,
        createdAt: DateTime.now().toUtc(),
      ),
      transaction: txn,
    );
    await applyPlanSlots(session, txn, program, version.id!, isNew: true);
    audit(session, 'workout.program_assigned', organizationId: org);
    return programView(session, txn, access, program);
  });

  Future<ProgramView> updateProgram(
    Session session,
    UuidValue org,
    UuidValue id,
    int revision,
  ) => session.db.transaction((txn) async {
    final access = await coach(session, txn, org, write: true);
    validateIdentifier(id);
    final program = await WorkoutProgram.db.findFirstRow(
      session,
      where: (row) => row.organizationId.equals(org) & row.id.equals(id),
      transaction: txn,
    );
    if (program == null || !canManage(access, program.authorMembershipId)) {
      fail('forbidden');
    }
    await workoutMember(session, txn, access, program.memberMembershipId);
    expectedWorkoutRevision(program.revision, revision);
    final root = await planRoot(session, txn, org, program.planId);
    if (root.archived) fail('workoutArchived');
    final latest = await currentPlanVersion(session, txn, root);
    if (latest.id == program.planVersionId) {
      return programView(session, txn, access, program);
    }
    await applyPlanSlots(session, txn, program, latest.id!, isNew: false);
    final updated = await WorkoutProgram.db.updateRow(
      session,
      program.copyWith(planVersionId: latest.id!, revision: revision + 1),
      transaction: txn,
    );
    audit(session, 'workout.program_updated', organizationId: org);
    return programView(session, txn, access, updated);
  });
}

Future<OrganizationMembership> _target(
  Session session,
  Transaction txn,
  OrganizationAccess access,
  UuidValue? memberId,
) => workoutMember(
  session,
  txn,
  access,
  memberId ??
      (access.membership.role == OrganizationRole.member
          ? access.membership.id!
          : fail('forbidden')),
);

void requireScheduleDate(String day, String zone) {
  workoutDay(day);
  if (day.compareTo(planningToday(zone)) < 0) fail('invalidWorkoutDate');
}
