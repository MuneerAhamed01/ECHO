# Board Grid

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-09
Layer: engine

## Problem

The engine has Echo scheduling and turn management but no board representation. Players cannot swap pieces, and `GameSession` cannot mutate game state beyond turn counters. A grid model is the foundation for match-3 rules and Echo replay on the board.

## User Story

As a player, I want a grid of colored pieces so that I can make swaps and see matches clear.

## Dependencies

- None (first engine feature)
- Blocks: [match-rules](../match-rules/RFC.md), [levels-and-objectives](../levels-and-objectives/RFC.md), [echo-board-integration](../echo-board-integration/RFC.md)



## Engine Impact

- [x] Engine changes required



### New types (`packages/echo_engine/lib/src/core/`)


| File               | Type              | Responsibility                                                                           |
| ------------------ | ----------------- | ---------------------------------------------------------------------------------------- |
| `piece_color.dart` | `PieceColor` enum | 5–6 candy colors for MVP (`red`, `blue`, `green`, `yellow`, `purple`; optional `orange`) |
| `piece.dart`       | `Piece`           | Immutable piece with `PieceColor color`                                                  |
| `cell.dart`        | `Cell`            | Holds optional `Piece?`; empty cell = `null` piece                                       |
| `board.dart`       | `Board`           | Immutable `rows × cols` grid of `Cell`                                                   |




### `Board` API

```dart
class Board {
  const Board({required this.rows, required this.cols, required this.cells});
  final int rows;
  final int cols;
  final List<List<Cell>> cells;

  Cell cellAt(Coordinate position);
  Board withCell(Coordinate position, Cell cell);
  Board withSwapped(Coordinate a, Coordinate b);
  bool isInBounds(Coordinate position);
  bool areAdjacent(Coordinate a, Coordinate b);
  List<Coordinate> allCoordinates();
}
```



### `GameState` extension (`packages/echo_engine/lib/src/state/game_state.dart`)

```dart
class GameState {
  // existing: levelId, turn, echoQueue, echoConfig
  final Board board;
  final int score;
  final int movesRemaining;
  final GamePhase phase; // playing | won | lost
}
```



### `GamePhase` enum (`packages/echo_engine/lib/src/state/game_phase.dart`)

`playing`, `won`, `lost` — win/lose logic detailed in [levels-and-objectives](../levels-and-objectives/RFC.md).

### Barrel export

All new public types exported via `lib/echo_engine.dart`.

## UI Impact

- None in this RFC. [game-board-ui](../game-board-ui/RFC.md) will project `Board` into `GameViewState`.



## Data / Storage

- Board state is ephemeral per session; serialized only via level JSON (see [LEVEL_SCHEMA.md](../levels-and-objectives/LEVEL_SCHEMA.md)).



## Analytics Events


| Event | When                                  |
| ----- | ------------------------------------- |
| —     | Deferred to post-MVP analytics wiring |




## Acceptance Criteria

- [x] `PieceColor` enum with 5 colors (extensible to 6)
- [x] `Board` is immutable; `withCell` / `withSwapped` return new instances
- [x] `isInBounds` and `areAdjacent` validate coordinates correctly
- [x] `GameState` includes `board`, `score`, `movesRemaining`, `phase`
- [x] `GameSession.start()` initializes board from `LevelDefinition` (stub OK until levels RFC)
- [x] All types exported from `echo_engine.dart`
- [x] `melos run test:engine` passes with new unit tests
- [x] Zero Flutter imports in `echo_engine`



## Out of Scope

- Match detection, gravity, refill ([match-rules](../match-rules/RFC.md))
- Seeded board generation ([seeded-rng](../seeded-rng/RFC.md))
- Echo replay on board ([echo-board-integration](../echo-board-integration/RFC.md))
- Special pieces, blockers, obstacles
- Board rendering



## Test Plan

- **Engine tests:** `packages/echo_engine/test/unit/board_test.dart`
  - `isInBounds` edge cases
  - `areAdjacent` (orthogonal only, not diagonal)
  - `withSwapped` produces correct cell exchange
  - `withCell` immutability (original board unchanged)
- **Widget tests:** None
- **Manual QA:** N/A (engine-only)



## Doc Updates Required

- `docs/state/CURRENT_STATE.md`
- `docs/architecture/ENGINE.md`
- `packages/echo_engine/lib/src/core/README.md`



## Feature Prompt (for implementation)

```
Scope: packages/echo_engine/lib/src/core/, packages/echo_engine/lib/src/state/
Layer: engine
Reference: docs/features/board-grid/RFC.md
Do NOT: Flutter imports; match detection; UI changes
Acceptance: Board unit tests pass; GameState has board field; exported via echo_engine.dart
Docs: CURRENT_STATE.md, ENGINE.md, RFC → Shipped
```

