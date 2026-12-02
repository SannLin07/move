import 'dart:convert';

import 'package:move_workout_core/workout_snapshot.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';

import 'workout.dart';

part 'personal_workout_store.dart';
part 'workout_sqlite_schema.dart';

abstract interface class WorkoutStore {
  Future<List<Workout>> load();
  Future<void> write(List<Workout> changed);
  Future<void> clear();
}

final class SqliteWorkoutStore implements WorkoutStore {
  SqliteWorkoutStore({DatabaseFactory? factory, this._databasePath})
    : _factory = factory ?? databaseFactory;

  final DatabaseFactory _factory;
  final String? _databasePath;
  Future<Database>? _database;

  Future<Database> _connect() async {
    try {
      return await (_database ??= _open(_factory, _databasePath));
    } on Exception {
      _database = null;
      rethrow;
    }
  }

  static Future<Database> _open(DatabaseFactory factory, String? path) async {
    final databasePath = path ?? '${await factory.getDatabasesPath()}/move.db';
    return factory.openDatabase(
      databasePath,
      options: OpenDatabaseOptions(
        version: 2,
        onCreate: (database, _) async {
          await database.execute('''
            CREATE TABLE workouts (
              id TEXT PRIMARY KEY, day TEXT NOT NULL, status TEXT NOT NULL, payload TEXT NOT NULL
            )
          ''');
          await _createPersonalSchema(database);
        },
        onUpgrade: (database, from, _) async {
          if (from != 1) {
            throw StateError('Unsupported workout database schema.');
          }
          await _migrateGuestRecords(database);
        },
      ),
    );
  }

  Future<int> quarantinedCount() async =>
      Sqflite.firstIntValue(
        await (await _connect()).rawQuery(
          'SELECT COUNT(*) FROM workout_quarantine',
        ),
      ) ??
      0;

  Future<String> exportQuarantinedRecords() async {
    final db = await _connect();
    final rows = await db.rawQuery(
      'SELECT w.id, w.day, w.status, w.payload FROM workouts w '
      'JOIN workout_quarantine q ON w.rowid = q.source_rowid ORDER BY w.rowid',
    );
    return jsonEncode(rows);
  }

  Future<PersonalScope?> personalScope(String profileId) async {
    final rows = await (await _connect()).query(
      'workout_local_account',
      where: 'profile = ?',
      whereArgs: [profileId],
    );
    final organization = rows.firstOrNull?['organization'] as String?;
    return organization == null
        ? null
        : (profileId: profileId, organizationId: organization);
  }

  Future<void> enablePersonal(PersonalScope scope) async {
    await (await _connect()).insert('workout_local_account', {
      'profile': scope.profileId,
      'organization': scope.organizationId,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  @override
  Future<List<Workout>> load() => _connect().then((db) => _loadScoped(db, ''));

  @override
  Future<void> write(List<Workout> changed) async {
    await (await _connect()).transaction((transaction) async {
      for (final workout in changed) {
        await _putLocal(transaction, '', workout.id, encodeWorkout(workout));
      }
    });
  }

  @override
  Future<void> clear() async {
    await (await _connect()).transaction((transaction) async {
      await transaction.delete(
        'device_workout',
        where: 'scope = ?',
        whereArgs: [''],
      );
      await transaction.delete('workout_quarantine');
      await transaction.delete('workouts');
    });
  }
}

final class BrowserWorkoutStore implements WorkoutStore {
  static const _key = 'move.workouts.v1';
  final _preferences = SharedPreferencesAsync();

  @override
  Future<List<Workout>> load() async {
    final encoded = await _preferences.getStringList(_key) ?? [];
    return encoded.map(_decode).toList();
  }

  @override
  Future<void> write(List<Workout> changed) async {
    final workouts = {for (final workout in await load()) workout.id: workout};
    workouts.addEntries(
      changed.map((workout) => MapEntry(workout.id, workout)),
    );
    await _preferences.setStringList(
      _key,
      workouts.values.map((workout) => jsonEncode(workout.toJson())).toList(),
    );
  }

  @override
  Future<void> clear() => _preferences.remove(_key);
}

Workout _decode(String raw, {Map<String, Object?> fields = const {}}) {
  try {
    final workout = Workout.fromJson({
      ...jsonDecode(raw) as Map<String, Object?>,
      ...fields,
    });
    if (workout.loggedSets.length != workout.exercises.length ||
        workout.exercises.indexed.any(
          (entry) =>
              !entry.$2.isValid ||
              workout.loggedSets[entry.$1] < 0 ||
              workout.loggedSets[entry.$1] > entry.$2.sets,
        )) {
      throw const FormatException('Invalid workout progress.');
    }
    if (dayKey(workout.date) != workout.day) {
      throw const FormatException('Invalid workout date.');
    }
    return workout;
  } on TypeError {
    throw const FormatException('Invalid stored workout record.');
  } on ArgumentError {
    throw const FormatException('Invalid stored workout value.');
  }
}
