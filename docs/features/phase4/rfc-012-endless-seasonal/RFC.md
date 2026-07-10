# RFC-012: Endless Modes & Seasonal Events

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-10
Layer: engine + app
Priority: P3
Phase: 4d

## Problem

Campaign has a ceiling. Endless and limited-time events extend lifespan for engaged players.

## User Story

As a player, I want endless mode and seasonal puzzle packs so I can keep playing after finishing the campaign.

## Dependencies

- [RFC-001](rfc-001-core-match3/RFC.md), [RFC-002](rfc-002-echo-system/RFC.md)
- [RFC-008](rfc-008-recurring-challenges/RFC.md) — daily seed pattern
- [RFC-010](rfc-010-economy-cosmetics/RFC.md) — seasonal collectibles

## Engine Impact

- [x] Engine changes required

| Mode | Rules |
|------|-------|
| **Endless** | No win condition; difficulty ramps (colors++, move pressure) |
| **Survival** | Lose on no valid moves |
| **Zen** | No move limit; score only |
| **Puzzle** | Fixed board, min moves objective |

### Seasonal event template

`EventDefinition`: date range, level id list, cosmetic reward id.

**Manual review:** [MR-016](../MANUAL_REVIEW_REQUIRED.md#mr-016-endless-mode-seed)

## UI Impact

- [x] App changes required

- Mode select from home
- Event banner with countdown
- Endless HUD: current wave / score

## Acceptance Criteria

- [ ] Endless mode with increasing difficulty
- [ ] One seasonal event template (Halloween or generic)
- [ ] Daily endless seed per MR-016
- [ ] Engine tests for endless lose condition
- [ ] `melos run test` passes

## Out of Scope

- Live ops Remote Config (Phase 6)
- Ramadan/Christmas bespoke art (use token theming)

## Manual Override

_(Fill after review — see MR-016)_

## Feature Prompt

```
Scope: echo_engine endless session mode; event level packs; app mode select
Layer: engine + app
Reference: docs/features/phase4/rfc-012-endless-seasonal/RFC.md
Do NOT: Remote Config; server events
Acceptance: Endless + 1 event template; tests pass
Docs: CURRENT_STATE.md
```
