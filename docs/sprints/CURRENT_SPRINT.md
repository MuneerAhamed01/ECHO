# Current Sprint — Engine Phase

## Goal

Complete MVP feature RFCs and begin engine implementation (board grid first).

## RFC Review Checklist

Review in dependency order. Mark approved RFCs before implementation.

- [x] ADR-0003 — Echo on board behavior
- [x] [board-grid](../features/board-grid/RFC.md)
- [x] [seeded-rng](../features/seeded-rng/RFC.md)
- [x] [match-rules](../features/match-rules/RFC.md)
- [x] [echo-board-integration](../features/echo-board-integration/RFC.md)
- [x] [levels-and-objectives](../features/levels-and-objectives/RFC.md)
- [x] [progress-persistence](../features/progress-persistence/RFC.md)
- [x] [level-select](../features/level-select/RFC.md)
- [x] [game-board-ui](../features/game-board-ui/RFC.md)
- [x] [echo-indicator-ui](../features/echo-indicator-ui/RFC.md)
- [x] [match-animations](../features/match-animations/RFC.md) (P1)
- [x] [settings-sound](../features/settings-sound/RFC.md) (P1)

## Implementation Tasks

- [x] Board grid in engine
- [ ] Seeded RNG + board generator
- [ ] Match rules pipeline
- [ ] Echo board integration
- [ ] Levels + JSON loader + 10 level files
- [ ] First vertical slice: swap → match → echo fires → UI shows board

## Notes

Solo developer, AI-assisted. Documentation-first.
All MVP RFCs written 2026-07-09 — ready for review.
