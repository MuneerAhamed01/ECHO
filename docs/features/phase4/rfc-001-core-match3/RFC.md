# RFC-001: Core Match-3 Engine

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-10
Layer: engine + app
Priority: P0
Phase: 4a

## Problem

MVP ships a functional match-3 pipeline but lacks combo scoring, polished swap feedback integration, and accessibility options. Core feel must improve before adding obstacles and special tiles.

## User Story

As a player, I want responsive swaps, satisfying cascades with combo rewards, and clear game state (moves, score, turn) so that every match feels intentional and fair.

## MVP Baseline (Shipped)

- Board grid, swap validation, match detection, gravity, refill
- Basic score (`scoreForMatch` by match size)
- Move limit, turn counter in `GameState`
- Win on score ≥ first star threshold; lose on moves = 0

## Dependencies

- Shipped: [board-grid](../../board-grid/RFC.md), [match-rules](../../match-rules/RFC.md)
- Blocks: [RFC-006](rfc-006-special-tiles-powerups/RFC.md), [swap-action-feedback](../../swap-action-feedback/RFC.md) (Phase 5 app polish)

## Engine Impact

- [x] Engine changes required

### Scoring enhancements (`packages/echo_engine/lib/src/rules/scoring.dart`)

| Change | Detail |
|--------|--------|
| Combo multiplier | Track cascade step in `ActionApplier`; apply multiplier per clear |
| Score events | Emit `ScoreAwarded` in `EngineEvent` (points, cascadeStep, multiplier) |

**Manual review:** [MR-001](../MANUAL_REVIEW_REQUIRED.md#mr-001-combo-multiplier-formula)

### `GameState` additions

```dart
int comboMultiplierStep; // resets after player move ends
int highestComboThisMove;
```

## UI Impact

- [x] App changes required

| Widget | Change |
|--------|--------|
| Game HUD | Show combo multiplier badge during cascades |
| Board | Integrate swap animation lifecycle (see swap-action-feedback RFC) |
| Settings | Color blind mode toggle, move confirmation toggle |

**Manual review:** [MR-017](../MANUAL_REVIEW_REQUIRED.md#mr-017-color-blind-mode-approach), [MR-018](../MANUAL_REVIEW_REQUIRED.md#mr-018-move-confirmation)

## Data / Storage

| Key | Purpose |
|-----|---------|
| `color_blind_mode` | bool, settings box |
| `move_confirmation` | bool, settings box |

## Acceptance Criteria

- [ ] Combo multiplier applied on cascade steps 2+
- [ ] `ScoreAwarded` events emitted for UI juice
- [ ] HUD shows current combo during active cascade
- [ ] Color blind pattern mode togglable in settings
- [ ] Engine unit tests for combo scoring
- [ ] `melos run test` passes

## Out of Scope

- Special tile creation (RFC-006)
- Obstacle damage (RFC-004)
- Real SFX (Phase 5 sound-effects RFC)

## Test Plan

- **Engine:** `test/unit/scoring_combo_test.dart`, cascade multiplier edge cases
- **App:** HUD combo badge widget test
- **Manual QA:** Create 4-step cascade → verify multiplied score

## Manual Override

- MR-001: Approved — combo `1.0 + 0.25 × (cascadeStep - 1)`, cap 3.0×
- MR-017: Approved — shape/pattern overlays
- MR-018: Approved — move confirmation off by default

## Doc Updates Required

- `docs/state/CURRENT_STATE.md`
- `docs/features/phase4/PHASE4_GAMEPLAY_PLAN.md`
- RFC → Shipped when complete

## Feature Prompt

```
Scope: packages/echo_engine/lib/src/rules/scoring.dart, action_applier.dart, events/; echo_app game HUD + settings
Layer: engine + app
Reference: docs/features/phase4/rfc-001-core-match3/RFC.md
Do NOT: Special tiles; obstacles; Flutter in engine
Acceptance: Combo scoring + ScoreAwarded events; color blind toggle; tests pass
Docs: CURRENT_STATE.md, MANUAL_REVIEW MR-001/017/018 resolved
```
