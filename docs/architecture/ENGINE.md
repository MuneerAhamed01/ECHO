# Engine Architecture

Package: `packages/echo_engine`

## Design Principles

1. **Pure Dart** — runs without Flutter, testable in milliseconds
2. **Immutable state** — every transition produces new state
3. **Deterministic** — same seed + actions = same result (seeded RNG)
4. **Tiny public API** — export only through `lib/echo_engine.dart`

## Module Map

| Module | Responsibility | Status |
|--------|----------------|--------|
| `core/` | Coordinates, board, pieces | Implemented |
| `actions/` | PlayerAction sealed hierarchy | Implemented |
| `echo/` | EchoQueue, EchoConfig | Implemented |
| `rules/` | Match detection, gravity, refill | Implemented |
| `state/` | GameState snapshots | Implemented |
| `levels/` | LevelDefinition, objectives | Implemented |
| `events/` | EngineEvent types | Implemented |
| `engine/` | GameSession orchestrator | Implemented |
| `rng/` | Seeded randomness | Implemented |
| `serialization/` | JSON level loading | Implemented |

## Public API

```dart
import 'package:echo_engine/echo_engine.dart';

GameSession.start(level)
session.apply(PlayerAction)
session.state
session.events
session.level
LevelLoader().fromJsonString(json)
ObjectiveEvaluator.starsForScore(score, level)
```

## Echo on Board

Behavior defined in [ADR-0003](../decisions/0003-echo-on-board-behavior.md):
- Illegal echo replays → `EchoSkipped`
- No echo chains in MVP

## Testing

```bash
melos run test:engine
```

Target: 90%+ coverage on engine logic.

## Performance Budget

Engine step (apply + echo drain): < 16ms for 9x9 board (future target).
