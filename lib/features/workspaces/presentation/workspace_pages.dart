import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/presentation/platform_widgets.dart';
import '../../../l10n/localization.dart';
import '../../../ui/design.dart';
import '../../account/data/remote_account.dart';
import '../../account/domain/account.dart';
import '../../personal_sync/domain/sync_feature.dart';
import '../data/remote_workspaces.dart';
import '../domain/workspace.dart';

String teamPath(String id) => '/workspaces/team/$id';

String roleLabel(BuildContext context, WorkspaceRole role) => switch (role) {
  WorkspaceRole.owner => context.l10n.owner,
  WorkspaceRole.trainer => context.l10n.trainer,
  WorkspaceRole.member => context.l10n.member,
};

class WorkspaceScaffold extends StatelessWidget {
  const WorkspaceScaffold({
    required this.title,
    required this.children,
    this.back = '/workspaces',
    super.key,
  });
  final String title, back;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: BackButton(onPressed: () => context.go(back)),
      title: Text(title),
    ),
    body: PageBody(children: children),
  );
}

class WorkspaceLink extends StatelessWidget {
  const WorkspaceLink(
    this.label,
    this.icon,
    this.path, {
    this.subtitle,
    super.key,
  });
  final String label, path;
  final IconData icon;
  final String? subtitle;

  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      leading: Icon(icon),
      title: Text(label),
      subtitle: subtitle == null ? null : Text(subtitle!),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => context.go(path),
    ),
  );
}

class WorkspaceHome extends ConsumerWidget {
  const WorkspaceHome({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    return WorkspaceScaffold(
      title: l.workspaces,
      back: '/',
      children: [
        WorkspaceLink(
          l.personalDevice,
          Icons.home_outlined,
          '/',
          subtitle: l.personalDetail,
        ),
        asyncPanel(context, ref.watch(accountProvider), (account) {
          if (account == null) {
            return WorkspaceLink(l.signIn, Icons.login, '/workspaces/sign-in');
          }
          if (account.offline) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l.syncPaused),
                WorkspaceLink(
                  l.personalSync,
                  Icons.sync,
                  '/workspaces/personal',
                ),
                OutlinedButton(
                  onPressed: () => ref.invalidate(accountProvider),
                  child: Text(l.retry),
                ),
              ],
            );
          }
          final teams = ref.watch(workspaceListProvider);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              WorkspaceLink(
                l.account,
                Icons.person_outline,
                '/workspaces/account',
                subtitle: account.name,
              ),
              if (personalSyncEnabled)
                WorkspaceLink(
                  l.personalSync,
                  Icons.sync,
                  '/workspaces/personal',
                ),
              WorkspaceLink(
                l.incomingInvitations,
                Icons.mail_outline,
                '/workspaces/inbox',
              ),
              if (account.isAdmin)
                WorkspaceLink(
                  l.platform,
                  Icons.admin_panel_settings_outlined,
                  '/workspaces/admin',
                ),
              const SizedBox(height: 12),
              SectionTitle(l.organizations),
              asyncPanel(context, teams, (items) {
                final organizations = items.where((item) => !item.personal);
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (organizations.isEmpty)
                      Panel(child: Text(l.organizationEmpty)),
                    for (final team in organizations)
                      WorkspaceLink(
                        team.name,
                        Icons.groups_outlined,
                        teamPath(team.id),
                        subtitle: team.role == null
                            ? null
                            : roleLabel(context, team.role!),
                      ),
                  ],
                );
              }, retry: () => ref.invalidate(workspaceListProvider)),
              OutlinedButton.icon(
                onPressed: () => context.go('/workspaces/new'),
                icon: const Icon(Icons.add),
                label: Text(l.newOrganization),
              ),
            ],
          );
        }, retry: () => ref.invalidate(accountProvider)),
      ],
    );
  }
}

class TeamGuard extends ConsumerWidget {
  const TeamGuard(this.id, this.title, this.builder, {this.roles, super.key});
  final String id, title;
  final Set<WorkspaceRole>? roles;
  final Widget Function(Workspace workspace) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final account = ref.watch(accountProvider);
    final workspace = workspaceProvider(id);
    final result = account.asData != null
        ? ref.watch(workspace)
        : const AsyncLoading<Workspace>();
    if (account.hasError || !result.hasValue) {
      return WorkspaceScaffold(
        title: title,
        children: [
          asyncPanel(
            context,
            result,
            (_) => const SizedBox.shrink(),
            retry: () {
              ref.invalidate(accountProvider);
              ref.invalidate(workspace);
            },
          ),
          if (account.hasError)
            RetryPanel(
              error: account.error!,
              retry: () => ref.invalidate(accountProvider),
            ),
        ],
      );
    }
    final team = result.requireValue;
    if (team.personal || (roles != null && !roles!.contains(team.role))) {
      return WorkspaceScaffold(
        title: title,
        children: [InlineError(context.l10n.notAllowed)],
      );
    }
    return builder(team);
  }
}

class TeamOverview extends ConsumerWidget {
  const TeamOverview(this.id, {super.key});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    return TeamGuard(id, l.organizationDetails, (team) {
      final route = teamPath(id);
      final repository = ref.watch(workspaceRepositoryProvider);
      return WorkspaceScaffold(
        title: team.name,
        children: [
          Panel(
            child: ListTile(
              leading: CircleAvatar(
                foregroundImage: team.logo == null
                    ? null
                    : MemoryImage(team.logo!),
                child: const Icon(Icons.groups_outlined),
              ),
              title: Text(team.name),
              subtitle: Text(
                [
                  if (team.role != null) roleLabel(context, team.role!),
                  if (team.description.isNotEmpty) team.description,
                  team.timezone,
                ].join('\n'),
              ),
            ),
          ),
          WorkspaceLink(
            l.teamTraining,
            Icons.fitness_center_outlined,
            '$route/training',
          ),
          if (team.role == WorkspaceRole.owner) ...[
            WorkspaceLink(l.members, Icons.people_outline, '$route/members'),
            WorkspaceLink(
              l.trainers,
              Icons.fitness_center_outlined,
              '$route/trainers',
            ),
            WorkspaceLink(
              l.invitations,
              Icons.mail_outline,
              '$route/invitations',
            ),
            WorkspaceLink(
              l.organizationSettings,
              Icons.settings_outlined,
              '$route/settings',
            ),
          ],
          if (team.role == WorkspaceRole.trainer) ...[
            SectionTitle(l.assignedMembers),
            PagedRows<Member>(
              load: (offset) => repository.members(id, offset, assigned: true),
              empty: l.membersEmpty,
              row: (member) => WorkspaceLink(
                member.name,
                Icons.person_outline,
                '$route/assigned/${member.id}',
              ),
            ),
          ],
          WorkspaceLink(l.openPersonal, Icons.home_outlined, '/'),
        ],
      );
    });
  }
}

class AccountGuard extends ConsumerWidget {
  const AccountGuard(
    this.title,
    this.builder, {
    this.administrator = false,
    super.key,
  });
  final String title;
  final bool administrator;
  final Widget Function(Account account) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final account = ref.watch(accountProvider);
    if (account.asData?.value != null &&
        (!administrator || account.value!.isAdmin)) {
      return builder(account.value!);
    }
    final l = context.l10n;
    return WorkspaceScaffold(
      title: title,
      children: [
        if (account.isLoading)
          const LoadingPanel()
        else if (account.hasError)
          RetryPanel(
            error: account.error!,
            retry: () => ref.invalidate(accountProvider),
          )
        else if (account.value == null)
          WorkspaceLink(l.signIn, Icons.login, '/workspaces/sign-in')
        else
          InlineError(l.notAllowed),
      ],
    );
  }
}
