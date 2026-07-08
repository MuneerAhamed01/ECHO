# State Management

## Choice: Riverpod 2.x

Manual `Notifier` pattern for foundation phase. Code generation (`riverpod_generator`) to be added when complexity grows.

## Rules

| Rule | Detail |
|------|--------|
| Engine is authoritative | Never duplicate game state in widgets |
| `ref.watch` in build | `ref.read` in callbacks only |
| Dispose sessions | `ref.onDispose` for GameSession cleanup |
| No BuildContext in providers | Pass data, not context |
| Family providers for params | `gameControllerProvider(levelId)` |

## Controller Pattern

```dart
// Controller bridges engine → UI
class GameController extends AutoDisposeFamilyNotifier<GameViewState, String> {
  late GameSession _session;

  @override
  GameViewState build(String levelId) { ... }

  void submitTap(int row, int col) {
    _session.apply(TapAction(...));
    state = GameViewState.fromSession(_session);
  }
}
```

## What Goes Where

| Data | Location |
|------|----------|
| Board, turns, echoes | `echo_engine` GameState |
| Display values, animations | `GameViewState` in app |
| Settings, preferences | App-level providers |
| Ephemeral UI (dialog open) | Local StatefulWidget |
