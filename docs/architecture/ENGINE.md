# Engine Architecture

Package: `packages/echo_engine`

## Design Principles

1. **Pure Dart** — runs without Flutter, testable in milliseconds
2. **Immutable state** — every transition produces new state
3. **Deterministic** — same seed + actions = same result (seeded RNG)
4. **Tiny public API** — export only through `lib/echo_engine.dart`

## Module Map

| Module | Responsibility | Status | RFC |
|--------|----------------|--------|-----|
| `core/` | Coordinates, board, pieces | Implemented | [board-grid](../features/board-grid/RFC.md) |
| `actions/` | PlayerAction sealed hierarchy | Implemented | — |
| `echo/` | EchoQueue, EchoConfig | Implemented | [echo-board-integration](../features/echo-board-integration/RFC.md) |
| `rules/` | Match detection, gravity, refill | Planned | [match-rules](../features/match-rules/RFC.md) |
| `state/` | GameState snapshots | Partial | [board-grid](../features/board-grid/RFC.md) |
| `levels/` | LevelDefinition, objectives | Planned | [levels-and-objectives](../features/levels-and-objectives/RFC.md) |
| `events/` | EngineEvent types | Partial | + `EchoSkipped` in echo-board RFC |
| `engine/` | GameSession orchestrator | Partial | [echo-board-integration](../features/echo-board-integration/RFC.md) |
| `rng/` | Seeded randomness | Planned | [seeded-rng](../features/seeded-rng/RFC.md) |
| `serialization/` | JSON level loading | Planned | [levels-and-objectives](../features/levels-and-objectives/RFC.md) |

## Planned Public Types (MVP)

```dart
// Core
Coordinate, PieceColor, Piece, Cell, Board

// State
GameState, GamePhase

// Actions
PlayerAction, SwapAction, TapAction

// Echo
EchoConfig, EchoQueue, ScheduledEcho

// Events
EngineEvent, ActionApplied, TurnAdvanced, EchoTriggered, EchoSkipped

// Levels
LevelDefinition, LevelLoader, ObjectiveEvaluator

// Rules
RulesResult, BoardGenerator

// RNG
RandomSource, SeededRandom

// Engine
GameSession
```

## Public API

```dart
// Entry point
import 'package:echo_engine/echo_engine.dart';

GameSession.start(level)
session.apply(PlayerAction)
session.state
session.events
```

## Echo on Board

Behavior defined in [ADR-0003](../decisions/0003-echo-on-board-behavior.md):
- Illegal echo replays → `EchoSkipped`
- No echo chains in MVP

## Testing

Engine tests use `dart test` — no Flutter required.

```bash
melos run test:engine
```

Target: 90%+ coverage on engine logic.

## Performance Budget

Engine step (apply + echo drain): < 16ms for 9x9 board (future target).
