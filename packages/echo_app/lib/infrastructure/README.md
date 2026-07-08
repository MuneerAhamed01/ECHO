# infrastructure/

**Owner:** Infrastructure layer  
**Status:** Implemented

## Purpose

Platform adapters behind ports. All Firebase, Hive, and logging SDK access lives here.

## Subfolders

| Folder | Port | Purpose |
|--------|------|---------|
| `logging/` | `LoggerPort` | Structured app logging |
| `analytics/` | `AnalyticsPort` | Event telemetry |
| `crashlytics/` | `CrashlyticsPort` | Error reporting |
| `remote_config/` | `RemoteConfigPort` | Feature flags / live ops |
| `storage/` | `StoragePort` | Hive persistence |

## Must NOT contain

- Game rules
- Widgets or screens
- Direct port usage from widgets (inject via Riverpod)

## See also

- [docs/folders/echo_app.md](../../../../docs/folders/echo_app.md)
- [docs/decisions/0002-flutter-infrastructure.md](../../../../docs/decisions/0002-flutter-infrastructure.md)
