# MOVE. Phase 1 architecture proposal

**Assessment and design for approval** · 29 November 2026

Keep the existing Flutter app and its offline workout flow. Add Serverpod 4 and PostgreSQL as the authority for accounts, organization access, and synchronized workout data. Retain MOVE.’s existing native SQLite database as the app’s local source of truth and add a transactional outbox when synchronization is introduced. Import legacy workouts into a private personal workspace only after the user chooses an account and confirms the import.

This phase consisted of source inspection, review of recorded test and build evidence, and the architecture proposal.

## 1. Existing architecture assessment

| Area | Observed in the current project | Priority and impact |
| --- | --- | --- |
| Project structure | Flutter app at the root. `lib/main.dart` assembles screens and selects storage. `lib/ui` contains Today, planner, progress, session, and import screens. `lib/workouts` owns workout data and local rules. `lib/assistant` owns parsing and A2UI. `server` holds a standalone Python WSGI assistant. | Preserve the existing widgets and store contract during extraction. The Python endpoint is independent of workout persistence and can stay available through the transition. |
| State | `WorkoutController` is a `ChangeNotifier` with one in-memory workout map, a shared `busy` flag, `ready`, and one error string. The home widget loads it, reconciles dates on resume and on a timer, and passes it into screens. Writes are persisted before reflecting success. | Split data access, domain transitions, and view state before adding cloud work. A shared busy flag currently gates unrelated interactions. Sync cannot share this state or block a timer or set entry. See `lib/main.dart:56` and `lib/workouts/workout_controller.dart:234`. |
| Navigation | The three main tabs use an `IndexedStack` and `NavigationBar`. Details, review, sessions, and settings are pushed imperatively. | Preserve tab state and back behavior. Add URL routes, guest/account bootstrap, and workspace validation before bringing in invitations or membership switching. See `lib/main.dart:142`, `lib/ui/planner.dart:287`, and `lib/ui/workout_editor.dart:10`. |
| Native persistence | `WorkoutStore` exposes load, batch write, and clear. Android and iOS use `move.db` schema version 1 with an ID, day, checked status column, and JSON payload. Writes are transactional. Loads read the table and decode every record. | Preserve the storage seam and use additive SQLite migration. Add scoped queries, structured set identities, revisions, deletion metadata, and an outbox. A malformed row can fail the full load today. Give migration a recovery path and keep database-open errors distinct from an empty workout list. See `lib/workouts/workout_store.dart:8`. |
| Web persistence | `BrowserWorkoutStore` writes a whole serialized list through `SharedPreferencesAsync` using a read-modify-write operation. It has no cross-tab concurrency control or transactional outbox. | Preserve the web preview until browser storage migration is verified. Put web sync behind its own rollout gate. Browser preferences currently use LocalStorage. [Flutter shared_preferences storage](https://pub.dev/packages/shared_preferences) |
| Workout model and time | One `Workout` represents the exercise prescription, scheduled day, outcome, and session. Exercises have positional set counts. UTC start, end, set, and rest deadlines are stored where available. Missed workouts and weekly progress depend on the device’s calendar. | Separate reusable prescriptions, dated assignments, session execution, and logged sets. Define scheduling timezone and set identity before adding cross-device sync. Keep existing seven status meanings and timer recovery. See `lib/workouts/workout.dart:152` and `lib/workouts/workout_controller.dart:44`. |
| Import and AI | The offline parser recognizes English exercise patterns. The optional HTTPS endpoint uses a manually entered shared access code and returns a validated proposal. A2UI renders its explanation as text. The Flutter form controls edit, validation, confirmation, and save. | Keep the draft and save boundary. For the platform endpoint, add account-based authorization, request limits, and tenant policy before replacing the shared-code path. Keep offline parsing available during provider or network failure. See `lib/ui/facebook_entry.dart:32`, `lib/assistant/proposal_summary.dart:17`, and `server/assistant.py:128`. |
| Errors and localization | Startup has loading and retry states. Workout writes translate known validation and storage exceptions, and import has local busy and error handling. Strings, date patterns, and enum labels are English. | Introduce typed failures at the repository boundary and localize them in presentation. Give account expiry, pending sync, conflict, access revocation, and storage recovery separate states. See `lib/main.dart:183` and `lib/ui/design.dart:80`. |
| Tests and platforms | Android, iOS, and web targets are present. There are 5 domain tests, 4 widget tests, 4 mocked Python tests, and a native SQLite smoke test. The recorded baseline has analyzer, web release build, and local test passes. The smoke target compiled for Android ARM64. | Native installation and smoke execution remain unverified. No Serverpod, tenant authorization, migration, or multi-device tests exist yet. Treat these as release evidence to collect. See `README.md`, `test`, and `integration_test/native_workout_test.dart`. |

### Behavior to preserve during every rollout

- Today, the starter workout, planner, progress and history keep their current entry points. Guest access to personal training remains available offline.
- Pasted Facebook instructions and optional YouTube links still produce an editable draft. Saving requires explicit confirmation. AI analysis remains optional.
- Guided sets, timed exercises, rest timers, partial completion, recovery days, and reopening a session retain their current behavior. Repeating a past workout creates a new dated entry and preserves the previous history.
- Local saves continue to work before sign-in and during connectivity loss. Pending cloud work appears separately from the workout outcome.

## 2. Proposed Flutter structure

```text
lib/
  main.dart
  app/
    bootstrap/
    routing/
    theme/
  l10n/
    app_en.arb
    app_my.arb
  core/
    storage/
    sync/
    time/
  features/
    account/
    workspaces/
    today/
    workouts/
      domain/
      data/
      presentation/
    workout_import/
      domain/
      data/
      presentation/
    progress/
    notifications/
move_backend/
  move_server/
    lib/src/
      identity/
      organizations/
      workouts/
      sync/
      imports/
      notifications/
      generated/
    migrations/
    test/
  move_client/
test/
integration_test/
server/                  # Existing optional WSGI assistant during transition
```

Keep the current platform projects and Flutter package at the root. Add the Serverpod server and generated client beside the app after approval. Start with a single backend deployable. The proposed feature areas are code boundaries within it. Store generated transport models behind adapters and map them into Flutter domain types. Extract pure Dart workout rules where both server and client need parity and the reuse avoids divergent implementations.

- **Riverpod.** Use one `ProviderScope` and feature-scoped repositories, queries and notifiers. Scope providers to account and workspace. Use asynchronous state for bootstrap and I/O, and widget-local state for fields and short-lived timer animation. Introduce one adapter to the existing controller where it lets a screen migrate intact. Remove the adapter when the real provider takes ownership. [Riverpod notifiers](https://riverpod.dev/docs/concepts2/providers)
- **GoRouter.** Preserve Today, Plan, and Progress stacks with a stateful shell where independent tab history is needed. Route by workspace and record IDs, for example `/workspaces/:workspaceId/today` and `/workspaces/:workspaceId/sessions/:sessionId`. Keep a reachable guest personal area and explicit startup, sign-in, invalid-link, and access-lost destinations. Recheck workspace access on deep links. Router guards handle navigation and server policies authorize data. [GoRouter stateful shell](https://pub.dev/documentation/go_router/latest/go_router/StatefulShellRoute-class.html)
- **English and Burmese.** Generate `en` and `my` strings from ARB files using Flutter’s `gen-l10n`. Localize calendar displays, numbers, plurals, exercises bundled by MOVE., status labels, errors, consent, and notification text. Preserve user-entered workout names and source text. Use a locale override with device language and English fallback. The Flutter SDK installed in this workspace contains Burmese framework delegates. Verify Myanmar glyph shaping, date picker, narrow layouts, and screen readers on each target. Burmese app copy and Burmese workout parsing have separate acceptance criteria. Roll out Burmese parsing only after native-language fixtures pass. [Flutter localization](https://docs.flutter.dev/ui/internationalization) · [Supported Material locales](https://api.flutter.dev/flutter/flutter_localizations/GlobalMaterialLocalizations-class.html)

## 3. Backend architecture and verified Serverpod capabilities

**Candidate baseline.** Serverpod **4.1.2** was the current stable package when checked. Keep the CLI, runtime, auth family, client libraries, and generated code on matching supported 4.1 releases. Verify package resolution with MOVE.’s Flutter 3.47 and Dart 3.13 baseline before pinning the production set. Use PostgreSQL locally or in CI and managed PostgreSQL in separate Serverpod Cloud staging and production projects. Cloud says it applies migrations on deployment, provisions TLS, and hosts projects in Frankfurt. Confirm real client latency from the intended markets, data residency requirements, and the selected plan’s backup and restore behavior in staging. [Serverpod versions](https://pub.dev/packages/serverpod/versions) · [Cloud deployment](https://docs.serverpod.dev/deployments/deploy-to-serverpod-cloud) · [Managed database](https://docs.serverpod.dev/cloud/guides/database/)

| Capability | Verified framework behavior and proposed use |
| --- | --- |
| Typed APIs | Extend `Endpoint`. Endpoint methods receive `Session` and return supported typed `Future` or `Stream` values. `serverpod generate` generates the client contract. Use typed DTOs with stable business error codes. [Endpoints](https://docs.serverpod.dev/concepts/working-with-endpoints/) |
| Authentication | Use the `serverpod_auth_idp` module and `FlutterAuthSessionManager`. On the server, `session.authenticated` identifies the caller. `requireLogin` and `requiredScopes` provide endpoint-level checks. Prefer server-side sessions for revocation in the pilot, and verify the selected session storage and browser cookie setup. Membership and resource access are checked by MOVE. on each call. [Authentication basics](https://docs.serverpod.dev/concepts/authentication/basics) · [Server-side sessions](https://docs.serverpod.dev/concepts/authentication/token-managers/server-side-sessions-token-manager) · [Auth setup](https://docs.serverpod.dev/concepts/authentication/setup) |
| Schema and transactions | Use generated models and relations, `session.db.transaction`, and reviewed versioned migrations. Use custom migration SQL where composite foreign keys or conditional uniqueness require it. Keep server mutations, idempotency receipts, and change events in the same transaction. [Migrations](https://docs.serverpod.dev/concepts/data-and-the-database/database/migrations) · [Row locking](https://docs.serverpod.dev/concepts/data-and-the-database/database/row-locking) |
| Client-side SQLite | `database: client` generates local tables and `database: all` generates both sides. The generated `Client.createSession` opens the client SQLite DB and applies client migrations by default. Client queries can use `Model.db.watch` in 4.1. Browser use needs matching WASM and worker assets for the documented multi-tab setup. Keep MOVE.’s existing `sqflite` storage in the first rollout to minimize migration risk. [Client-side database](https://docs.serverpod.dev/concepts/data-and-the-database/database/client-side-database) |
| Automatic sync | `database: sync`, `createSyncSession`, `client.offlineSync.syncOnce` and `syncContinuously` are documented for the experimental module. The engine uses field-level merges and personal/shared spaces with read/write permissions. The 4.1 release notes defer production readiness. MOVE. needs command-level transitions, membership-linked authorization, and explicit conflict handling. Use generated endpoint transport with a MOVE.-owned sync protocol. Keep automatic sync out of production until a separate evaluation proves parity with these needs. [Serverpod changelog](https://pub.dev/packages/serverpod/changelog) · [Offline sync package](https://pub.dev/packages/serverpod_offline_sync) |
| Deferred background work | Serverpod Future Calls can schedule typed server work. Introduce them, or an equivalent persistent dispatcher, for notification delivery only after the database and authorization contracts are stable. They are also an option for periodic operational work. Local exercise and rest timers stay device-driven. [Serverpod scheduling](https://docs.serverpod.dev/concepts/scheduling/future-calls) |

```mermaid
flowchart TB
    UI["Flutter screens"]
    Local["Local repository and outbox"]
    API["Authenticated Serverpod endpoints"]
    PG["PostgreSQL records and change feed"]
    AI["Optional workout analysis"]
    UI --> Local
    Local <--> API
    API --> PG
    API --> AI
```

## 4. Database relationships and ownership

A workspace is an `Organization` row with a `personal` or `team` kind. Each account has at most one personal workspace and can belong to multiple teams. Personal membership is exclusive to the account and grants full personal planning and execution capabilities. Team membership, trainer links, and invitations are scoped by organization. The actor who creates an assignment and the member whose workout it is have separate identifiers.

```mermaid
erDiagram
    USER_PROFILE ||--o{ ORGANIZATION_MEMBERSHIP : holds
    ORGANIZATION ||--o{ ORGANIZATION_MEMBERSHIP : includes
    ORGANIZATION_MEMBERSHIP ||--o{ WORKOUT_ASSIGNMENT : receives
    WORKOUT_ASSIGNMENT ||--o| WORKOUT_SESSION : yields
    WORKOUT_SESSION ||--o{ WORKOUT_SET : records
```

| Entities | Role and relationships | Key constraints |
| --- | --- | --- |
| Auth user and `UserProfile` | Serverpod owns credentials and sessions. One MOVE. profile maps to the auth user and holds display name, preferred locale, and personal planning timezone. | Unique auth-user mapping. Workspace roster queries return a limited profile projection. |
| `Organization`, `OrganizationMembership` | Tenant of all business data. Membership joins profile and organization and records role, status, and authorization generation. | Unique organization/user. One personal organization per account. Creation and owner assignment are atomic. Ownership transfer and role changes keep at least one active owner for team workspaces. |
| `TrainerMemberLink`, `Invitation` | Link a trainer and member of the same team for coaching. Invite a verified email into a specific team role with a single-use secret, expiry, and acceptance state. | Composite tenant foreign keys on linked memberships. Invitation secret hash only. Membership creation and invite consumption are one transaction. |
| `Exercise`, `WorkoutTemplate`, `WorkoutTemplateVersion`, `TemplateExercise` | Tenant-owned exercise catalog and reusable prescriptions. Version lines capture ordering, text, sets, target/unit, rest, and tutorial reference. Published versions are immutable. | Owner or authorized trainer publishes. Version and ordinal are unique within parent. Archived catalog items preserve historical display. |
| `WorkoutPlan`, `WorkoutPlanItem` | Tenant-owned plan with ordered template/version and recovery slots. Edits affect future materialization. A dated result stores its own snapshot and may reference its source plan/version. | Plan items reference only same-tenant records. Repeated generation uses a stable occurrence key to avoid duplicate assignments. |
| `WorkoutAssignment`, `AssignmentExercise` | One dated training or recovery entry for a specific membership. Holds date-only value, planning timezone, optional plan source, revision, and exercise snapshot. | Client-generated UUIDs permitted for local creation. Tenant and subject are fixed. A reschedule before start changes the date/revision. Once started the snapshot is locked. Repeating a historical workout creates a new assignment. |
| `WorkoutSession`, `WorkoutSet` | A session executes an assignment and records lifecycle, UTC activity timestamps, and timer deadlines. Each logged set references the prescribed exercise and records ordinal and any observed performance. | One canonical session per assignment initially. Enforce at most one active canonical session per account. Unique session/exercise/ordinal. A set references the same tenant, assignment, and snapshot as its session. |
| Workout history and progress | Authorized read projections over assignment dispositions, session outcomes, and accepted set facts. Compute weekly counts using the scheduled date semantics already visible in MOVE. | No independently writable history copy. Index tenant/subject/date for history. Add rebuildable rollups only if measured queries require them. |
| `Notification`, `NotificationDelivery` | Tenant-scoped inbox record for one recipient. Delivery jobs link to the inbox record and carry delivery status and deduplication information. | Unique recipient/event key. Generate delivery work with the source mutation. Check access again before delivery. |
| `SyncScopeHead`, `ChangeEvent`, `MutationReceipt`, `LegacyImportMap` | Scope sequence and change feed, authenticated idempotency receipt, and source-to-target legacy record mapping. Device ID is a diagnostic and scheduling hint. | Unique scope/sequence, actor/tenant/operation ID, and account/legacy workout ID. Write changes and receipts with the aggregate transaction. Document expiry of cursors, receipts, and tombstones as one compatible policy. |

Use stable UUIDs across clients, with server-enforced ownership. Tenant-owned parent relationships use composite tenant-plus-ID keys so a wrong-tenant reference fails at the database boundary. Keep PostgreSQL FK and index definitions reviewed in migrations. Use date-only scheduling with an explicit IANA planning timezone. Locale affects display. Instants such as session start and a timer deadline use UTC. Keep an assignment’s timezone stable through travel and daylight-saving changes.

**Status projection.** Pending synchronization is a separate UI state. A recovery assignment is **Rest day**. An upcoming or current training assignment is **Scheduled** until its execution state changes. An active session is **In progress**. On finish, all prescribed sets yields **Completed**, some yields **Partial**, and zero yields **Skipped**. An explicit skip before starting also yields **Skipped**. After its planned local day has passed with no accepted start or skip, an assignment is **Missed**. Keep an in-progress session resumable across days. Handle delayed offline starts under the conflict policy below.

## 5. API and module design

The method names below describe **proposed MOVE. contracts** for the generated endpoint transport. DTOs use stable IDs, versions, and typed business outcomes. Return the smallest projection each caller needs.

| Module | Proposed commands and queries | Authority and delivery |
| --- | --- | --- |
| Identity | `getMe`, `updateProfile`, `listWorkspaces`, `bootstrapWorkspace` | Actor comes from auth context. First authenticated onboarding creates the private workspace idempotently. Read back scoped capabilities and locale. |
| Organizations | `createOrganization`, `invite`, `acceptInvitation`, `changeRole`, `revokeMembership`, `linkTrainer` | Online and transactional. Use audit events. Delivery of invitation email occurs after commit. |
| Workout library and plans | `listExercises`, `listTemplates`, `publishTemplate`, `savePlan`, `assignPlan`, `getToday`, `listAssignments` | Authoring and assignment of team plans are online in the first team rollout. Personal workout edits and recovery use queued commands. Readers get only authorized versions and snapshots. |
| Sessions and progress | `startSession`, `startTimedSet`, `logSet`, `skipRest`, `finishSession`, `skipAssignment`, `listHistory`, `getWeekProgress` | Reuse the same handlers for queued and direct operations. Validate the assignment, current session state, and set log. History can be rendered locally from authorized data. |
| Sync and legacy import | `listScopes`, `beginSnapshot`, `readSnapshotPage`, `pullChanges`, `pushCommands`, `importLegacyBatch` | Each request rechecks scope access. Bounded responses, opaque cursor, typed per-command results, and explicit reconciliation for legacy data. |
| Workout analysis | `analyzeWorkout` | Optional authenticated online call. Respect user consent and limits, return a validated draft, and persist workouts only through the ordinary save command. |
| Notifications | `listNotifications`, `markRead`, `updatePreferences` | In-app inbox first. Add push providers only when delivery and device registration are in scope. Avoid private workout details in delivery payloads. |

Use stable error codes for unauthenticated, forbidden, not found, invalid input, version conflict, snapshot reset, throttled, and temporarily unavailable. Server logs keep trace IDs and sanitized error classes. The client uses localized explanations and preserves unsaved form contents on retryable failure.

## 6. Offline-first synchronization

### Local storage and the write path

Keep one `move.db` per application installation on native platforms, with rows scoped to the local guest or authenticated account and workspace. Add domain tables and metadata **inside that database**. A command, its optimistic local changes or pending overlay, and its outbox row commit together. Views observe the local repository. Network calls feed confirmed changes through the same repository. If a pulled change overlaps a pending edit, preserve the pending intent until the user or a domain-specific merge policy resolves it.

Continue the web preview with its existing persistence during the first native rollout. Before web sync, migrate the existing browser records into a **single transactional browser store**, proposed as IndexedDB. Import under the same origin, verify counts and digests, then switch the repository’s writer. Test concurrent tabs, origin changes, private browsing, quota, and eviction. Offer a deliberate export/import path if the deployment origin changes. Avoid opening a second workout database on native or leaving the browser preference record writable after cutover.

### Push, pull, and recovery

```mermaid
sequenceDiagram
    participant App as Flutter app
    participant DB as Local database
    participant API as Serverpod
    participant PG as PostgreSQL
    App->>DB: Save intent and outbox in one transaction
    DB-->>App: Show saved locally
    App->>API: Push command with stable operation ID
    API->>PG: Authorize and commit change plus receipt
    PG-->>API: Canonical version and change event
    API-->>App: Acknowledgment or typed conflict
    App->>API: Pull changes using scope cursor
    API-->>App: Authorized updates and tombstones
    App->>DB: Apply page and cursor atomically
```

- **Outbox.** Store operation UUID, authenticated account and workspace, aggregate ID, operation type, predecessor, base server version, payload schema version, attempts, and next attempt time. Drain in dependency order per aggregate. Move unrelated aggregates independently. An accepted predecessor gives the next dependent command its new server version. A foreign change to the same aggregate triggers conflict handling.
- **Retries and duplicates.** Trigger on foreground, connectivity changes, or explicit retry. Back off with jitter for transient failures or throttling. Preserve the same operation UUID after timeout or lost acknowledgment. Receipt uniqueness and request hash distinguish duplicate replay from a reused key with a different body. Reauthorize before returning any stored outcome. Pause on expired auth. Block revoked or rejected commands and their dependents while unrelated valid work continues. Apply acknowledgments idempotently. A mobile background wake-up is an optimization.
- **Consistent pull.** Start with a shared published-catalog scope and private member-workout scopes. Trainer roster and member history reads are online for the first team rollout. Issue cursors bound to the authorized account, scope and access generation. Serialize sequence allocation and writing under the same per-scope head lock held through commit so a cursor cannot skip a late-committing change. Apply records, tombstones and the next cursor in one client transaction. Optional streams may wake a pull and can disconnect safely.
- **Initial snapshot and reset.** Capture the current scope head, page current authorized records by stable key into a staged view, and replay from that head before switching the view. Apply replay by record version so an earlier event cannot overwrite a later paged record. Record moving out of a scope emits a tombstone there. Restart if authorization changes mid-snapshot. An expired cursor requires a new snapshot while valid unacknowledged operations remain available for reconciliation.
- **Deletes and revocation.** A deletion is a versioned command that writes a minimal tombstone. Expired clients resnapshot before replay and server policy rejects stale resurrection. Full purge and retention must be consistent with snapshot and receipt windows. Membership or trainer-link revocation changes accessible scopes immediately on the server. On reconnect, hide and clear inaccessible cached content and block its outbox. An offline device cannot receive immediate revocation. Limit cached team-member private data in the first team release and define an offline access window for team data. Keep guest workouts and unrelated accounts isolated.

### Conflict and multi-device rules

| Collision | Proposed behavior |
| --- | --- |
| Identical retry or repeated set tap | Replay the accepted result by operation ID. A unique set ordinal within a session exercise prevents a second logical set. Treat semantically equivalent duplicates as already logged. |
| Concurrent plan edits or reschedules | Require the expected revision. Surface the current plan and preserve the user’s draft. Let the user perform an explicit reapply or create a new personal copy where allowed. |
| Two devices start the same assignment | Use the existing canonical session only when prescription and pending intent are compatible. Deduplicate equivalent sets. Preserve conflicting observed values for review. |
| Two devices start different workouts offline | Both devices may show a provisional local session. Server enforces one canonical active session per account. Keep other unsynced progress in a recoverable private conflict state and offer a resolution. Never silently count or discard the second attempt. |
| Finalize races with late set events | Finalization depends on accepted set commands and derives the outcome from server set facts. A late set against an already-finalized workout requires review. Preserve the accepted history until an explicit authorized correction. |
| Offline execution arrives after the assignment became missed | Check the recorded start against the assignment, planning timezone, and agreed grace and clock-skew policy. When valid, replace the derived missed outcome with the execution outcome. Otherwise preserve the pending effort for review. Server-recorded receipt time stays distinct from client-recorded activity time. |
| Delete or revocation versus pending edit | Tombstones and access checks take precedence. Reject stale reconstructions and prevent user actions from restoring unauthorized content. Retain only recovery data that the account is still entitled to access. |

### User-facing states

| Surface | Loading and empty | Success and recovery |
| --- | --- | --- |
| Today, Plan, History | Show cached data during refresh. Show initial loading only without usable local data. Provide contextual empty states and actions to add or start a workout. | Display saved locally, pending, synced, or needs attention independently of workout status. Keep recovery actions available with stale data. |
| Review and session | Validate inline, keep edits when analysis or save fails, and isolate button-level loading. Timers continue from persisted deadlines. | Confirm local saves immediately. Render synced acknowledgment separately. Restore from SQLite after a process restart. A conflict shows the affected change without blocking unrelated training. |
| Account and tenant bootstrap | Distinguish signed out, verifying, and offline with known access. Keep the personal guest experience reachable. | Pause sync on auth expiry and resume after sign-in to the same account. For removed access, explain the change and return the user to an available workspace. |

## 7. Security and tenant isolation

| Role | Proposed default access |
| --- | --- |
| Platform Administrator | Manage platform operations, organization status, and audited support actions with an explicit platform scope. Any access to member content requires a separately designed and audited support grant. |
| Organization Owner | Manage the team, membership, invitations, templates, plans, and assignment administration within the team. See operational assignment status. Access to detailed member set data requires an explicit coaching or other approved grant. |
| Trainer | Maintain permitted templates and plans, assign workouts to linked members, and read approved progress for those linked members only. Editing a member’s recorded sets requires a future dedicated policy. |
| Member | Manage their personal workspace and read or execute their own team assignments. See only their own detailed history. Team-managed plan changes require the trainer or owner. |

- Require login for platform data. Derive the actor from `Session`, validate workspace membership, and then evaluate action and resource ownership including subject links. Check this for single IDs, list filters, pull feeds, batch commands, exports, and notifications. Tenant role is membership-backed. Limit global token scopes to platform capabilities.
- Use composite tenant foreign keys and scoped repositories as the initial database and service defenses. Test PostgreSQL row-level security in staging as an additional layer. If used, set trusted per-request context within the transaction, prove the pooled connection cannot leak it, and verify a non-owner, non-bypass runtime role. Tenant-only RLS still needs member-level service policies. [PostgreSQL row security](https://www.postgresql.org/docs/17/ddl-rowsecurity.html)
- Use platform-backed credential storage and the documented browser cookie path, with verified secure cookie, origin, and request-forgery behavior. Account switching must stop active workers and clear scoped provider state before showing another account’s data. Protect unreconciled personal work before any local reset. [Serverpod web cookie authentication](https://docs.serverpod.dev/concepts/authentication/web-authentication)
- Bind invitation acceptance to the authenticated, verified email and intended organization. Expire and consume tokens transactionally. Rate-limit invitations and AI calls. Audit membership changes, support access, and security-sensitive actions without raw pasted posts, tokens, or private workout details in telemetry.
- Keep AI provider credentials on the server. Preserve consent for transferring pasted content. Send only the needed text, treat input and output as untrusted, and retain text-only A2UI rendering plus ordinary edit-and-confirm. The online provider path stays optional.
- Specify retention, user export, and account erasure before rollout. Distinguish clearing a device cache from deleting synchronized account data. Use retention-aware tombstones and prevent rejoining an organization from revealing data that policy allows only to current members.

## 8. Migration without data loss

**Start private.** Guest workouts remain available in the current store before sign-in. When a user chooses an account, show the proposed import count and private destination. Creating or joining a team never moves their guest data into that team.

| Legacy data | Destination and preservation rule |
| --- | --- |
| Workout UUID, title, scheduled date, tutorial, and ordered exercise prescription | One private assignment per legacy workout with a stable source ID mapping and an exact prescription snapshot. Keep the original calendar date. Record timezone provenance if the time zone was inferred, and never shift the original scheduled date. |
| Scheduled, skipped, missed, and rest day | Preserve each disposition. Classify a skip without a recorded start as assignment-only. Create no fake execution rows for entries with no evidence of a workout session. |
| In progress, completed, partial, and started-then-skipped | Reconstruct the session and existing status from recorded data. Preserve stored start/end timestamps, current rest/set deadlines, and active state where valid. Keep missing timestamps unknown. An already elapsed deadline resolves normally on resume. |
| Positional completed-set counts | Create one set fact per recorded completion with deterministic IDs per legacy workout, exercise position and set ordinal. Mark provenance as legacy. Actual reps, duration, or individual set timestamps stay unknown unless present in the source. |
| Workout plan and progress experience | The current planner is a list of dated workout records. Preserve those entries. Rebuild history and weekly totals from migrated facts, validating per-day, per-status and per-exercise counts. Create reusable recurring plans only when the user explicitly builds one. |

1. **Additive local upgrade.** Keep the original database file. In one transaction, add the destination tables and create a migration journal. Backfill from a consistent source using the v1 decoder plus migration-specific validation. Keep the v1 rows as a temporary read-only recovery snapshot after cutover. Allow only one active writer. Detect malformed rows, preserve them, and surface an actionable recovery state.
2. **Dry run and reconcile.** Compare normalized fingerprints including IDs, dates, dispositions, snapshot contents, UTC timestamps, positional counts, timer deadlines, and stored totals. Fixtures cover all seven statuses, two actual devices importing the same source, divergent copies of the same ID, and interrupted upgrades. Quarantine ambiguous conflicts without silently deduplicating by title or date.
3. **Idempotent cloud import.** Bounded authenticated batches are pinned to the chosen account and its personal workspace. Server enforces unique account/legacy UUID and stable batch/row receipts. A matching receipt safely resumes after a crash or lost acknowledgment. Same ID with changed content prompts review. Preserve a second active legacy session as a private conflict for recovery if the canonical active-session constraint blocks activation.
4. **Cutover and rollback.** Enable per account and platform after local, server, and rehydration checks pass. Keep new local workout edits available while cloud import is paused. Reconcile edits made during import through the same outbox without overwriting an accepted snapshot. If server rollout is disabled, continue from current local data. A rollback app version must understand the new local schema or ship an explicit forward recovery. Never fall back to stale v1 data and lose post-cutover writes. Retire the migration snapshot only after verification and the approved recovery window.

## 9. Testing and release gates

| Level | Evidence required |
| --- | --- |
| Flutter domain and presentation | Keep the existing regression suite. Cover all lifecycle transitions, midnight, DST, device clock changes, reschedule versus repeat, timer recovery, drafts, locale switching, Burmese glyphs and long labels, restored tab stacks, and all loading/empty/error/success states. |
| SQLite and browser migration | Run real v1 fixtures through an upgrade and restart. Compare records and reconstructed stats. Interrupt during migration, outbox commit, and snapshot application. Verify local work survives auth failures, storage errors, and browser platform edge cases. |
| Serverpod and PostgreSQL | Use generated `withServerpod` helpers for endpoint and database integration. Add live generated-client contract checks for authentication, permissions, serialization, and token revocation. Cover cross-tenant identifiers and foreign keys, role changes during requests, duplicate invitations, and any RLS policies under the actual runtime role. [Serverpod integration testing](https://docs.serverpod.dev/concepts/testing/get-started) |
| Two-device synchronization | Prove retry after commit but before acknowledgment, concurrent commits around the cursor, duplicate sets, stale edits, delete replay, cursor expiry, active-session collisions, membership removal, and late logs racing with finish. Use a scripted network partition and assert no loss or double counting. |
| Device and Cloud staging | Run the existing native SQLite smoke on Android and iOS and extend it to account and offline recovery. Verify the web preview and web storage cutover independently. Confirm migrations, backward-compatible clients, restore from backup, and feature-flag rollback on staging before production. |

Native verification, staging deployment and multi-device execution remain release gates. The assessment uses the recorded baseline results.

## 10. Implementation phases and approval

| Phase | Smallest useful delivery | Exit evidence |
| --- | --- | --- |
| 1 · Assessment | Review existing code, confirm framework capabilities, and agree on the data and access model. | Approval of this proposal and its first implementation slice. |
| 2 · Preserve and add app seams | Keep current widgets working while introducing feature boundaries, Riverpod composition, GoRouter shell, and locale infrastructure. Start English/Burmese resource extraction on the first migrated slice. | Existing guest flows pass on all supported targets. Routes, state restoration, and local writes are equivalent. |
| 3 · Backend foundation | Add server and generated client only. Provision staging PostgreSQL. Implement identity/profile, private workspace bootstrap, membership policies, supported sessions, and constraint tests. Keep cloud workout writes gated off. | Verified SDK/package resolution, reproducible migration, authenticated staging bootstrap, and authorization isolation tests. |
| 4 · Personal offline sync and migration | Add native outbox, private snapshot/pull/push, session operations, and idempotent personal data import. Pilot opt-in. | Two-device and recovery tests pass, with zero missing legacy workouts and set counts. Disabled-cloud operation still supports local training. |
| 5 · Team workflows | Add team memberships, invitations, trainer links, template publishing, plan assignment, and scoped member execution. Add web transactional storage only when its migration gate passes. | Cross-tenant and revocation tests pass. Verify organization/member privacy and devices with competing offline sessions. |
| 6 · Platform extensions | Migrate optional assistant transport after contract parity, add in-app notifications, extend localization coverage, and evaluate push delivery and additional offline use cases. | Stage provider failure and consent checks, localization review, device smoke tests, and a recoverable production rollout. |

The proposal recommends private personal workspaces, SQLite plus explicit synchronization, and controlled trainer visibility. Before authorizing team rollout, confirm owner access to member details, the offline team-access and delayed-workout grace windows, and the data residency and retention choices. **Approval requested for Phase 2 only. Backend implementation remains paused.**
