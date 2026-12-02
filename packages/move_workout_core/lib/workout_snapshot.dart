import 'dart:convert';

import 'workout.dart';

const maxWorkoutBytes = 24 * 1024;

Workout decodeWorkout(String value) {
  if (value.length > maxWorkoutBytes ||
      utf8.encode(value).length > maxWorkoutBytes) {
    throw const FormatException('Workout exceeds the snapshot limit.');
  }
  try {
    final fields = jsonDecode(value) as Map<String, Object?>;
    for (final key in ['startedAt', 'endedAt', 'restUntil', 'setUntil']) {
      final instant = fields[key];
      if (instant != null && (instant is! String || !instant.endsWith('Z'))) {
        throw const FormatException('Workout timestamps must be UTC.');
      }
    }
    final workout = Workout.fromJson(fields);
    final rests = workout.status == WorkoutStatus.restDay;
    final validTutorial =
        fields['tutorial'] == null || workout.tutorial != null;
    if (workout.title.trim().isEmpty ||
        workout.title.trim().length > 80 ||
        !RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(workout.day) ||
        dayKey(workout.date) != workout.day ||
        workout.exercises.length > 40 ||
        (rests ? workout.exercises.isNotEmpty : workout.exercises.isEmpty) ||
        !validTutorial ||
        workout.loggedSets.length != workout.exercises.length ||
        workout.exercises.indexed.any(
          (entry) =>
              !entry.$2.isValid ||
              workout.loggedSets[entry.$1] < 0 ||
              workout.loggedSets[entry.$1] > entry.$2.sets,
        )) {
      throw const FormatException('Invalid workout snapshot.');
    }
    return workout;
  } on TypeError {
    throw const FormatException('Invalid workout fields.');
  } on ArgumentError {
    throw const FormatException('Invalid workout value.');
  }
}

bool hasExecution(Workout workout) => switch (workout.status) {
  WorkoutStatus.inProgress ||
  WorkoutStatus.completed ||
  WorkoutStatus.partial => true,
  WorkoutStatus.skipped => workout.startedAt != null || workout.setsDone > 0,
  _ => false,
};

bool consistentOutcome(Workout workout) => switch (workout.status) {
  WorkoutStatus.completed => workout.allSetsDone,
  WorkoutStatus.partial => workout.setsDone > 0 && !workout.allSetsDone,
  WorkoutStatus.inProgress => workout.endedAt == null,
  _ => workout.setsDone == 0,
};

String encodeWorkout(Workout workout) => jsonEncode(workout.toJson());

String _prescription(Workout workout) => jsonEncode([
  workout.title,
  workout.day,
  workout.tutorial?.toString(),
  for (final exercise in workout.exercises) exercise.toJson(),
]);

/// Validates a complete, optimistic snapshot against the accepted predecessor.
/// A local session may have advanced several steps before arriving at the server.
bool validWorkoutChange(Workout? previous, Workout next) {
  if (!consistentOutcome(next)) return false;
  if (next.startedAt != null && next.endedAt?.isBefore(next.startedAt!) == true) {
    return false;
  }
  if (!hasExecution(next) &&
      (next.startedAt != null ||
          next.restUntil != null ||
          next.setUntil != null)) {
    return false;
  }
  if (next.status != WorkoutStatus.inProgress &&
      (next.restUntil != null || next.setUntil != null)) {
    return false;
  }
  if (previous == null) {
    return next.status == WorkoutStatus.scheduled ||
        next.status == WorkoutStatus.restDay ||
        (next.status == WorkoutStatus.inProgress && next.startedAt != null);
  }
  if (encodeWorkout(previous) == encodeWorkout(next)) return true;
  switch (previous.status) {
    case WorkoutStatus.scheduled:
      return switch (next.status) {
        WorkoutStatus.scheduled || WorkoutStatus.restDay => true,
        WorkoutStatus.missed ||
        WorkoutStatus.skipped => _prescription(previous) == _prescription(next),
        WorkoutStatus.inProgress =>
          _prescription(previous) == _prescription(next) &&
              next.startedAt != null,
        _ => false,
      };
    case WorkoutStatus.restDay:
      return next.status == WorkoutStatus.restDay ||
          next.status == WorkoutStatus.scheduled;
    case WorkoutStatus.inProgress:
      return hasExecution(next) &&
          _prescription(previous) == _prescription(next) &&
          previous.startedAt == next.startedAt &&
          next.loggedSets.indexed.every(
            (pair) => pair.$2 >= previous.loggedSets[pair.$1],
          );
    case WorkoutStatus.missed:
    case WorkoutStatus.completed:
    case WorkoutStatus.partial:
    case WorkoutStatus.skipped:
      return false;
  }
}
