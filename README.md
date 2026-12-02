# MOVE.

Phase 2 adds sign-in and organization workspaces. See [Phase 2 setup and verification](PHASE-2.md) for backend startup, roles, deployment configuration, and the acceptance checklist.

Phase 3 adds an opt-in private native workout space. See [Phase 3 setup and verification](PHASE-3.md) for migration, sync flags, and the two-device checklist.

Phase 4 adds team exercise libraries, versioned workout programs, and member scheduling. See [Phase 4 setup and verification](PHASE-4.md).

A local-first personal workout companion for Android and iOS, with a responsive web build. Plan training, turn pasted Facebook instructions into an editable workout, and log sets with resumable timers.

## Run

Use Flutter 3.47 or later with Dart 3.13 or later.

```sh
flutter pub get
flutter run
flutter run -d chrome
```

The first launch shows a starter workout and an empty plan. Start the starter, add a workout from **Plan**, or try **See example** and **Analyze workout content** on **Today**. Paste text copied from Facebook and optionally attach a YouTube video URL. Review the original text and the suggested exercises, adjust the fields and date, then select **Save to workout plan**.

## Architecture

- `lib/ui` contains Flutter screens and forms. `WorkoutController` owns scheduling, progress and session transitions. Android and iOS use a SQLite repository with a checked status column and transactional writes. Web uses browser storage for this preview. Use one web tab per browser profile during a workout.
- `lib/assistant` contains the offline pattern parser, optional HTTPS transport and read-only A2UI explanation. The parser recognizes common sets, reps and duration phrases in English. Flutter validates the proposal, owns every editable field, and saves after explicit confirmation. Source text stays in the open form and review and is discarded after saving.
- The official GenUI package has been succeeded by Flutter's A2UI SDK. MOVE. uses `a2ui_flutter 0.5.0` and `a2ui_core 0.9.0` with A2UI v1.0. The app supplies a text-only catalog and binds the explanation as data. The catalog exposes zero actions or functions. [Flutter A2UI package](https://pub.dev/packages/a2ui_flutter/versions/0.5.0)

## Workout lifecycle

| Status | How MOVE. records it |
| --- | --- |
| Scheduled | Confirmed workout dated today or in the future |
| In progress | User starts today's workout. Set counts and active timer deadlines persist |
| Completed | User logs every prescribed set and finishes |
| Partial | User ends a session early after logging some sets |
| Skipped | User skips a planned workout or confirms ending with zero logged sets |
| Missed | A scheduled date passes before the session starts |
| Rest day | User schedules a recovery day |

The app reconciles past scheduled dates at launch, on resume and during foreground use. An in-progress workout remains available to resume across days. Rescheduling an upcoming workout moves it. Scheduling a finished, partial, skipped or missed workout again creates a new session and preserves history.

## Optional online assistant

The app works offline by default. The optional WSGI app in `server/assistant.py` exposes `POST /analyze`. It sends pasted workout instructions to the OpenAI Responses API, requests a structured proposal, validates the response and returns the draft. [OpenAI structured output documentation](https://developers.openai.com/api/docs/guides/structured-outputs)

Host `server.assistant:application` with a production WSGI server at a private, rate-limited HTTPS endpoint. Set `OPENAI_API_KEY`, `MOVE_OPENAI_MODEL` to a model supporting structured output, and a random `MOVE_ACCESS_TOKEN` of at least 24 characters on the server. For web, configure the exact browser origin in `MOVE_WEB_ORIGIN`. Keep request-body and authorization-header logging disabled at the ingress.

```sh
flutter run --dart-define=MOVE_ASSISTANT_URL=https://your-host.example/analyze
```

The online option asks for the access code and consent before sending text. The server credentials stay outside the app bundle. The YouTube link stays in the Flutter draft until it is saved.

## Verification and release

```sh
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
python3 -m unittest server.test_assistant
flutter build web --release
```

The implementation followed the feature-delivery workflow with MVVM, SQLite, forms, accessibility and adaptive layout guidance. Verification covered A2UI rendering, confirmation before saving, form edits, workout transitions, timer recovery, failed-save retry and layouts from 320 to 1,024 logical pixels. The Flutter tests ran in the local Flutter engine after the environment blocked the standard runner's loopback socket. The analyzer, release web build and mocked backend tests passed.

### Android and iOS smoke test

Connect a development device or start an emulator or simulator, then select its ID.

```sh
flutter devices
flutter test integration_test/native_workout_test.dart -d <device-id>
```

The test imports a sample post, checks that analysis creates only a draft, edits and saves the workout, logs a set, closes and reopens the SQLite connection, then resumes and ends the workout as partial. It checks the saved result in history and uses a dedicated temporary database. [Flutter integration testing](https://docs.flutter.dev/testing/integration-tests)

The smoke test compiled to an Android ARM64 Flutter bundle. An on-device run remains open because Android Debug Bridge could not bind its local socket and Xcode could not access CoreSimulator or the Swift package manifest cache. Set the registered application identifiers and production signing configuration before distributing a release. The optional online assistant requires hosting and a real provider smoke test.
# move
