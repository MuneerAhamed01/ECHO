# Phase 4+ Feature Plan

Status: Draft
Created: 2026-07-09
Owner: Muneer Ahamed

## Context

MVP slice is complete (engine + app vertical loop). Next work spans **Phase 4 — Polish & Store Prep** and early **Phase 5 — Growth** foundations. Six features need RFCs before implementation.

## Feature Map

| # | Feature | Layer | Phase | Priority | RFC | Depends on |
|---|---------|-------|-------|----------|-----|------------|
| 1 | Firestore preparation | app | 4→5 bridge | P0 | [firestore-preparation/RFC.md](firestore-preparation/RFC.md) | ADR-0002 (ports) |
| 2 | Authentication | app | 5 | P0 | [authentication/RFC.md](authentication/RFC.md) | Firestore prep, ADR-0004 |
| 3 | Dashboard (home hub) | app | 4 | P1 | [dashboard/RFC.md](dashboard/RFC.md) | Progress persistence (shipped) |
| 4 | Sound effects (real audio) | app | 4 | P1 | [sound-effects/RFC.md](sound-effects/RFC.md) | settings-sound (shipped) |
| 5 | Swap action feedback | app | 4 | P1 | [swap-action-feedback/RFC.md](swap-action-feedback/RFC.md) | game-board-ui, sound-effects |
| 6 | Onboarding & tutorial | app | 4 | P0 | [onboarding-tutorial/RFC.md](onboarding-tutorial/RFC.md) | game-board-ui, echo-indicator-ui |

> **Note:** "Swap wise action" is captured as **swap-action-feedback** — per-`SwapAction` UX (valid swap animation, invalid swap rejection, event hooks). Rename the folder if you intended a different scope.

## Recommended Build Order

```mermaid
flowchart TD
  FS[1. Firestore preparation]
  ADR[ADR-0004 Auth + Firestore]
  AUTH[2. Authentication]
  DASH[3. Dashboard]
  SFX[4. Sound effects]
  SWAP[5. Swap action feedback]
  TUT[6. Onboarding and tutorial]

  ADR --> FS
  FS --> AUTH
  AUTH --> DASH
  SFX --> SWAP
  DASH --> TUT
```

**Parallel tracks after Firestore prep:**

- **Track A (growth):** Firestore → Auth → Dashboard cloud hooks
- **Track B (polish):** Sound effects → Swap feedback → Onboarding overlays

## Architectural Decisions Required

| Decision | Document | Status |
|----------|----------|--------|
| Auth provider + guest flow | [ADR-0004](../decisions/0004-firebase-auth-firestore.md) | Draft |
| Firestore schema + security rules | ADR-0004 + [FIRESTORE_SCHEMA.md](firestore-preparation/FIRESTORE_SCHEMA.md) | Draft |
| Offline-first vs cloud-primary progress | ADR-0004 | Draft |

## Out of Scope (this plan)

- Cloud save sync implementation (RFC only prepares Firestore; sync is follow-up)
- Leaderboards, daily challenges, IAP
- Implementation code (RFCs only)

## Acceptance (planning complete)

- [x] RFC drafted for each listed feature
- [x] Layer identified per feature (all app)
- [x] Dependencies and build order documented
- [x] ADR drafted for auth + Firestore
- [x] `docs/features/README.md` index updated

## Next Step

Review RFCs one at a time. Set status to `Ready` when approved, then use the **Feature Prompt** block at the bottom of each RFC for implementation.
