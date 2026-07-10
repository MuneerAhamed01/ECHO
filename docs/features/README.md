# features/

Feature specifications (RFCs) written before implementation.

## Template

Copy [_template/RFC.md](_template/RFC.md) when starting a new feature.

## MVP Feature RFCs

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

## Schema docs

| Doc | Feature |
|-----|---------|
| [LEVEL_SCHEMA.md](levels-and-objectives/LEVEL_SCHEMA.md) | Level JSON format |
| [PROGRESS_SCHEMA.md](progress-persistence/PROGRESS_SCHEMA.md) | Save game format |

## ADR dependency

| ADR | Required by |
|-----|-------------|
| [0003-echo-on-board-behavior.md](../decisions/0003-echo-on-board-behavior.md) | echo-board-integration, echo-indicator-ui |

## Recommended build order

1. ADR 0003 (done)
2. board-grid → seeded-rng → match-rules → echo-board-integration → levels-and-objectives
3. progress-persistence → level-select → game-board-ui → echo-indicator-ui
4. match-animations → settings-sound (P1)

## Phase 4+ Feature RFCs (Draft)

Master plan: [PHASE4_FEATURE_PLAN.md](PHASE4_FEATURE_PLAN.md)

| Feature | Layer | Priority | Status | RFC |
|---------|-------|----------|--------|-----|
| Firestore preparation | app | P0 | Draft | [firestore-preparation/RFC.md](firestore-preparation/RFC.md) |
| Authentication | app | P0 | Draft | [authentication/RFC.md](authentication/RFC.md) |
| Onboarding & tutorial | app | P0 | Draft | [onboarding-tutorial/RFC.md](onboarding-tutorial/RFC.md) |
| Dashboard (home hub) | app | P1 | Draft | [dashboard/RFC.md](dashboard/RFC.md) |
| Sound effects (real audio) | app | P1 | Draft | [sound-effects/RFC.md](sound-effects/RFC.md) |
| Swap action feedback | app | P1 | Draft | [swap-action-feedback/RFC.md](swap-action-feedback/RFC.md) |

### Schema docs (Phase 4+)

| Doc | Feature |
|-----|---------|
| [FIRESTORE_SCHEMA.md](firestore-preparation/FIRESTORE_SCHEMA.md) | Firestore document shapes |

### ADR dependency (Phase 4+)

| ADR | Required by |
|-----|-------------|
| [0004-firebase-auth-firestore.md](../decisions/0004-firebase-auth-firestore.md) | firestore-preparation, authentication |

## Rules

- RFC required before engine or UI implementation
- Update RFC status to `Shipped` when complete
- Review RFCs one at a time; status `Ready` means approved for implementation
