# echo_app

Flutter application shell for the Echo puzzle game.

## Rules

- **Rendering only** — no game rules in widgets or controllers.
- Use `GameSession` from `echo_engine` via application/controllers layer.
- Feature code lives under `lib/features/<feature>/`.
- Platform SDKs (Firebase, Hive) live in `infrastructure/` behind ports.

## Structure

```
lib/
  app/            # Root widget
  bootstrap/      # Startup wiring (Hive, Firebase, providers)
  config/         # AppConfig, AppEnvironment (--dart-define)
  di/             # Riverpod provider declarations
  firebase/       # Firebase options + bootstrap
  navigation/     # go_router routes
  theme/          # Design tokens
  infrastructure/ # Ports + adapters (logging, analytics, storage, …)
  application/    # Cross-feature use cases (scaffolded)
  presentation/   # Shared widgets (scaffolded)
  features/       # Feature modules (home, game, settings)
```

Every `lib/` folder has a `README.md`. See [FOLDER_STRUCTURE.md](../../docs/architecture/FOLDER_STRUCTURE.md).

## Infrastructure Ports

| Port | Dev default | Production |
|------|-------------|------------|
| `LoggerPort` | `ConsoleLogger` | `ConsoleLogger` |
| `AnalyticsPort` | `NoOpAnalytics` | `FirebaseAnalyticsAdapter` |
| `CrashlyticsPort` | `NoOpCrashlytics` | `FirebaseCrashlyticsAdapter` |
| `RemoteConfigPort` | `NoOpRemoteConfig` | `FirebaseRemoteConfigAdapter` |
| `StoragePort` | `HiveStorage` | `HiveStorage` |

Access via Riverpod: `ref.read(analyticsProvider)`, etc.

## Run

```bash
flutter run
```

## Code Generation

```bash
dart run build_runner build
```

## Documentation

- [docs/architecture/FOLDER_STRUCTURE.md](../../docs/architecture/FOLDER_STRUCTURE.md)
- [docs/decisions/0002-flutter-infrastructure.md](../../docs/decisions/0002-flutter-infrastructure.md)
- [docs/architecture/OVERVIEW.md](../../docs/architecture/OVERVIEW.md)
