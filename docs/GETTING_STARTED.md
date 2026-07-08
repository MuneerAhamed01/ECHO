# Getting Started

Follow these steps after cloning the repository.

## Prerequisites

- Flutter SDK (stable channel)
- Dart SDK ^3.12.0 (included with Flutter)
- Melos (`dart pub global activate melos`)

## Setup (one time)

```bash
# From repo root
cd candy_crush_new

# Install workspace dependencies
dart pub get
dart pub global activate melos
melos bootstrap
```

## Verify Foundation

```bash
# Engine tests (fast, no Flutter)
melos run test:engine

# Static analysis
melos run analyze

# All tests (engine + app)
melos run test
```

## Code Generation

After changing Freezed or json_serializable models:

```bash
cd packages/echo_app
dart run build_runner build
```

## Run the App

```bash
cd packages/echo_app
flutter run
```

Default startup uses **dev** environment with Firebase disabled and NoOp analytics/crashlytics.

### Environment flags

| Flag | Values | Default |
|------|--------|---------|
| `APP_ENV` | `dev`, `staging`, `prod` | `dev` |
| `ENABLE_FIREBASE` | `true`, `false` | `false` |
| `APP_NAME` | string | `Echo Puzzle` |
| `APP_VERSION` | string | `0.1.0` |

```bash
flutter run --dart-define=APP_ENV=staging --dart-define=ENABLE_FIREBASE=true
```

Firebase is only activated when `ENABLE_FIREBASE=true` **and** `APP_ENV` is `staging` or `prod`.

## Firebase Setup (before production telemetry)

1. Create a Firebase project in the [Firebase Console](https://console.firebase.google.com/).
2. Install FlutterFire CLI: `dart pub global activate flutterfire_cli`
3. From `packages/echo_app`: `flutterfire configure`
4. Replace the placeholder `lib/firebase/firebase_options.dart` with the generated file.
5. Run with `--dart-define=APP_ENV=staging --dart-define=ENABLE_FIREBASE=true`.

You should see the Home screen with "Foundation Ready" and a button to play Level 1.

## Open in IDE

Open the **repo root** (`candy_crush_new/`) in Cursor or VS Code, not `packages/echo_app/`.

For Flutter run/debug, set the working directory to `packages/echo_app` or use a launch config.

## What to Read First

1. [00-START-HERE.md](00-START-HERE.md)
2. [AGENTS.md](../AGENTS.md) — especially if using Cursor AI
3. [state/CURRENT_STATE.md](state/CURRENT_STATE.md) — what exists now
4. [workflow/DEVELOPMENT.md](workflow/DEVELOPMENT.md) — daily workflow

## Using Cursor AI

Cursor rules are in `.cursor/rules/` and load automatically.

When prompting for a new feature, use the template in `.cursor/prompts/feature.md`.

Always include in your prompt:
- **Scope** — what to change
- **Layer** — engine or app
- **Reference** — link to RFC or doc
- **Docs** — list from DOC_UPDATE_MATRIX

## Next Development Steps

See [sprints/CURRENT_SPRINT.md](sprints/CURRENT_SPRINT.md):

1. Board grid model in engine
2. Match-3 rules pipeline
3. Game board widget
4. Echo visual indicator
