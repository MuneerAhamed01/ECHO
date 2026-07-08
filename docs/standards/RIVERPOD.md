# Riverpod Standards

## watch vs read

```dart
// In build() — reactive
final config = ref.watch(appConfigProvider);

// In callbacks — one-shot
ref.read(analyticsProvider).logEvent('level_start');
```

## Provider Naming

- `camelCase` + `Provider` suffix: `gameControllerProvider`
- Declarations in `lib/di/providers.dart` or feature-local files

## Overrides

- Bootstrap overrides in `AppBootstrap.createOverrides()`
- Test overrides via `createTestOverrides()` in `test/test_support.dart`

## Lifecycle

- Dispose `GameSession` and subscriptions in `ref.onDispose`
- Game session in provider scope, not route state

## Avoid

- `StateProvider` for complex game state (use `Notifier` + engine)
- Calling `ref.read` in `build()`
- Global singletons outside Riverpod

See [../architecture/STATE_MANAGEMENT.md](../architecture/STATE_MANAGEMENT.md).
