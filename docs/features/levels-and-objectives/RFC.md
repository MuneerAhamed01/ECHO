# Levels and Objectives

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-09
Layer: engine

## Problem

`LevelDefinition` only has `id`, `name`, and `echoConfig`. There is no way to define board size, move limits, score targets, star thresholds, or load levels from JSON. Win/lose cannot be evaluated.

## User Story

As a player, I want levels with clear goals (reach a score within a move limit) and star ratings so that I feel progression and replay motivation.

## Dependencies

- [board-grid](../board-grid/RFC.md)
- [seeded-rng](../seeded-rng/RFC.md)
- [match-rules](../match-rules/RFC.md)
- Blocks: [level-select](../level-select/RFC.md), [progress-persistence](../progress-persistence/RFC.md), [game-board-ui](../game-board-ui/RFC.md)

## Engine Impact

- [x] Engine changes required

### Expanded `LevelDefinition` (`packages/echo_engine/lib/src/levels/level_definition.dart`)

```dart
class LevelDefinition {
  const LevelDefinition({
    required this.id,
    required this.name,
    required this.rows,
    required this.cols,
    required this.pieceColorCount,
    required this.echoConfig,
    required this.moveLimit,
    required this.starThresholds,
    required this.seed,
    this.initialBoard,
  });

  final String id;
  final String name;
  final int rows;
  final int cols;
  final int pieceColorCount;
  final EchoConfig echoConfig;
  final int moveLimit;
  final List<int> starThresholds; // length 3
  final int seed;
  final Board? initialBoard;
}
```

### New types (`packages/echo_engine/lib/src/levels/`)

| File | Type | Responsibility |
|------|------|----------------|
| `level_loader.dart` | `LevelLoader` | Parse JSON → `LevelDefinition` |
| `level_validator.dart` | `LevelValidator` | Validate schema + board constraints |
| `objective_evaluator.dart` | `ObjectiveEvaluator` | Win/lose/stars from `GameState` |

### `ObjectiveEvaluator` API

```dart
class ObjectiveEvaluator {
  static GamePhase evaluate(GameState state, LevelDefinition level);
  static int starsForScore(int score, LevelDefinition level);
}
```

### `GameSession` integration

- `GameSession.start(LevelDefinition)` initializes board via `BoardGenerator` or `initialBoard`
- After each player move (not echo): call `ObjectiveEvaluator.evaluate`
- Set `GameState.phase` to `won` or `lost` when conditions met
- Block further `apply()` when phase is not `playing`

### Serialization (`packages/echo_engine/lib/src/serialization/`)

| File | Responsibility |
|------|----------------|
| `level_json.dart` | JSON ↔ `LevelDefinition` |

Schema: [LEVEL_SCHEMA.md](LEVEL_SCHEMA.md)

## UI Impact

- Level select and game HUD display level name, moves remaining, score, star thresholds
- Detailed in [level-select](../level-select/RFC.md) and [game-board-ui](../game-board-ui/RFC.md)

## Data / Storage

- Level JSON files in `packages/echo_app/assets/levels/`
- App loads JSON and passes `LevelDefinition` to engine (engine stays asset-agnostic)

## Analytics Events

| Event | When |
|-------|------|
| `level_started` | Session start (future) |
| `level_completed` | Win (future) |
| `level_failed` | Lose (future) |

## Acceptance Criteria

- [x] `LevelDefinition` includes grid, moves, stars, seed, colors
- [x] `LevelLoader` parses valid JSON per [LEVEL_SCHEMA.md](LEVEL_SCHEMA.md)
- [x] `LevelValidator` rejects invalid JSON (bad dimensions, descending thresholds)
- [x] `GameSession.start()` creates playable board from level definition
- [x] Win when `score >= starThresholds[0]` before moves exhausted
- [x] Lose when `movesRemaining == 0` and score below 1-star threshold
- [x] `starsForScore` returns 0–3 correctly
- [x] No further moves accepted after win/lose
- [x] 10 level JSON files created in assets (content design, not code)
- [x] Unit tests for loader, validator, objective evaluator
- [x] `melos run test:engine` passes

## Out of Scope

- Multiple objective types (jelly, collect items, blockers)
- Level editor tooling
- Procedural level generation
- Cloud level delivery
- Progress persistence ([progress-persistence](../progress-persistence/RFC.md))

## Test Plan

- **Engine tests:**
  - `packages/echo_engine/test/unit/level_loader_test.dart`
  - `packages/echo_engine/test/unit/objective_evaluator_test.dart`
- **Widget tests:** None
- **Manual QA:** Load level_001 in app after [game-board-ui](../game-board-ui/RFC.md)

## Doc Updates Required

- `docs/state/CURRENT_STATE.md`
- `docs/architecture/ENGINE.md`
- `packages/echo_app/assets/levels/README.md`
- RFC → Shipped when complete

## Feature Prompt (for implementation)

```
Scope: packages/echo_engine/lib/src/levels/, packages/echo_engine/lib/src/serialization/, packages/echo_app/assets/levels/
Layer: engine (+ level JSON assets in echo_app)
Reference: docs/features/levels-and-objectives/RFC.md, docs/features/levels-and-objectives/LEVEL_SCHEMA.md
Do NOT: Flutter imports in engine; UI screens; Hive persistence
Acceptance: Level loader tests pass; win/lose evaluation works; 10 JSON level files exist
Docs: CURRENT_STATE.md, ENGINE.md, assets/levels/README.md, RFC → Shipped
```
