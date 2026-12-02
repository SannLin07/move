import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:move_client/move_client.dart' as api;

import '../../../app/bootstrap/server_client.dart';
import '../../../app/presentation/platform_widgets.dart';
import '../../../l10n/localization.dart';
import '../../../ui/design.dart';
import '../../workspaces/domain/workspace.dart';
import '../../workspaces/presentation/workspace_pages.dart';
import '../data/team_training_repository.dart';
import 'training_components.dart';

class ExerciseLibraryPage extends ConsumerWidget {
  const ExerciseLibraryPage(this.org, {super.key});
  final String org;

  @override
  Widget build(BuildContext context, WidgetRef ref) => TeamGuard(
    org,
    context.l10n.exerciseLibrary,
    (team) => _ExerciseLibrary(
      org,
      team.role != WorkspaceRole.member,
      ref.watch(teamTrainingProvider),
    ),
  );
}

class _ExerciseLibrary extends StatefulWidget {
  const _ExerciseLibrary(this.org, this.coach, this.repository);
  final String org;
  final bool coach;
  final TeamTrainingRepository repository;

  @override
  State<_ExerciseLibrary> createState() => _ExerciseLibraryState();
}

class _ExerciseLibraryState extends State<_ExerciseLibrary> {
  api.ExerciseCategoryView? _category;
  bool _archived = false;
  int _revision = 0;

  void _refresh() {
    if (mounted) setState(() => _revision++);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return WorkspaceScaffold(
      title: l.exerciseLibrary,
      back: '${teamPath(widget.org)}/training',
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton(
              onPressed: () async {
                final selected = await _pickCategory(
                  context,
                  widget.org,
                  widget.repository,
                  l.allCategories,
                );
                if (!mounted || selected == null) return;
                setState(() {
                  _category = selected.id == _noCategory.id ? null : selected;
                  _revision++;
                });
              },
              child: Text(_category?.name ?? l.allCategories),
            ),
            if (widget.coach) ...[
              OutlinedButton(
                onPressed: () async {
                  await openTrainingPage<void>(
                    context,
                    _CategoryLibrary(widget.org, widget.repository),
                  );
                  _refresh();
                },
                child: Text(l.exerciseCategories),
              ),
              FilledButton.icon(
                onPressed: () async {
                  if (await openTrainingPage<bool>(
                        context,
                        _ExerciseForm(widget.org, widget.repository),
                      ) ==
                      true) {
                    _refresh();
                  }
                },
                icon: const Icon(Icons.add),
                label: Text(l.addExercise),
              ),
            ],
          ],
        ),
        if (widget.coach)
          SwitchListTile(
            value: _archived,
            title: Text(l.includeRetired),
            onChanged: (value) => setState(() {
              _archived = value;
              _revision++;
            }),
          ),
        PagedRows<api.ExerciseView>(
          revision: _revision,
          empty: l.trainingEmpty,
          load: (offset) => widget.repository.exercises(
            widget.org,
            offset,
            category: _category,
            archived: _archived,
          ),
          row: (row) => Card(
            child: ListTile(
              leading: const Icon(Icons.fitness_center_outlined),
              title: Text(row.name),
              subtitle: row.archived || row.equipment.isNotEmpty
                  ? Text(row.archived ? l.archived : row.equipment)
                  : null,
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                if (await openTrainingPage<bool>(
                      context,
                      _ExerciseDetails(widget.org, widget.repository, row),
                    ) ==
                    true) {
                  _refresh();
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _ExerciseDetails extends StatelessWidget {
  const _ExerciseDetails(this.org, this.repository, this.exercise);
  final String org;
  final TeamTrainingRepository repository;
  final api.ExerciseView exercise;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(exercise.name)),
    body: PageBody(
      children: [
        if (exercise.archived) Text(context.l10n.archived),
        Panel(
          child: ExerciseInformation(
            instructions: exercise.instructions,
            equipment: exercise.equipment,
            media: exercise.mediaUrl,
          ),
        ),
        if (exercise.editable)
          OutlinedButton(
            onPressed: () async {
              if (await openTrainingPage<bool>(
                        context,
                        _ExerciseForm(org, repository, exercise),
                      ) ==
                      true &&
                  context.mounted) {
                Navigator.pop(context, true);
              }
            },
            child: Text(context.l10n.trainingEdit),
          ),
      ],
    ),
  );
}

class _ExerciseForm extends StatefulWidget {
  const _ExerciseForm(this.org, this.repository, [this.initial]);
  final String org;
  final TeamTrainingRepository repository;
  final api.ExerciseView? initial;

  @override
  State<_ExerciseForm> createState() => _ExerciseFormState();
}

class _ExerciseFormState extends State<_ExerciseForm> {
  late final _name = TextEditingController(text: widget.initial?.name);
  late final _instructions = TextEditingController(
    text: widget.initial?.instructions,
  );
  late final _equipment = TextEditingController(
    text: widget.initial?.equipment,
  );
  late final _media = TextEditingController(text: widget.initial?.mediaUrl);
  late bool _archived = widget.initial?.archived ?? false;
  late String? _categoryId = widget.initial?.categoryId?.toString();
  String? _categoryName;

  @override
  void dispose() {
    for (final controller in [_name, _instructions, _equipment, _media]) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return TrainingForm(
      title: widget.initial?.name ?? l.addExercise,
      action: l.save,
      fields: (busy) => [
        TextFormField(
          controller: _name,
          maxLength: 80,
          enabled: !busy,
          decoration: InputDecoration(labelText: l.exerciseName),
          validator: (input) => requiredTrainingText(context, input),
        ),
        TextFormField(
          controller: _instructions,
          maxLength: 2000,
          minLines: 4,
          maxLines: 10,
          enabled: !busy,
          decoration: InputDecoration(labelText: l.exerciseInstructions),
        ),
        TextFormField(
          controller: _equipment,
          maxLength: 160,
          enabled: !busy,
          decoration: InputDecoration(labelText: l.exerciseEquipment),
        ),
        TextFormField(
          controller: _media,
          maxLength: 1500,
          enabled: !busy,
          keyboardType: TextInputType.url,
          decoration: InputDecoration(labelText: l.exerciseMedia),
        ),
        OutlinedButton(
          onPressed: busy
              ? null
              : () async {
                  final selected = await _pickCategory(
                    context,
                    widget.org,
                    widget.repository,
                    l.uncategorized,
                  );
                  if (!mounted || selected == null) return;
                  setState(() {
                    _categoryId = selected.id == _noCategory.id
                        ? null
                        : selected.id.toString();
                    _categoryName = selected.id == _noCategory.id
                        ? null
                        : selected.name;
                  });
                },
          child: Text(
            _categoryName ??
                (_categoryId == null ? l.uncategorized : l.chooseCategory),
          ),
        ),
        if (widget.initial != null)
          SwitchListTile(
            value: _archived,
            title: Text(l.archived),
            onChanged: busy
                ? null
                : (value) => setState(() => _archived = value),
          ),
      ],
      save: () async {
        await widget.repository.saveExercise(
          widget.org,
          widget.initial,
          _categoryId,
          _name.text,
          _instructions.text,
          _equipment.text,
          _media.text.trim(),
          _archived,
        );
        return true;
      },
    );
  }
}

class _CategoryLibrary extends StatefulWidget {
  const _CategoryLibrary(this.org, this.repository);
  final String org;
  final TeamTrainingRepository repository;

  @override
  State<_CategoryLibrary> createState() => _CategoryLibraryState();
}

class _CategoryLibraryState extends State<_CategoryLibrary> {
  int _revision = 0;

  Future<void> _edit([api.ExerciseCategoryView? category]) async {
    final saved = await openTrainingPage<bool>(
      context,
      _CategoryForm(widget.org, widget.repository, category),
    );
    if (mounted && saved == true) setState(() => _revision++);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.exerciseCategories)),
      body: PageBody(
        children: [
          FilledButton(onPressed: _edit, child: Text(l.addCategory)),
          PagedRows<api.ExerciseCategoryView>(
            revision: _revision,
            empty: l.trainingEmpty,
            load: (offset) => widget.repository.categories(
              widget.org,
              offset,
              archived: true,
            ),
            row: (row) => Card(
              child: ListTile(
                title: Text(row.name),
                subtitle: row.archived ? Text(l.archived) : null,
                trailing: const Icon(Icons.edit_outlined),
                onTap: () => _edit(row),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryForm extends StatefulWidget {
  const _CategoryForm(this.org, this.repository, this.category);
  final String org;
  final TeamTrainingRepository repository;
  final api.ExerciseCategoryView? category;

  @override
  State<_CategoryForm> createState() => _CategoryFormState();
}

class _CategoryFormState extends State<_CategoryForm> {
  late final _name = TextEditingController(text: widget.category?.name);
  late bool _archived = widget.category?.archived ?? false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return TrainingForm(
      title: widget.category?.name ?? l.addCategory,
      action: l.save,
      fields: (busy) => [
        TextFormField(
          controller: _name,
          maxLength: 70,
          enabled: !busy,
          decoration: InputDecoration(labelText: l.exerciseCategory),
          validator: (input) => requiredTrainingText(context, input),
        ),
        if (widget.category != null)
          SwitchListTile(
            value: _archived,
            title: Text(l.archived),
            onChanged: busy
                ? null
                : (value) => setState(() => _archived = value),
          ),
      ],
      save: () async {
        await widget.repository.saveCategory(
          widget.org,
          widget.category,
          _name.text,
          _archived,
        );
        return true;
      },
    );
  }
}

Future<api.ExerciseCategoryView?> _pickCategory(
  BuildContext context,
  String org,
  TeamTrainingRepository repository,
  String clear,
) => chooseTrainingItem(
  context,
  context.l10n.chooseCategory,
  (offset) => repository.categories(org, offset),
  (row) => row.name,
  clearLabel: clear,
  clearValue: _noCategory,
);

final _noCategory = api.ExerciseCategoryView(
  id: uuid('00000000-0000-0000-0000-000000000000'),
  name: '',
  archived: false,
  revision: 0,
);
