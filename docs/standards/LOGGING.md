# Logging Standards

## LoggerPort

All logging goes through `LoggerPort` — never `print()`.

```dart
ref.read(loggerProvider).info('level_started', error: {'levelId': id});
ref.read(loggerProvider).error('save_failed', error: e, stackTrace: st);
```

## Levels

| Level | Use |
|-------|-----|
| `debug` | Development detail, analytics NoOp traces |
| `info` | Normal operations (bootstrap, level start) |
| `warning` | Recoverable issues (remote config fetch failed) |
| `error` | Failures requiring attention |

## Engine

- Engine has no logger — pure functions only
- Log at app boundary when calling engine

## Production

- `ConsoleLogger` in all environments for now
- Crashlytics captures fatal errors separately

## Lint

`avoid_print: true` in `analysis_options.yaml` — analyze will fail on `print()`.
