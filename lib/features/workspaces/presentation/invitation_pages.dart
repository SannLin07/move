import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/presentation/platform_widgets.dart';
import '../../../l10n/localization.dart';
import '../../../ui/design.dart';
import '../../account/domain/account.dart';
import '../data/remote_workspaces.dart';
import '../domain/workspace.dart';
import 'workspace_pages.dart';

class OrganizationInvitationsPage extends StatelessWidget {
  const OrganizationInvitationsPage(this.id, {super.key});
  final String id;

  @override
  Widget build(BuildContext context) => TeamGuard(
    id,
    context.l10n.invitations,
    (_) => _InvitationList(id: id),
    roles: const {WorkspaceRole.owner},
  );
}

class IncomingInvitationsPage extends StatelessWidget {
  const IncomingInvitationsPage({super.key});

  @override
  Widget build(BuildContext context) => AccountGuard(
    context.l10n.incomingInvitations,
    (account) => _InvitationList(key: ValueKey(account.id)),
  );
}

class _InvitationList extends ConsumerStatefulWidget {
  const _InvitationList({this.id, super.key});
  final String? id;

  @override
  ConsumerState<_InvitationList> createState() => _InvitationListState();
}

class _InvitationListState extends ConsumerState<_InvitationList> {
  final _input = TextEditingController();
  final _form = GlobalKey<FormState>();
  WorkspaceRole _role = WorkspaceRole.member;
  bool _busy = false;
  String? _error;
  int _revision = 0;

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  Future<void> _showCode(String code) => showDialog<void>(
    context: context,
    builder: (dialog) {
      final l = dialog.l10n;
      return AlertDialog(
        title: Text(l.invitationCode),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l.inviteShare),
            const SizedBox(height: 12),
            SelectableText(code),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog),
            child: Text(l.close),
          ),
          FilledButton(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: code));
              if (!dialog.mounted || !mounted) return;
              Navigator.pop(dialog);
              showNotice(context, l.copied);
            },
            child: Text(l.copyInvitation),
          ),
        ],
      );
    },
  );

  Future<void> _run(
    Future<String?> Function(WorkspaceRepository) action,
  ) async {
    if (_busy) return;
    final l = context.l10n;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final value = await action(ref.read(workspaceRepositoryProvider));
      if (!mounted) return;
      ref.invalidate(workspaceListProvider);
      setState(() => _revision++);
      if (value != null) {
        await _showCode(value);
      } else {
        showNotice(context, l.saved);
      }
    } on AccountFailure catch (error) {
      if (mounted) setState(() => _error = failureText(context, error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final id = widget.id;
    final repo = ref.watch(workspaceRepositoryProvider);
    return WorkspaceScaffold(
      title: id == null ? l.incomingInvitations : l.invitations,
      back: id == null ? '/workspaces' : teamPath(id),
      children: [
        Form(
          key: _form,
          child: Panel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (id == null) Text(l.oneTimeInvitation),
                TextFormField(
                  controller: _input,
                  enabled: !_busy,
                  keyboardType: id == null
                      ? TextInputType.text
                      : TextInputType.emailAddress,
                  autocorrect: false,
                  enableSuggestions: false,
                  maxLength: id == null ? 80 : 254,
                  decoration: InputDecoration(
                    labelText: id == null ? l.invitationCode : l.email,
                  ),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? l.requiredField
                      : id != null &&
                            !RegExp(r'^\S+@\S+\.\S+$').hasMatch(value.trim())
                      ? l.emailInvalid
                      : null,
                ),
                if (id != null)
                  DropdownButtonFormField<WorkspaceRole>(
                    initialValue: _role,
                    decoration: InputDecoration(labelText: l.role),
                    onChanged: _busy
                        ? null
                        : (value) => setState(() => _role = value!),
                    items: [
                      for (final role in WorkspaceRole.values)
                        DropdownMenuItem(
                          value: role,
                          child: Text(roleLabel(context, role)),
                        ),
                    ],
                  ),
                FilledButton(
                  onPressed: _busy
                      ? null
                      : () {
                          if (!_form.currentState!.validate()) return;
                          _run((repo) async {
                            final value = _input.text;
                            if (id == null) {
                              await repo.accept(value);
                              if (mounted) _input.clear();
                              return null;
                            }
                            final code = await repo.invite(id, value, _role);
                            if (mounted) _input.clear();
                            return code;
                          });
                        },
                  child: Text(id == null ? l.acceptInvitation : l.invitePerson),
                ),
              ],
            ),
          ),
        ),
        if (_error case final String error) InlineError(error),
        if (_busy) const LoadingPanel(),
        PagedRows<Invitation>(
          load: id == null
              ? repo.incoming
              : (offset) => repo.invitations(id, offset),
          revision: _revision,
          empty: l.invitationsEmpty,
          row: (invite) => Card(
            child: ListTile(
              title: Text(id == null ? invite.workspace : invite.email),
              subtitle: Text(
                '${roleLabel(context, invite.role)} · ${_status(context, invite.status)}\n'
                '${MaterialLocalizations.of(context).formatMediumDate(invite.expiresAt.toLocal())}',
              ),
              trailing: _invitationMenu(invite, id),
            ),
          ),
        ),
      ],
    );
  }

  Widget? _invitationMenu(Invitation invite, String? id) {
    final l = context.l10n;
    final pending = invite.status == InviteStatus.pending;
    final mayResend = [
      InviteStatus.pending,
      InviteStatus.expired,
    ].contains(invite.status);
    if (id == null && !pending || id != null && !mayResend) return null;
    return PopupMenuButton<String>(
      enabled: !_busy,
      itemBuilder: (_) => [
        if (id != null) PopupMenuItem(value: 'resend', child: Text(l.resend)),
        if (pending)
          PopupMenuItem(
            value: 'close',
            child: Text(id == null ? l.rejectInvitation : l.cancelInvitation),
          ),
      ],
      onSelected: (action) async {
        if (action == 'resend') {
          if (!await confirmAction(context, l.resend) || !mounted) return;
          await _run((repo) => repo.resend(id!, invite.id));
          return;
        }
        if (!await confirmAction(
              context,
              id == null ? l.rejectInvitation : l.cancelInvitation,
            ) ||
            !mounted) {
          return;
        }
        await _run((repo) async {
          if (id == null) {
            await repo.reject(invite.workspaceId, invite.id);
          } else {
            await repo.cancel(id, invite.id);
          }
          return null;
        });
      },
    );
  }
}

String _status(BuildContext context, InviteStatus status) => switch (status) {
  InviteStatus.pending => context.l10n.pending,
  InviteStatus.accepted => context.l10n.accepted,
  InviteStatus.rejected => context.l10n.rejected,
  InviteStatus.cancelled => context.l10n.cancelled,
  InviteStatus.expired => context.l10n.expired,
};
