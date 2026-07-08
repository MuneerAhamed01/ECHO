# MVP Scope

Canonical boundary for the first shippable version. Anything not listed here is out of scope unless this document is updated.

## Platforms

- iOS (App Store)
- Android (Google Play)

## In Scope

| Area | Deliverable |
|------|-------------|
| Core mechanic | Match-3 board with **Echo** replay after N turns |
| Levels | ≥ 10 hand-crafted levels with increasing difficulty |
| Progression | Level select, unlock on completion, stars or score per level |
| UI | Home, game board, settings (sound toggle minimum) |
| Offline | Fully playable without network |
| Persistence | Local save of progress (Hive) |
| Quality | Themed UI, basic animations, no crash on happy path |

## Out of Scope

| Area | Deferred to |
|------|-------------|
| Cloud save / accounts | Phase 5 — Growth |
| Leaderboards | Phase 5 |
| Daily challenges | Phase 5 |
| In-app purchases | Post-MVP |
| Achievements | Phase 5 |
| Live events / Remote Config tuning | Phase 5 (port exists) |
| Desktop / Web | Future platform |
| Localization | English only for MVP |
| Tutorial videos | In-level hints acceptable; no cutscenes |

## Acceptance Criteria

MVP is **done** when all of the following are true:

1. A new player can install, complete Level 1, and understand Echo without external help.
2. All in-scope levels are playable start-to-finish with win/lose conditions.
3. Progress persists across app restarts.
4. `melos run analyze` and `melos run test` pass.
5. Manual QA on iOS and Android simulators/devices with no P0 bugs.
6. [DEFINITION_OF_DONE.md](../workflow/DEFINITION_OF_DONE.md) satisfied for all MVP features.

## Foundation Already Complete

- [x] Monorepo, engine boundary, docs, CI
- [x] Flutter infrastructure (Riverpod, Hive, Firebase ports, env config)
- [x] Project structure and documentation system
- [ ] Engine: board, match rules, Echo on board
- [ ] App: game board UI, level select, progression

## Related

- [PRODUCT_VISION.md](PRODUCT_VISION.md)
- [ROADMAP.md](ROADMAP.md)
- [../features/board-grid/RFC.md](../features/board-grid/RFC.md)
