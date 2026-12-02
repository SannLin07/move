part of 'workout_store.dart';

Future<void> _migrateGuestRecords(Database db) async {
  await _createPersonalSchema(db);
  final rows = await db.rawQuery(
    'SELECT rowid AS source_rowid, id, day, status, payload FROM workouts',
  );
  for (final row in rows) {
    final id = row['id'];
    final raw = row['payload'];
    String? payload;
    if (id is String && raw is String) {
      try {
        final workout = _decode(
          raw,
          fields: {'id': id, 'day': row['day'], 'status': row['status']},
        );
        final encoded = encodeWorkout(workout);
        decodeWorkout(encoded);
        payload = encoded;
      } on FormatException {
        // Keep the original row in the v1 snapshot for manual recovery.
      }
    }
    if (payload == null) {
      await db.insert('workout_quarantine', {
        'source_rowid': row['source_rowid'],
      });
    } else {
      await _putLocal(db, '', id as String, payload);
    }
  }
  await db.insert('workout_migration', {
    'version': 2,
    'source_count': rows.length,
    'completed_at': DateTime.now().toUtc().toIso8601String(),
  });
}

Future<void> _createPersonalSchema(Database db) async {
  final batch = db.batch();
  batch.execute(
    'CREATE TABLE device_workout (scope TEXT NOT NULL, id TEXT NOT NULL, payload TEXT, '
    'revision INTEGER NOT NULL DEFAULT 0, confirmed TEXT, PRIMARY KEY (scope, id))',
  );
  batch.execute(
    'CREATE TABLE workout_outbox (ordinal INTEGER PRIMARY KEY AUTOINCREMENT, '
    'scope TEXT NOT NULL, id TEXT NOT NULL, operation TEXT NOT NULL UNIQUE, kind TEXT NOT NULL, '
    'payload TEXT, predecessor TEXT, base INTEGER NOT NULL, blocked TEXT)',
  );
  batch.execute(
    'CREATE INDEX workout_outbox_scope ON workout_outbox (scope, id, ordinal)',
  );
  batch.execute(
    'CREATE TABLE workout_sync_state (scope TEXT PRIMARY KEY, cursor TEXT, '
    'attempts INTEGER NOT NULL DEFAULT 0, retry_after TEXT, last_success TEXT)',
  );
  batch.execute(
    'CREATE TABLE personal_guest_import (scope TEXT NOT NULL, id TEXT NOT NULL, PRIMARY KEY (scope, id))',
  );
  batch.execute(
    'CREATE TABLE workout_recovery (scope TEXT NOT NULL, id TEXT NOT NULL, payload TEXT NOT NULL, '
    'reason TEXT NOT NULL, saved_at TEXT NOT NULL, PRIMARY KEY (scope, id, payload))',
  );
  batch.execute(
    'CREATE TABLE workout_local_account (profile TEXT PRIMARY KEY, organization TEXT NOT NULL)',
  );
  batch.execute(
    'CREATE TABLE workout_quarantine (source_rowid INTEGER PRIMARY KEY)',
  );
  batch.execute(
    'CREATE TABLE workout_migration (version INTEGER PRIMARY KEY, source_count INTEGER NOT NULL, completed_at TEXT NOT NULL)',
  );
  await batch.commit(noResult: true);
}
