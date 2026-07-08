# Data Flow

How data moves through the system. For the layer diagram, see [OVERVIEW.md](OVERVIEW.md).

## 1. App Bootstrap

On startup, infrastructure is wired before the widget tree builds.

```mermaid
sequenceDiagram
  participant Main as main.dart
  participant Bootstrap as AppBootstrap
  participant Firebase as FirebaseBootstrap
  participant Hive as HiveStorage
  participant DI as RiverpodOverrides

  Main->>Bootstrap: createOverrides()
  Bootstrap->>Firebase: initialize if enabled
  Bootstrap->>Hive: initFlutter + openBox
  Bootstrap->>DI: override providers
  Main->>Main: runApp ProviderScope
```

**Key rule:** widgets never initialize Firebase or Hive directly. All startup lives in `lib/bootstrap/`.

## 2. Game Loop

Player input flows down; engine events flow up.

```mermaid
sequenceDiagram
  participant Widget as GameScreen
  participant Controller as GameController
  participant Session as GameSession
  participant State as GameState
  participant View as GameViewState

  Widget->>Controller: onTap / onSwap
  Controller->>Session: apply(PlayerAction)
  Session->>State: immutable transition
  Session-->>Controller: EngineEvent
  Controller->>View: project event to UI state
  View-->>Widget: rebuild
```

**Ownership:**
- `GameState` — engine truth (`echo_engine`)
- `GameViewState` — UI projection (Riverpod in `echo_app`)
- `GameController` — bridge only; no game rules in controller

## 3. Infrastructure Ports

Platform services are accessed through ports, injected via Riverpod.

```mermaid
flowchart LR
  subgraph app [echo_app]
    UC[UseCase / Controller]
    Ports[LoggerPort AnalyticsPort StoragePort]
    Adapters[ConsoleLogger NoOpAnalytics HiveStorage]
  end
  UC --> Ports
  Ports --> Adapters
```

| Port | Called from | Never called from |
|------|-------------|-------------------|
| `LoggerPort` | Any layer | — |
| `AnalyticsPort` | Application / controllers | Widget `build()` |
| `StoragePort` | Application use cases | Widgets directly |
| `RemoteConfigPort` | Application / bootstrap | Widgets directly |
| `CrashlyticsPort` | Global error handlers, use cases | Widgets directly |

## 4. Navigation

`go_router` handles routing. Game session state lives in Riverpod provider scope, **not** in route parameters.

```
/              → HomeScreen
/play/:levelId → GameScreen (levelId from path)
/settings      → SettingsScreen
```

## 5. Future Flows (Not Built)

| Flow | Hook | Status |
|------|------|--------|
| Save game | `StoragePort` + engine `serialization/` | Scaffolded |
| Load game | `StartLevelUseCase` + deserializer | Future |
| Replay | `EngineEvent` log + `serialization/` | Future |
| Cloud sync | `StoragePort` adapter swap | Future |

## Related

- [OVERVIEW.md](OVERVIEW.md) — layer diagram
- [DEPENDENCY_RULES.md](DEPENDENCY_RULES.md) — import boundaries
- [STATE_MANAGEMENT.md](STATE_MANAGEMENT.md) — Riverpod patterns
- [ENGINE.md](ENGINE.md) — engine module map
