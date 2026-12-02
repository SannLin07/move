# MOVE. Phase 2 implementation

MOVE. now has an account and organization workspace alongside the existing personal workout app. People can still open their device’s workout plans, guide a session, import Facebook content, and view progress without signing in. The Flutter app continues to use the existing native SQLite store and browser workout store.

## Implemented features

| Area | Behavior |
| --- | --- |
| Account | Verified email registration, password login and reset, recoverable session, sign-out, profile and time zone editing, English and Burmese preferences, image upload and removal, password-confirmed account deletion. |
| Personal workspace | The first authenticated account or workspace request creates one private server workspace and profile in a transaction. The personal option in Flutter opens the device-local Today, Plan, and Progress tabs. |
| Organizations | Create a team with an initial owner, switch teams from the workspace list, view details, edit its name, description and time zone, control member visibility, manage a logo, and deactivate a team. |
| Memberships | Owner, trainer and member roles are independent for each team. Owners can invite other owners, change eligible membership roles, suspend, reactivate or remove memberships, and view the roster. |
| Invitations | Issue a seven-day, single-use code, reissue a pending or expired code, cancel, accept, or decline. Expired codes cannot be used. Ownership of the verified email is checked on acceptance and decline. |
| Coaching | Owners can assign and unassign active members to active trainers. A member can have multiple trainers. Trainers see only their own active assignments and the assigned member’s name and email. The trainer’s workout planner link opens the existing device-local planner. |
| Platform administration | The platform scope grants an overview, team list and deactivation, user list, and user blocking and unblocking. A platform administrator needs a separate team membership to use team-only screens and endpoints. |

The browser release uses Serverpod’s HttpOnly cookie mode. Native clients use the Serverpod Flutter session manager with secure storage. The account and workspace screens include English and Burmese, form validation, loading, retry, empty and success states. The existing workout tabs and entry points remain available. Most legacy workout detail copy remains in English.

## Data and migrations

Serverpod 4.0.2 owns credentials, token records, and the global authorization scope. Its auth user is the user entity. The MOVE. schema keeps one profile per auth user.

| Model | Ownership and constraints |
| --- | --- |
| `UserProfile` | Unique auth user and email. Holds display name, locale, time zone, profile image and timestamps. |
| `Organization` | UUID, name, description, logo, kind, active state and timestamps. One unique personal workspace per profile. A team has memberships and no personal owner value. |
| `OrganizationSettings` | Unique organization foreign key. Holds IANA planning time zone and the description/logo visibility setting. Visibility starts disabled for new teams. |
| `OrganizationMembership` | Organization and user profile foreign keys. Unique organization/profile and organization/ID pairs. Per-team role and status. |
| `OrganizationInvitation` | Organization and normalized email unique within that organization. Uses a unique SHA-256 token hash, status and UTC expiry. Pending invitations have a hash. Terminal invitations clear their hash. |
| `TrainerMemberAssignment` | Organization, trainer membership and member membership foreign keys. Unique organization/trainer/member. Composite foreign keys require both memberships to belong to the recorded organization. |

The initial migration is `move_backend/move_server/migrations/20261129134349974/migration.sql`. It includes the Serverpod auth modules, uniqueness constraints, foreign keys and indexes. The reviewed SQL adds composite tenant keys and check constraints because 4.0.2 model relation generation emits single-column foreign keys. Keep those custom constraints when reviewing future generated migrations or repair SQL. Use a new migration for every change after the initial migration is deployed. Deploy this schema to a new MOVE. PostgreSQL database. The migration does not open or modify any device workout database.

The account and workspace data are online only. The device’s existing workout records remain accessible before login, after logout, and following account deletion. Signing into another account on the same device does not establish a separate legacy workout store. Team members cannot see that data through the server.

## API and authorization

| Module | Operations and authorization |
| --- | --- |
| `emailIdp`, framework auth | Registration start, verify and finish. Login. Password-reset start, verify and finish. The framework manages session status and revocation. |
| `account` | `getMe`, `updateProfile`, `setProfileImage`, `deleteAccount` use the authenticated principal. Deletion verifies the password and prevents deleting the only active owner of an active team. |
| `organizations` | `listWorkspaces` and `getWorkspace` are membership-scoped. `createOrganization` atomically creates its initial active owner. `updateOrganization`, `setLogo`, and `deactivateOrganization` require an active owner membership. |
| `memberships` | `listMembers`, `changeRole`, `setStatus` require an active owner. Owners cannot alter their own membership. Membership changes affecting roles or eligibility remove affected trainer links. |
| `invitations` | `invite`, `resend`, `listInvitations`, and `cancel` require an active owner. `listIncoming`, `accept`, and `reject` use the authenticated account’s verified email. |
| `trainers` | `listAssignments`, `assignMember`, and `removeAssignment` require an active owner. `listAssignedMembers` and `getAssignedMember` require the trainer’s active role and a matching assignment. |
| `platformAdmin` | `overview`, `listOrganizations`, `listUsers`, `deactivateOrganization`, and `setUserBlocked` require the separate platform scope. Blocking revokes affected sessions. |

The server derives users and roles from authenticated sessions and membership rows. It checks tenant ownership on path identifiers and database reads. Organization writes lock the tenant row and perform membership, assignment and invitation changes transactionally. Organization deactivation cancels pending invitations and closes team access. Invitation issuance and acceptance use a persistent per-account rate limit. Raw invitation codes are returned only to the authorized issuer and are absent from audit logs. Avoid request and response body logging on the API ingress.

## Run locally

1. Use Flutter 3.47 and Dart 3.13. Start PostgreSQL with an empty `move` and a separate `move_test` database owned by the `move` role. Match host and port with `move_backend/move_server/config/development.yaml` and `test.yaml`.
2. From `move_backend/move_server`, copy `config/passwords.yaml.example` to `config/passwords.yaml`. Set each database password and generate distinct private email and session hash peppers. The template lists the exact framework keys. Keep the file outside version control. Secret management can also provide the keys as `SERVERPOD_PASSWORD_<key>`.
3. Start local verification delivery and the server from `move_backend/move_server`.

   ```sh
   umask 077
   export MOVE_AUTH_CODE_DIR="$(mktemp -d)"
   dart pub get
   dart run bin/main.dart --mode development --apply-migrations
   ```

   Verification codes for local accounts appear in that private directory as registration or password-reset files. Read them as the developer completing the local signup and clear the directory after testing.
4. From the Flutter root, run `flutter pub get` and start the client. Android Emulator defaults to `http://10.0.2.2:8080/`. iOS Simulator and Chrome use localhost. For Chrome’s allowed local origin use `flutter run -d chrome --web-port 9000 --dart-define=MOVE_SERVER_URL=http://localhost:8080/`. Add `--dart-define=MOVE_WEB_COOKIE_AUTH=true` to exercise cookie mode in local Chrome.
5. Production builds need `--dart-define=MOVE_SERVER_URL=https://<api-host>/`. Set `SERVERPOD_ALLOWED_ORIGINS` to the exact trusted browser origin. Keep the frontend and API on the same site under HTTPS for the strict cookie. Configure real hosts, managed database, peppers, backup, and TLS on Serverpod Cloud. Cloud email integration is wired for registration and reset. Verify actual delivery in staging. Organization invitations use privately shared codes and have no email sender in this phase.

Only a trusted operator can grant the initial platform scope. For example, after verifying the intended account and in a privileged `psql` session with the `move_admin_email` variable set:

```sql
UPDATE serverpod_auth_core_user AS account
SET "scopeNames" = (account."scopeNames"::jsonb || '["move.platform.admin"]'::jsonb)::json
FROM serverpod_auth_idp_email_account AS email_account
WHERE account.id = email_account."authUserId"
  AND email_account.email = lower(:'move_admin_email')
  AND account.blocked = false
  AND NOT (account."scopeNames"::jsonb ? 'move.platform.admin');
```

The administrator signs out and back in to acquire the scope. To revoke administrator access in an operator environment, remove the scope and revoke existing tokens through Serverpod Auth.

## Manual acceptance

1. Save a personal workout before sign-in. From Today, open **Workspaces**, register an owner, then create Team A. Confirm the initial membership is Owner.
2. In **Invitations**, issue trainer and member codes. Register both recipients in separate browser profiles or devices. In **Your invitations**, accept the code matching each account. Try a code while signed in with the other email.
3. As owner, open **Trainers** and assign one active member to the trainer. Register a second member and leave them unassigned. As trainer, verify that only the assigned person is listed. A direct route to the unassigned member must be rejected.
4. Create Team B with a different owner. Verify Team A cannot open its team, member, assignment or invitation routes. Verify a non-administrator cannot access the platform console. Try suspending and reactivating the member.
5. Switch between Personal and any accessible team from **Workspaces**. Follow an existing guided workout with the server offline. Exercise set and rest timers, partial completion, and reopening local history. Reopen the app and verify the pre-login workout is still present.
6. Test password reset, session restoration, and logout. Confirm profile image and logo changes, then delete a disposable account. Confirm deletion cannot remove the sole active owner of an active team.

## Verification and handoff

Phase 3 subsequently passed the live Phase 2 integration suite against isolated PostgreSQL and fixed UTC workspace creation. See [PHASE-3.md](PHASE-3.md) for current verification.

Run `flutter analyze`, `flutter test`, `flutter build web --release` and `flutter test integration_test/native_workout_test.dart -d <device-id>` from the Flutter root. Run `python3 -m unittest discover -s server -p 'test_*.py'` for the separate optional assistant. From `move_backend/move_server`, run `dart analyze`, `dart test test/unit` and `dart test test/integration/phase2_test.dart`. The integration suite starts the test server, applies the migration to the isolated `move_test` database and runs the generated client over HTTP.

Both analyzers passed. The Flutter engine ran 12 passing tests, including 9 existing workout tests and 3 new workspace tests. All 3 backend policy unit tests and 4 optional-assistant Python tests passed. The web release build passed. A PostgreSQL integration attempt reached Serverpod startup and the environment rejected its database connection. Local PostgreSQL initialization also failed because shared memory is restricted. Live registration, database migration application, tenant authorization, native-device smoke, and Cloud delivery require staging verification before Phase 2 sign-off.

Phase 1 identified Serverpod 4.1.2 as a candidate baseline. This build pins the locally resolvable matching 4.0.2 runtime, CLI, generated client and auth modules. The Phase 2 model names supersede Phase 1’s provisional `Invitation` and `TrainerMemberLink` names. Phase 2 adds no cloud workout storage or sync operations. After Phase 2 approval, Phase 3 can implement the agreed workout data model, personal-data migration and explicit offline synchronization. Device-level account storage isolation and the legacy workout localization can be incorporated where those flows are migrated.

[Serverpod email sign-in](https://docs.serverpod.dev/concepts/authentication/providers/email/setup) · [Server-side sessions](https://docs.serverpod.dev/concepts/authentication/token-managers/server-side-sessions-token-manager) · [Web cookie authentication](https://docs.serverpod.dev/concepts/authentication/web-authentication) · [Database migrations](https://docs.serverpod.dev/concepts/data-and-the-database/database/migrations)
