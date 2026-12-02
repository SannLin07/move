import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:move_client/move_client.dart' as api;

import '../../../app/presentation/platform_widgets.dart';
import '../../../l10n/localization.dart';
import '../../../ui/design.dart';
import '../../workspaces/domain/workspace.dart';
import '../../workspaces/presentation/workspace_pages.dart';
import '../data/team_training_repository.dart';
import 'plan_editor.dart';
import 'template_editor.dart';
import 'training_components.dart';

class PublicationLibraryPage extends ConsumerWidget {
  const PublicationLibraryPage(this.org, {required this.plans, super.key});
  final String org;
  final bool plans;

  @override
  Widget build(BuildContext context, WidgetRef ref) => TeamGuard(
    org,
    plans ? context.l10n.workoutPlans : context.l10n.workoutTemplates,
    (_) => _PublicationLibrary(org, ref.watch(teamTrainingProvider), plans),
    roles: const {WorkspaceRole.owner, WorkspaceRole.trainer},
  );
}

class _PublicationLibrary extends StatefulWidget {
  const _PublicationLibrary(this.org, this.repository, this.plans);
  final String org;
  final TeamTrainingRepository repository;
  final bool plans;
  @override
  State<_PublicationLibrary> createState() => _PublicationLibraryState();
}

class _PublicationLibraryState extends State<_PublicationLibrary> {
  int _revision = 0;
  bool _archived = false;

  Future<void> _open(Widget page) async {
    final changed = await openTrainingPage<bool>(context, page);
    if (mounted && changed == true) {
      setState(() => _revision++);
      showNotice(context, context.l10n.saved);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return WorkspaceScaffold(
      title: widget.plans ? l.workoutPlans : l.workoutTemplates,
      back: '${teamPath(widget.org)}/training',
      children: [
        FilledButton.icon(
          onPressed: () => _open(
            widget.plans
                ? PlanEditor(widget.org, widget.repository)
                : TemplateEditor(widget.org, widget.repository),
          ),
          icon: const Icon(Icons.add),
          label: Text(widget.plans ? l.newWorkoutPlan : l.newTemplate),
        ),
        SwitchListTile(
          value: _archived,
          title: Text(l.includeRetired),
          onChanged: (value) => setState(() {
            _archived = value;
            _revision++;
          }),
        ),
        PagedRows<api.WorkoutPublication>(
          revision: _revision,
          empty: l.trainingEmpty,
          load: (offset) => widget.plans
              ? widget.repository.plans(widget.org, offset, archived: _archived)
              : widget.repository.templates(
                  widget.org,
                  offset,
                  archived: _archived,
                ),
          row: (row) => Card(
            child: ListTile(
              title: Text(row.title),
              subtitle: Text(
                [
                  publicationVersion(context, row.version),
                  if (row.archived) l.archived,
                ].join(' · '),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _open(
                _PublicationDetails(
                  widget.org,
                  widget.repository,
                  widget.plans,
                  row,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

typedef _PublishedDetails = ({
  String notes,
  DateTime at,
  api.PlanRevision? plan,
  api.TemplateRevision? template,
});

class _PublicationDetails extends StatefulWidget {
  const _PublicationDetails(
    this.org,
    this.repository,
    this.plans,
    this.root, {
    this.history = false,
  });
  final String org;
  final TeamTrainingRepository repository;
  final bool plans, history;
  final api.WorkoutPublication root;

  @override
  State<_PublicationDetails> createState() => _PublicationDetailsState();
}

class _PublicationDetailsState extends State<_PublicationDetails> {
  late Future<_PublishedDetails> _content = _load();
  bool _working = false;
  Object? _error;

  Future<_PublishedDetails> _load() async {
    if (widget.plans) {
      final record = await widget.repository.plan(widget.org, widget.root);
      return (
        notes: record.notes,
        at: record.publishedAt,
        plan: record,
        template: null,
      );
    }
    final record = await widget.repository.template(widget.org, widget.root);
    return (
      notes: record.notes,
      at: record.publishedAt,
      plan: null,
      template: record,
    );
  }

  Future<void> _archive() async {
    final l = context.l10n;
    if (!await confirmAction(
          context,
          widget.root.archived ? l.restoreTraining : l.trainingArchive,
          widget.root.archived ? null : l.trainingArchiveBody,
        ) ||
        !mounted) {
      return;
    }
    setState(() {
      _working = true;
      _error = null;
    });
    try {
      await widget.repository.archivePublication(
        widget.org,
        widget.root,
        plan: widget.plans,
      );
      if (mounted) Navigator.pop(context, true);
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  Future<void> _edit(_PublishedDetails value) async {
    final saved = await openTrainingPage<bool>(
      context,
      widget.plans
          ? PlanEditor(
              widget.org,
              widget.repository,
              publication: widget.root,
              initial: value.plan,
            )
          : TemplateEditor(
              widget.org,
              widget.repository,
              publication: widget.root,
              initial: value.template,
            ),
    );
    if (mounted && saved == true) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(widget.root.title)),
      body: FutureBuilder<_PublishedDetails>(
        future: _content,
        builder: (context, snapshot) {
          final value = snapshot.data;
          return PageBody(
            children: [
              if (snapshot.hasError)
                RetryPanel(
                  error: snapshot.error!,
                  retry: () => setState(() => _content = _load()),
                )
              else if (value == null)
                const LoadingPanel()
              else ...[
                Text(
                  '${publicationVersion(context, widget.root.version)} · '
                  '${MaterialLocalizations.of(context).formatMediumDate(value.at.toLocal())}',
                ),
                if (value.notes.isNotEmpty) Text(value.notes),
                if (value.plan case final api.PlanRevision plan)
                  for (final slot in plan.slots)
                    ListTile(
                      title: Text(slot.title),
                      subtitle: Text('${l.programDay} ${slot.dayOffset + 1}'),
                      leading: Icon(
                        slot.templateVersionId == null
                            ? Icons.nights_stay_outlined
                            : Icons.fitness_center_outlined,
                      ),
                    ),
                if (value.template case final api.TemplateRevision template)
                  for (final line in template.exercises) PrescriptionCard(line),
                if (!widget.history)
                  OutlinedButton(
                    onPressed: () => openTrainingPage<void>(
                      context,
                      _HistoryPage(
                        widget.org,
                        widget.repository,
                        widget.plans,
                        widget.root,
                      ),
                    ),
                    child: Text(l.versionHistory),
                  ),
                if (!widget.history && widget.root.editable) ...[
                  if (!widget.root.archived)
                    FilledButton(
                      onPressed: _working ? null : () => _edit(value),
                      child: Text(l.editVersion),
                    ),
                  TextButton(
                    onPressed: _working ? null : _archive,
                    child: Text(
                      widget.root.archived
                          ? l.restoreTraining
                          : l.trainingArchive,
                    ),
                  ),
                ],
              ],
              if (_error case final Object error)
                InlineError(failureText(context, error)),
              if (_working) const LoadingPanel(),
            ],
          );
        },
      ),
    );
  }
}

class _HistoryPage extends StatelessWidget {
  const _HistoryPage(this.org, this.repository, this.plans, this.root);
  final String org;
  final TeamTrainingRepository repository;
  final bool plans;
  final api.WorkoutPublication root;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.versionHistory)),
    body: PageBody(
      children: [
        PagedRows<api.WorkoutPublication>(
          empty: context.l10n.trainingEmpty,
          load: (offset) => repository.history(org, root, plans, offset),
          row: (row) => Card(
            child: ListTile(
              title: Text(publicationVersion(context, row.version)),
              subtitle: Text(row.title),
              onTap: () => openTrainingPage<void>(
                context,
                _PublicationDetails(org, repository, plans, row, history: true),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
