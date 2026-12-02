import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/presentation/platform_widgets.dart';
import '../../../l10n/localization.dart';
import '../../../ui/design.dart';
import '../../account/domain/account.dart';
import '../data/remote_workspaces.dart';
import '../domain/workspace.dart';
import 'workspace_pages.dart';

class TrainersPage extends StatelessWidget {
  const TrainersPage(this.id, {super.key});
  final String id;

  @override
  Widget build(BuildContext context) => TeamGuard(
    id,
    context.l10n.trainers,
    (_) => _Assignments(id),
    roles: const {WorkspaceRole.owner},
  );
}

class _Assignments extends ConsumerStatefulWidget {
  const _Assignments(this.id);
  final String id;

  @override
  ConsumerState<_Assignments> createState() => _AssignmentsState();
}

class _AssignmentsState extends ConsumerState<_Assignments> {
  int _revision = 0;
  bool _busy = false;
  String? _error;

  Future<Member?> _choose(
    WorkspaceRepository repo,
    WorkspaceRole role,
  ) => showDialog<Member>(
    context: context,
    builder: (dialog) => AlertDialog(
      title: Text(roleLabel(dialog, role)),
      content: SizedBox(
        width: 440,
        child: SingleChildScrollView(
          child: PagedRows<Member>(
            load: (offset) => repo.members(widget.id, offset),
            empty: dialog.l10n.membersEmpty,
            row: (member) => ListTile(
              title: Text(member.name),
              subtitle: Text(roleLabel(dialog, member.role)),
              enabled:
                  member.role == role && member.status == MemberStatus.active,
              onTap: member.role == role && member.status == MemberStatus.active
                  ? () => Navigator.pop(dialog, member)
                  : null,
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialog),
          child: Text(dialog.l10n.cancel),
        ),
      ],
    ),
  );

  Future<void> _modify({TrainerLink? remove}) async {
    final l = context.l10n;
    final repo = ref.read(workspaceRepositoryProvider);
    String trainerId;
    String memberId;
    if (remove != null) {
      if (!await confirmAction(context, l.removeAssignment) || !mounted) return;
      trainerId = remove.trainerId;
      memberId = remove.memberId;
    } else {
      final trainer = await _choose(repo, WorkspaceRole.trainer);
      if (trainer == null || !mounted) return;
      final member = await _choose(repo, WorkspaceRole.member);
      if (member == null || !mounted) return;
      trainerId = trainer.id;
      memberId = member.id;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await repo.assign(widget.id, trainerId, memberId, remove: remove != null);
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
    final repo = ref.watch(workspaceRepositoryProvider);
    return WorkspaceScaffold(
      title: l.trainers,
      back: teamPath(widget.id),
      children: [
        FilledButton(
          onPressed: _busy ? null : _modify,
          child: Text(l.assignMember),
        ),
        if (_error case final String error) InlineError(error),
        if (_busy) const LoadingPanel(),
        PagedRows<TrainerLink>(
          load: (offset) => repo.assignments(widget.id, offset),
          empty: l.assignmentsEmpty,
          revision: _revision,
          row: (link) => Card(
            child: ListTile(
              title: Text(link.memberName),
              subtitle: Text('${l.trainer} · ${link.trainerName}'),
              trailing: IconButton(
                icon: const Icon(Icons.link_off),
                tooltip: l.removeAssignment,
                onPressed: _busy ? null : () => _modify(remove: link),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
