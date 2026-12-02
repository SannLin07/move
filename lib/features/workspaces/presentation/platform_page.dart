import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/presentation/platform_widgets.dart';
import '../../../l10n/localization.dart';
import '../../../ui/design.dart';
import '../../account/domain/account.dart';
import '../data/remote_workspaces.dart';
import '../domain/workspace.dart';
import 'workspace_pages.dart';

class PlatformPage extends StatelessWidget {
  const PlatformPage({super.key});

  @override
  Widget build(BuildContext context) => AccountGuard(
    context.l10n.platform,
    (account) => _PlatformConsole(key: ValueKey(account.id)),
    administrator: true,
  );
}

final _overviewProvider = FutureProvider.autoDispose<PlatformStats>(
  (ref) => ref.watch(workspaceRepositoryProvider).overview(),
);

class _PlatformConsole extends ConsumerStatefulWidget {
  const _PlatformConsole({super.key});

  @override
  ConsumerState<_PlatformConsole> createState() => _PlatformConsoleState();
}

class _PlatformConsoleState extends ConsumerState<_PlatformConsole> {
  int _tab = 0;
  int _revision = 0;
  bool _busy = false;
  String? _error;

  Future<void> _run(String title, Future<void> Function() request) async {
    if (!await confirmAction(context, title) || !mounted) return;
    final l = context.l10n;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await request();
      if (!mounted) return;
      showNotice(context, l.saved);
      setState(() => _revision++);
      ref.invalidate(_overviewProvider);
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
    final overview = ref.watch(_overviewProvider);
    final labels = [l.overView, l.organizations, l.users];
    return WorkspaceScaffold(
      title: l.platform,
      children: [
        Wrap(
          spacing: 8,
          children: [
            for (var index = 0; index < labels.length; index++)
              ChoiceChip(
                label: Text(labels[index]),
                selected: _tab == index,
                onSelected: _busy ? null : (_) => setState(() => _tab = index),
              ),
          ],
        ),
        if (_error case final String error) InlineError(error),
        if (_busy) const LoadingPanel(),
        if (_tab == 0)
          asyncPanel(
            context,
            overview,
            (value) => Panel(
              child: Column(
                children: [
                  ListTile(
                    title: Text(l.organizations),
                    trailing: Text('${value.organizations}'),
                  ),
                  ListTile(
                    title: Text(l.activeOrganizations),
                    trailing: Text('${value.activeOrganizations}'),
                  ),
                  ListTile(
                    title: Text(l.users),
                    trailing: Text('${value.users}'),
                  ),
                ],
              ),
            ),
            retry: () => ref.invalidate(_overviewProvider),
          ),
        if (_tab == 1)
          PagedRows<Workspace>(
            load: repo.platformOrganizations,
            empty: l.organizationEmpty,
            revision: _revision,
            row: (team) => Card(
              child: ListTile(
                title: Text(team.name),
                subtitle: Text(team.active ? l.active : l.inactive),
                trailing: team.active
                    ? IconButton(
                        icon: const Icon(Icons.block_outlined),
                        tooltip: l.deactivateOrganization,
                        onPressed: _busy
                            ? null
                            : () => _run(
                                l.deactivateOrganization,
                                () => repo.deactivate(team.id, platform: true),
                              ),
                      )
                    : null,
              ),
            ),
          ),
        if (_tab == 2)
          PagedRows<PlatformUser>(
            load: repo.platformUsers,
            empty: l.membersEmpty,
            revision: _revision,
            row: (user) => Card(
              child: ListTile(
                title: Text(user.name),
                subtitle: Text(
                  '${user.email}\n${user.admin
                      ? l.platform
                      : user.blocked
                      ? l.suspended
                      : l.active}',
                ),
                trailing: user.admin
                    ? null
                    : IconButton(
                        icon: Icon(
                          user.blocked
                              ? Icons.lock_open_outlined
                              : Icons.block_outlined,
                        ),
                        tooltip: user.blocked ? l.unblockUser : l.blockUser,
                        onPressed: _busy
                            ? null
                            : () => _run(
                                user.blocked ? l.unblockUser : l.blockUser,
                                () => repo.blockUser(user.id, !user.blocked),
                              ),
                      ),
              ),
            ),
          ),
      ],
    );
  }
}
