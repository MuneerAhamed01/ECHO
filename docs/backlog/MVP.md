# MVP Backlog

P0/P1 items required for [MVP_SCOPE.md](../vision/MVP_SCOPE.md).

## P0 — Engine

- [x] Board grid model → [board-grid RFC](../features/board-grid/RFC.md)
- [ ] Seeded RNG → [seeded-rng RFC](../features/seeded-rng/RFC.md)
- [ ] Match detection (3+ horizontal/vertical) → [match-rules RFC](../features/match-rules/RFC.md)
- [ ] Gravity, cascades, refill → [match-rules RFC](../features/match-rules/RFC.md)
- [ ] Echo replay applying to board → [echo-board-integration RFC](../features/echo-board-integration/RFC.md)
- [ ] Win/lose conditions → [levels-and-objectives RFC](../features/levels-and-objectives/RFC.md)
- [ ] Level loader from JSON → [levels-and-objectives RFC](../features/levels-and-objectives/RFC.md)

## P0 — App

- [ ] Game board widget → [game-board-ui RFC](../features/game-board-ui/RFC.md)
- [ ] Swap/tap input handling → [game-board-ui RFC](../features/game-board-ui/RFC.md)
- [ ] Echo visual indicator → [echo-indicator-ui RFC](../features/echo-indicator-ui/RFC.md)
- [ ] Level select screen → [level-select RFC](../features/level-select/RFC.md)
- [ ] Local progress persistence (Hive) → [progress-persistence RFC](../features/progress-persistence/RFC.md)
- [ ] 10+ playable levels → [LEVEL_SCHEMA.md](../features/levels-and-objectives/LEVEL_SCHEMA.md)

## P1 — Polish for MVP

- [ ] Basic match/clear animations → [match-animations RFC](../features/match-animations/RFC.md)
- [ ] Sound toggle in settings → [settings-sound RFC](../features/settings-sound/RFC.md)
- [ ] Star rating per level → [levels-and-objectives RFC](../features/levels-and-objectives/RFC.md)
- [ ] Level unlock progression → [progress-persistence RFC](../features/progress-persistence/RFC.md)

## References

- [features/README.md](../features/README.md) — full RFC index
- [ADR-0003](../decisions/0003-echo-on-board-behavior.md) — Echo replay behavior
- [ROADMAP.md](../vision/ROADMAP.md) Phase 2–3
