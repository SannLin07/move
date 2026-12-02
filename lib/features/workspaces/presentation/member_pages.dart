import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/presentation/platform_widgets.dart';
import '../../../l10n/localization.dart';
import '../../../ui/design.dart';
import '../../account/domain/account.dart';
import '../data/remote_workspaces.dart';
import '../domain/workspace.dart';
import 'workspace_pages.dart';

class MembersPage extends StatelessWidget {
  const MembersPage(this.id, {super.key});
  final String id;

  @override
  Widget build(BuildContext context) => TeamGuard(
    id,
    context.l10n.members,
    (team) => _MembershipList(team),
    roles: const {WorkspaceRole.owner},
  );
}

class _MembershipList extends ConsumerStatefulWidget {
  const _MembershipList(this.team);
  final Workspace team;

  @override
  ConsumerState<_MembershipList> createState() => _MembershipListState();
}

class _MembershipListState extends ConsumerState<_MembershipList> {
  int _revision = 0;
  String? _error;
  bool _busy = false;

  Future<void> _modify(Member member, String action) async {
    final l = context.l10n;
    final status = MemberStatus.values.asNameMap()[action];
    final role = status == null
        ? await showDialog<WorkspaceRole>(
            context: context,
            builder: (dialog) => SimpleDialog(
              title: Text(l.changeRole),
              children: [
                for (final role in WorkspaceRole.values)
                  if (role != member.role)
                    SimpleDialogOption(
                      onPressed: () => Navigator.pop(dialog, role),
                      child: Text(roleLabel(context, role)),
                    ),
              ],
            ),
          )
        : null;
    if (!mounted || (status == null && role == null)) return;
    if (!await confirmAction(context, l.confirmMemberAction) || !mounted) {
      return;
    }
    final repo = ref.read(workspaceRepositoryProvider);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (status != null) {
        await repo.setStatus(widget.team.id, member.id, status);
      } else {
        await repo.changeRole(widget.team.id, member.id, role!);
      }
      if (!mounted) return;
      showNotice(context, l.saved);
      setState(() => _revision++);
    } on AccountFailure catch (error) {
      if (mounted) setState(() => _error = failureText(context, error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final team = widget.team;
    final repo = ref.watch(workspaceRepositoryProvider);
    return WorkspaceScaffold(
      title: l.members,
      back: teamPath(team.id),
      children: [
        if (_error case final String error) InlineError(error),
        if (_busy) const LoadingPanel(),
        PagedRows<Member>(
          load: (offset) => repo.members(team.id, offset),
          revision: _revision,
          empty: l.membersEmpty,
          row: (member) => Card(
            child: ListTile(
              title: Text(member.name),
              subtitle: Text(
                '${member.email}\n${roleLabel(context, member.role)} · ${memberStatusLabel(context, member.status)}',
              ),
              trailing:
                  member.id == team.membershipId ||
                      member.status == MemberStatus.removed
                  ? null
                  : PopupMenuButton<String>(
                      enabled: !_busy,
                      onSelected: (action) => _modify(member, action),
                      itemBuilder: (_) => [
                        PopupMenuItem(value: 'role', child: Text(l.changeRole)),
                        if (member.status == MemberStatus.active)
                          PopupMenuItem(
                            value: MemberStatus.suspended.name,
                            child: Text(l.suspend),
                          )
                        else
                          PopupMenuItem(
                            value: MemberStatus.active.name,
                            child: Text(l.reactivate),
                          ),
                        PopupMenuItem(
                          value: MemberStatus.removed.name,
                          child: Text(l.removeMember),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

String memberStatusLabel(BuildContext context, MemberStatus status) =>
    switch (status) {
      MemberStatus.active => context.l10n.active,
      MemberStatus.suspended => context.l10n.suspended,
      MemberStatus.removed => context.l10n.removed,
    };

class AssignedMemberPage extends ConsumerWidget {
  const AssignedMemberPage(this.id, this.memberId, {super.key});
  final String id, memberId;

  @override
  Widget build(BuildContext context, WidgetRef ref) => TeamGuard(
    id,
    context.l10n.memberOverview,
    (_) => _AssignedMemberDetails(id, memberId),
    roles: const {WorkspaceRole.trainer},
  );
}

final _memberProvider = FutureProvider.autoDispose
    .family<Member, (String, String)>((ref, key) {
      return ref
          .watch(workspaceRepositoryProvider)
          .assignedMember(key.$1, key.$2);
    });

class _AssignedMemberDetails extends ConsumerWidget {
  const _AssignedMemberDetails(this.id, this.memberId);
  final String id, memberId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = _memberProvider((id, memberId));
    return WorkspaceScaffold(
      title: context.l10n.memberOverview,
      back: teamPath(id),
      children: [
        asyncPanel(
          context,
          ref.watch(provider),
          (member) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Panel(
                child: ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: Text(member.name),
                  subtitle: Text(member.email),
                ),
              ),
              WorkspaceLink(
                context.l10n.workoutSchedule,
                Icons.event_available_outlined,
                '${teamPath(id)}/training/schedule?member=${Uri.encodeQueryComponent(member.id)}',
              ),
            ],
          ),
          retry: () => ref.invalidate(provider),
        ),
      ],
    );
  }
}
