# Match Rules

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-09
Layer: engine

## Problem

Players need match-3 gameplay: swap adjacent pieces, clear matches of 3+, apply gravity, refill empty cells, and cascade until stable. Without a rules pipeline, the board is static and the game is not playable.

## User Story

As a player, I want to swap adjacent candies and see matches clear and new pieces fall so that the puzzle feels responsive and satisfying.

## Dependencies

- [board-grid](../board-grid/RFC.md) — `Board`, `Piece`, `PieceColor`
- [seeded-rng](../seeded-rng/RFC.md) — `BoardGenerator.refill`
- Blocks: [echo-board-integration](../echo-board-integration/RFC.md), [levels-and-objectives](../levels-and-objectives/RFC.md)

## Engine Impact

- [x] Engine changes required

### New module (`packages/echo_engine/lib/src/rules/`)

| File | Function | Responsibility |
|------|----------|----------------|
| `match_detector.dart` | `findMatches(Board)` | Returns `Set<Coordinate>` of cells in matches of 3+ (H or V) |
| `match_clearer.dart` | `clearMatches(Board, matches)` | Sets matched cells to empty |
| `gravity.dart` | `applyGravity(Board)` | Pieces fall down within each column |
| `refill.dart` | `refillBoard(Board, colors, random)` | Fills empty cells from top using `BoardGenerator` |
| `swap_validator.dart` | `isValidSwap(Board, a, b)` | Adjacent + would create match OR reverse swap creates match |
| `rules_pipeline.dart` | `resolveBoard(Board, random)` | Cascade loop: detect → clear → fall → refill until stable |
| `scoring.dart` | `scoreForMatch(int matchSize)` | Points per cleared match |

### Pipeline flow

```mermaid
sequenceDiagram
  participant GS as GameSession
  participant SV as SwapValidator
  participant RP as RulesPipeline
  participant MD as MatchDetector
  participant GC as Gravity
  participant RF as Refill

  GS->>SV: validate swap
  alt invalid swap
    SV-->>GS: reject action
  else valid swap
    GS->>GS: apply swap to board
    GS->>RP: resolveBoard
    loop until no matches
      RP->>MD: findMatches
      RP->>RP: clear + score
      RP->>GC: applyGravity
      RP->>RF: refill
    end
    RP-->>GS: final board + score delta
  end
```

### Swap rules (MVP)

- Only **orthogonal adjacent** swaps (`SwapAction`)
- Swap must produce at least one match of 3+ (either direction counts — standard match-3)
- Invalid swap: action rejected, move not consumed, no board change
- `TapAction`: reserved for future powerups; **rejected in MVP** match pipeline

### Scoring (MVP)

| Match size | Points |
|------------|--------|
| 3 | 100 |
| 4 | 200 |
| 5+ | 300 + 50 per extra piece |

Score accumulates in `GameState.score`.

### `RulesResult` type

```dart
class RulesResult {
  const RulesResult({
    required this.board,
    required this.scoreDelta,
    required this.clearedCoordinates,
    required this.cascadeCount,
  });
  final Board board;
  final int scoreDelta;
  final List<Coordinate> clearedCoordinates;
  final int cascadeCount;
}
```

## UI Impact

- None. UI receives updated `GameViewState` after engine resolves.

## Data / Storage

- None

## Analytics Events

| Event | When |
|-------|------|
| — | Deferred |

## Acceptance Criteria

- [x] `findMatches` detects horizontal and vertical runs of 3+
- [x] Overlapping matches (L-shape, T-shape) merge into single clear set
- [x] `resolveBoard` loops until no matches remain (cascade)
- [x] Invalid swaps rejected without consuming `movesRemaining`
- [x] Valid swaps consume one move and update score
- [x] Gravity moves pieces down column-by-column
- [x] Refill uses injected `RandomSource` (deterministic)
- [x] `TapAction` returns rejection in MVP
- [x] Integration test: known board → swap → expected final state
- [x] `melos run test:engine` passes

## Out of Scope

- Special candies (striped, wrapped, color bomb)
- Blockers (ice, jelly, chocolate)
- Diagonal matches
- Combo multipliers beyond base scoring
- Echo replay wiring ([echo-board-integration](../echo-board-integration/RFC.md))

## Test Plan

- **Engine tests:**
  - `packages/echo_engine/test/unit/match_detector_test.dart` — H, V, L-shape, no match
  - `packages/echo_engine/test/unit/gravity_test.dart` — column fall order
  - `packages/echo_engine/test/unit/swap_validator_test.dart` — valid/invalid swaps
  - `packages/echo_engine/test/unit/rules_pipeline_test.dart` — full cascade
- **Widget tests:** None
- **Manual QA:** N/A until [game-board-ui](../game-board-ui/RFC.md)

## Doc Updates Required

- `docs/state/CURRENT_STATE.md`
- `docs/architecture/ENGINE.md`
- `packages/echo_engine/lib/src/rules/README.md`

## Feature Prompt (for implementation)

```
Scope: packages/echo_engine/lib/src/rules/
Layer: engine
Reference: docs/features/match-rules/RFC.md
Do NOT: Flutter imports; Echo replay; win/lose logic; UI changes
Acceptance: Match pipeline unit + integration tests pass; invalid swaps rejected
Docs: CURRENT_STATE.md, ENGINE.md, RFC → Shipped
```
