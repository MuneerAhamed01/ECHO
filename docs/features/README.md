# features/

Feature specifications (RFCs) written before implementation.

## Template

Copy [_template/RFC.md](_template/RFC.md) when starting a new feature.

## MVP Feature RFCs (Shipped)

| Feature | Layer | Priority | Status | RFC |
|---------|-------|----------|--------|-----|
| Board grid | engine | P0 | Shipped | [board-grid/RFC.md](board-grid/RFC.md) |
| Seeded RNG | engine | P0 | Shipped | [seeded-rng/RFC.md](seeded-rng/RFC.md) |
| Match rules | engine | P0 | Shipped | [match-rules/RFC.md](match-rules/RFC.md) |
| Echo board integration | engine | P0 | Shipped | [echo-board-integration/RFC.md](echo-board-integration/RFC.md) |
| Levels and objectives | engine | P0 | Shipped | [levels-and-objectives/RFC.md](levels-and-objectives/RFC.md) |
| Progress persistence | app | P0 | Shipped | [progress-persistence/RFC.md](progress-persistence/RFC.md) |
| Level select | app | P0 | Shipped | [level-select/RFC.md](level-select/RFC.md) |
| Game board UI | app | P0 | Shipped | [game-board-ui/RFC.md](game-board-ui/RFC.md) |
| Echo indicator UI | app | P0 | Shipped | [echo-indicator-ui/RFC.md](echo-indicator-ui/RFC.md) |
| Match animations | app | P1 | Shipped | [match-animations/RFC.md](match-animations/RFC.md) |
| Settings sound | app | P1 | Shipped | [settings-sound/RFC.md](settings-sound/RFC.md) |

## Phase 4 — Gameplay RFCs (Shipped)

Master plan: [phase4/PHASE4_GAMEPLAY_PLAN.md](phase4/PHASE4_GAMEPLAY_PLAN.md)

| RFC | Feature | Layer | Priority | Status | Document |
|-----|---------|-------|----------|--------|----------|
| 001 | Core Match-3 Engine | engine + app | P0 | Shipped | [rfc-001-core-match3/RFC.md](phase4/rfc-001-core-match3/RFC.md) |
| 002 | Echo System | engine + app | P0 | Shipped | [rfc-002-echo-system/RFC.md](phase4/rfc-002-echo-system/RFC.md) |
| 003 | Level & Objectives | engine + app | P0 | Shipped | [rfc-003-level-objectives/RFC.md](phase4/rfc-003-level-objectives/RFC.md) |
| 004 | Board Obstacles | engine + app | P1 | Shipped | [rfc-004-board-obstacles/RFC.md](phase4/rfc-004-board-obstacles/RFC.md) |
| 005 | Board Mechanics | engine + app | P1 | Shipped | [rfc-005-board-mechanics/RFC.md](phase4/rfc-005-board-mechanics/RFC.md) |
| 006 | Special Tiles & Powerups | engine + app | P1 | Shipped | [rfc-006-special-tiles-powerups/RFC.md](phase4/rfc-006-special-tiles-powerups/RFC.md) |
| 007 | Progression & Campaign | app | P0 | Shipped | [rfc-007-progression-campaign/RFC.md](phase4/rfc-007-progression-campaign/RFC.md) |
| 008 | Daily/Weekly/Monthly | engine + app | P2 | Shipped | [rfc-008-recurring-challenges/RFC.md](phase4/rfc-008-recurring-challenges/RFC.md) |
| 009 | Missions & Achievements | app | P2 | Shipped | [rfc-009-missions-achievements/RFC.md](phase4/rfc-009-missions-achievements/RFC.md) |
| 010 | Economy & Cosmetics | app | P2 | Shipped | [rfc-010-economy-cosmetics/RFC.md](phase4/rfc-010-economy-cosmetics/RFC.md) |
| 011 | Statistics & Replay | engine + app | P2 | Shipped | [rfc-011-statistics-replay/RFC.md](phase4/rfc-011-statistics-replay/RFC.md) |
| 012 | Endless & Seasonal | engine + app | P3 | Shipped | [rfc-012-endless-seasonal/RFC.md](phase4/rfc-012-endless-seasonal/RFC.md) |
| 013 | Advanced Echo | engine + app | P3 | Shipped | [rfc-013-advanced-echo/RFC.md](phase4/rfc-013-advanced-echo/RFC.md) |

Taxonomy reference: [phase4/GAMEPLAY_FEATURE_TAXONOMY.md](phase4/GAMEPLAY_FEATURE_TAXONOMY.md)

## Crystal Echo — Visual Polish (Draft)

| Feature | Layer | Priority | Status | RFC |
|---------|-------|----------|--------|-----|
| Board chrome (frame, wells, glow dots, pedestal) | app | P0 | Draft | [crystal-echo-board-chrome/RFC.md](crystal-echo-board-chrome/RFC.md) |

## Phase 5 — Infrastructure & Polish (Draft, holdable)

Plan: [PHASE5_INFRASTRUCTURE_PLAN.md](PHASE5_INFRASTRUCTURE_PLAN.md)

| Feature | Layer | Priority | Status | RFC |
|---------|-------|----------|--------|-----|
| Onboarding & tutorial | app | P0 | Draft | [onboarding-tutorial/RFC.md](onboarding-tutorial/RFC.md) |
| Swap action feedback | app | P1 | Draft | [swap-action-feedback/RFC.md](swap-action-feedback/RFC.md) |
| Sound effects | app | P1 | Draft | [sound-effects/RFC.md](sound-effects/RFC.md) |
| Dashboard | app | P1 | Draft | [dashboard/RFC.md](dashboard/RFC.md) |
| Firestore preparation | app | P0 | Draft | [firestore-preparation/RFC.md](firestore-preparation/RFC.md) |
| Authentication | app | P0 | Draft | [authentication/RFC.md](authentication/RFC.md) |

### Schema docs

| Doc | Feature |
|-----|---------|
| [LEVEL_SCHEMA.md](levels-and-objectives/LEVEL_SCHEMA.md) | Level JSON format |
| [PROGRESS_SCHEMA.md](progress-persistence/PROGRESS_SCHEMA.md) | Save game format |
| [FIRESTORE_SCHEMA.md](firestore-preparation/FIRESTORE_SCHEMA.md) | Firestore document shapes |

### ADR dependency

| ADR | Required by |
|-----|-------------|
| [0003](../decisions/0003-echo-on-board-behavior.md) | echo-board-integration, RFC-002, RFC-013 |
| [0004](../decisions/0004-firebase-auth-firestore.md) | firestore-preparation, authentication |

## Rules

- RFC required before engine or UI implementation
- Update RFC status to `Shipped` when complete
- Review RFCs one at a time; status `Ready` means approved for implementation
- Resolve [MANUAL_REVIEW_REQUIRED.md](phase4/MANUAL_REVIEW_REQUIRED.md) items before setting Phase 4 RFCs to `Ready`

## Superseded

[PHASE4_FEATURE_PLAN.md](PHASE4_FEATURE_PLAN.md) — replaced by Phase 4 gameplay plan + Phase 5 infrastructure plan.
