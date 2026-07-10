# Roadmap

Phased delivery plan. Each phase ends when its [SUCCESS_METRICS.md](SUCCESS_METRICS.md) targets are met.

## Phase 1 — Foundation

**Status:** Complete

| Deliverable | Status |
|-------------|--------|
| Melos monorepo (`echo_engine` + `echo_app`) | Done |
| Documentation system | Done |
| Flutter infrastructure (Riverpod, Hive, Firebase ports) | Done |
| Project structure (folders, READMEs, ownership) | Done |
| CI (analyze + test on push) | Done |
| Echo skeleton (queue, scheduler, events) | Done |

## Phase 2 — Engine

**Status:** Complete

| Deliverable | Status |
|-------------|--------|
| Board grid model | Done |
| Piece types and spawn rules | Done |
| Match detection (3+ in a row) | Done |
| Gravity, cascades, refill | Done |
| Echo replay applying to board | Done |
| Scoring and win/lose conditions | Done |
| Level loader from JSON | Done |

## Phase 3 — MVP Slice

**Status:** Complete

| Deliverable | Status |
|-------------|--------|
| Game board widget | Done |
| Input handling (swap/tap) | Done |
| Echo visual indicator | Done |
| Level select screen | Done |
| Local progress persistence | Done |
| 10+ levels | Done |
| Settings (sound on/off) | Done |

**Exit:** [MVP_SCOPE.md](MVP_SCOPE.md) acceptance criteria met.

## Phase 4 — Gameplay Improvement

**Status:** Next — RFCs drafted

Deepen match-3, Echo, objectives, obstacles, specials, and campaign before infrastructure work.

| Deliverable | Priority | RFC |
|-------------|----------|-----|
| Core match-3 polish (combos, accessibility) | P0 | [RFC-001](../features/phase4/rfc-001-core-match3/RFC.md) |
| Echo system depth (preview, scoring) | P0 | [RFC-002](../features/phase4/rfc-002-echo-system/RFC.md) |
| Multi-objective levels | P0 | [RFC-003](../features/phase4/rfc-003-level-objectives/RFC.md) |
| 100-level campaign + worlds | P0 | [RFC-007](../features/phase4/rfc-007-progression-campaign/RFC.md) |
| Board obstacles (ice, crates) | P1 | [RFC-004](../features/phase4/rfc-004-board-obstacles/RFC.md) |
| Special tiles & powerups | P1 | [RFC-006](../features/phase4/rfc-006-special-tiles-powerups/RFC.md) |
| Board mechanics (portals) | P1 | [RFC-005](../features/phase4/rfc-005-board-mechanics/RFC.md) |
| Missions & achievements | P2 | [RFC-009](../features/phase4/rfc-009-missions-achievements/RFC.md) |
| Daily / weekly challenges | P2 | [RFC-008](../features/phase4/rfc-008-recurring-challenges/RFC.md) |
| Economy & cosmetics | P2 | [RFC-010](../features/phase4/rfc-010-economy-cosmetics/RFC.md) |
| Statistics & replay | P2 | [RFC-011](../features/phase4/rfc-011-statistics-replay/RFC.md) |
| Endless & seasonal events | P3 | [RFC-012](../features/phase4/rfc-012-endless-seasonal/RFC.md) |
| Advanced echo mechanics | P3 | [RFC-013](../features/phase4/rfc-013-advanced-echo/RFC.md) |

Master plan: [PHASE4_GAMEPLAY_PLAN.md](../features/phase4/PHASE4_GAMEPLAY_PLAN.md)

Manual review: [MANUAL_REVIEW_REQUIRED.md](../features/phase4/MANUAL_REVIEW_REQUIRED.md)

**Exit:** RFC-001–007 shipped; 100 levels; varied objectives; combo + special tiles; at least ice obstacles.

## Phase 5 — Infrastructure & Store Prep (Holdable)

Deferred until Phase 4 core gameplay milestones met.

| Deliverable | Priority |
|-------------|----------|
| Onboarding & tutorial | P0 |
| Swap action feedback | P1 |
| Sound effects (real audio) | P1 |
| Dashboard (home hub) | P1 |
| Firestore preparation | P0 |
| Authentication | P0 |
| App icon and store assets | P0 |
| Privacy policy | P0 |
| TestFlight / Play internal testing | P0 |
| Firebase production setup | P1 |

Plan: [PHASE5_INFRASTRUCTURE_PLAN.md](../features/PHASE5_INFRASTRUCTURE_PLAN.md)

**Exit:** Submitted to App Store and Google Play review.

## Phase 6 — Growth

See [../architecture/FUTURE_CAPABILITIES.md](../architecture/FUTURE_CAPABILITIES.md):

- Cloud save sync
- Leaderboards
- Live ops (Remote Config events)
- Community levels
- Push notifications

## How to Update This Roadmap

1. Update this file when phase scope changes
2. Update [../state/CURRENT_STATE.md](../state/CURRENT_STATE.md)
3. Check off items in [../sprints/CURRENT_SPRINT.md](../sprints/CURRENT_SPRINT.md)
4. See [../workflow/DOC_UPDATE_MATRIX.md](../workflow/DOC_UPDATE_MATRIX.md)

## Related

- [MVP_SCOPE.md](MVP_SCOPE.md)
- [SUCCESS_METRICS.md](SUCCESS_METRICS.md)
- [../state/CURRENT_STATE.md](../state/CURRENT_STATE.md)
