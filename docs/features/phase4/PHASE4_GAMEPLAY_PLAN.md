# Phase 4 — Gameplay Improvement Plan

Status: Shipped
Created: 2026-07-10
Owner: Muneer Ahamed

## Context

MVP slice (Phases 1–3) is complete: match-3 + Echo loop, 10 levels, level select, progress persistence, basic UI. **Phase 4** deepens gameplay systems before infrastructure and store work.

**Phase 5** (holdable) covers Firebase, auth, app polish, and store prep — see [PHASE5_INFRASTRUCTURE_PLAN.md](../PHASE5_INFRASTRUCTURE_PLAN.md).

## Design Scope

This plan covers **gameplay systems only** — no Firebase, authentication, leaderboards, cloud save, or analytics infrastructure.

Full feature taxonomy: [GAMEPLAY_FEATURE_TAXONOMY.md](GAMEPLAY_FEATURE_TAXONOMY.md)

## RFC Map

| RFC | Feature Area | Layer | Priority | Status | Document |
|-----|--------------|-------|----------|--------|----------|
| RFC-001 | Core Match-3 Engine | engine + app | P0 | Draft | [rfc-001-core-match3/RFC.md](rfc-001-core-match3/RFC.md) |
| RFC-002 | Echo System | engine + app | P0 | Draft | [rfc-002-echo-system/RFC.md](rfc-002-echo-system/RFC.md) |
| RFC-003 | Level & Objective System | engine + app | P0 | Draft | [rfc-003-level-objectives/RFC.md](rfc-003-level-objectives/RFC.md) |
| RFC-004 | Board Obstacles | engine + app | P1 | Draft | [rfc-004-board-obstacles/RFC.md](rfc-004-board-obstacles/RFC.md) |
| RFC-005 | Board Mechanics | engine + app | P1 | Draft | [rfc-005-board-mechanics/RFC.md](rfc-005-board-mechanics/RFC.md) |
| RFC-006 | Special Tiles & Powerups | engine + app | P1 | Draft | [rfc-006-special-tiles-powerups/RFC.md](rfc-006-special-tiles-powerups/RFC.md) |
| RFC-007 | Progression & Campaign | engine + app | P0 | Draft | [rfc-007-progression-campaign/RFC.md](rfc-007-progression-campaign/RFC.md) |
| RFC-008 | Daily, Weekly & Monthly Challenges | engine + app | P2 | Draft | [rfc-008-recurring-challenges/RFC.md](rfc-008-recurring-challenges/RFC.md) |
| RFC-009 | Missions & Achievements | engine + app | P2 | Draft | [rfc-009-missions-achievements/RFC.md](rfc-009-missions-achievements/RFC.md) |
| RFC-010 | Economy & Cosmetics | app (+ engine hooks) | P2 | Draft | [rfc-010-economy-cosmetics/RFC.md](rfc-010-economy-cosmetics/RFC.md) |
| RFC-011 | Statistics & Replay | engine + app | P2 | Draft | [rfc-011-statistics-replay/RFC.md](rfc-011-statistics-replay/RFC.md) |
| RFC-012 | Endless Modes & Seasonal Events | engine + app | P3 | Draft | [rfc-012-endless-seasonal/RFC.md](rfc-012-endless-seasonal/RFC.md) |
| RFC-013 | Advanced Echo Mechanics | engine + app | P3 | Draft | [rfc-013-advanced-echo/RFC.md](rfc-013-advanced-echo/RFC.md) |

## MVP Baseline (Already Shipped)

| Area | Shipped in MVP |
|------|----------------|
| Core Match-3 | Board, swap, match, cascade, gravity, refill, move limit, basic score |
| Echo | Queue, fixed delay, replay, skip on illegal, indicator UI |
| Objectives | Score target win, move-limit lose, 3-star thresholds |
| Progression | 10 levels, unlock chain, star persistence |

## Recommended Build Order

```mermaid
flowchart TD
  R001[RFC-001 Core Match-3 polish]
  R002[RFC-002 Echo System depth]
  R003[RFC-003 Level and Objectives]
  R007[RFC-007 Progression and Campaign]
  R004[RFC-004 Board Obstacles]
  R006[RFC-006 Special Tiles]
  R005[RFC-005 Board Mechanics]
  R009[RFC-009 Missions]
  R011[RFC-011 Statistics and Replay]
  R008[RFC-008 Recurring Challenges]
  R010[RFC-010 Economy]
  R012[RFC-012 Endless and Seasonal]
  R013[RFC-013 Advanced Echo]

  R001 --> R002
  R002 --> R003
  R003 --> R007
  R007 --> R004
  R004 --> R006
  R006 --> R005
  R007 --> R009
  R002 --> R011
  R009 --> R008
  R009 --> R010
  R011 --> R012
  R002 --> R013
```

### Phase 4a — Core depth (P0)

1. RFC-001 — Combo multiplier, swap feedback hooks, scoring polish
2. RFC-002 — Echo preview, queue viz, echo scoring
3. RFC-003 — Multi-objective types (collect, clear, echo triggers)
4. RFC-007 — 100-level campaign, world map

### Phase 4b — Board variety (P1)

5. RFC-004 — Ice, crates, stone, locked tiles
6. RFC-006 — Line clear, bomb, rainbow from 4/5 matches
7. RFC-005 — Portals, conveyors (subset first)

### Phase 4c — Engagement loops (P2)

8. RFC-009 — Missions and achievements (local)
9. RFC-011 — Stats and replay viewer
10. RFC-008 — Daily challenge seed
11. RFC-010 — Coins, collectibles, cosmetic unlocks

### Phase 4d — Expansion (P3)

12. RFC-012 — Endless / seasonal event templates
13. RFC-013 — Advanced echo variants (requires ADR per variant)

## Manual Review

Decisions that **block implementation** until approved: [MANUAL_REVIEW_REQUIRED.md](MANUAL_REVIEW_REQUIRED.md)

## Phase Exit Criteria

- [ ] RFC-001 through RFC-007 status `Ready` or `Shipped`
- [ ] 100 handcrafted levels playable with varied objectives
- [ ] Echo mechanic teachable in levels 1–3 (objective or tutorial steps in RFC-003)
- [ ] Combo scoring and special tiles functional
- [ ] At least one obstacle type (ice) in production levels
- [ ] `melos run analyze && melos run test` pass

## Out of Scope (Phase 4)

- Firebase, auth, cloud save (Phase 5)
- Real audio assets (Phase 5 — [sound-effects RFC](../sound-effects/RFC.md))
- Store submission (Phase 5)
- Online leaderboards (Phase 6)

## Next Step

Review [MANUAL_REVIEW_REQUIRED.md](MANUAL_REVIEW_REQUIRED.md), then RFCs one at a time. Set status to `Ready` when approved.
