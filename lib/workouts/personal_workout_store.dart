part of 'workout_store.dart';

typedef PersonalScope = ({String profileId, String organizationId});

final class PersonalCommand {
  const PersonalCommand(
    this.operationId,
    this.workoutId,
    this.baseRevision,
    this.kind,
    this.payload,
  );

  final String operationId, workoutId, kind;
  final int baseRevision;
  final String? payload;
}

typedef PersonalChange = ({String workoutId, int revision, String? payload});
typedef SyncIssue = ({
  String workoutId,
  String reason,
  String? local,
  String? cloud,
});
typedef SyncSummary = ({
  int pending,
  List<SyncIssue> issues,
  DateTime? lastSuccess,
});

final class PersonalWorkoutStore implements WorkoutStore {
  PersonalWorkoutStore(this._device, this.scope)
    : _scope = '${scope.profileId}/${scope.organizationId}';

  final SqliteWorkoutStore _device;
  final PersonalScope scope;
  final String _scope;
  static const _uuid = Uuid();
  Map<String, String> _seen = {};

  Future<List<Workout>> _visibleWorkouts(DatabaseExecutor db) async {
    final workouts = await _loadScoped(db, _scope);
    final active = workouts
        .where((row) => row.status == WorkoutStatus.inProgress)
        .toList();
    if (active.length < 2) return workouts;
    final blocked = await db.query(
      'workout_outbox',
      columns: ['id'],
      where: 'scope = ? AND blocked = ?',
      whereArgs: [_scope, 'activeWorkoutConflict'],
    );
    final blockedIds = {for (final row in blocked) row['id']};
    return workouts
        .where(
          (row) =>
              row.status != WorkoutStatus.inProgress ||
              !blockedIds.contains(row.id),
        )
        .toList();
  }

  @override
  Future<List<Workout>> load() async {
    final result = await (await _device._connect()).transaction(
      _visibleWorkouts,
    );
    _seen = {for (final workout in result) workout.id: encodeWorkout(workout)};
    return result;
  }

  @override
  Future<void> write(List<Workout> changed) async {
    await (await _device._connect()).transaction((db) async {
      for (final workout in changed) {
        final next = encodeWorkout(workout);
        final current = await _row(db, _scope, workout.id);
        if (current?['payload'] == next) continue;
        if (current?['payload'] != _seen[workout.id]) {
          throw const WorkoutFailure(
            'This workout changed. Refresh it before applying your edits.',
          );
        }
        await _enqueue(db, workout.id, 'save', next, current);
      }
    });
    for (final workout in changed) {
      _seen[workout.id] = encodeWorkout(workout);
    }
  }

  @override
  Future<void> clear() async => throw const WorkoutFailure(
    'Use personal sync settings to delete account workouts.',
  );

  Future<void> deleteWorkout(Workout workout) async {
    await (await _device._connect()).transaction((db) async {
      final row = await _row(db, _scope, workout.id);
      if (row?['payload'] == null) return;
      if (row?['payload'] != encodeWorkout(workout)) {
        throw const WorkoutFailure(
          'This workout changed. Open it again before deleting.',
        );
      }
      await _enqueue(db, workout.id, 'delete', null, row);
    });
  }

  Future<int> guestCount() async =>
      Sqflite.firstIntValue(
        await (await _device._connect()).rawQuery(
          "SELECT count(*) FROM device_workout w WHERE w.scope = '' AND w.payload IS NOT NULL "
          'AND NOT EXISTS (SELECT 1 FROM personal_guest_import i WHERE i.scope = ? AND i.id = w.id)',
          [_scope],
        ),
      ) ??
      0;

  Future<int> copyGuestWorkouts() async {
    return (await _device._connect()).transaction((db) async {
      final guest = await _loadScoped(db, '');
      var copied = 0;
      for (final workout in guest) {
        // A repeat consent does not overwrite a newer account entry or revive a delete.
        final known = await db.query(
          'personal_guest_import',
          columns: ['id'],
          where: 'scope = ? AND id = ?',
          whereArgs: [_scope, workout.id],
        );
        if (known.isNotEmpty) continue;
        final current = await _row(db, _scope, workout.id);
        final payload = encodeWorkout(workout);
        if (current == null) {
          await _enqueue(db, workout.id, 'import', payload, null);
          copied++;
        } else if (current['payload'] != payload &&
            current['payload'] != null) {
          await _archive(db, workout.id, payload, 'legacyConflict');
        }
        await db.insert('personal_guest_import', {
          'scope': _scope,
          'id': workout.id,
        });
      }
      return copied;
    });
  }

  Future<void> _enqueue(
    DatabaseExecutor db,
    String id,
    String kind,
    String? payload,
    Map<String, Object?>? current,
  ) async {
    final last = await db.query(
      'workout_outbox',
      columns: ['operation'],
      where: 'scope = ? AND id = ?',
      whereArgs: [_scope, id],
      orderBy: 'ordinal DESC',
      limit: 1,
    );
    await _putLocal(db, _scope, id, payload);
    await db.insert('workout_outbox', {
      'scope': _scope,
      'id': id,
      'operation': _uuid.v4(),
      'kind': kind,
      'payload': payload,
      'predecessor': last.firstOrNull?['operation'],
      'base': current?['revision'] ?? 0,
    });
  }

  Future<PersonalCommand?> nextCommand() async {
    final db = await _device._connect();
    final rows = await db.query(
      'workout_outbox',
      where: 'scope = ? AND predecessor IS NULL AND blocked IS NULL',
      whereArgs: [_scope],
      orderBy: 'ordinal',
      limit: 1,
    );
    final row = rows.firstOrNull;
    return row == null
        ? null
        : PersonalCommand(
            row['operation'] as String,
            row['id'] as String,
            row['base'] as int,
            row['kind'] as String,
            row['payload'] as String?,
          );
  }

  Future<void> acknowledge(
    PersonalCommand command,
    String code,
    int? revision,
  ) async {
    await (await _device._connect()).transaction((db) async {
      final args = [_scope, command.operationId];
      final queued = await db.query(
        'workout_outbox',
        where: 'scope = ? AND operation = ?',
        whereArgs: args,
      );
      if (queued.isEmpty) return;
      if (code != 'accepted') {
        await db.update(
          'workout_outbox',
          {'blocked': code},
          where: 'scope = ? AND operation = ?',
          whereArgs: args,
        );
        return;
      }
      final version = revision ?? command.baseRevision;
      await _confirm(db, (
        workoutId: command.workoutId,
        revision: version,
        payload: command.payload,
      ));
      await db.update(
        'workout_outbox',
        {'predecessor': null, 'base': version},
        where: 'scope = ? AND predecessor = ?',
        whereArgs: args,
      );
      await db.delete(
        'workout_outbox',
        where: 'scope = ? AND operation = ?',
        whereArgs: args,
      );
      await _showConfirmedWhenReady(db, command.workoutId);
    });
  }

  Future<String?> cursor() async {
    final rows = await (await _device._connect()).query(
      'workout_sync_state',
      columns: ['cursor'],
      where: 'scope = ?',
      whereArgs: [_scope],
    );
    return rows.firstOrNull?['cursor'] as String?;
  }

  Future<void> applyChanges(
    List<PersonalChange> changes,
    String? cursor,
  ) async {
    await (await _device._connect()).transaction((db) async {
      for (final change in changes) {
        if (change.payload case final String value) {
          if (decodeWorkout(value).id != change.workoutId) {
            throw const FormatException('Mismatched workout ID.');
          }
        }
        await _confirm(db, change);
        await _showConfirmedWhenReady(db, change.workoutId);
      }
      await _setState(db, {'cursor': cursor});
    });
  }

  Future<void> resetCursor() async =>
      _setState(await _device._connect(), {'cursor': null});

  Future<DateTime?> retryAfter() async {
    final rows = await (await _device._connect()).query(
      'workout_sync_state',
      columns: ['retry_after'],
      where: 'scope = ?',
      whereArgs: [_scope],
    );
    final raw = rows.firstOrNull?['retry_after'] as String?;
    return raw == null ? null : DateTime.parse(raw);
  }

  Future<void> attempted({required bool success}) async {
    await (await _device._connect()).transaction((db) async {
      final rows = await db.query(
        'workout_sync_state',
        columns: ['attempts'],
        where: 'scope = ?',
        whereArgs: [_scope],
      );
      final attempts = rows.firstOrNull?['attempts'] as int? ?? 0;
      final now = DateTime.now().toUtc();
      if (success) {
        await _setState(db, {
          'attempts': 0,
          'retry_after': null,
          'last_success': now.toIso8601String(),
        });
      } else {
        final exponent = attempts.clamp(0, 5);
        final delay = Duration(
          seconds: (15 << exponent) + now.microsecond % 16,
        );
        await _setState(db, {
          'attempts': attempts + 1,
          'retry_after': now.add(delay).toIso8601String(),
        });
      }
    });
  }

  Future<SyncSummary> summary() async {
    final db = await _device._connect();
    final rows = await db.rawQuery(
      'SELECT o.id, o.blocked, w.payload, w.confirmed FROM workout_outbox o '
      'JOIN device_workout w ON w.scope = o.scope AND w.id = o.id '
      'WHERE o.scope = ? AND o.blocked IS NOT NULL ORDER BY o.ordinal',
      [_scope],
    );
    final count =
        Sqflite.firstIntValue(
          await db.rawQuery(
            'SELECT COUNT(*) FROM workout_outbox WHERE scope = ?',
            [_scope],
          ),
        ) ??
        0;
    final state = await db.query(
      'workout_sync_state',
      columns: ['last_success'],
      where: 'scope = ?',
      whereArgs: [_scope],
    );
    final last = state.firstOrNull?['last_success'] as String?;
    return (
      pending: count,
      issues: [
        for (final row in rows)
          (
            workoutId: row['id'] as String,
            reason: row['blocked'] as String,
            local: row['payload'] as String?,
            cloud: row['confirmed'] as String?,
          ),
      ],
      lastSuccess: last == null ? null : DateTime.parse(last),
    );
  }

  Future<void> useCloudAndArchive(String id) async {
    await (await _device._connect()).transaction((db) async {
      final blocked = await db.query(
        'workout_outbox',
        columns: ['blocked'],
        where: 'scope = ? AND id = ? AND blocked IS NOT NULL',
        whereArgs: [_scope, id],
      );
      if (blocked.isEmpty) return;
      final current = await _row(db, _scope, id);
      final drafts = await db.query(
        'workout_outbox',
        columns: ['payload'],
        where: 'scope = ? AND id = ?',
        whereArgs: [_scope, id],
        orderBy: 'ordinal',
      );
      final payloads = {
        for (final draft in drafts)
          if (draft['payload'] case final String payload) payload,
        if (current?['payload'] case final String payload) payload,
      };
      for (final payload in payloads) {
        await _archive(db, id, payload, blocked.first['blocked'] as String);
      }
      await db.delete(
        'workout_outbox',
        where: 'scope = ? AND id = ?',
        whereArgs: [_scope, id],
      );
      await _showConfirmedWhenReady(db, id);
    });
  }

  Future<List<String>> recoveryCopies() async {
    final rows = await (await _device._connect()).query(
      'workout_recovery',
      columns: ['payload'],
      where: 'scope = ?',
      whereArgs: [_scope],
      orderBy: 'saved_at DESC',
    );
    return [for (final row in rows) row['payload'] as String];
  }

  Future<void> _archive(
    DatabaseExecutor db,
    String id,
    String payload,
    String reason,
  ) async {
    await db.insert('workout_recovery', {
      'scope': _scope,
      'id': id,
      'payload': payload,
      'reason': reason,
      'saved_at': DateTime.now().toUtc().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
  }

  Future<void> _confirm(DatabaseExecutor db, PersonalChange change) async {
    final current = await _row(db, _scope, change.workoutId);
    if (current == null) await _putLocal(db, _scope, change.workoutId, null);
    final revision = current?['revision'] as int? ?? 0;
    if (change.revision < revision) return;
    await db.update(
      'device_workout',
      {'revision': change.revision, 'confirmed': change.payload},
      where: 'scope = ? AND id = ?',
      whereArgs: [_scope, change.workoutId],
    );
  }

  Future<void> _showConfirmedWhenReady(DatabaseExecutor db, String id) async {
    await db.rawUpdate(
      'UPDATE device_workout SET payload = confirmed WHERE scope = ? AND id = ? '
      'AND NOT EXISTS (SELECT 1 FROM workout_outbox WHERE scope = ? AND id = ?)',
      [_scope, id, _scope, id],
    );
  }

  Future<void> _setState(
    DatabaseExecutor db,
    Map<String, Object?> values,
  ) async {
    await db.insert('workout_sync_state', {
      'scope': _scope,
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
    await db.update(
      'workout_sync_state',
      values,
      where: 'scope = ?',
      whereArgs: [_scope],
    );
  }
}

Future<List<Workout>> _loadScoped(DatabaseExecutor db, String scope) async {
  final rows = await db.query(
    'device_workout',
    columns: ['payload'],
    where: 'scope = ? AND payload IS NOT NULL',
    whereArgs: [scope],
  );
  return [for (final row in rows) decodeWorkout(row['payload'] as String)];
}

Future<Map<String, Object?>?> _row(
  DatabaseExecutor db,
  String scope,
  String id,
) async => (await db.query(
  'device_workout',
  where: 'scope = ? AND id = ?',
  whereArgs: [scope, id],
  limit: 1,
)).firstOrNull;

Future<void> _putLocal(
  DatabaseExecutor db,
  String scope,
  String id,
  String? payload,
) async {
  await db.insert('device_workout', {
    'scope': scope,
    'id': id,
  }, conflictAlgorithm: ConflictAlgorithm.ignore);
  await db.update(
    'device_workout',
    {'payload': payload},
    where: 'scope = ? AND id = ?',
    whereArgs: [scope, id],
  );
}
