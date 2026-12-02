import 'package:flutter/material.dart';
import 'package:move_client/move_client.dart' as api;
import 'package:url_launcher/url_launcher.dart';

import '../../../app/presentation/platform_widgets.dart';
import '../../../l10n/localization.dart';
import '../../../ui/design.dart';
import '../../personal_sync/domain/personal_clock.dart';

Future<T?> openTrainingPage<T>(BuildContext context, Widget page) =>
    Navigator.of(context).push<T>(MaterialPageRoute(builder: (_) => page));

Future<T?> chooseTrainingItem<T>(
  BuildContext context,
  String title,
  Future<List<T>> Function(int) load,
  String Function(T) label, {
  String Function(T)? subtitle,
  String? clearLabel,
  T? clearValue,
}) => showDialog<T>(
  context: context,
  builder: (dialog) => AlertDialog(
    title: Text(title),
    content: SizedBox(
      width: 520,
      height: 380,
      child: ListView(
        children: [
          if (clearLabel != null)
            ListTile(
              title: Text(clearLabel),
              onTap: () => Navigator.pop(dialog, clearValue),
            ),
          PagedRows<T>(
            load: load,
            empty: dialog.l10n.trainingEmpty,
            row: (item) => ListTile(
              title: Text(label(item)),
              subtitle: subtitle == null ? null : Text(subtitle(item)),
              onTap: () => Navigator.pop(dialog, item),
            ),
          ),
        ],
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

class TrainingForm extends StatefulWidget {
  const TrainingForm({
    required this.title,
    required this.action,
    required this.fields,
    required this.save,
    super.key,
  });

  final String title;
  final String action;
  final List<Widget> Function(bool busy) fields;
  final Future<bool> Function() save;

  @override
  State<TrainingForm> createState() => _TrainingFormState();
}

class _TrainingFormState extends State<TrainingForm> {
  final _form = GlobalKey<FormState>();
  bool _busy = false;
  String? _error;

  Future<void> _submit() async {
    if (_busy || !_form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final complete = await widget.save();
      if (mounted && complete) Navigator.pop(context, true);
    } on Exception catch (error) {
      if (mounted) {
        setState(
          () => _error =
              failureText(context, error),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.title)),
    body: Form(
      key: _form,
      child: PageBody(
        children: [
          ...widget.fields(_busy),
          if (_error case final String message) InlineError(message),
          if (_busy) const LoadingPanel(),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _busy ? null : _submit,
            child: Text(widget.action),
          ),
        ],
      ),
    ),
  );
}

String? requiredTrainingText(BuildContext context, String? input) =>
    input?.trim().isNotEmpty == true ? null : context.l10n.requiredField;

String? rangeTrainingValue(
  BuildContext context,
  String? input,
  int min,
  int max,
) {
  final value = int.tryParse(input?.trim() ?? '');
  return value != null && value >= min && value <= max
      ? null
      : context.l10n.validNumber;
}

String trainingDate(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

DateTime trainingToday(String zone) {
  final now = personalClock(zone)();
  return DateTime(now.year, now.month, now.day);
}

Future<DateTime?> chooseTrainingDate(
  BuildContext context,
  String zone, {
  DateTime? initial,
}) {
  final today = trainingToday(zone);
  return showDatePicker(
    context: context,
    initialDate: initial != null && !initial.isBefore(today) ? initial : today,
    firstDate: today,
    lastDate: DateTime(2198, 12, 31),
  );
}

String trainingStatus(BuildContext context, String status) => switch (status) {
  'scheduled' => context.l10n.trainingScheduled,
  'inProgress' => context.l10n.trainingInProgress,
  'completed' => context.l10n.trainingCompleted,
  'partial' => context.l10n.trainingPartial,
  'skipped' => context.l10n.trainingSkipped,
  'missed' => context.l10n.trainingMissed,
  'restDay' => context.l10n.restDayLabel,
  _ => status,
};

String publicationVersion(BuildContext context, int version) =>
    '${context.l10n.versionNumber} $version';

class PrescriptionCard extends StatelessWidget {
  const PrescriptionCard(this.line, {super.key});
  final api.PrescriptionView line;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(line.name, style: Theme.of(context).textTheme.titleMedium),
          Text(
            '${l.workoutSetsLabel} ${line.sets} × ${line.target} ${line.unit == 'seconds' ? l.seconds : l.repetitions}'
            ' · ${l.workoutRestSeconds} ${line.restSeconds}',
          ),
          ExerciseInformation(
            instructions: line.instructions,
            equipment: line.equipment,
            media: line.mediaUrl,
          ),
        ],
      ),
    );
  }
}

class ExerciseInformation extends StatelessWidget {
  const ExerciseInformation({
    required this.instructions,
    required this.equipment,
    required this.media,
    super.key,
  });
  final String instructions, equipment;
  final String? media;

  Future<void> _open(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null && uri.scheme == 'https') {
      try {
        if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
      } on Exception {
        if (!context.mounted) return;
      }
    }
    if (context.mounted) showNotice(context, context.l10n.mediaUnavailable);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (instructions.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            l.exerciseInstructions,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          Text(instructions),
        ],
        if (equipment.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            l.exerciseEquipment,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          Text(equipment),
        ],
        if (media case final String url)
          TextButton.icon(
            onPressed: () => _open(context, url),
            icon: const Icon(Icons.open_in_new),
            label: Text(l.openExerciseMedia),
          ),
      ],
    );
  }
}
