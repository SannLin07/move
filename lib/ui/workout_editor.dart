import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../assistant/proposal_summary.dart';
import '../assistant/workout_assistant.dart';
import '../workouts/workout.dart';
import '../workouts/workout_controller.dart';
import 'design.dart';

Future<bool?> openWorkoutEditor(
  BuildContext context,
  WorkoutController controller, {
  Workout? existing,
  WorkoutProposal? proposal,
  Uri? tutorial,
  String? sourceText,
}) => Navigator.of(context).push<bool>(
  MaterialPageRoute(
    builder: (_) => WorkoutEditor(
      controller: controller,
      existing: existing,
      proposal: proposal,
      tutorial: tutorial,
      sourceText: sourceText,
    ),
  ),
);

class WorkoutEditor extends StatefulWidget {
  const WorkoutEditor({
    required this.controller,
    this.existing,
    this.proposal,
    this.tutorial,
    this.sourceText,
    super.key,
  });

  final WorkoutController controller;
  final Workout? existing;
  final WorkoutProposal? proposal;
  final Uri? tutorial;
  final String? sourceText;

  @override
  State<WorkoutEditor> createState() => _WorkoutEditorState();
}

class _WorkoutEditorState extends State<WorkoutEditor> {
  final _form = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _link;
  late final List<_ExerciseFields> _exercises;
  late DateTime _date;
  late bool _restDay;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _title = TextEditingController(
      text: existing?.title ?? widget.proposal?.title,
    );
    _link = TextEditingController(
      text: (existing?.tutorial ?? widget.tutorial)?.toString(),
    );
    final today = calendarDay(widget.controller.now);
    _date = existing != null && !existing.date.isBefore(today)
        ? existing.date
        : today;
    _restDay = existing?.status == WorkoutStatus.restDay;
    _exercises = [
      for (final exercise
          in existing?.exercises ??
              widget.proposal?.exercises ??
              const <Exercise>[])
        _ExerciseFields(exercise),
    ];
    if (_exercises.isEmpty && !_restDay) {
      _exercises.add(_ExerciseFields());
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _link.dispose();
    for (final exercise in _exercises) {
      exercise.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving || !(_form.currentState?.validate() ?? false)) {
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    final saved = await widget.controller.save(
      WorkoutDraft(
        title: _title.text,
        date: _date,
        exercises: _restDay
            ? []
            : _exercises.map((item) => item.exercise).toList(),
        tutorial: _restDay ? null : youtubeUri(_link.text),
        isRestDay: _restDay,
      ),
      editId: widget.existing?.id,
      expected: widget.existing,
    );
    if (!mounted) {
      return;
    }
    setState(() {
      _saving = false;
      _error = saved ? null : widget.controller.error ?? 'Try saving again.';
    });
    if (saved) {
      Navigator.of(context).pop(true);
    }
  }

  Future<void> _pickDate() async {
    final picked = await chooseWorkoutDate(
      context,
      widget.controller.now,
      _date,
    );
    if (mounted && picked != null) {
      setState(() => _date = picked);
    }
  }

  void _remove(_ExerciseFields item) {
    setState(() => _exercises.remove(item));
    WidgetsBinding.instance.addPostFrameCallback((_) => item.dispose());
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: Scaffold(
      appBar: AppBar(
        title: Text(switch ((widget.proposal, widget.existing)) {
          (WorkoutProposal(), _) => 'Review workout',
          (_, Workout()) => 'Edit workout',
          _ => 'Plan a workout',
        }),
      ),
      body: Form(
        key: _form,
        child: PageBody(
          children: [
            if (widget.proposal case final WorkoutProposal proposal) ...[
              Panel(
                color: sage,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.auto_awesome_rounded,
                          color: forest,
                          size: 18,
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Workout suggestions',
                            style: TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ProposalSummary(proposal: proposal),
                  ],
                ),
              ),
              if (widget.sourceText case final String source)
                ExpansionTile(
                  title: const Text('Original Facebook content'),
                  tilePadding: const EdgeInsets.symmetric(horizontal: 8),
                  childrenPadding: const EdgeInsets.only(
                    left: 8,
                    right: 8,
                    bottom: 12,
                  ),
                  expandedAlignment: Alignment.centerLeft,
                  children: [SelectableText(source)],
                ),
              const SizedBox(height: 18),
            ],
            TextFormField(
              controller: _title,
              enabled: !_saving,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.next,
              validator: (value) => _requiredName(value, 'a workout name'),
              decoration: const InputDecoration(
                labelText: 'Workout name',
                hintText: 'Full-body strength',
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _saving ? null : _pickDate,
              icon: const Icon(Icons.calendar_today_outlined),
              label: Text('Scheduled for ${readableDate(_date)}'),
            ),
            if (widget.proposal == null)
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Rest day'),
                subtitle: const Text('Plan a recovery day'),
                value: _restDay,
                onChanged: _saving
                    ? null
                    : (value) => setState(() {
                        _restDay = value;
                        if (!value && _exercises.isEmpty) {
                          _exercises.add(_ExerciseFields());
                        }
                        if (value && _title.text.trim().isEmpty) {
                          _title.text = 'Rest day';
                        } else if (!value && _title.text == 'Rest day') {
                          _title.clear();
                        }
                      }),
              ),
            if (!_restDay) ...[
              const SizedBox(height: 16),
              const SectionTitle('Exercises'),
              const SizedBox(height: 10),
              for (final entry in _exercises.indexed)
                Padding(
                  key: ObjectKey(entry.$2),
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _ExerciseEditor(
                    fields: entry.$2,
                    number: entry.$1 + 1,
                    enabled: !_saving,
                    remove: _exercises.length > 1
                        ? () => _remove(entry.$2)
                        : null,
                  ),
                ),
              OutlinedButton.icon(
                onPressed: _saving || _exercises.length >= 40
                    ? null
                    : () => setState(() => _exercises.add(_ExerciseFields())),
                icon: const Icon(Icons.add),
                label: const Text('Add exercise'),
              ),
              const SizedBox(height: 18),
              TextFormField(
                controller: _link,
                enabled: !_saving,
                keyboardType: TextInputType.url,
                decoration: const InputDecoration(
                  labelText: 'YouTube tutorial (optional)',
                  hintText: 'https://www.youtube.com/watch?v=…',
                ),
                validator: validateTutorial,
              ),
            ],
            const SizedBox(height: 20),
            if (_error case final String message) InlineError(message),
            FilledButton.icon(
              onPressed: _saving ? null : _save,
              icon: Icon(
                widget.existing == null ? Icons.event_available : Icons.check,
              ),
              label: Text(_saving ? 'Saving…' : 'Save to workout plan'),
            ),
          ],
        ),
      ),
    ),
  );
}

Future<DateTime?> chooseWorkoutDate(
  BuildContext context,
  DateTime now,
  DateTime initial,
) {
  final today = calendarDay(now);
  final last = DateTime(today.year + 5, today.month, today.day);
  return showDatePicker(
    context: context,
    firstDate: today,
    currentDate: today,
    initialDate: initial.isBefore(today)
        ? today
        : initial.isAfter(last)
        ? last
        : initial,
    lastDate: last,
  );
}

String? validateTutorial(String? value) =>
    value == null || value.trim().isEmpty || youtubeUri(value) != null
    ? null
    : 'Enter a valid HTTPS YouTube video URL.';

String? _requiredName(String? value, String description) =>
    value == null || value.trim().isEmpty || value.trim().length > 80
    ? 'Enter $description up to 80 characters.'
    : null;

class _ExerciseFields {
  _ExerciseFields([Exercise? exercise])
    : name = TextEditingController(text: exercise?.name),
      sets = TextEditingController(text: (exercise?.sets ?? 3).toString()),
      target = TextEditingController(text: (exercise?.target ?? 10).toString()),
      rest = TextEditingController(
        text: (exercise?.restSeconds ?? 30).toString(),
      ),
      unit = exercise?.unit ?? ExerciseUnit.reps;

  final TextEditingController name;
  final TextEditingController sets;
  final TextEditingController target;
  final TextEditingController rest;
  ExerciseUnit unit;

  Exercise get exercise => Exercise(
    name: name.text.trim(),
    sets: int.parse(sets.text),
    target: int.parse(target.text),
    restSeconds: int.parse(rest.text),
    unit: unit,
  );

  void dispose() {
    name.dispose();
    sets.dispose();
    target.dispose();
    rest.dispose();
  }
}

class _ExerciseEditor extends StatefulWidget {
  const _ExerciseEditor({
    required this.fields,
    required this.number,
    required this.enabled,
    this.remove,
  });
  final _ExerciseFields fields;
  final int number;
  final bool enabled;
  final VoidCallback? remove;

  @override
  State<_ExerciseEditor> createState() => _ExerciseEditorState();
}

class _ExerciseEditorState extends State<_ExerciseEditor> {
  @override
  Widget build(BuildContext context) => Panel(
    padding: const EdgeInsets.all(14),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Exercise ${widget.number}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            if (widget.remove != null)
              IconButton(
                tooltip: 'Remove exercise ${widget.number}',
                onPressed: widget.enabled ? widget.remove : null,
                icon: const Icon(Icons.delete_outline),
              ),
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: widget.fields.name,
          enabled: widget.enabled,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.next,
          validator: (value) => _requiredName(value, 'an exercise name'),
          decoration: const InputDecoration(
            labelText: 'Exercise name',
            hintText: 'Bodyweight squat',
          ),
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = (constraints.maxWidth - 10) / 2;
            return Wrap(
              spacing: 10,
              runSpacing: 12,
              children: [
                SizedBox(
                  width: width,
                  child: _number(widget.fields.sets, 'Sets', 1, 30),
                ),
                SizedBox(
                  width: width,
                  child: _number(
                    widget.fields.target,
                    widget.fields.unit == ExerciseUnit.reps
                        ? 'Reps per set'
                        : 'Seconds per set',
                    1,
                    Exercise.maxTarget(widget.fields.unit),
                  ),
                ),
                SizedBox(
                  width: width,
                  child: DropdownButtonFormField<ExerciseUnit>(
                    initialValue: widget.fields.unit,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Count by'),
                    items: const [
                      DropdownMenuItem(
                        value: ExerciseUnit.reps,
                        child: Text('Reps'),
                      ),
                      DropdownMenuItem(
                        value: ExerciseUnit.seconds,
                        child: Text('Time'),
                      ),
                    ],
                    onChanged: widget.enabled
                        ? (unit) {
                            if (unit != null) {
                              setState(() => widget.fields.unit = unit);
                            }
                          }
                        : null,
                  ),
                ),
                SizedBox(
                  width: width,
                  child: _number(widget.fields.rest, 'Rest (sec)', 0, 900),
                ),
              ],
            );
          },
        ),
      ],
    ),
  );

  Widget _number(TextEditingController field, String label, int min, int max) =>
      TextFormField(
        controller: field,
        enabled: widget.enabled,
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.next,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(4),
        ],
        decoration: InputDecoration(labelText: label),
        validator: (value) {
          final normalized = int.tryParse(value ?? '');
          return normalized == null || normalized < min || normalized > max
              ? 'Use $min–$max'
              : null;
        },
      );
}
