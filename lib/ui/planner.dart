import 'package:flutter/material.dart';

import '../workouts/workout.dart';
import '../workouts/workout_controller.dart';
import 'design.dart';
import 'workout_editor.dart';
import 'workout_session.dart';

class Planner extends StatelessWidget {
  const Planner({required this.controller, super.key});
  final WorkoutController controller;

  @override
  Widget build(BuildContext context) {
    final planned = controller.workouts
        .where(
          (workout) =>
              !workout.status.isHistory &&
              (workout.day.compareTo(dayKey(controller.now)) >= 0 ||
                  workout.status == WorkoutStatus.inProgress),
        )
        .toList();
    return PageBody(
      children: [
        Text('Workout plan', style: Theme.of(context).textTheme.displaySmall),
        const SizedBox(height: 6),
        const Text(
          'Schedule training sessions and recovery days.',
          style: TextStyle(color: muted),
        ),
        const SizedBox(height: 18),
        Align(
          alignment: Alignment.centerLeft,
          child: FilledButton.icon(
            onPressed: controller.busy
                ? null
                : () => openWorkoutEditor(context, controller),
            icon: const Icon(Icons.add),
            label: const Text('Plan a workout'),
          ),
        ),
        const SizedBox(height: 22),
        const SectionTitle('Upcoming'),
        const SizedBox(height: 10),
        if (planned.isEmpty)
          const Panel(
            child: Text(
              'Your plan is open. Add a workout or schedule a rest day.',
            ),
          ),
        for (final workout in planned)
          WorkoutListItem(
            workout: workout,
            onTap: () => openWorkoutDetails(context, controller, workout),
          ),
      ],
    );
  }
}

class ProgressPage extends StatelessWidget {
  const ProgressPage({required this.controller, super.key});
  final WorkoutController controller;

  @override
  Widget build(BuildContext context) {
    final progress = WeekProgress(controller.workouts, controller.now);
    final history = controller.workouts
        .where(
          (workout) =>
              workout.status.isHistory ||
              (workout.status == WorkoutStatus.restDay &&
                  workout.day.compareTo(dayKey(controller.now)) <= 0),
        )
        .toList()
        .reversed;
    return PageBody(
      children: [
        Text('Progress', style: Theme.of(context).textTheme.displaySmall),
        const SizedBox(height: 18),
        WeekPanel(controller: controller),
        const SizedBox(height: 12),
        Panel(
          child: Wrap(
            runSpacing: 12,
            spacing: 18,
            children: [
              for (final status in [
                WorkoutStatus.completed,
                WorkoutStatus.partial,
                WorkoutStatus.skipped,
                WorkoutStatus.missed,
                WorkoutStatus.restDay,
              ])
                Text('${progress.count(status)} ${status.label.toLowerCase()}'),
              Text('${progress.loggedSets} sets logged'),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const SectionTitle('Workout history'),
        const SizedBox(height: 10),
        if (history.isEmpty)
          const Panel(
            child: Text(
              'Finished workouts, skipped sessions and rest days will appear here.',
            ),
          ),
        for (final workout in history)
          WorkoutListItem(
            workout: workout,
            onTap: () => openWorkoutDetails(context, controller, workout),
          ),
      ],
    );
  }
}

class WeekPanel extends StatelessWidget {
  const WeekPanel({required this.controller, this.onProgress, super.key});
  final WorkoutController controller;
  final VoidCallback? onProgress;

  @override
  Widget build(BuildContext context) {
    final today = controller.now;
    final progress = WeekProgress(controller.workouts, today);
    final count = progress.count(WorkoutStatus.completed);
    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(
            'This week',
            action: onProgress == null
                ? null
                : TextButton(
                    onPressed: onProgress,
                    child: const Text('View progress'),
                  ),
          ),
          Text(
            '$count ${count == 1 ? 'workout' : 'workouts'} completed',
            style: const TextStyle(color: muted),
          ),
          const SizedBox(height: 17),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns =
                  constraints.maxWidth < 265 ||
                      MediaQuery.textScalerOf(context).scale(14) > 24
                  ? 4
                  : 7;
              final width =
                  (constraints.maxWidth - (columns - 1) * 4) / columns;
              return Wrap(
                spacing: 4,
                runSpacing: 10,
                children: [
                  for (final day in progress.days)
                    SizedBox(
                      width: width,
                      child: _DayMarker(
                        day: day,
                        status: progress.statusOn(day),
                        isToday: dayKey(day) == dayKey(today),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _DayMarker extends StatelessWidget {
  const _DayMarker({
    required this.day,
    required this.status,
    required this.isToday,
  });
  final DateTime day;
  final WorkoutStatus? status;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = statusColors(status);
    final icon = switch (status) {
      WorkoutStatus.completed => Icons.check_rounded,
      WorkoutStatus.partial => Icons.adjust_rounded,
      WorkoutStatus.skipped => Icons.skip_next_outlined,
      WorkoutStatus.missed => Icons.close_rounded,
      WorkoutStatus.restDay => Icons.spa_outlined,
      WorkoutStatus.scheduled => Icons.event_outlined,
      WorkoutStatus.inProgress => Icons.play_arrow_rounded,
      null => null,
    };
    return Semantics(
      label:
          '${readableDate(day)}${isToday ? ', today' : ''}, ${status?.label ?? 'no workout'}',
      excludeSemantics: true,
      child: Column(
        children: [
          Text(
            const ['M', 'T', 'W', 'T', 'F', 'S', 'S'][day.weekday - 1],
            style: TextStyle(
              color: muted,
              fontWeight: isToday ? FontWeight.w800 : FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            decoration: BoxDecoration(
              color: background,
              shape: BoxShape.circle,
              border: isToday ? Border.all(color: forest, width: 1.4) : null,
            ),
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            padding: const EdgeInsets.all(4),
            alignment: Alignment.center,
            child: icon == null
                ? Text(
                    '${day.day}',
                    style: TextStyle(color: foreground, fontSize: 12),
                  )
                : Icon(icon, size: 17, color: foreground),
          ),
        ],
      ),
    );
  }
}

class WorkoutListItem extends StatelessWidget {
  const WorkoutListItem({
    required this.workout,
    required this.onTap,
    super.key,
  });
  final Workout workout;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Material(
      color: paper,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: line),
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        leading: IconTile(
          workout.status == WorkoutStatus.restDay
              ? Icons.spa_outlined
              : Icons.fitness_center,
        ),
        title: Text(
          workout.title,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        subtitle: Align(
          alignment: Alignment.centerLeft,
          child: Wrap(
            spacing: 8,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(readableDate(workout.date)),
              StatusLabel(workout.status),
            ],
          ),
        ),
        trailing: const Icon(Icons.chevron_right, color: muted),
        onTap: onTap,
      ),
    ),
  );
}

Future<void> openWorkoutDetails(
  BuildContext context,
  WorkoutController controller,
  Workout workout,
) => Navigator.of(context).push<void>(
  MaterialPageRoute(
    builder: (_) => _WorkoutDetails(controller: controller, id: workout.id),
  ),
);

class _WorkoutDetails extends StatelessWidget {
  const _WorkoutDetails({required this.controller, required this.id});
  final WorkoutController controller;
  final String id;

  Future<void> _start(BuildContext context) async {
    final started = await controller.start(id);
    if (context.mounted && started) {
      await openSession(context, controller, id);
    }
  }

  Future<void> _reschedule(BuildContext context, Workout workout) async {
    final date = await chooseWorkoutDate(context, controller.now, workout.date);
    if (date == null || !context.mounted) {
      return;
    }
    final saved = await controller.reschedule(id, date);
    if (saved && context.mounted) {
      showNotice(context, 'Workout scheduled for ${readableDate(date)}.');
    }
  }

  Future<void> _skip(BuildContext context) async {
    final decision = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Skip this workout?'),
        content: const Text('It will appear in your history as skipped.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Skip workout'),
          ),
        ],
      ),
    );
    if (decision == true && context.mounted) {
      await controller.skip(id);
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: controller,
    builder: (context, _) {
      final workout = controller.byId(id);
      if (workout == null) {
        return Scaffold(
          appBar: AppBar(),
          body: const Center(child: Text('Workout unavailable.')),
        );
      }
      final today = dayKey(controller.now);
      final editable =
          workout.status == WorkoutStatus.scheduled ||
          (workout.status == WorkoutStatus.restDay &&
              workout.day.compareTo(today) >= 0);
      final canStart =
          workout.status == WorkoutStatus.inProgress ||
          (workout.status == WorkoutStatus.scheduled && workout.day == today);
      return Scaffold(
        appBar: AppBar(title: const Text('Workout details')),
        body: PageBody(
          children: [
            Text(
              workout.title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(readableDate(workout.date)),
                StatusLabel(workout.status),
              ],
            ),
            const SizedBox(height: 18),
            if (workout.status == WorkoutStatus.restDay)
              const Panel(color: sage, child: Text('Recovery day')),
            for (final entry in workout.exercises.indexed)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const IconTile(Icons.fitness_center),
                title: Text(entry.$2.name),
                subtitle: Text(entry.$2.prescription),
                trailing: workout.status.isHistory
                    ? Text('${workout.loggedSets[entry.$1]}/${entry.$2.sets}')
                    : null,
              ),
            if (workout.tutorial case final Uri tutorial)
              OutlinedButton.icon(
                onPressed: () => openTutorial(context, tutorial),
                icon: const Icon(Icons.play_circle_outline),
                label: const Text('Open YouTube tutorial'),
              ),
            const SizedBox(height: 16),
            if (controller.error case final String message)
              InlineError(message),
            if (canStart)
              FilledButton.icon(
                onPressed: controller.busy ? null : () => _start(context),
                icon: const Icon(Icons.play_arrow_rounded),
                label: Text(
                  workout.status == WorkoutStatus.inProgress
                      ? 'Resume workout'
                      : 'Start workout',
                ),
              ),
            if (editable) ...[
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: controller.busy
                    ? null
                    : () => openWorkoutEditor(
                        context,
                        controller,
                        existing: workout,
                      ),
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Edit workout'),
              ),
            ],
            if (editable || workout.status.isHistory)
              TextButton(
                onPressed: controller.busy
                    ? null
                    : () => _reschedule(context, workout),
                child: Text(
                  workout.status.isHistory ? 'Schedule again' : 'Reschedule',
                ),
              ),
            if (workout.status == WorkoutStatus.scheduled)
              TextButton(
                onPressed: controller.busy ? null : () => _skip(context),
                child: const Text('Skip workout'),
              ),
          ],
        ),
      );
    },
  );
}
