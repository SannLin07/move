import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:move/workouts/workout.dart';
import 'package:move/workouts/workout_store.dart';
import 'package:sqflite/sqflite.dart';

Future<void> exercisePersonalSqlite() async {
  final temp = await Directory.systemTemp.createTemp('move-sync-sqlite-');
  final path = '${temp.path}/move.db';
  final account = (profileId: 'profile-1', organizationId: 'personal-1');
  final other = (profileId: 'profile-2', organizationId: 'personal-2');
  final legacy = [
    for (final status in WorkoutStatus.values.indexed)
      Workout(
        id: '10000000-0000-4000-8000-00000000000${status.$1}',
        title: status.$2.label,
        day: '2026-11-29',
        status: status.$2,
        exercises: status.$2 == WorkoutStatus.restDay
            ? []
            : [starterExercises.first],
        loggedSets: switch (status.$2) {
          WorkoutStatus.completed => [2],
          WorkoutStatus.partial || WorkoutStatus.inProgress => [1],
          WorkoutStatus.restDay => [],
          _ => [0],
        },
        startedAt: status.$2 == WorkoutStatus.inProgress
            ? DateTime.utc(2026, 11, 29, 9)
            : null,
        restUntil: status.$2 == WorkoutStatus.inProgress
            ? DateTime.utc(2026, 11, 29, 9, 2)
            : null,
      ),
  ];

  try {
    final original = await openDatabase(
      path,
      version: 1,
      onCreate: (db, _) => db.execute(
        'CREATE TABLE workouts (id TEXT PRIMARY KEY, day TEXT NOT NULL, status TEXT NOT NULL, payload TEXT NOT NULL)',
      ),
    );
    for (final row in legacy) {
      await original.insert('workouts', {
        'id': row.id,
        'day': row.day,
        'status': row.status.name,
        'payload': jsonEncode(row.toJson()),
      });
    }
    await original.insert('workouts', {
      'id': 'unknown',
      'day': '2026-11-29',
      'status': 'scheduled',
      'payload': '{bad data',
    });
    await original.close();

    final device = SqliteWorkoutStore(databasePath: path);
    expect(
      (await device.load()).map((row) => row.toJson()),
      unorderedEquals(legacy.map((row) => row.toJson())),
    );
    expect(await device.quarantinedCount(), 1);
    expect(await device.exportQuarantinedRecords(), contains('{bad data'));
    expect(await device.personalScope(account.profileId), isNull);
    await device.enablePersonal(account);
    expect(await device.personalScope(account.profileId), account);
    final personal = PersonalWorkoutStore(device, account);
    expect(await personal.guestCount(), 7);
    expect(await personal.copyGuestWorkouts(), 7);
    expect(await personal.guestCount(), 0);
    expect(await personal.copyGuestWorkouts(), 0);
    expect(await PersonalWorkoutStore(device, other).load(), isEmpty);
    expect((await personal.load()).length, 7);

    final first = (await personal.nextCommand())!;
    expect(first.kind, 'import');
    expect((await personal.nextCommand())!.operationId, first.operationId);
    final existing = (await personal.load()).singleWhere(
      (row) => row.id == first.workoutId,
    );
    final local = Workout(
      id: existing.id,
      title: 'My edit',
      day: existing.day,
      status: WorkoutStatus.scheduled,
      exercises: existing.exercises,
    );
    await personal.write([local]);
    await personal.acknowledge(first, 'accepted', 1);
    final dependent = (await personal.nextCommand())!;
    // Complete older independent operations to expose the dependent edit.
    var next = dependent;
    while (next.workoutId != first.workoutId) {
      await personal.acknowledge(next, 'accepted', 1);
      next = (await personal.nextCommand())!;
    }
    expect(next.baseRevision, 1);
    final cloud = Workout(
      id: existing.id,
      title: 'Other device',
      day: existing.day,
      status: WorkoutStatus.scheduled,
      exercises: existing.exercises,
    );
    await personal.applyChanges([
      (workoutId: cloud.id, revision: 2, payload: jsonEncode(cloud.toJson())),
    ], 'cursor-2');
    expect(
      (await personal.load()).singleWhere((row) => row.id == cloud.id).title,
      'My edit',
    );
    await personal.acknowledge(next, 'versionConflict', 2);
    expect((await personal.summary()).issues.single.workoutId, cloud.id);
    await personal.useCloudAndArchive(cloud.id);
    expect(
      (await personal.load()).singleWhere((row) => row.id == cloud.id).title,
      'Other device',
    );
    expect((await personal.recoveryCopies()).single, contains('My edit'));
    expect(await personal.cursor(), 'cursor-2');

    await personal.deleteWorkout(cloud);
    final deletion = (await personal.nextCommand())!;
    expect(deletion.kind, 'delete');
    await personal.acknowledge(deletion, 'accepted', 3);
    await personal.applyChanges([
      (workoutId: cloud.id, revision: 2, payload: jsonEncode(cloud.toJson())),
    ], 'cursor-3');
    expect((await personal.load()).where((row) => row.id == cloud.id), isEmpty);
    final connection = await openDatabase(path);
    expect((await connection.query('workouts')).length, 8);
    await connection.close();

    final reopened = SqliteWorkoutStore(databasePath: path);
    expect((await reopened.load()).length, 7);
    expect((await PersonalWorkoutStore(reopened, account).load()).length, 6);
    await reopened.clear();
    expect((await PersonalWorkoutStore(reopened, account).load()).length, 6);
    expect(await reopened.load(), isEmpty);
    await (await openDatabase(path)).close();
  } finally {
    await deleteDatabase(path);
    await temp.delete(recursive: true);
  }
}
