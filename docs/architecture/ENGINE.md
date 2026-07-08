# Engine Architecture

Package: `packages/echo_engine`

## Design Principles

1. **Pure Dart** — runs without Flutter, testable in milliseconds
2. **Immutable state** — every transition produces new state
3. **Deterministic** — same seed + actions = same result (future: seeded RNG)
4. **Tiny public API** — export only through `lib/echo_engine.dart`

## Module Map

| Module | Responsibility | Status |
|--------|----------------|--------|
| `core/` | Coordinates, grid primitives | Scaffolded |
| `actions/` | PlayerAction sealed hierarchy | Scaffolded |
| `echo/` | EchoQueue, EchoConfig | Implemented |
| `rules/` | Match detection, gravity | Not started |
| `state/` | GameState snapshots | Scaffolded |
| `levels/` | LevelDefinition | Scaffolded |
| `events/` | EngineEvent types | Implemented |
| `engine/` | GameSession orchestrator | Scaffolded |
| `rng/` | Seeded randomness | Not started |
| `serialization/` | JSON save/replay | Not started |

## Public API

```dart
// Entry point
import 'package:echo_engine/echo_engine.dart';

GameSession.start(level)
session.apply(PlayerAction)
session.state
session.events
```

## Testing

Engine tests use `dart test` — no Flutter required.

```bash
melos run test:engine
```

Target: 90%+ coverage on engine logic.

## Performance Budget

Engine step (apply + echo drain): < 16ms for 9x9 board (future target).
