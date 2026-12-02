import 'package:flutter/material.dart';
import 'package:move_client/move_client.dart' as api;

import '../../../app/presentation/platform_widgets.dart';
import '../../../l10n/localization.dart';
import '../../../ui/design.dart';
import '../../../ui/workout_session.dart';
import '../../../workouts/workout_controller.dart';
import '../../personal_sync/domain/personal_clock.dart';
import '../data/team_training_repository.dart';
import 'training_components.dart';

class TrainingWorkoutPage extends StatefulWidget {
  const TrainingWorkoutPage(
    this.org,
    this.repository,
    this.id, {
    required this.member,
    super.key,
  });
  final String org, id;
  final TeamTrainingRepository repository;
  final bool member;

  @override
  State<TrainingWorkoutPage> createState() => _TrainingWorkoutPageState();
}

class _TrainingWorkoutPageState extends State<TrainingWorkoutPage> {
  late Future<api.TeamWorkoutView> _content = _load();
  bool _busy = false;
  Object? _error;

  Future<api.TeamWorkoutView> _load() =>
      widget.repository.workout(widget.org, widget.id);

  void _refresh() {
    if (mounted) setState(() => _content = _load());
  }

  Future<void> _revise(
    api.TeamWorkoutView workout, {
    bool cancel = false,
  }) async {
    final l = context.l10n;
    final String? day;
    if (cancel) {
      if (!await confirmAction(
            context,
            l.cancelTraining,
            l.cancelTrainingBody,
          ) ||
          !mounted) {
        return;
      }
      day = null;
    } else {
      final chosen = await chooseTrainingDate(
        context,
        workout.planningTimezone,
        initial: DateTime.parse(workout.day),
      );
      if (!mounted || chosen == null) return;
      day = trainingDate(chosen);
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.repository.reviseWorkout(widget.org, workout, day);
      if (!mounted) return;
      if (cancel) {
        Navigator.pop(context);
      } else {
        _refresh();
        showNotice(context, l.saved);
      }
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _open(api.TeamWorkoutView workout) async {
    final clock = personalClock(workout.planningTimezone);
    final controller = WorkoutController(
      widget.repository.execution(widget.org, widget.id),
      now: clock,
    );
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (!await controller.load() || !mounted) {
        if (mounted) {
          showNotice(context, controller.error ?? context.l10n.requestFailed);
        }
        return;
      }
      final current = controller.byId(widget.id);
      if (current?.status.name == 'scheduled' &&
          !await controller.start(widget.id)) {
        if (mounted) {
          showNotice(context, controller.error ?? context.l10n.requestFailed);
        }
        _refresh();
        return;
      }
      if (!mounted) return;
      await openSession(context, controller, widget.id);
      _refresh();
    } finally {
      controller.dispose();
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return FutureBuilder<api.TeamWorkoutView>(
      future: _content,
      builder: (context, snapshot) {
        final workout = snapshot.data;
        return Scaffold(
          appBar: AppBar(title: Text(workout?.title ?? l.workoutSchedule)),
          body: PageBody(
            children: [
              if (snapshot.hasError)
                RetryPanel(error: snapshot.error!, retry: _refresh)
              else if (workout == null)
                const LoadingPanel()
              else ...[
                Panel(
                  child: Text(
                    '${workout.day} · ${workout.planningTimezone}\n${trainingStatus(context, workout.status)}',
                  ),
                ),
                if (widget.member &&
                    (workout.status == 'inProgress' ||
                        workout.status == 'scheduled' &&
                            workout.day ==
                                trainingDate(
                                  trainingToday(workout.planningTimezone),
                                )))
                  FilledButton(
                    onPressed: _busy ? null : () => _open(workout),
                    child: Text(
                      workout.status == 'inProgress'
                          ? l.resumeTeamWorkout
                          : l.startTeamWorkout,
                    ),
                  ),
                for (final line
                    in workout.exercises ?? <api.PrescriptionView>[])
                  PrescriptionCard(line),
                if (workout.editable)
                  Wrap(
                    spacing: 8,
                    children: [
                      OutlinedButton(
                        onPressed: _busy ? null : () => _revise(workout),
                        child: Text(l.rescheduleTraining),
                      ),
                      TextButton(
                        onPressed: _busy
                            ? null
                            : () => _revise(workout, cancel: true),
                        child: Text(l.cancelTraining),
                      ),
                    ],
                  ),
              ],
              if (_error case final Object error)
                InlineError(failureText(context, error)),
              if (_busy) const LoadingPanel(),
            ],
          ),
        );
      },
    );
  }
}
