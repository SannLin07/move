import 'package:flutter/material.dart';
import 'package:move_client/move_client.dart' as api;
import 'package:uuid/uuid.dart';

import '../../../app/bootstrap/server_client.dart';
import '../../../l10n/localization.dart';
import '../../../ui/design.dart';
import '../../account/domain/account.dart';
import '../data/team_training_repository.dart';
import 'training_components.dart';

class PlanEditor extends StatefulWidget {
  const PlanEditor(
    this.org,
    this.repository, {
    this.publication,
    this.initial,
    super.key,
  });
  final String org;
  final TeamTrainingRepository repository;
  final api.WorkoutPublication? publication;
  final api.PlanRevision? initial;

  @override
  State<PlanEditor> createState() => _PlanEditorState();
}

class _PlanEditorState extends State<PlanEditor> {
  late final _title = TextEditingController(text: widget.initial?.title);
  late final _notes = TextEditingController(text: widget.initial?.notes);
  late final _slots = [...?widget.initial?.slots];

  @override
  void dispose() {
    _title.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<api.WorkoutPublication?> _template() => chooseTrainingItem(
    context,
    context.l10n.chooseTemplate,
    (offset) => widget.repository.templates(widget.org, offset),
    (row) => row.title,
    subtitle: (row) => publicationVersion(context, row.version),
  );

  Future<void> _add({bool rest = false}) async {
    final restTitle = context.l10n.restDayLabel;
    final selected = rest ? null : await _template();
    if (!mounted || (!rest && selected == null)) return;
    final last = _slots.isEmpty
        ? -1
        : _slots.map((slot) => slot.dayOffset).reduce((a, b) => a > b ? a : b);
    setState(
      () => _slots.add(
        api.PlanSlot(
          slotId: uuid(const Uuid().v4()),
          dayOffset: (last + 1).clamp(0, 365),
          templateVersionId: selected?.versionId,
          title: selected?.title ?? restTitle,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return TrainingForm(
      title: widget.initial == null ? l.newWorkoutPlan : l.editVersion,
      action: l.publishVersion,
      fields: (busy) => [
        TextFormField(
          controller: _title,
          enabled: !busy,
          maxLength: 80,
          decoration: InputDecoration(labelText: l.workoutTitle),
          validator: (value) => requiredTrainingText(context, value),
        ),
        TextFormField(
          controller: _notes,
          enabled: !busy,
          maxLength: 2000,
          maxLines: 3,
          decoration: InputDecoration(labelText: l.workoutNotes),
        ),
        for (final (index, slot) in _slots.indexed)
          _SlotEditor(
            slot,
            key: ValueKey(slot.slotId),
            busy: busy,
            onDay: (value) =>
                _slots[index] = _slots[index].copyWith(dayOffset: value),
            remove: () => setState(() => _slots.removeAt(index)),
            replace: slot.templateVersionId == null
                ? null
                : () async {
                    final selected = await _template();
                    if (!mounted ||
                        selected == null ||
                        index >= _slots.length ||
                        _slots[index].slotId != slot.slotId) {
                      return;
                    }
                    setState(() {
                      _slots[index] = _slots[index].copyWith(
                        templateVersionId: selected.versionId,
                        title: selected.title,
                      );
                    });
                  },
          ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton(
              onPressed: busy || _slots.length >= 60 ? null : () => _add(),
              child: Text(l.addTrainingDay),
            ),
            OutlinedButton(
              onPressed: busy || _slots.length >= 60
                  ? null
                  : () => _add(rest: true),
              child: Text(l.addRestDay),
            ),
          ],
        ),
      ],
      save: () async {
        if (_slots.isEmpty) throw const AccountFailure('invalidPlanSlots');
        await widget.repository.publishPlan(
          widget.org,
          widget.publication,
          _title.text,
          _notes.text,
          _slots,
        );
        return true;
      },
    );
  }
}

class _SlotEditor extends StatelessWidget {
  const _SlotEditor(
    this.slot, {
    required this.busy,
    required this.remove,
    required this.onDay,
    this.replace,
    super.key,
  });
  final api.PlanSlot slot;
  final bool busy;
  final VoidCallback remove;
  final VoidCallback? replace;
  final ValueChanged<int> onDay;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  slot.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              IconButton(
                tooltip: l.removeTrainingItem,
                onPressed: busy ? null : remove,
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          TextFormField(
            initialValue: (slot.dayOffset + 1).toString(),
            enabled: !busy,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: l.programDay,
              helperText: '1–366',
            ),
            validator: (value) => rangeTrainingValue(context, value, 1, 366),
            onChanged: (value) => onDay((int.tryParse(value.trim()) ?? 0) - 1),
          ),
          if (replace != null)
            TextButton(
              onPressed: busy ? null : replace,
              child: Text(l.chooseTemplate),
            ),
        ],
      ),
    );
  }
}
