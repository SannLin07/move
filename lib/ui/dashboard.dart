import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../assistant/workout_assistant.dart';
import '../workouts/workout.dart';
import '../workouts/workout_controller.dart';
import '../workouts/workout_store.dart';
import '../l10n/localization.dart';
import 'design.dart';
import 'facebook_entry.dart';
import 'planner.dart';
import 'workout_session.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({
    required this.controller,
    required this.assistant,
    required this.onProgress,
    super.key,
  });

  final WorkoutController controller;
  final WorkoutAssistant assistant;
  final VoidCallback onProgress;

  @override
  Widget build(BuildContext context) {
    final today = controller.now;
    final active = controller.active;
    final todaysWorkouts = controller.workouts
        .where((workout) => workout.day == dayKey(today))
        .toList();
    final featured =
        active ??
        todaysWorkouts
            .where((workout) => workout.status == WorkoutStatus.scheduled)
            .firstOrNull ??
        todaysWorkouts
            .where((workout) => workout.status == WorkoutStatus.restDay)
            .firstOrNull;
    final other = todaysWorkouts
        .where((workout) => workout.id != featured?.id)
        .toList();
    final intro = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          DateFormat('EEEE, MMMM d').format(today),
          style: const TextStyle(
            color: forest,
            fontWeight: FontWeight.w700,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 5),
        Text('Today', style: Theme.of(context).textTheme.displaySmall),
        const SizedBox(height: 18),
        _WorkoutHero(controller: controller, workout: featured),
        const SizedBox(height: 14),
        WeekPanel(controller: controller, onProgress: onProgress),
        if (other.isNotEmpty) ...[
          const SizedBox(height: 18),
          const SectionTitle('Today’s plan'),
          const SizedBox(height: 8),
          for (final workout in other)
            WorkoutListItem(
              workout: workout,
              onTap: () => openWorkoutDetails(context, controller, workout),
            ),
        ],
      ],
    );
    return PageBody(
      maxWidth: 1080,
      children: [
        LayoutBuilder(
          builder: (context, dimensions) {
            final entry = FacebookEntry(
              controller: controller,
              assistant: assistant,
            );
            final wide = dimensions.maxWidth >= 790;
            return Flex(
              direction: wide ? Axis.horizontal : Axis.vertical,
              crossAxisAlignment: wide
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.stretch,
              children: [
                Flexible(flex: wide ? 11 : 0, fit: FlexFit.tight, child: intro),
                SizedBox(width: wide ? 22 : 0, height: wide ? 0 : 18),
                Flexible(flex: wide ? 9 : 0, fit: FlexFit.tight, child: entry),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _WorkoutHero extends StatelessWidget {
  const _WorkoutHero({required this.controller, required this.workout});

  final WorkoutController controller;
  final Workout? workout;

  Future<void> _start(BuildContext context) async {
    final selected = workout;
    final started = selected == null
        ? await controller.startStarter()
        : await controller.start(selected.id);
    if (!context.mounted) {
      return;
    }
    if ((started, controller.active) case (true, final Workout active)) {
      await openSession(context, controller, active.id);
    } else if (controller.error case final String message) {
      showNotice(context, message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final selected = workout;
    final isRest = selected?.status == WorkoutStatus.restDay;
    final inProgress = selected?.status == WorkoutStatus.inProgress;
    final exercises = selected?.exercises ?? starterExercises;
    final title = selected?.title ?? 'Full-body foundation';
    final label = selected == null
        ? 'STARTER WORKOUT'
        : selected.status.label.toUpperCase();
    return LayoutBuilder(
      builder: (context, dimensions) {
        final visual =
            !isRest &&
            dimensions.maxWidth > 286 &&
            MediaQuery.textScalerOf(context).scale(16) <= 22;
        return ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: ColoredBox(
            color: const Color(0xFFDDE8D7),
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                if (visual)
                  Positioned.fill(
                    child: ExcludeSemantics(
                      child: Image.asset(
                        'assets/workout-hero.jpg',
                        fit: BoxFit.cover,
                        alignment: const Alignment(0.72, 0),
                      ),
                    ),
                  ),
                if (visual)
                  const Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFFF0F3E5),
                            Color(0xFFE9EDDF),
                            Color(0x00E9EDDF),
                          ],
                          stops: [0, 0.46, 0.82],
                        ),
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: visual
                          ? dimensions.maxWidth * 0.64
                          : dimensions.maxWidth,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          label,
                          style: const TextStyle(
                            color: forest,
                            fontSize: 11,
                            letterSpacing: 1,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          title,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          isRest
                              ? 'Recovery day'
                              : '${exercises.length} exercises · ${exercises.fold(0, (value, exercise) => value + exercise.sets)} sets',
                          style: const TextStyle(
                            color: muted,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (isRest)
                          OutlinedButton.icon(
                            onPressed: () => openWorkoutDetails(
                              context,
                              controller,
                              selected!,
                            ),
                            icon: const Icon(Icons.spa_outlined),
                            label: const Text('View rest day'),
                          )
                        else
                          FilledButton.icon(
                            onPressed: controller.busy
                                ? null
                                : () => _start(context),
                            icon: const Icon(Icons.play_arrow_rounded),
                            label: Text(
                              inProgress ? 'Resume workout' : 'Start workout',
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class DataSettings extends StatelessWidget {
  const DataSettings({required this.controller, this.device, super.key});
  final WorkoutController controller;
  final SqliteWorkoutStore? device;

  Future<void> _clear(BuildContext context) async {
    final decision = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete workout data?'),
        content: const Text(
          'Saved guest workouts and their local history will be deleted permanently.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete data'),
          ),
        ],
      ),
    );
    if (decision == true && context.mounted) {
      final deleted = await controller.clear();
      if (context.mounted) {
        showNotice(
          context,
          deleted
              ? 'Workout data deleted.'
              : controller.error ?? 'Could not delete workout data.',
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Settings')),
    body: ListenableBuilder(
      listenable: controller,
      builder: (context, _) => PageBody(
        children: [
          const Panel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionTitle('Workout data'),
                SizedBox(height: 8),
                Text(
                  'Your plan and history are stored on this device. The local workout preview processes pasted text on your device.',
                ),
              ],
            ),
          ),
          if (device case final SqliteWorkoutStore local)
            FutureBuilder<int>(
              future: local.quarantinedCount(),
              builder: (context, snapshot) {
                if ((snapshot.data ?? 0) == 0) return const SizedBox.shrink();
                final l = context.l10n;
                return Panel(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.deviceRecordsNeedReview),
                      TextButton(
                        onPressed: () async {
                          try {
                            final records = await local
                                .exportQuarantinedRecords();
                            await Clipboard.setData(
                              ClipboardData(text: records),
                            );
                            if (context.mounted) showNotice(context, l.copied);
                          } on Exception {
                            if (context.mounted) {
                              showNotice(context, l.requestFailed);
                            }
                          }
                        },
                        child: Text(l.copyRecovery),
                      ),
                    ],
                  ),
                );
              },
            ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: controller.busy || controller.workouts.isEmpty
                ? null
                : () => _clear(context),
            icon: const Icon(Icons.delete_outline),
            label: const Text('Delete workout data'),
          ),
        ],
      ),
    ),
  );
}
