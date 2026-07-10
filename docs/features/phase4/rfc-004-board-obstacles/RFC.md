# RFC-004: Board Obstacles

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-10
Layer: engine + app
Priority: P1
Phase: 4b

## Problem

All cells are plain candies. Obstacles create spatial puzzles and gate progression difficulty.

## User Story

As a player, I want to break ice and crates blocking my matches so that levels feel spatially interesting.

## MVP Baseline

- `Cell` holds `Piece` only; no obstacle layer

## Dependencies

- [RFC-003](rfc-003-level-objectives/RFC.md) — `ClearObstacleObjective`
- [RFC-006](rfc-006-special-tiles-powerups/RFC.md) — special clears damage obstacles
- Blocks: difficulty scaling in RFC-007

## Engine Impact

- [x] Engine changes required

### Cell model extension

```dart
class Cell {
  final Piece? piece;
  final Obstacle? obstacle; // layered under or over piece
}

sealed class Obstacle {
  int hitPoints;
  bool blocksSwap;
  bool blocksGravity;
}
```

### v1 obstacle types (order per MR-006)

| Type | Behavior |
|------|----------|
| **Ice** | 1–3 HP; adjacent match reduces HP; blocks piece until cleared |
| **Crate** | HP 1–2; only damaged by adjacent match or bomb |
| **Stone** | Indestructible; blocks cell permanently |

**Manual review:** [MR-006](../MANUAL_REVIEW_REQUIRED.md#mr-006-first-obstacle-type-priority)

### Rules pipeline

- Match adjacency damages ice/crates
- Gravity skips blocked cells per obstacle flags
- `ObstacleDamaged` / `ObstacleCleared` engine events

## UI Impact

- [x] App changes required

- Obstacle sprites layered on `BoardCell`
- Crack animation on damage
- Theme tokens for ice/crate/stone (no hardcoded colors)

## Data / Storage

Level JSON: `obstacles` grid in level definition.

## Acceptance Criteria

- [ ] Ice, crate, stone in engine with tests
- [ ] At least 5 levels use obstacles
- [ ] Clear obstacle objective works (RFC-003)
- [ ] Gravity respects `blocksGravity`
- [ ] Widget test: ice renders on cell
- [ ] `melos run test` passes

## Out of Scope (v1)

Fog, chains, walls, one-way, sticky, indestructible variants beyond stone

## Test Plan

- **Engine:** ice HP, crate + bomb, stone immovable
- **App:** obstacle rendering
- **Manual QA:** Clear ice in 2 hits

## Manual Override

_(Fill after review — see MR-006)_

## Feature Prompt

```
Scope: echo_engine core/cell, rules pipeline; level JSON; board widgets
Layer: engine + app
Reference: docs/features/phase4/rfc-004-board-obstacles/RFC.md
Do NOT: Board mechanics (RFC-005); special tile creation
Acceptance: Ice/crate/stone per MR-006; 5+ levels; tests pass
Docs: LEVEL_SCHEMA.md, CURRENT_STATE.md
```
