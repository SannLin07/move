# MOVE. Phase 3 — Personal workout sync and migration

Phase 3 follows the personal sync and migration scope in the Phase 2 handoff. Native account workouts become available after an explicit opt-in. Guest Today, Plan, Progress, Facebook review, guided sessions and the optional assistant remain usable offline. Web keeps its existing local workout store.

## Personal workouts

Open **Workspaces → Personal sync** to enable the signed-in account’s private workout space. **Open account workouts** opens the familiar workout tabs. **Copy device workouts** shows the count and asks for confirmation before importing. Existing guest workouts stay in the device scope. Another signed-in account sees its own workouts and can independently choose whether to copy guest data.

Account workouts use the profile’s planning time zone for their local calendar. Imported assignments preserve their literal date, UTC session and timer timestamps, order of exercises, and completed set counts. The server records its validated planning time zone when creating an assignment and marks the zone inferred for legacy imports. A set imported from a positional count carries legacy provenance. Missing observations and timestamps remain unknown.

The sync screen shows waiting changes, completed sync, paused sync, and conflicts. **Sync now** retries immediately. The automatic runner checks for changes on a timer and when returning to account workouts. A network failure leaves local writes and their retry information in SQLite. A competing change preserves the draft. Review the cloud and device versions, then choose the cloud version with a recovery copy kept on this device. The recovery export can be copied for manual review. Account workout deletion is explicit and syncs to other devices. Guest deletion only affects the guest scope.

## SQLite upgrade

The app upgrades the original native `move.db` from v1 to v2 in the database’s upgrade transaction. The v1 rows form a recovery snapshot. The migration copies validated records into the guest scope and records the migration and the source row count. Rows that fail validation stay in the snapshot and can be exported from guest **Settings** for review. The v2 store is the writer for all current native data. Clearing guest data also clears its legacy snapshot and quarantine records.

Account data, cached confirmed revisions, scoped cursors, outbox entries, processed import IDs and recovery copies share that database. An optimistic write and its outbox entry commit together. Operations remain queued across restart. A stable operation UUID survives retries. Per-workout predecessors enforce ordering, and blocked operations leave unrelated workouts free to sync. A pulled revision updates the confirmed copy while a pending device edit remains visible.

The signed-in principal and an unexpired native session gate access to cached account workouts after an offline restart. Team and platform authority continues to require live server authorization.

## Serverpod and PostgreSQL

The additive migration is `move_backend/move_server/migrations/20261129174040116/migration.sql`. It creates workout assignments, exercise snapshots, sessions, sets, change events, a per-workspace sync sequence, and operation receipts. Composite foreign keys enforce that exercises, sessions, and sets belong to the same tenant and assignment. A partial unique index enforces one active canonical session per personal workspace. Keep the custom SQL constraints when reviewing subsequent migrations. Serverpod 4.0.2 schema comparison reports the supplemental foreign keys and partial index as differences from its generated models. PostgreSQL catalog checks and a rejected cross-tenant insert confirmed the constraints are present. Review those definitions before using repair migrations.

| API | Behavior |
| --- | --- |
| `workoutSync.pushCommands` | Bounded, revisioned save, legacy import and delete commands. A server-side private workspace check gates the transaction. The workout, change event and receipt commit together. Identical replay returns the original outcome. |
| `workoutSync.pullChanges` | Returns a bounded page under an opaque cursor tied to the authorized workspace. A fresh installation starts at the beginning of the retained feed. The app commits each page and its cursor in SQLite. |

Every sync request checks the session, current profile, active membership and ownership of the personal workspace. A different account, team scope or its cursor is rejected. Deleted workouts produce a revisioned tombstone and their previous change payloads are cleared. Stale writes cannot recreate a deleted workout.

The pilot retains the feed, tombstones and operation receipts. A fresh device replays that feed in pages. Checkpoint snapshots, retention and compaction are production rollout work. Concurrent edits and incompatible starts enter review through explicit version conflicts. Compatible identical snapshots are idempotent. A late start that races with a confirmed miss also enters review. Team workout sync and web account workout sync are outside this pilot.

## Staging and manual acceptance

1. Use the isolated PostgreSQL and account setup from [PHASE-2.md](PHASE-2.md). From `move_backend/move_server`, run `MOVE_PERSONAL_SYNC_ENABLED=true dart run bin/main.dart --mode development --apply-migrations`.
2. Launch the native Flutter app against that server with `--dart-define=MOVE_PERSONAL_SYNC=true` and the same `MOVE_SERVER_URL` configuration used for Phase 2. Both feature flags default to off.
3. On device A, save guest workouts of several kinds, sign in, opt in, and review the copy count. Reopen the app and verify the guest originals and account copies are still available.
4. On device B, sign in to the same account, enable personal sync and check that the private records appear. Disable connectivity, work through a session and restart the app. Reconnect and confirm sets and history once from device A. Advance a plan concurrently from both devices and review the conflict without losing the pending version.
5. Delete a non-active workout and verify the other device receives the deletion. Sign in as a different account, check that account A’s workouts are hidden, and confirm the guest data remains accessible.

From the root, run `flutter analyze`, `flutter test`, and the native fixture with `flutter test integration_test/personal_sync_test.dart -d <device-id>`. From the server directory, run `dart analyze`, `dart test test/unit`, and `MOVE_PERSONAL_SYNC_ENABLED=true dart test test/integration/phase2_test.dart` against the isolated `move_test` database.

## Verification

Both analyzers passed. The Flutter engine ran 15 passing tests, including the 12 existing tests, two shared workout-policy tests, and the SQLite v1 migration and offline outbox fixture. The SQLite fixture executed against real SQLite through a headless test bridge. The web release build, three backend unit tests and four Python assistant tests passed.

Five live HTTP integration tests passed against an isolated local PostgreSQL 18.6 database, covering Phase 2 authentication and tenant management and the Phase 3 two-client sync flow. An initialized Phase 2 database also upgraded to Phase 3, retained a pre-upgrade row, and passed the sync acceptance scenario. Live testing corrected the default UTC validation and verified that fresh installs include the Phase 2 supplemental constraints.

CoreSimulator was unavailable and no Android device was connected. Native-device and Serverpod Cloud staging smoke tests remain rollout checks.

[Serverpod row locking](https://docs.serverpod.dev/concepts/data-and-the-database/database/row-locking) · [Serverpod migrations](https://docs.serverpod.dev/concepts/data-and-the-database/database/migrations) · [sqflite transaction and upgrade behavior](https://pub.dev/documentation/sqflite/latest/)
