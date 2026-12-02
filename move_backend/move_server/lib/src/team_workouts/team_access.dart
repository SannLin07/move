import 'package:serverpod/serverpod.dart';
import 'package:timezone/timezone.dart' as tz;

import '../generated/protocol.dart';
import '../identity/access.dart';
import '../identity/input.dart';
import '../organizations/organization_access.dart';
import '../organizations/memberships_endpoint.dart';

Future<OrganizationAccess> coach(
  Session session,
  Transaction transaction,
  UuidValue org, {
  bool write = false,
}) async {
  final access = await organizationAccess(
    session,
    transaction,
    org,
    team: true,
    write: write,
  );
  if (access.membership.role == OrganizationRole.member) fail('forbidden');
  return access;
}

bool canManage(OrganizationAccess access, UuidValue? author) =>
    access.membership.role == OrganizationRole.owner ||
    access.membership.role == OrganizationRole.trainer &&
        access.membership.id == author;

Future<OrganizationMembership> workoutMember(
  Session session,
  Transaction transaction,
  OrganizationAccess access,
  UuidValue id,
) async {
  final org = access.organization.id!;
  final role = access.membership.role;
  if (role == OrganizationRole.member && access.membership.id != id) {
    fail('forbidden');
  }
  final target = await membershipIn(session, transaction, org, id);
  if (target.role != OrganizationRole.member ||
      target.status != MembershipStatus.active) {
    fail('forbidden');
  }
  if (role == OrganizationRole.trainer) {
    final link = await TrainerMemberAssignment.db.findFirstRow(
      session,
      where: (row) =>
          row.organizationId.equals(org) &
          row.trainerMembershipId.equals(access.membership.id) &
          row.memberMembershipId.equals(id),
      transaction: transaction,
    );
    if (link == null) fail('forbidden');
  }
  return target;
}

Future<List<MemberView>> coachingRoster(
  Session session,
  Transaction transaction,
  OrganizationAccess access,
  int offset,
) async {
  final org = access.organization.id!;
  final trainer = access.membership.role == OrganizationRole.trainer;
  final links = trainer
      ? await TrainerMemberAssignment.db.find(
          session,
          where: (row) =>
              row.organizationId.equals(org) &
              row.trainerMembershipId.equals(access.membership.id),
          orderBy: (row) => row.memberMembershipId,
          limit: pageSize,
          offset: pageOffset(offset),
          transaction: transaction,
        )
      : null;
  if (links?.isEmpty == true) return [];
  final rows = await OrganizationMembership.db.find(
    session,
    where: (row) =>
        row.organizationId.equals(org) &
        row.role.equals(OrganizationRole.member) &
        row.status.equals(MembershipStatus.active) &
        (links == null
            ? Constant.bool(true)
            : row.id.inSet(
                links.map((link) => link.memberMembershipId).toSet(),
              )),
    orderBy: (row) => row.id,
    limit: pageSize,
    offset: trainer ? 0 : pageOffset(offset),
    transaction: transaction,
  );
  return memberViews(session, transaction, rows);
}

DateTime workoutDay(String value) {
  if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(value)) {
    fail('invalidWorkoutDate');
  }
  final date = DateTime.tryParse(value);
  if (date == null ||
      dayStamp(date) != value ||
      date.year < 2000 ||
      date.year > 2199) {
    fail('invalidWorkoutDate');
  }
  return DateTime.utc(date.year, date.month, date.day);
}

String dayStamp(DateTime day) =>
    '${day.year.toString().padLeft(4, '0')}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}';

String planningToday(String zone) {
  final name = planningTimezone(zone);
  return dayStamp(
    tz.TZDateTime.now(name == 'UTC' ? tz.UTC : tz.getLocation(name)),
  );
}

String? exerciseMedia(String? value) {
  final raw = value?.trim();
  if (raw == null || raw.isEmpty) return null;
  final uri = Uri.tryParse(raw);
  if (raw.length > 1500 ||
      uri == null ||
      uri.scheme != 'https' ||
      uri.host.isEmpty ||
      uri.userInfo.isNotEmpty ||
      raw.contains(RegExp(r'\s'))) {
    fail('invalidMediaUrl');
  }
  return uri.toString();
}

String workoutNotes(String value, {int maximum = 2000}) {
  final trimmed = value.trim();
  if (trimmed.runes.length > maximum) fail('invalidInput');
  return trimmed;
}

void expectedWorkoutRevision(int current, int expected) {
  if (current != expected) fail('workoutVersionConflict');
}
