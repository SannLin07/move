import 'package:flutter/foundation.dart';
import 'package:move_workout_core/workout_snapshot.dart';
import 'package:uuid/uuid.dart';

import 'workout.dart';
import 'workout_store.dart';

final class WorkoutController extends ChangeNotifier {
  WorkoutController(this._store, {DateTime Function()? now})
    : _now = now ?? DateTime.now;

  final WorkoutStore _store;
  final DateTime Function() _now;
  final _uuid = const Uuid();
  Map<String, Workout> _workouts = {};
  bool _disposed = false;
  bool busy = false;
  bool ready = false;
  String? error;
  DateTime get now => _now();
  List<Workout> get workouts => _workouts.values.toList()
    ..sort((a, b) {
      final dayOrder = a.day.compareTo(b.day);
      return dayOrder == 0 ? a.title.compareTo(b.title) : dayOrder;
    });

  Workout? get active => _workouts.values
      .where((workout) => workout.status == WorkoutStatus.inProgress)
      .firstOrNull;

  Workout? byId(String id) => _workouts[id];

  Future<bool> load() => _run(() async {
    final saved = await _store.load();
    final missed = _missed(saved);
    if (missed.isNotEmpty) {
      await _store.write(missed);
    }
    _workouts = {
      for (final workout in [...saved, ...missed]) workout.id: workout,
    };
    ready = true;
  });

  List<Workout> _missed(Iterable<Workout> workouts) => [
    for (final workout in workouts)
      if (workout.status == WorkoutStatus.scheduled &&
          workout.day.compareTo(dayKey(now)) < 0)
        workout.withProgress(status: WorkoutStatus.missed),
  ];

  Future<bool> rollover() {
    final missed = _missed(_workouts.values);
    return missed.isEmpty ? Future.value(true) : _run(() => _commit(missed));
  }

  Future<bool> save(WorkoutDraft draft, {String? editId, Workout? expected}) =>
      _run(() async {
        draft.validate(now);
        final existing = editId == null ? null : _find(editId);
        if (expected != null &&
            (existing == null ||
                encodeWorkout(expected) != encodeWorkout(existing))) {
          throw const WorkoutFailure(
            'This workout changed while you were editing. Open the latest version before saving.',
          );
        }
        if (existing != null &&
            existing.status != WorkoutStatus.scheduled &&
            existing.status != WorkoutStatus.restDay) {
          throw const WorkoutFailure('This workout can no longer be edited.');
        }
        await _commit([Workout.fromDraft(editId ?? _uuid.v4(), draft)]);
      });

  Future<bool> startStarter() => _run(() async {
    _requireAvailable();
    final workout = Workout.fromDraft(
      _uuid.v4(),
      WorkoutDraft(
        title: 'Full-body foundation',
        date: now,
        exercises: starterExercises,
      ),
    );
    await _commit([
      workout.withProgress(status: WorkoutStatus.inProgress, startedAt: now),
    ]);
  });

  Future<bool> start(String id) => _run(() async {
    final workout = _find(id);
    if (workout.status == WorkoutStatus.inProgress) {
      return;
    }
    _requireAvailable();
    if (workout.status != WorkoutStatus.scheduled ||
        workout.day != dayKey(now)) {
      throw const WorkoutFailure(
        'Schedule this workout for today to start it.',
      );
    }
    await _commit([
      workout.withProgress(status: WorkoutStatus.inProgress, startedAt: now),
    ]);
  });

  Future<bool> reschedule(String id, DateTime date) => _run(() async {
    final workout = _find(id);
    final draft = WorkoutDraft(
      title: workout.title,
      date: date,
      exercises: workout.exercises,
      tutorial: workout.tutorial,
      isRestDay: workout.status == WorkoutStatus.restDay,
    );
    draft.validate(now);
    final destination = switch (workout.status) {
      WorkoutStatus.scheduled || WorkoutStatus.restDay => id,
      WorkoutStatus.missed ||
      WorkoutStatus.skipped ||
      WorkoutStatus.partial ||
      WorkoutStatus.completed => _uuid.v4(),
      WorkoutStatus.inProgress => throw const WorkoutFailure(
        'Finish this workout before rescheduling.',
      ),
    };
    await _commit([Workout.fromDraft(destination, draft)]);
  });

  Future<bool> skip(String id) => _run(() async {
    final workout = _find(id);
    if (workout.status != WorkoutStatus.scheduled ||
        workout.day.compareTo(dayKey(now)) < 0) {
      throw const WorkoutFailure('This workout can no longer be skipped.');
    }
    await _commit([
      workout.withProgress(status: WorkoutStatus.skipped, endedAt: now),
    ]);
  });

  Future<bool> startSetTimer(String id, int index, int expectedCount) =>
      _run(() async {
        final workout = _requireActive(id);
        final exercise = _currentExercise(workout, index, expectedCount);
        if (exercise.unit != ExerciseUnit.seconds || workout.setUntil != null) {
          throw const WorkoutFailure('This set timer is unavailable.');
        }
        await _commit([
          workout.withProgress(
            status: WorkoutStatus.inProgress,
            setUntil: now.add(Duration(seconds: exercise.target)),
          ),
        ]);
      });

  Future<bool> logSet(String id, int index, int expectedCount) =>
      _run(() async {
        final workout = _requireActive(id);
        final exercise = _currentExercise(workout, index, expectedCount);
        if (exercise.unit == ExerciseUnit.seconds &&
            (workout.setUntil?.isAfter(now) ?? true)) {
          throw const WorkoutFailure(
            'Finish the set timer before logging this set.',
          );
        }
        final logged = [...workout.loggedSets];
        logged[index]++;
        final rest = exercise.restSeconds;
        final hasMore = workout.setsDone + 1 < workout.totalSets;
        await _commit([
          workout.withProgress(
            status: WorkoutStatus.inProgress,
            loggedSets: logged,
            restUntil: hasMore && rest > 0
                ? now.add(Duration(seconds: rest))
                : null,
          ),
        ]);
      });

  Future<bool> skipRest(String id) => _run(() async {
    final workout = _requireActive(id);
    if (workout.restUntil != null) {
      await _commit([workout.withProgress(status: WorkoutStatus.inProgress)]);
    }
  });

  Exercise _currentExercise(Workout workout, int index, int expectedCount) {
    if (workout.nextExercise != index ||
        workout.loggedSets[index] != expectedCount) {
      throw const WorkoutFailure('This set is no longer current.');
    }
    if (workout.restUntil?.isAfter(now) ?? false) {
      throw const WorkoutFailure(
        'Wait for the rest timer or select Skip rest.',
      );
    }
    return workout.exercises[index];
  }

  Future<bool> finish(String id) => _run(() async {
    final workout = _requireActive(id);
    final status = switch (workout) {
      Workout(allSetsDone: true) => WorkoutStatus.completed,
      Workout(setsDone: 0) => WorkoutStatus.skipped,
      _ => WorkoutStatus.partial,
    };
    await _commit([workout.withProgress(status: status, endedAt: now)]);
  });

  Future<bool> clear() => _run(() async {
    await _store.clear();
    _workouts = {};
  });

  Workout _find(String id) =>
      byId(id) ?? (throw const WorkoutFailure('This workout is unavailable.'));

  void _requireAvailable() {
    if (active != null) {
      throw const WorkoutFailure(
        'Finish your active workout before starting another.',
      );
    }
  }

  Workout _requireActive(String id) {
    final workout = _find(id);
    if (workout.status != WorkoutStatus.inProgress) {
      throw const WorkoutFailure('This workout is no longer in progress.');
    }
    return workout;
  }

  Future<void> _commit(List<Workout> changed) async {
    await _store.write(changed);
    _workouts.addEntries(
      changed.map((workout) => MapEntry(workout.id, workout)),
    );
  }

  Future<bool> _run(Future<void> Function() action) async {
    if (busy || _disposed) {
      return false;
    }
    busy = true;
    error = null;
    notifyListeners();
    try {
      await action();
      return true;
    } on WorkoutFailure catch (failure) {
      error = failure.message;
      return false;
    } on Exception catch (failure) {
      debugPrint('Workout storage operation failed (${failure.runtimeType}).');
      error = 'Your workout data could not be updated. Try again.';
      return false;
    } finally {
      busy = false;
      if (!_disposed) {
        notifyListeners();
      }
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

final class WeekProgress {
  WeekProgress(List<Workout> workouts, DateTime now)
    : days = List.generate(
        7,
        (index) => calendarDay(now, index - now.weekday + 1),
      ),
      history = workouts;

  final List<DateTime> days;
  final List<Workout> history;

  bool _onDay(Workout workout, DateTime day) => workout.day == dayKey(day);
  List<Workout> get week => history
      .where((workout) => days.any((day) => _onDay(workout, day)))
      .toList();
  int count(WorkoutStatus status) =>
      week.where((workout) => workout.status == status).length;
  int get loggedSets =>
      week.fold(0, (total, workout) => total + workout.setsDone);

  WorkoutStatus? statusOn(DateTime day) {
    final statuses = history
        .where((workout) => _onDay(workout, day))
        .map((workout) => workout.status)
        .toSet();
    const priority = [
      WorkoutStatus.completed,
      WorkoutStatus.inProgress,
      WorkoutStatus.partial,
      WorkoutStatus.scheduled,
      WorkoutStatus.restDay,
      WorkoutStatus.skipped,
      WorkoutStatus.missed,
    ];
    return priority.where(statuses.contains).firstOrNull;
  }
}
