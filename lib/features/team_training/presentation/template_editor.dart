import 'package:flutter/material.dart';
import 'package:move_client/move_client.dart' as api;
import 'package:serverpod_client/serverpod_client.dart' show UuidValue;

import '../../../l10n/localization.dart';
import '../../../ui/design.dart';
import '../../account/domain/account.dart';
import '../data/team_training_repository.dart';
import 'training_components.dart';

class TemplateEditor extends StatefulWidget {
  const TemplateEditor(
    this.org,
    this.repository, {
    this.publication,
    this.initial,
    super.key,
  });
  final String org;
  final TeamTrainingRepository repository;
  final api.WorkoutPublication? publication;
  final api.TemplateRevision? initial;

  @override
  State<TemplateEditor> createState() => _TemplateEditorState();
}

class _TemplateEditorState extends State<TemplateEditor> {
  late final _title = TextEditingController(text: widget.initial?.title);
  late final _notes = TextEditingController(text: widget.initial?.notes);
  late final _lines = [
    for (final line in widget.initial?.exercises ?? <api.PrescriptionView>[])
      _Draft(
        line.exerciseId!,
        line.name,
        sets: line.sets,
        target: line.target,
        unit: line.unit,
        rest: line.restSeconds,
      ),
  ];

  @override
  void dispose() {
    _title.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final row = await chooseTrainingItem(
      context,
      context.l10n.addExercise,
      (offset) => widget.repository.exercises(widget.org, offset),
      (row) => row.name,
      subtitle: (row) => row.equipment,
    );
    if (row != null && mounted) {
      setState(() => _lines.add(_Draft(row.id, row.name)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return TrainingForm(
      title: widget.initial == null ? l.newTemplate : l.editVersion,
      action: l.publishVersion,
      fields: (busy) => [
        TextFormField(
          controller: _title,
          decoration: InputDecoration(labelText: l.workoutTitle),
          enabled: !busy,
          maxLength: 80,
          validator: (value) => requiredTrainingText(context, value),
        ),
        TextFormField(
          controller: _notes,
          decoration: InputDecoration(labelText: l.workoutNotes),
          maxLength: 2000,
          maxLines: 3,
          enabled: !busy,
        ),
        for (final (index, line) in _lines.indexed)
          _PrescriptionEditor(
            key: ObjectKey(line),
            line: line,
            busy: busy,
            remove: () => setState(() => _lines.removeAt(index)),
            moveUp: index == 0
                ? null
                : () => setState(() {
                    _lines.removeAt(index);
                    _lines.insert(index - 1, line);
                  }),
          ),
        OutlinedButton.icon(
          onPressed: busy || _lines.length >= 40 ? null : _add,
          icon: const Icon(Icons.add),
          label: Text(l.addExercise),
        ),
      ],
      save: () async {
        if (_lines.isEmpty) {
          throw const AccountFailure('invalidWorkoutPrescription');
        }
        await widget.repository.publishTemplate(
          widget.org,
          widget.publication,
          _title.text,
          _notes.text,
          _lines
              .map(
                (row) => api.PrescriptionInput(
                  exerciseId: row.id,
                  sets: row.sets,
                  target: row.target,
                  unit: row.unit,
                  restSeconds: row.rest,
                ),
              )
              .toList(),
        );
        return true;
      },
    );
  }
}

final class _Draft {
  _Draft(
    this.id,
    this.name, {
    this.sets = 3,
    this.target = 10,
    this.unit = 'reps',
    this.rest = 30,
  });
  final UuidValue id;
  final String name;
  int sets, target, rest;
  String unit;
}

class _PrescriptionEditor extends StatefulWidget {
  const _PrescriptionEditor({
    required this.line,
    required this.busy,
    required this.remove,
    required this.moveUp,
    super.key,
  });
  final _Draft line;
  final bool busy;
  final VoidCallback remove;
  final VoidCallback? moveUp;

  @override
  State<_PrescriptionEditor> createState() => _PrescriptionEditorState();
}

class _PrescriptionEditorState extends State<_PrescriptionEditor> {
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final line = widget.line;
    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  line.name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              if (widget.moveUp != null)
                IconButton(
                  tooltip: WidgetsLocalizations.of(context).reorderItemUp,
                  onPressed: widget.busy ? null : widget.moveUp,
                  icon: const Icon(Icons.arrow_upward),
                ),
              IconButton(
                tooltip: l.removeTrainingItem,
                onPressed: widget.busy ? null : widget.remove,
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          DropdownButtonFormField<String>(
            initialValue: line.unit,
            isExpanded: true,
            decoration: InputDecoration(labelText: l.workoutUnit),
            items: [
              DropdownMenuItem(value: 'reps', child: Text(l.repetitions)),
              DropdownMenuItem(value: 'seconds', child: Text(l.seconds)),
            ],
            onChanged: widget.busy
                ? null
                : (value) => setState(() => line.unit = value ?? 'reps'),
          ),
          const SizedBox(height: 8),
          _number(
            l.workoutSetsLabel,
            line.sets,
            1,
            30,
            (value) => line.sets = value,
          ),
          _number(
            l.workoutTargetLabel,
            line.target,
            1,
            line.unit == 'seconds' ? 3600 : 500,
            (value) => line.target = value,
          ),
          _number(
            l.workoutRestSeconds,
            line.rest,
            0,
            900,
            (value) => line.rest = value,
          ),
        ],
      ),
    );
  }

  Widget _number(
    String label,
    int initial,
    int min,
    int max,
    ValueChanged<int> change,
  ) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: TextFormField(
      initialValue: initial.toString(),
      keyboardType: TextInputType.number,
      enabled: !widget.busy,
      decoration: InputDecoration(labelText: label, helperText: '$min–$max'),
      validator: (value) => rangeTrainingValue(context, value, min, max),
      onChanged: (value) => change(int.tryParse(value.trim()) ?? -1),
    ),
  );
}
