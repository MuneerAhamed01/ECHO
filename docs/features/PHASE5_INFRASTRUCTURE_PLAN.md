# Phase 5 — Infrastructure & App Polish Plan

Status: Draft (holdable)
Created: 2026-07-09
Updated: 2026-07-10
Owner: Muneer Ahamed

## Context

**Phase 4** focuses on gameplay deepening — see [phase4/PHASE4_GAMEPLAY_PLAN.md](phase4/PHASE4_GAMEPLAY_PLAN.md).

**Phase 5** is **holdable** until gameplay milestones (RFC-001–007) reach `Ready` or `Shipped`. It covers infrastructure, app polish, and store preparation previously labeled Phase 4.

## Feature Map

| # | Feature | Layer | Priority | RFC | Depends on |
|---|---------|-------|----------|-----|------------|
| 1 | Onboarding & tutorial | app | P0 | [onboarding-tutorial/RFC.md](onboarding-tutorial/RFC.md) | game-board-ui, echo-indicator-ui |
| 2 | Swap action feedback | app | P1 | [swap-action-feedback/RFC.md](swap-action-feedback/RFC.md) | game-board-ui, sound-effects |
| 3 | Sound effects (real audio) | app | P1 | [sound-effects/RFC.md](sound-effects/RFC.md) | settings-sound |
| 4 | Dashboard (home hub) | app | P1 | [dashboard/RFC.md](dashboard/RFC.md) | progress-persistence |
| 5 | Firestore preparation | app | P0 | [firestore-preparation/RFC.md](firestore-preparation/RFC.md) | ADR-0002 |
| 6 | Authentication | app | P0 | [authentication/RFC.md](authentication/RFC.md) | Firestore prep, ADR-0004 |

### Store prep (no RFC — checklist)

| Item | Priority |
|------|----------|
| App icon and store assets | P0 |
| Privacy policy | P0 |
| TestFlight / Play internal testing | P0 |
| Performance profiling | P1 |
| `flutterfire configure` | P1 |
| Bundle ID rename (`com.example.*`) | P1 |

## Recommended Build Order

```mermaid
flowchart TD
  TUT[1. Onboarding tutorial]
  SFX[2. Sound effects]
  SWAP[3. Swap feedback]
  DASH[4. Dashboard]
  FS[5. Firestore prep]
  AUTH[6. Authentication]
  STORE[7. Store submission]

  TUT --> DASH
  SFX --> SWAP
  DASH --> FS
  FS --> AUTH
  AUTH --> STORE
```

**Parallel tracks:**

- **Track A (gameplay feel):** Onboarding → Sound → Swap feedback
- **Track B (growth infra):** Dashboard → Firestore → Auth
- **Track C (release):** Store assets + policies after Track A minimum

## Architectural Decisions Required

| Decision | Document | Status |
|----------|----------|--------|
| Auth provider + guest flow | [ADR-0004](../decisions/0004-firebase-auth-firestore.md) | Draft |
| Firestore schema + security rules | ADR-0004 + [FIRESTORE_SCHEMA.md](firestore-preparation/FIRESTORE_SCHEMA.md) | Draft |
| Audio package (`audioplayers` vs `just_audio`) | sound-effects RFC | Draft |

## Phase Exit Criteria

- [ ] Tutorial ships for levels 1–3
- [ ] Real SFX with mute toggle
- [ ] Dashboard replaces placeholder home
- [ ] Firebase staging configured (manual)
- [ ] Submitted to App Store and Google Play review

## Out of Scope

- Cloud save sync (Phase 6)
- Leaderboards (Phase 6)
- Gameplay RFCs (Phase 4)

## Supersedes

This document replaces [PHASE4_FEATURE_PLAN.md](PHASE4_FEATURE_PLAN.md) for infrastructure scope.

## Next Step

Complete Phase 4a gameplay RFCs first. Revisit Phase 5 when [phase4/PHASE4_GAMEPLAY_PLAN.md](phase4/PHASE4_GAMEPLAY_PLAN.md) exit criteria met.
