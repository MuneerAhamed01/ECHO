# Error Handling Standards

## Engine

- Use `Result` types or exceptions for invalid actions — document in public API
- Never catch and swallow — propagate or return error state
- Invalid player actions return unchanged state or explicit error event

## App

- Global errors → `CrashlyticsPort` via bootstrap handlers (when Firebase enabled)
- Use case errors → log via `LoggerPort`, surface user-friendly message in UI
- Never `catch (_) {}` without logging

## Widgets

- No try/catch in `build()`
- Handle `AsyncValue` error states in UI (loading, error, data)

## Pattern

```dart
try {
  await useCase.execute();
} on Exception catch (error, stackTrace) {
  ref.read(loggerProvider).error('context', error: error, stackTrace: stackTrace);
  ref.read(crashlyticsProvider).recordError(error, stackTrace);
  // surface to user
}
```

See [ERROR_HANDLING.md](ERROR_HANDLING.md) and `CrashlyticsPort`.
