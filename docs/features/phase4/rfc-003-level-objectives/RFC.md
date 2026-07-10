# RFC-003: Level & Objective System

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-10
Layer: engine + app
Priority: P0
Phase: 4a

## Problem

MVP win condition is score ≥ first star threshold only. Rich puzzle design needs collect objectives, obstacle clears, echo triggers, survival turns, and combined goals.

## User Story

As a player, I want varied level goals so that each stage feels like a distinct puzzle, not only a score chase.

## MVP Baseline (Shipped)

- `LevelDefinition`: size, colors, move limit, star thresholds, seed, echo config
- `ObjectiveEvaluator`: win on score threshold, lose on moves exhausted
- JSON level loader

## Dependencies

- Shipped: [levels-and-objectives](../../levels-and-objectives/RFC.md)
- [RFC-002](rfc-002-echo-system/RFC.md) for echo trigger objectives
- [RFC-004](rfc-004-board-obstacles/RFC.md) for ice/crate objectives

## Engine Impact

- [x] Engine changes required

### New types (`packages/echo_engine/lib/src/levels/`)

```dart
sealed class LevelObjective {
  const LevelObjective();
}

class ReachScoreObjective extends LevelObjective { ... }
class CollectColorObjective extends LevelObjective { ... }
class ClearObstacleObjective extends LevelObjective { ... }
class TriggerEchoesObjective extends LevelObjective { ... }
class SurviveTurnsObjective extends LevelObjective { ... }
```

### `LevelDefinition` extension

```dart
final List<LevelObjective> objectives; // default: [ReachScoreObjective(threshold)]
final List<LevelObjective> bonusObjectives; // optional extra stars
```

### `ObjectiveEvaluator`

- Evaluate **all required** objectives for win (see MR-002)
- Partial progress exposed for HUD

**Manual review:** [MR-002](../MANUAL_REVIEW_REQUIRED.md#mr-002-win-condition-when-multiple-objectives)

### Level JSON schema v2

Extend [LEVEL_SCHEMA.md](../../levels-and-objectives/LEVEL_SCHEMA.md) with `objectives` array.

## UI Impact

- [x] App changes required

| Component | Detail |
|-----------|--------|
| Objective HUD | Icons + progress per objective (e.g. 12/20 blue collected) |
| Win overlay | List completed objectives |
| Level select | Objective type badge on level card |

## Data / Storage

Level JSON assets updated; no new persistence keys.

## Acceptance Criteria

- [ ] At least 5 objective types implemented in engine
- [ ] Multi-objective win logic per MR-002
- [ ] Levels 1–3 teach echo via `TriggerEchoesObjective` or copy in tutorial
- [ ] JSON schema v2 documented and validated
- [ ] Engine tests per objective type
- [ ] HUD shows live objective progress
- [ ] `melos run test` passes

## Out of Scope

- Daily challenge objectives (RFC-008)
- Mission objectives (RFC-009)
- Cloud level delivery

## Test Plan

- **Engine:** objective evaluator matrix tests
- **App:** objective HUD widget test
- **Manual QA:** Collect level — win only when quota met

## Manual Override

_(Fill after review — see MR-002)_

## Doc Updates Required

- `LEVEL_SCHEMA.md` → v2
- `CURRENT_STATE.md`

## Feature Prompt

```
Scope: echo_engine levels/objectives; level JSON assets; game HUD
Layer: engine + app
Reference: docs/features/phase4/rfc-003-level-objectives/RFC.md
Do NOT: Obstacle implementation (RFC-004); only objective hooks for obstacles
Acceptance: 5+ objective types; multi-objective win; schema v2; tests pass
Docs: LEVEL_SCHEMA.md, CURRENT_STATE.md
```
