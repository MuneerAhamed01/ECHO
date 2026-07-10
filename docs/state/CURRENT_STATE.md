# Current State

> **Update this file after every meaningful change.**

Last updated: Crystal Echo board chrome RFC (2026-07-10)

## Phase

**Phase 4 — Gameplay Improvement** — Core depth through expansion RFCs implemented. Phase 5 infrastructure remains holdable. Crystal Echo visual polish RFCs in draft.

## Design direction

- **Adopted:** [Crystal Echo Universe](../design/CRYSTAL_ECHO_UNIVERSE.md) — energy crystals, glassmorphism, cyan/purple glow (not candy)
- Tokens & asset naming: [DESIGN_SYSTEM.md](../design/DESIGN_SYSTEM.md), [ASSETS.md](../design/ASSETS.md)
- App still uses placeholder colored circles/glyphs until art assets are wired (docs only so far)
- **Draft RFC:** [Crystal Echo Board Chrome](../features/crystal-echo-board-chrome/RFC.md) — app-only frame / wells / intersection glow / pedestal; engine grid size unchanged

## What Exists

### echo_engine (Pure Dart)
- [x] Match-3 + Echo engine with combo scoring (MR-001)
- [x] `ScoreAwarded` events; echo matches award full score (MR-003)
- [x] Multi-objective system (reach score, collect, clear obstacle, trigger echoes, survive)
- [x] Obstacles: ice, crate, stone
- [x] Special tiles: line, bomb, cross, rainbow; hammer/shuffle/extra-move actions
- [x] Portals (board mechanics v1)
- [x] World catalog types; daily seed; endless mode factory; replay log
- [x] ADR-0005 variable echo delay accepted

### echo_app (Flutter)
- [x] Combo HUD, objective chips, echo queue panel, powerup bar
- [x] Color-blind patterns + move confirmation settings
- [x] World map (10×10 campaign); procedural levels 011–100
- [x] Missions/achievements, shop/coins, stats, daily, endless entry points
- [x] Obstacle/special/portal cell rendering

### Phase 4 RFCs
- [x] RFC-001 through RFC-013 implemented (Draft→Ready/Shipped in docs)

### Phase 5 (holdable)
- Unchanged — Firebase, auth, real SFX, store prep

## How to Run

```bash
melos bootstrap
melos run test
cd packages/echo_app && flutter run
```

Flow: Home → Campaign → World → Level → play (powerups, echo queue, objectives).

## Next Up

- Approve & implement [crystal-echo-board-chrome](../features/crystal-echo-board-chrome/RFC.md) (app presentation)
- Handcraft remaining level JSON (beyond procedural stubs)
- Crystal Echo art polish (P0 sprites → `BoardCell`; backgrounds; specials/obstacles)
- Phase 5 when ready
