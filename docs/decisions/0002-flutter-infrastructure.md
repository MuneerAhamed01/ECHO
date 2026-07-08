# ADR-0002: Flutter Infrastructure Stack

Date: 2026-07-08
Status: Accepted

## Context

Phase 1 requires a production-ready Flutter foundation: code generation, local persistence, observability, remote configuration, and environment-aware bootstrapping — without coupling game rules to platform SDKs.

## Decision

Adopt a **port/adapter** infrastructure layer in `echo_app`:

| Concern | Port | Default (dev/test) | Production adapter |
|---------|------|--------------------|--------------------|
| Logging | `LoggerPort` | `ConsoleLogger` | `ConsoleLogger` |
| Analytics | `AnalyticsPort` | `NoOpAnalytics` | `FirebaseAnalyticsAdapter` |
| Crash reporting | `CrashlyticsPort` | `NoOpCrashlytics` | `FirebaseCrashlyticsAdapter` |
| Remote config | `RemoteConfigPort` | `NoOpRemoteConfig` | `FirebaseRemoteConfigAdapter` |
| Storage | `StoragePort` | `InMemoryStorage` (tests) | `HiveStorage` |

**Code generation:** `freezed` + `json_serializable` + `build_runner` for immutable config/DTOs.

**Environment:** `AppConfig.fromEnvironment()` via `--dart-define` (`APP_ENV`, `ENABLE_FIREBASE`).

**Firebase:** Disabled by default in dev. Enabled when `ENABLE_FIREBASE=true` and `APP_ENV` is `staging` or `prod`. Placeholder `firebase_options.dart` until `flutterfire configure` is run.

**Bootstrap:** `AppBootstrap.createOverrides()` initializes services and supplies Riverpod overrides before `runApp`.

## Consequences

### Positive
- Engine remains pure Dart; platform SDKs stay in infrastructure
- Tests run without Firebase or Hive filesystem access
- Clear extension points for live ops (remote config, analytics)
- Compile-time environment switching without code changes

### Negative
- Additional boilerplate (ports + adapters)
- Firebase requires separate `flutterfire configure` step before production telemetry
- `build_runner` step required after changing Freezed models

## Alternatives Considered

1. **Direct Firebase calls in widgets** — rejected: untestable, violates layer boundaries
2. **SharedPreferences instead of Hive** — rejected: Hive scales better for structured game save data
3. **Always-on Firebase** — rejected: complicates local dev and CI widget tests
