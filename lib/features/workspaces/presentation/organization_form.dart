import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/presentation/platform_widgets.dart';
import '../../../l10n/localization.dart';
import '../../../ui/design.dart';
import '../../account/domain/account.dart';
import '../data/remote_workspaces.dart';
import '../domain/workspace.dart';
import 'workspace_pages.dart';

class OrganizationPage extends StatelessWidget {
  const OrganizationPage({this.id, super.key});
  final String? id;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final organization = id;
    return organization == null
        ? AccountGuard(
            l.newOrganization,
            (account) => _OrganizationForm(defaultTimezone: account.timezone),
          )
        : TeamGuard(
            organization,
            l.organizationSettings,
            (team) =>
                _OrganizationForm(team: team, defaultTimezone: team.timezone),
            roles: const {WorkspaceRole.owner},
          );
  }
}

class _OrganizationForm extends ConsumerStatefulWidget {
  const _OrganizationForm({required this.defaultTimezone, this.team});
  final Workspace? team;
  final String defaultTimezone;

  @override
  ConsumerState<_OrganizationForm> createState() => _OrganizationFormState();
}

class _OrganizationFormState extends ConsumerState<_OrganizationForm> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.team?.name);
  late final _description = TextEditingController(
    text: widget.team?.description,
  );
  late final _timezone = TextEditingController(text: widget.defaultTimezone);
  late bool _shared = widget.team?.memberInfoVisible ?? false;
  bool _pending = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    _timezone.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function(WorkspaceRepository) action) async {
    setState(() {
      _pending = true;
      _error = null;
    });
    try {
      await action(ref.read(workspaceRepositoryProvider));
    } on AccountFailure catch (error) {
      if (mounted) setState(() => _error = failureText(context, error));
    } finally {
      if (mounted) setState(() => _pending = false);
    }
  }

  void _refresh(String message, {String? next}) {
    final id = widget.team?.id;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
    if (next != null) context.go(next);
    if (id != null) ref.invalidate(workspaceProvider(id));
    ref.invalidate(workspaceListProvider);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final team = widget.team;
    String? required(String? value) =>
        value?.trim().isNotEmpty == true ? null : l.requiredField;
    return WorkspaceScaffold(
      title: team == null ? l.newOrganization : l.organizationSettings,
      back: team == null ? '/workspaces' : teamPath(team.id),
      children: [
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _name,
                maxLength: 80,
                validator: required,
                decoration: InputDecoration(labelText: l.organizationName),
              ),
              TextFormField(
                controller: _description,
                maxLength: 500,
                maxLines: 3,
                decoration: InputDecoration(labelText: l.description),
              ),
              TextFormField(
                controller: _timezone,
                maxLength: 64,
                validator: required,
                decoration: InputDecoration(
                  labelText: l.planningTimezone,
                  helperText: 'Asia/Yangon, UTC',
                ),
              ),
              if (team != null)
                SwitchListTile(
                  title: Text(l.showMemberInfo),
                  value: _shared,
                  onChanged: _pending
                      ? null
                      : (value) => setState(() => _shared = value),
                ),
              FilledButton(
                onPressed: _pending
                    ? null
                    : () {
                        if (!_form.currentState!.validate()) return;
                        _run((repo) async {
                          if (team == null) {
                            final created = await repo.create(
                              _name.text,
                              _description.text,
                              _timezone.text,
                            );
                            if (mounted) {
                              _refresh(
                                l.organizationCreated,
                                next: teamPath(created.id),
                              );
                            }
                          } else {
                            await repo.update(
                              team.id,
                              _name.text,
                              _description.text,
                              _timezone.text,
                              _shared,
                            );
                            if (mounted) _refresh(l.saved);
                          }
                        });
                      },
                child: Text(team == null ? l.newOrganization : l.save),
              ),
            ],
          ),
        ),
        if (team != null) ...[
          OutlinedButton(
            onPressed: _pending
                ? null
                : () => _run((repo) async {
                    final bytes = await selectImage();
                    if (bytes == null || !mounted) return;
                    await repo.setLogo(team.id, bytes);
                    if (mounted) _refresh(l.saved);
                  }),
            child: Text(l.changeLogo),
          ),
          if (team.logo != null)
            TextButton(
              onPressed: _pending
                  ? null
                  : () => _run((repo) async {
                      await repo.setLogo(team.id, null);
                      if (mounted) _refresh(l.saved);
                    }),
              child: Text(l.removeLogo),
            ),
          TextButton(
            onPressed: _pending
                ? null
                : () async {
                    if (!await confirmAction(
                          context,
                          l.deactivateOrganization,
                          l.deactivateBody,
                        ) ||
                        !mounted) {
                      return;
                    }
                    await _run((repo) async {
                      await repo.deactivate(team.id);
                      if (mounted) _refresh(l.saved, next: '/workspaces');
                    });
                  },
            child: Text(l.deactivateOrganization),
          ),
        ],
        if (_pending) const LoadingPanel(),
        if (_error case final String error) InlineError(error),
      ],
    );
  }
}
