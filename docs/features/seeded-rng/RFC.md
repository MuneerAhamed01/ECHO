# Seeded RNG

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-09
Layer: engine

## Problem

Match-3 refill and initial board generation require randomness. Without a seeded, injectable RNG, replays and tests cannot be deterministic. The engine must produce identical boards given the same seed and action sequence.

## User Story

As a developer, I want deterministic randomness so that engine tests and replays are reproducible.

## Dependencies

- [board-grid](../board-grid/RFC.md) — RNG fills `Board` cells
- Blocks: [match-rules](../match-rules/RFC.md), [levels-and-objectives](../levels-and-objectives/RFC.md)

## Engine Impact

- [x] Engine changes required

### New types (`packages/echo_engine/lib/src/rng/`)

| File | Type | Responsibility |
|------|------|----------------|
| `random_source.dart` | `RandomSource` abstract | `int nextInt(int max)`, `double nextDouble()` |
| `seeded_random.dart` | `SeededRandom` | `RandomSource` backed by `Random(seed)` |
| `board_generator.dart` | `BoardGenerator` | Generate initial board + refill pieces |

### `RandomSource` API

```dart
abstract class RandomSource {
  int nextInt(int max);
  double nextDouble();
}

class SeededRandom implements RandomSource {
  SeededRandom(int seed);
}
```

### `BoardGenerator` API

```dart
class BoardGenerator {
  const BoardGenerator(this.random);

  final RandomSource random;

  /// Fills empty cells top-to-bottom, left-to-right.
  Board refill(Board board, Set<PieceColor> availableColors);

  /// Creates initial board with no pre-existing matches of 3+.
  Board generateInitial({
    required int rows,
    required int cols,
    required Set<PieceColor> colors,
  });
}
```

### Integration rules

- `rules/` and `GameSession` receive `RandomSource` via constructor or `LevelDefinition.seed`
- **No direct `dart:math` `Random()` in rules/** — inject `RandomSource` only
- `GameSession.start()` creates `SeededRandom(level.seed)` and passes to generator

## UI Impact

- None

## Data / Storage

- `seed` field in level JSON (see [LEVEL_SCHEMA.md](../levels-and-objectives/LEVEL_SCHEMA.md))

## Analytics Events

| Event | When |
|-------|------|
| — | None |

## Acceptance Criteria

- [x] `RandomSource` interface with `SeededRandom` implementation
- [x] `BoardGenerator.generateInitial` produces board with no 3-in-a-row (horizontal or vertical)
- [x] `BoardGenerator.refill` fills empty cells with random colors from available set
- [x] Same seed + same refill calls → identical board state
- [x] Exported from `echo_engine.dart`
- [x] Unit tests prove determinism across 100 refill operations
- [x] Zero Flutter imports

## Out of Scope

- Cryptographic randomness
- Weighted color distribution (uniform for MVP)
- Daily challenge seed derivation
- `RandomSource` mocking in app layer

## Test Plan

- **Engine tests:** `packages/echo_engine/test/unit/seeded_rng_test.dart`
  - Same seed produces identical `nextInt` sequence
  - `generateInitial` has no matches of 3+
  - Two `BoardGenerator(SeededRandom(42))` produce identical boards
- **Widget tests:** None
- **Manual QA:** N/A

## Doc Updates Required

- `docs/state/CURRENT_STATE.md`
- `docs/architecture/ENGINE.md`
- `packages/echo_engine/lib/src/rng/README.md`

## Feature Prompt (for implementation)

```
Scope: packages/echo_engine/lib/src/rng/
Layer: engine
Reference: docs/features/seeded-rng/RFC.md
Do NOT: Flutter imports; direct Random() in rules/; UI changes
Acceptance: Determinism tests pass; BoardGenerator exported; no pre-match boards
Docs: CURRENT_STATE.md, ENGINE.md, RFC → Shipped
```
