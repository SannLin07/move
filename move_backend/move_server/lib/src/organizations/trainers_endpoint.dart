import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../identity/access.dart';
import '../identity/input.dart';
import 'organization_access.dart';
import 'memberships_endpoint.dart';

class TrainersEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<TrainerAssignmentView>> listAssignments(
    Session session,
    UuidValue organizationId, {
    int offset = 0,
  }) => session.db.transaction((transaction) async {
    await organizationAccess(
      session,
      transaction,
      organizationId,
      owner: true,
      team: true,
    );
    final rows = await TrainerMemberAssignment.db.find(
      session,
      where: (table) => table.organizationId.equals(organizationId),
      orderBy: (table) => table.id,
      limit: pageSize,
      offset: pageOffset(offset),
      transaction: transaction,
    );
    if (rows.isEmpty) return [];
    final memberships = await OrganizationMembership.db.find(
      session,
      where: (table) =>
          table.organizationId.equals(organizationId) &
          table.id.inSet({
            for (final row in rows) ...[
              row.trainerMembershipId,
              row.memberMembershipId,
            ],
          }),
      transaction: transaction,
    );
    final names = {
      for (final member in await memberViews(session, transaction, memberships))
        member.membershipId: member.displayName,
    };
    return [
      for (final row in rows)
        TrainerAssignmentView(
          trainerMembershipId: row.trainerMembershipId,
          memberMembershipId: row.memberMembershipId,
          trainerName: names[row.trainerMembershipId]!,
          memberName: names[row.memberMembershipId]!,
        ),
    ];
  });

  Future<void> assignMember(
    Session session,
    UuidValue organizationId,
    UuidValue trainerMembershipId,
    UuidValue memberMembershipId,
  ) => session.db.transaction((transaction) async {
    await organizationAccess(
      session,
      transaction,
      organizationId,
      owner: true,
      team: true,
      write: true,
    );
    final trainer = await membershipIn(
      session,
      transaction,
      organizationId,
      trainerMembershipId,
    );
    final member = await membershipIn(
      session,
      transaction,
      organizationId,
      memberMembershipId,
    );
    if (trainer.role != OrganizationRole.trainer ||
        trainer.status != MembershipStatus.active ||
        member.role != OrganizationRole.member ||
        member.status != MembershipStatus.active) {
      fail('invalidAssignment');
    }
    if (await _assignment(
          session,
          transaction,
          organizationId,
          trainerMembershipId,
          memberMembershipId,
        ) !=
        null) {
      return;
    }
    final now = DateTime.now().toUtc();
    await TrainerMemberAssignment.db.insertRow(
      session,
      TrainerMemberAssignment(
        organizationId: organizationId,
        trainerMembershipId: trainerMembershipId,
        memberMembershipId: memberMembershipId,
        createdAt: now,
        updatedAt: now,
      ),
      transaction: transaction,
    );
    audit(session, 'trainer.assigned', organizationId: organizationId);
  });

  Future<void> removeAssignment(
    Session session,
    UuidValue organizationId,
    UuidValue trainerMembershipId,
    UuidValue memberMembershipId,
  ) => session.db.transaction((transaction) async {
    await organizationAccess(
      session,
      transaction,
      organizationId,
      owner: true,
      team: true,
      write: true,
    );
    await membershipIn(
      session,
      transaction,
      organizationId,
      trainerMembershipId,
    );
    await membershipIn(
      session,
      transaction,
      organizationId,
      memberMembershipId,
    );
    final row = await _assignment(
      session,
      transaction,
      organizationId,
      trainerMembershipId,
      memberMembershipId,
    );
    if (row == null) return;
    await TrainerMemberAssignment.db.deleteRow(
      session,
      row,
      transaction: transaction,
    );
    audit(session, 'trainer.unassigned', organizationId: organizationId);
  });

  Future<List<MemberView>> listAssignedMembers(
    Session session,
    UuidValue organizationId, {
    int offset = 0,
  }) => session.db.transaction((transaction) async {
    final access = await organizationAccess(
      session,
      transaction,
      organizationId,
      team: true,
    );
    if (access.membership.role != OrganizationRole.trainer) fail('forbidden');
    final assignments = await TrainerMemberAssignment.db.find(
      session,
      where: (table) =>
          table.organizationId.equals(organizationId) &
          table.trainerMembershipId.equals(access.membership.id),
      orderBy: (table) => table.id,
      limit: pageSize,
      offset: pageOffset(offset),
      transaction: transaction,
    );
    if (assignments.isEmpty) return [];
    final rows = await OrganizationMembership.db.find(
      session,
      where: (table) =>
          table.organizationId.equals(organizationId) &
          table.id.inSet(
            assignments.map((row) => row.memberMembershipId).toSet(),
          ) &
          table.role.equals(OrganizationRole.member) &
          table.status.equals(MembershipStatus.active),
      transaction: transaction,
    );
    return memberViews(session, transaction, rows);
  });

  Future<MemberView> getAssignedMember(
    Session session,
    UuidValue organizationId,
    UuidValue memberMembershipId,
  ) => session.db.transaction((transaction) async {
    final access = await organizationAccess(
      session,
      transaction,
      organizationId,
      team: true,
    );
    if (access.membership.role != OrganizationRole.trainer) fail('forbidden');
    validateIdentifier(memberMembershipId);
    final assignment = await _assignment(
      session,
      transaction,
      organizationId,
      access.membership.id!,
      memberMembershipId,
    );
    if (assignment == null) fail('forbidden');
    final member = await membershipIn(
      session,
      transaction,
      organizationId,
      memberMembershipId,
    );
    if (member.status != MembershipStatus.active ||
        member.role != OrganizationRole.member) {
      fail('forbidden');
    }
    final views = await memberViews(session, transaction, [member]);
    return views.firstOrNull ?? fail('forbidden');
  });
}

Future<TrainerMemberAssignment?> _assignment(
  Session session,
  Transaction transaction,
  UuidValue organizationId,
  UuidValue trainerId,
  UuidValue memberId,
) => TrainerMemberAssignment.db.findFirstRow(
  session,
  where: (table) =>
      table.organizationId.equals(organizationId) &
      table.trainerMembershipId.equals(trainerId) &
      table.memberMembershipId.equals(memberId),
  transaction: transaction,
);
