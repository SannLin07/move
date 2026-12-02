import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:move_client/move_client.dart' as rpc;

import '../../../app/bootstrap/server_client.dart';
import '../../account/data/remote_account.dart';
import '../../account/domain/account.dart';
import '../domain/workspace.dart';

final workspaceRepositoryProvider = Provider<WorkspaceRepository>(
  (ref) => RemoteWorkspaces(ref.watch(serverClientProvider)),
);

final workspaceListProvider = FutureProvider.autoDispose<List<Workspace>>((
  ref,
) {
  if (ref.watch(accountProvider).asData?.value?.offline != false) return [];
  return ref.watch(workspaceRepositoryProvider).list();
});

final workspaceProvider = FutureProvider.autoDispose.family<Workspace, String>((
  ref,
  id,
) {
  if (ref.watch(accountProvider).asData?.value?.offline != false) {
    throw const AccountFailure('unauthenticated');
  }
  return ref.watch(workspaceRepositoryProvider).get(id);
});

final class RemoteWorkspaces implements WorkspaceRepository {
  RemoteWorkspaces(this._client);
  final rpc.Client _client;

  @override
  Future<List<Workspace>> list() => serverRequest(
    () async =>
        (await _client.organizations.listWorkspaces()).map(_workspace).toList(),
  );

  @override
  Future<Workspace> get(String id) => serverRequest(
    () async => _workspace(await _client.organizations.getWorkspace(uuid(id))),
  );

  @override
  Future<Workspace> create(String name, String description, String timezone) =>
      serverRequest(
        () async => _workspace(
          await _client.organizations.createOrganization(
            name,
            description,
            timezone,
          ),
        ),
      );

  @override
  Future<void> update(
    String id,
    String name,
    String description,
    String timezone,
    bool shared,
  ) => serverRequest(() async {
    await _client.organizations.updateOrganization(
      uuid(id),
      name,
      description,
      timezone,
      shared,
    );
  });

  @override
  Future<void> setLogo(String id, Uint8List? bytes) => serverRequest(
    () => _client.organizations.setLogo(uuid(id), bytesTo(bytes)),
  );

  @override
  Future<void> deactivate(String id, {bool platform = false}) => serverRequest(
    () => platform
        ? _client.platformAdmin.deactivateOrganization(uuid(id))
        : _client.organizations.deactivateOrganization(uuid(id)),
  );

  @override
  Future<List<Member>> members(
    String id,
    int offset, {
    bool assigned = false,
  }) => serverRequest(
    () async =>
        (assigned
                ? await _client.trainers.listAssignedMembers(
                    uuid(id),
                    offset: offset,
                  )
                : await _client.memberships.listMembers(
                    uuid(id),
                    offset: offset,
                  ))
            .map(_member)
            .toList(),
  );

  @override
  Future<Member> assignedMember(String id, String memberId) => serverRequest(
    () async => _member(
      await _client.trainers.getAssignedMember(uuid(id), uuid(memberId)),
    ),
  );

  @override
  Future<void> changeRole(String id, String memberId, WorkspaceRole role) =>
      serverRequest(
        () => _client.memberships.changeRole(
          uuid(id),
          uuid(memberId),
          rpc.OrganizationRole.values.byName(role.name),
        ),
      );

  @override
  Future<void> setStatus(String id, String memberId, MemberStatus status) =>
      serverRequest(
        () => _client.memberships.setStatus(
          uuid(id),
          uuid(memberId),
          rpc.MembershipStatus.values.byName(status.name),
        ),
      );

  @override
  Future<List<TrainerLink>> assignments(String id, int offset) => serverRequest(
    () async =>
        (await _client.trainers.listAssignments(uuid(id), offset: offset))
            .map(
              (row) => (
                trainerId: row.trainerMembershipId.toString(),
                memberId: row.memberMembershipId.toString(),
                trainerName: row.trainerName,
                memberName: row.memberName,
              ),
            )
            .toList(),
  );

  @override
  Future<void> assign(
    String id,
    String trainer,
    String member, {
    bool remove = false,
  }) => serverRequest(
    () => remove
        ? _client.trainers.removeAssignment(
            uuid(id),
            uuid(trainer),
            uuid(member),
          )
        : _client.trainers.assignMember(uuid(id), uuid(trainer), uuid(member)),
  );

  @override
  Future<List<Invitation>> invitations(String id, int offset) => serverRequest(
    () async => (await _client.invitations.listInvitations(
      uuid(id),
      offset: offset,
    )).map(_invitation).toList(),
  );

  @override
  Future<List<Invitation>> incoming(int offset) => serverRequest(
    () async =>
        (await _client.invitations.listIncoming(offset: offset))
            .map(_invitation)
            .toList(),
  );

  @override
  Future<String> invite(String id, String email, WorkspaceRole role) =>
      serverRequest(
        () async => _invitationCode(
          await _client.invitations.invite(
            uuid(id),
            email,
            rpc.OrganizationRole.values.byName(role.name),
          ),
        ),
      );

  @override
  Future<String> resend(String id, String inviteId) => serverRequest(
    () async => _invitationCode(
      await _client.invitations.resend(uuid(id), uuid(inviteId)),
    ),
  );

  @override
  Future<void> cancel(String id, String inviteId) =>
      serverRequest(() => _client.invitations.cancel(uuid(id), uuid(inviteId)));

  @override
  Future<void> reject(String id, String inviteId) =>
      serverRequest(() => _client.invitations.reject(uuid(id), uuid(inviteId)));

  @override
  Future<void> accept(String code) => serverRequest(() {
    final parts = code.trim().split('.');
    if (parts.length != 2 ||
        !RegExp(r'^[A-Za-z0-9_-]{43}$').hasMatch(parts[1])) {
      throw const AccountFailure('invitationUnavailable');
    }
    return _client.invitations.accept(uuid(parts[0]), parts[1]);
  });

  @override
  Future<PlatformStats> overview() => serverRequest(() async {
    final row = await _client.platformAdmin.overview();
    return (
      organizations: row.organizationCount,
      activeOrganizations: row.activeOrganizationCount,
      users: row.userCount,
    );
  });

  @override
  Future<List<Workspace>> platformOrganizations(int offset) => serverRequest(
    () async =>
        (await _client.platformAdmin.listOrganizations(offset: offset))
            .map(_workspace)
            .toList(),
  );

  @override
  Future<List<PlatformUser>> platformUsers(int offset) => serverRequest(
    () async => (await _client.platformAdmin.listUsers(offset: offset))
        .map(
          (row) => (
            id: row.id.toString(),
            name: row.displayName,
            email: row.email,
            blocked: row.blocked,
            admin: row.administrator,
          ),
        )
        .toList(),
  );

  @override
  Future<void> blockUser(String id, bool blocked) => serverRequest(
    () => _client.platformAdmin.setUserBlocked(uuid(id), blocked),
  );
}

Member _member(rpc.MemberView row) => Member(
  row.membershipId.toString(),
  row.displayName,
  row.email,
  WorkspaceRole.values.byName(row.role.name),
  MemberStatus.values.byName(row.status.name),
);

Workspace _workspace(rpc.WorkspaceView row) => Workspace(
  id: row.id.toString(),
  name: row.name,
  description: row.description,
  timezone: row.planningTimezone,
  personal: row.kind == rpc.OrganizationKind.personal,
  active: row.active,
  memberInfoVisible: row.memberInfoVisible,
  logo: bytesFrom(row.logo),
  role: row.role == null ? null : WorkspaceRole.values.byName(row.role!.name),
  membershipId: row.membershipId?.toString(),
);

Invitation _invitation(rpc.InvitationView row) => Invitation(
  row.id.toString(),
  row.organizationId.toString(),
  row.organizationName,
  row.email,
  WorkspaceRole.values.byName(row.role.name),
  InviteStatus.values.byName(row.status.name),
  row.expiresAt,
);

String _invitationCode(rpc.IssuedInvitation row) =>
    '${row.invitation.organizationId}.${row.token}';
