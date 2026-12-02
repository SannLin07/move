import 'dart:async';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../workouts/workout.dart';
import '../workouts/workout_controller.dart';
import 'design.dart';

Future<void> openSession(
  BuildContext context,
  WorkoutController controller,
  String id,
) => Navigator.of(context).push<void>(
  MaterialPageRoute(
    builder: (_) => WorkoutSession(controller: controller, id: id),
  ),
);

Future<void> openTutorial(BuildContext context, Uri tutorial) async {
  try {
    if (await launchUrl(tutorial, mode: LaunchMode.externalApplication)) {
      return;
    }
  } on Exception catch (failure) {
    debugPrint('Tutorial launch failed (${failure.runtimeType}).');
  }
  if (context.mounted) {
    showNotice(context, 'Could not open the YouTube tutorial.');
  }
}

class WorkoutSession extends StatefulWidget {
  const WorkoutSession({required this.controller, required this.id, super.key});
  final WorkoutController controller;
  final String id;

  @override
  State<WorkoutSession> createState() => _WorkoutSessionState();
}

class _WorkoutSessionState extends State<WorkoutSession> {
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  int _secondsLeft(DateTime? until, DateTime now) => until == null
      ? 0
      : ((until.difference(now).inMilliseconds + 999) ~/ 1000).clamp(0, 86400);

  String _clock(int seconds) =>
      '${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';

  Future<void> _finish(Workout workout) async {
    if (!workout.allSetsDone) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('End this workout?'),
          content: Text(
            workout.setsDone == 0
                ? 'No sets were logged. This workout will be marked skipped.'
                : 'Your logged sets will be saved and this workout will be marked partial.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Keep going'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('End workout'),
            ),
          ],
        ),
      );
      if (!mounted || confirmed != true) {
        return;
      }
    }
    await widget.controller.finish(workout.id);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.controller,
    builder: (context, _) {
      final workout = widget.controller.byId(widget.id);
      return Scaffold(
        appBar: AppBar(title: const Text('Workout session')),
        body: workout == null
            ? const Center(child: Text('This workout is unavailable.'))
            : workout.status == WorkoutStatus.inProgress
            ? _activeSession(context, workout)
            : _summary(context, workout),
      );
    },
  );

  Widget _activeSession(BuildContext context, Workout workout) {
    final controller = widget.controller;
    final now = controller.now;
    final index = workout.nextExercise;
    final done = workout.setsDone;
    final total = workout.totalSets;
    final rest = _secondsLeft(workout.restUntil, now);
    final started = workout.startedAt;
    final elapsed = started == null
        ? 0
        : now.difference(started).inSeconds.clamp(0, 86400);
    return PageBody(
      children: [
        Text(workout.title, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 10),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const StatusLabel(WorkoutStatus.inProgress),
            Text('$done of $total sets · ${_clock(elapsed)} elapsed'),
          ],
        ),
        const SizedBox(height: 12),
        LinearProgressIndicator(
          value: total == 0 ? 0 : done / total,
          borderRadius: BorderRadius.circular(10),
          minHeight: 8,
          backgroundColor: sage,
          semanticsLabel: 'Workout progress, $done of $total sets logged',
        ),
        const SizedBox(height: 22),
        if (index != null) _currentExercise(context, workout, index, rest),
        if (index == null)
          const Panel(
            color: sage,
            child: Row(
              children: [
                Icon(Icons.check_circle_outline, color: forest),
                SizedBox(width: 12),
                Expanded(
                  child: Text('All sets logged. Finish to save your workout.'),
                ),
              ],
            ),
          ),
        if (controller.error case final String message) InlineError(message),
        const SizedBox(height: 16),
        if (workout.tutorial case final Uri tutorial)
          OutlinedButton.icon(
            onPressed: () => openTutorial(context, tutorial),
            icon: const Icon(Icons.play_circle_outline),
            label: const Text('Open YouTube tutorial'),
          ),
        const SizedBox(height: 18),
        const SectionTitle('Exercise list'),
        const SizedBox(height: 8),
        for (final entry in workout.exercises.indexed)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(
              workout.loggedSets[entry.$1] == entry.$2.sets
                  ? Icons.check_circle
                  : Icons.circle_outlined,
              color: forest,
            ),
            title: Text(entry.$2.name),
            subtitle: Text(entry.$2.prescription),
            trailing: Text('${workout.loggedSets[entry.$1]}/${entry.$2.sets}'),
          ),
        const SizedBox(height: 16),
        if (workout.allSetsDone)
          FilledButton.icon(
            onPressed: controller.busy ? null : () => _finish(workout),
            icon: const Icon(Icons.check),
            label: const Text('Finish workout'),
          )
        else
          OutlinedButton(
            onPressed: controller.busy ? null : () => _finish(workout),
            child: const Text('End workout early'),
          ),
      ],
    );
  }

  Widget _currentExercise(
    BuildContext context,
    Workout workout,
    int index,
    int rest,
  ) {
    final controller = widget.controller;
    final exercise = workout.exercises[index];
    final logged = workout.loggedSets[index];
    final isTimed = exercise.unit == ExerciseUnit.seconds;
    final timerStarted = isTimed && workout.setUntil != null;
    final time = timerStarted
        ? _secondsLeft(workout.setUntil, controller.now)
        : exercise.target;
    return Panel(
      color: rest > 0 ? sage : paper,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (rest > 0) ...[
            const Text(
              'Rest timer',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            Text(_clock(rest), style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 8),
            Text('Next up · ${exercise.name}'),
            const SizedBox(height: 14),
            OutlinedButton(
              onPressed: controller.busy
                  ? null
                  : () async {
                      await controller.skipRest(workout.id);
                    },
              child: const Text('Skip rest'),
            ),
          ] else ...[
            Text(
              'Set ${logged + 1} of ${exercise.sets}',
              style: const TextStyle(color: muted, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              exercise.name,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              isTimed ? _clock(time) : '${exercise.target} reps',
              style: Theme.of(context).textTheme.displaySmall,
            ),
            const SizedBox(height: 14),
            if (isTimed && !timerStarted)
              FilledButton.icon(
                onPressed: controller.busy
                    ? null
                    : () async {
                        await controller.startSetTimer(
                          workout.id,
                          index,
                          logged,
                        );
                      },
                icon: const Icon(Icons.timer_outlined),
                label: const Text('Start set timer'),
              )
            else
              FilledButton.icon(
                onPressed: controller.busy || (timerStarted && time > 0)
                    ? null
                    : () async {
                        await controller.logSet(workout.id, index, logged);
                      },
                icon: const Icon(Icons.check),
                label: Text(
                  timerStarted && time > 0 ? 'Timer running' : 'Log set',
                ),
              ),
          ],
        ],
      ),
    );
  }

  Widget _summary(BuildContext context, Workout workout) => PageBody(
    children: [
      Panel(
        color: sage,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const IconTile(Icons.emoji_events_outlined, background: lime),
            const SizedBox(height: 14),
            Text(
              workout.title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 10),
            StatusLabel(workout.status),
            const SizedBox(height: 10),
            Text('${workout.setsDone} of ${workout.totalSets} sets logged'),
          ],
        ),
      ),
      const SizedBox(height: 18),
      FilledButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Back to MOVE.'),
      ),
    ],
  );
}
