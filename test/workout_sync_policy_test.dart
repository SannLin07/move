import 'package:flutter_test/flutter_test.dart';
import 'package:move/workouts/workout.dart';
import 'package:move_workout_core/workout_snapshot.dart';

void main() {
  test(
    'workout snapshots preserve date-only schedules and UTC timer deadlines',
    () {
      final start = DateTime.utc(2026, 11, 29, 18, 20);
      final workout = _planned().withProgress(
        status: WorkoutStatus.inProgress,
        startedAt: start,
        restUntil: start.add(const Duration(minutes: 2)),
        loggedSets: [1],
      );
      final decoded = decodeWorkout(encodeWorkout(workout));
      expect(decoded.day, '2026-11-30');
      expect(decoded.startedAt, start);
      expect(decoded.restUntil, workout.restUntil);
      expect(decoded.loggedSets, [1]);
      expect(
        () => decodeWorkout(
          encodeWorkout(workout).replaceFirst('20:00.000Z', '20:00.000'),
        ),
        throwsFormatException,
      );
    },
  );

  test('a started prescription and accepted set counts cannot regress', () {
    final planned = _planned();
    final start = DateTime.utc(2026, 11, 30, 1);
    final started = planned.withProgress(
      status: WorkoutStatus.inProgress,
      startedAt: start,
    );
    final logged = started.withProgress(
      status: WorkoutStatus.inProgress,
      loggedSets: [1],
    );
    expect(validWorkoutChange(planned, started), isTrue);
    expect(validWorkoutChange(started, logged), isTrue);
    expect(validWorkoutChange(logged, started), isFalse);
    final partial = logged.withProgress(
      status: WorkoutStatus.partial,
      endedAt: start.add(const Duration(minutes: 3)),
    );
    expect(validWorkoutChange(logged, partial), isTrue);
    expect(validWorkoutChange(partial, logged), isFalse);
    expect(
      consistentOutcome(logged.withProgress(status: WorkoutStatus.completed)),
      isFalse,
    );
    expect(
      consistentOutcome(logged.withProgress(status: WorkoutStatus.missed)),
      isFalse,
    );
  });
}

Workout _planned() => Workout(
  id: '10000000-0000-4000-8000-000000000000',
  title: 'Test',
  day: '2026-11-30',
  status: WorkoutStatus.scheduled,
  exercises: [starterExercises.first],
);
