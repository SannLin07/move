import 'package:flutter_test/flutter_test.dart';
import 'package:move/assistant/workout_assistant.dart';
import 'package:move/workouts/workout.dart';
import 'package:move/workouts/workout_controller.dart';

import 'memory_store.dart';

void main() {
  final monday = DateTime(2026, 11, 23, 10);

  WorkoutDraft draft(
    DateTime day, {
    List<Exercise>? exercises,
    bool rest = false,
  }) => WorkoutDraft(
    title: rest ? 'Recovery' : 'Training',
    date: day,
    isRestDay: rest,
    exercises: rest
        ? []
        : exercises ?? const [Exercise(name: 'Squat', sets: 2, target: 10)],
  );

  test(
    'rollover preserves rest and skipped states and copies a missed plan',
    () async {
      var now = monday;
      final store = MemoryStore();
      final controller = WorkoutController(store, now: () => now);
      addTearDown(controller.dispose);
      expect(await controller.load(), isTrue);
      await controller.save(draft(now));
      final original = controller.workouts.single.id;
      await controller.save(draft(now));
      final skipped = controller.workouts.firstWhere(
        (workout) => workout.id != original,
      );
      await controller.skip(skipped.id);
      await controller.save(draft(now, rest: true));

      now = calendarDay(now, 1);
      expect(await controller.rollover(), isTrue);
      expect(
        controller.workouts.map((workout) => workout.status),
        unorderedEquals([
          WorkoutStatus.missed,
          WorkoutStatus.skipped,
          WorkoutStatus.restDay,
        ]),
      );
      expect(await controller.reschedule(original, now), isTrue);
      expect(controller.byId(original)?.status, WorkoutStatus.missed);
      expect(controller.workouts.last.status, WorkoutStatus.scheduled);
    },
  );

  test(
    'timed set and rest survive reconstruction, and finish records completion',
    () async {
      var now = monday;
      final store = MemoryStore();
      final first = WorkoutController(store, now: () => now);
      await first.load();
      await first.save(
        draft(
          now,
          exercises: const [
            Exercise(
              name: 'Plank',
              sets: 2,
              target: 20,
              unit: ExerciseUnit.seconds,
            ),
          ],
        ),
      );
      final id = first.workouts.single.id;
      expect(await first.start(id), isTrue);
      expect(await first.startStarter(), isFalse);
      expect(await first.logSet(id, 0, 0), isFalse);
      expect(await first.startSetTimer(id, 0, 0), isTrue);
      first.dispose();

      final second = WorkoutController(store, now: () => now);
      addTearDown(second.dispose);
      await second.load();
      expect(second.active?.setUntil?.difference(now).inSeconds, 20);
      expect(await second.logSet(id, 0, 0), isFalse);
      now = now.add(const Duration(seconds: 20));
      expect(await second.logSet(id, 0, 0), isTrue);
      expect(await second.logSet(id, 0, 0), isFalse);
      expect(await second.startSetTimer(id, 0, 1), isFalse);
      expect(await second.skipRest(id), isTrue);
      expect(await second.startSetTimer(id, 0, 1), isTrue);
      now = now.add(const Duration(seconds: 20));
      expect(await second.logSet(id, 0, 1), isTrue);
      expect(await second.finish(id), isTrue);
      expect(second.workouts.single.status, WorkoutStatus.completed);
      expect(second.workouts.single.setsDone, 2);
      expect(
        WeekProgress(second.workouts, now).count(WorkoutStatus.completed),
        1,
      );
    },
  );

  test('failed write preserves state and supports retry', () async {
    final store = MemoryStore();
    final controller = WorkoutController(store, now: () => monday);
    addTearDown(controller.dispose);
    await controller.load();
    store.failNext = true;
    expect(await controller.save(draft(monday)), isFalse);
    expect(controller.workouts, isEmpty);
    expect(await controller.save(draft(monday)), isTrue);
    expect(controller.workouts, hasLength(1));
    expect(await controller.finish(controller.workouts.single.id), isFalse);
  });

  test(
    'local analysis makes reviewable suggestions and handles unmatched input',
    () {
      final assistant = WorkoutAssistant();
      final proposal = assistant.analyzeLocally(
        'Week 1, Day 1. Do 3 sets of 10 push-ups, 3 × 15 squats; Plank 2 x 30 seconds.',
      );
      expect(proposal.title, 'Week 1 · Day 1');
      expect(proposal.exercises.map((exercise) => exercise.name), [
        'Push-ups',
        'Squats',
        'Plank',
      ]);
      expect(proposal.exercises.last.unit, ExerciseUnit.seconds);
      expect(
        assistant.analyzeLocally('Today we trained outside').exercises,
        isEmpty,
      );
      expect(
        () => assistant.analyzeLocally(' '),
        throwsA(isA<WorkoutFailure>()),
      );
    },
  );

  test(
    'YouTube validation normalizes IDs and rejects unrelated hosts or routes',
    () {
      expect(
        youtubeUri('https://youtu.be/dQw4w9WgXcQ?t=7').toString(),
        'https://www.youtube.com/watch?v=dQw4w9WgXcQ',
      );
      expect(
        youtubeUri('https://youtube.com.attacker.example/watch?v=dQw4w9WgXcQ'),
        isNull,
      );
      expect(
        youtubeUri('https://youtube.com/redirect?q=https://external.example'),
        isNull,
      );
      expect(youtubeUri('http://youtu.be/dQw4w9WgXcQ'), isNull);
    },
  );
}
