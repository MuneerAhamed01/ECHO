# echo_app Folder

**Owner:** Product delivery / Flutter shell

## Responsibility

UI rendering, navigation, persistence, analytics. Never game rules.

## lib/ folder ownership

| Folder | Layer | Status | Purpose |
|--------|-------|--------|---------|
| `app/` | Presentation | Implemented | Root widget, MaterialApp |
| `bootstrap/` | Infrastructure | Implemented | Startup, provider overrides |
| `config/` | Application | Implemented | AppConfig, environment flags |
| `di/` | Infrastructure | Implemented | Riverpod provider graph |
| `firebase/` | Infrastructure | Implemented | Firebase init + options |
| `navigation/` | Presentation | Implemented | go_router routes |
| `theme/` | Presentation | Implemented | Design tokens |
| `infrastructure/` | Infrastructure | Implemented | Ports + adapters |
| `application/` | Application | Scaffolded | Cross-feature use cases |
| `presentation/` | Presentation | Scaffolded | Shared widgets |
| `features/` | Feature | Partial | Vertical feature modules |

Each `lib/` folder has its own `README.md`. See [FOLDER_STRUCTURE.md](../architecture/FOLDER_STRUCTURE.md).

### Infrastructure subfolders

| Folder | Port | Purpose |
|--------|------|---------|
| `logging/` | `LoggerPort` | Structured app logging |
| `analytics/` | `AnalyticsPort` | Event telemetry |
| `crashlytics/` | `CrashlyticsPort` | Error reporting |
| `remote_config/` | `RemoteConfigPort` | Feature flags / live ops |
| `storage/` | `StoragePort` | Hive persistence |

Never call Firebase or Hive directly from widgets — use ports via Riverpod.

## test/ layout

| Folder | Purpose |
|--------|---------|
| `unit/` | Config, use case, serializer tests |
| `widget/` | Screen smoke and widget tests |

## assets/ layout

| Folder | Purpose |
|--------|---------|
| `fonts/` | Custom typography |
| `audio/` | SFX and music |
| `images/` | UI images and sprites |
| `animations/` | Lottie / Rive |
| `levels/` | Level JSON |
| `icons/` | Custom icons |

See [docs/design/ASSETS.md](../design/ASSETS.md).

## NEVER Put Here

- Match detection or scoring logic
- Echo scheduling logic
- Direct board state mutations

## Feature Module Pattern

```
features/<name>/
  presentation/    screens, widgets, controllers
  application/     use cases (when needed)
  domain/          view models (when needed)
  infrastructure/  adapters (when needed)
```

## See also

- [packages/echo_app/README.md](../../packages/echo_app/README.md)
- [architecture/OVERVIEW.md](../architecture/OVERVIEW.md)
- [architecture/FOLDER_STRUCTURE.md](../architecture/FOLDER_STRUCTURE.md)
