import 'dart:io';

import 'package:a2ui_flutter/a2ui_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:move/assistant/workout_assistant.dart';
import 'package:move/main.dart';
import 'package:move/workouts/workout.dart';
import 'package:move/workouts/workout_store.dart';
import 'package:sqflite/sqflite.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('import, review, and resume a workout from native SQLite', (
    tester,
  ) async {
    final databaseDirectory = Directory(await getDatabasesPath());
    await databaseDirectory.create(recursive: true);
    final sandbox = await databaseDirectory.createTemp('move-native-qa-');
    final path = sandbox.uri.resolve('workouts.db').toFilePath();
    addTearDown(() async {
      await deleteDatabase(path);
      await sandbox.delete(recursive: true);
    });

    final now = DateTime(2030, 4, 1, 12);
    final store = SqliteWorkoutStore(databasePath: path);
    await _launch(tester, store, now);
    expect(await store.load(), isEmpty);

    await _tap(tester, 'See example');
    await _tap(tester, 'Analyze workout content');
    expect(find.byType(A2uiSurface), findsOneWidget);
    expect(find.textContaining('Found 3 exercises'), findsOneWidget);
    expect(await store.load(), isEmpty);

    final field = find.widgetWithText(TextFormField, 'Push-ups');
    await tester.ensureVisible(field);
    await tester.pumpAndSettle();
    await tester.enterText(field, 'Incline push-ups');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();

    await _tap(tester, 'Save to workout plan');
    final planned = (await store.load()).single;
    expect(planned.status, WorkoutStatus.scheduled);
    expect(planned.exercises.first.name, 'Incline push-ups');

    await _tap(tester, 'Start workout');
    await _tap(tester, 'Log set');
    expect(find.text('Rest timer'), findsOneWidget);
    final active = (await store.load()).single;
    expect(active.status, WorkoutStatus.inProgress);
    expect(active.setsDone, 1);
    expect(active.restUntil?.isAfter(now), isTrue);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    // sqflite uses one connection per path by default. Close it so that the
    // next app tree reads the saved record through a fresh connection.
    final connection = await openDatabase(path);
    await connection.close();

    final reopened = SqliteWorkoutStore(databasePath: path);
    await _launch(tester, reopened, now);
    await _tap(tester, 'Resume workout');
    expect(find.text('Rest timer'), findsOneWidget);
    expect(find.textContaining('1 of '), findsWidgets);

    await _tap(tester, 'End workout early');
    await _tap(tester, 'End workout');
    expect(find.text('Partial'), findsOneWidget);
    final finished = (await reopened.load()).single;
    expect(finished.id, planned.id);
    expect(finished.status, WorkoutStatus.partial);
    expect(finished.setsDone, 1);
    expect(finished.restUntil, isNull);

    await _tap(tester, 'Back to MOVE.');
    await _tap(tester, 'Progress');
    expect(find.text('Workout history'), findsOneWidget);
    expect(find.text('Week 1 · Day 1'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

Future<void> _launch(
  WidgetTester tester,
  SqliteWorkoutStore store,
  DateTime now,
) async {
  await tester.pumpWidget(
    MoveApp(store: store, assistant: WorkoutAssistant(), now: () => now),
  );
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, String label) async {
  final finder = find.text(label);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder, warnIfMissed: true);
  await tester.pumpAndSettle();
}
