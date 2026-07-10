# Current State

> **Update this file after every meaningful change.**

Last updated: Phase 4 RFCs drafted (2026-07-09)

## Phase

**MVP Slice** — Core gameplay loop playable end-to-end. Polish and store prep next (Phase 4).

## What Exists

### echo_engine (Pure Dart)
- [x] Full match-3 + Echo engine (board, rules, RNG, levels, objectives)
- [x] Comprehensive unit tests

### echo_app (Flutter)
- [x] Level select with unlock + stars (`/levels`)
- [x] Game board UI (grid, HUD, tap-to-swap input, win/lose overlay)
- [x] Echo indicator (pending count + replay highlight)
- [x] Match animations (clear scale/fade, selection, echo glow)
- [x] Settings sound toggle (persisted, `AudioPort` stub)
- [x] Progress persistence on level win
- [x] 10 level JSON assets
- [x] Widget + unit tests for new features

### All MVP Feature RFCs
- [x] Shipped: all 11 MVP RFCs (engine + app)

### Phase 4+ RFCs (Draft — not implemented)
- [ ] [Firestore preparation](../features/firestore-preparation/RFC.md)
- [ ] [Authentication](../features/authentication/RFC.md)
- [ ] [Onboarding & tutorial](../features/onboarding-tutorial/RFC.md)
- [ ] [Dashboard](../features/dashboard/RFC.md)
- [ ] [Sound effects](../features/sound-effects/RFC.md)
- [ ] [Swap action feedback](../features/swap-action-feedback/RFC.md)
- Plan: [PHASE4_FEATURE_PLAN.md](../features/PHASE4_FEATURE_PLAN.md)
- ADR: [0004-firebase-auth-firestore.md](../decisions/0004-firebase-auth-firestore.md) (Draft)

## What Does NOT Exist Yet

- [ ] Real audio assets (SFX/music) — `NoOpAudio` stub only
- [ ] Production Firebase (`flutterfire configure`)
- [ ] Store assets, privacy policy, TestFlight/Play submission
- [ ] Tutorial / onboarding for Echo mechanic (RFC drafted)

## How to Run

```bash
melos bootstrap
melos run test
cd packages/echo_app && flutter run
```

Flow: Home → Play → Level Select → pick level → play board → win saves progress.

## Next Up (Phase 4 — Polish & Store Prep)

See [vision/ROADMAP.md](vision/ROADMAP.md) and [backlog/MVP.md](backlog/MVP.md).
