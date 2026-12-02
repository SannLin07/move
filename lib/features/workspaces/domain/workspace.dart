import 'dart:typed_data';

enum WorkspaceRole { owner, trainer, member }

enum MemberStatus { active, suspended, removed }

enum InviteStatus { pending, accepted, rejected, cancelled, expired }

final class Workspace {
  const Workspace({
    required this.id,
    required this.name,
    required this.description,
    required this.timezone,
    required this.personal,
    required this.active,
    required this.memberInfoVisible,
    this.role,
    this.membershipId,
    this.logo,
  });
  final String id, name, description, timezone;
  final bool personal, active, memberInfoVisible;
  final WorkspaceRole? role;
  final String? membershipId;
  final Uint8List? logo;
}

final class Member {
  const Member(this.id, this.name, this.email, this.role, this.status);
  final String id, name, email;
  final WorkspaceRole role;
  final MemberStatus status;
}

final class Invitation {
  const Invitation(
    this.id,
    this.workspaceId,
    this.workspace,
    this.email,
    this.role,
    this.status,
    this.expiresAt,
  );
  final String id, workspaceId, workspace, email;
  final WorkspaceRole role;
  final InviteStatus status;
  final DateTime expiresAt;
}

typedef TrainerLink = ({
  String trainerId,
  String memberId,
  String trainerName,
  String memberName,
});
typedef PlatformStats = ({
  int organizations,
  int activeOrganizations,
  int users,
});
typedef PlatformUser = ({
  String id,
  String name,
  String email,
  bool blocked,
  bool admin,
});

abstract interface class WorkspaceRepository {
  Future<List<Workspace>> list();
  Future<Workspace> get(String id);
  Future<Workspace> create(String name, String description, String timezone);
  Future<void> update(
    String id,
    String name,
    String description,
    String timezone,
    bool shared,
  );
  Future<void> setLogo(String id, Uint8List? bytes);
  Future<void> deactivate(String id, {bool platform = false});
  Future<List<Member>> members(String id, int offset, {bool assigned = false});
  Future<Member> assignedMember(String id, String memberId);
  Future<void> changeRole(String id, String memberId, WorkspaceRole role);
  Future<void> setStatus(String id, String memberId, MemberStatus status);
  Future<List<TrainerLink>> assignments(String id, int offset);
  Future<void> assign(
    String id,
    String trainer,
    String member, {
    bool remove = false,
  });
  Future<List<Invitation>> invitations(String id, int offset);
  Future<List<Invitation>> incoming(int offset);
  Future<String> invite(String id, String email, WorkspaceRole role);
  Future<String> resend(String id, String inviteId);
  Future<void> cancel(String id, String inviteId);
  Future<void> reject(String id, String inviteId);
  Future<void> accept(String code);
  Future<PlatformStats> overview();
  Future<List<Workspace>> platformOrganizations(int offset);
  Future<List<PlatformUser>> platformUsers(int offset);
  Future<void> blockUser(String id, bool blocked);
}
