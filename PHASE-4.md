# MOVE. Phase 4 — Exercise and workout management

Phase 4 adds a team training workspace for exercise catalogs, publishing, scheduling, and guided workouts. Open **Workspaces → Team → Team training**. The existing guest and private account workout flows remain available from their existing entry points.

## What each role can do

| Role | Training access |
| --- | --- |
| Organization owner | Maintain the team catalog and categories, publish and archive templates and plans, schedule workouts for active members, assign programs, and manage upcoming workouts. |
| Trainer | Maintain their own exercises, templates, and plans. Use active material from the shared team catalog. View schedules for linked members and manage the programs and scheduled workouts they created for those members. |
| Member | Read the active exercise library and their own schedule and programs. Open exercise instructions and HTTPS media links. Start today’s assigned workout and resume an active session. |

Every server request rechecks the active team membership. Trainer roster links are checked when the trainer reads or acts on a member’s schedule. A role change, suspended membership, or revoked trainer link changes access on the next request. Platform administration continues to use its own scope.

## Authoring and scheduling

- **Exercise library.** Create categories and exercises with instructions, equipment, and an optional HTTPS media link. Filter by category and archive or restore items. A category with active exercises can be archived after those exercises are moved or archived. Media opens externally.
- **Templates.** Select exercises and configure their order, sets, reps or seconds, and rest times. Publishing captures the exercise instructions, equipment, and media along with the prescription. Later catalog edits leave published snapshots intact.
- **Plans.** Assemble ordered workout and recovery slots. Each workout slot pins its template version. Publish changes as a new plan version and inspect earlier versions from the plan’s version history.
- **Schedule.** Pick an active member, template, and date for a single workout. Pick a member, plan version, and start date to assign a program. Program dates use the team’s planning time zone at assignment.
- **Program updates.** Apply a newer version from the member’s Programs view. The update changes future unstarted slots and preserves today’s, past, started, and completed workout snapshots. Explicitly cancelled slots stay cancelled. Scheduled workouts can also be rescheduled or cancelled individually before they start.
- **Member execution.** A member starts today’s workout from their schedule. Guided sets, exercise timers, rest timers, and completion use the existing workout experience. Team progress is saved to the server and is available when the member reopens the schedule.

Team management and execution use an active connection. Personal guest and private account workflows retain their existing offline behavior. The new management screens have English and Burmese copy.

## Schema and API

The Phase 4 migration is `move_backend/move_server/migrations/20261130093748633/migration.sql`. It adds categories, exercises, template and plan versions and lines, and enrolled programs. Schedule provenance and instructions attach to the existing workout assignment and exercise snapshot tables. The migration backfills the member on existing execution rows. The active-session constraint now applies per membership, allowing different members of a team to train independently.

Composite PostgreSQL foreign keys bind categories, versions, programs, assignments, and sessions to their team and subject. Fresh installations include the supplemental constraints from earlier phases. Serverpod’s generated-model comparison can report supplemental constraints as schema differences. Inspect the actual catalog and retain the verified constraints when reviewing any repair migration.

| Generated endpoint | Purpose |
| --- | --- |
| `exerciseLibrary` | Categories, exercise metadata, filters, archive and restore |
| `workoutTemplates` | Immutable template publications, exercise prescriptions, and history |
| `workoutPlans` | Immutable plan publications, workout and rest slots, and history |
| `teamScheduling` | Coaching roster, member schedule, program enrollment and updates |
| `teamExecution` | Member-only guided execution with revisioned progress |

Schedule requests use a stable request ID so retrying a submission does not duplicate assignments. A conflicting revision leaves the newer server version in place.

## Acceptance walkthrough

1. Apply the migration to a staging database using the Serverpod setup from [PHASE-2.md](PHASE-2.md). Use a team with an owner, a trainer, and two members. Link the trainer to one member.
2. As the trainer, create a category and add an exercise with instructions, equipment, and an HTTPS media link. Publish a template that uses it. Publish a plan with workout and recovery days.
3. Open **Workout schedule**, choose the linked member, and assign the plan. Schedule an additional standalone workout. Confirm that an unlinked member is unavailable to the trainer.
4. As the linked member, open the schedule and inspect the exercise details. Start an assigned workout on its scheduled day, log a set, and reopen it. Confirm the trainer can see the status and the member’s logged progress stays private.
5. As the trainer, publish a template and plan update. Apply the latest version in Programs. Confirm past and started workouts retain their original prescriptions and updated future slots reflect the new version.
6. Reschedule and cancel a future workout. Revoke the trainer’s roster link and verify the next schedule request is denied. Confirm the member still sees their own assignments.

The automated HTTP scenario lives in `move_backend/move_server/test/integration/phase2_test.dart` and exercises the same workflow. Run it against a disposable PostgreSQL test database from the server directory.

```sh
dart test test/integration/phase2_test.dart --plain-name 'team workout catalog'
```

## Verification

The three-phase migration chain was exercised on a fresh and upgraded PostgreSQL engine through PGlite. Both paths retained tenant constraints and rejected a cross-tenant category reference. The upgrade also retained a seeded active session and backfilled its membership. The local native PostgreSQL service was stopped, and the sandbox denied the shared memory needed to initialize a new native cluster.

The Phase 4 scenario passed through the generated HTTP client and Serverpod against the preapplied PGlite schema with seeded authenticated accounts. It covered tenant and trainer access, immutable history, idempotent scheduling, future-only program updates, and member session progress. The full signup-to-coaching suite still requires a native PostgreSQL test database. The PGlite connection pool could not complete the nested registration transaction. [PGlite](https://pglite.dev/docs/about)

Sixteen Flutter tests passed, including the new template and plan builder tests. Three backend unit tests and four Python assistant tests passed. The Dart analyzer and Flutter web release build also passed.

Native mobile-device and Serverpod Cloud smoke tests remain rollout checks.
