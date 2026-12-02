import 'package:a2ui_flutter/a2ui_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:move/assistant/workout_assistant.dart';
import 'package:move/main.dart';
import 'package:move/workouts/workout.dart';
import 'package:move/workouts/workout_store.dart';

import 'memory_store.dart';

void main() {
  testWidgets(
    'review shows an A2UI explanation and only saves on confirmation',
    (tester) async {
      final store = MemoryStore();
      await tester.binding.setSurfaceSize(const Size(393, 852));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await _launch(tester, store);

      await _tapVisible(tester, 'See example');
      await _tapVisible(tester, 'Analyze workout content');
      expect(find.text('Review workout'), findsOneWidget);
      expect(find.byType(A2uiSurface), findsOneWidget);
      expect(find.textContaining('Found 3 exercises'), findsOneWidget);
      expect(await store.load(), isEmpty);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(await store.load(), isEmpty);
      await _tapVisible(tester, 'Analyze workout content');
      final pushUps = find.widgetWithText(TextFormField, 'Push-ups');
      await tester.ensureVisible(pushUps);
      await tester.pumpAndSettle();
      await tester.enterText(pushUps, 'Incline push-ups');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();

      await _tapVisible(tester, 'Save to workout plan');
      final workout = (await store.load()).single;
      expect(workout.status, WorkoutStatus.scheduled);
      expect(workout.exercises.first.name, 'Incline push-ups');
      expect(workout.exercises.last.unit, ExerciseUnit.seconds);
      expect(find.text('Week 1 · Day 1'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('starter session can be reopened and finished partial', (
    tester,
  ) async {
    final store = MemoryStore();
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await _launch(tester, store);
    await _tapVisible(tester, 'Start workout');
    await _tapVisible(tester, 'Log set');
    expect((await store.load()).single.setsDone, 1);
    expect(find.text('Rest timer'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await _tapVisible(tester, 'Resume workout');
    expect(find.text('Rest timer'), findsOneWidget);

    await _tapVisible(tester, 'End workout early');
    await _tapVisible(tester, 'End workout');
    expect(find.text('Partial'), findsOneWidget);
    await _tapVisible(tester, 'Back to MOVE.');
    await _tapVisible(tester, 'Progress');
    expect(find.text('Workout history'), findsOneWidget);
    expect((await store.load()).single.status, WorkoutStatus.partial);
    expect(tester.takeException(), isNull);
  });

  testWidgets('wide dashboard preserves a draft when resized', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1024, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await _launch(tester, MemoryStore());
    final source = find.widgetWithText(TextFormField, 'Facebook content');
    await tester.enterText(source, '3 × 12 squats');
    await tester.binding.setSurfaceSize(const Size(320, 700));
    await tester.pumpAndSettle();
    expect(find.text('3 × 12 squats'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('dashboard and navigation fit 320 px with larger text', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 760));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await _launch(tester, MemoryStore());
    await _tapVisible(tester, 'See example');
    await _tapVisible(tester, 'Analyze workout content');
    expect(find.text('Review workout'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

Future<void> _launch(WidgetTester tester, WorkoutStore store) async {
  await tester.pumpWidget(
    MoveApp(
      store: store,
      assistant: WorkoutAssistant(),
      now: () => DateTime(2026, 11, 29, 12),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _tapVisible(WidgetTester tester, String text) async {
  final target = find.text(text);
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
  await tester.tap(target);
  await tester.pumpAndSettle();
}
