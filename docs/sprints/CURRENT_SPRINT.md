# Current Sprint — Engine Phase

## Goal

Complete MVP feature RFCs and begin engine implementation (board grid first).

## RFC Review Checklist

Review in dependency order. Mark approved RFCs before implementation.

- [x] ADR-0003 — Echo on board behavior
- [ ] [board-grid](../features/board-grid/RFC.md)
- [ ] [seeded-rng](../features/seeded-rng/RFC.md)
- [ ] [match-rules](../features/match-rules/RFC.md)
- [ ] [echo-board-integration](../features/echo-board-integration/RFC.md)
- [ ] [levels-and-objectives](../features/levels-and-objectives/RFC.md)
- [ ] [progress-persistence](../features/progress-persistence/RFC.md)
- [ ] [level-select](../features/level-select/RFC.md)
- [ ] [game-board-ui](../features/game-board-ui/RFC.md)
- [ ] [echo-indicator-ui](../features/echo-indicator-ui/RFC.md)
- [ ] [match-animations](../features/match-animations/RFC.md) (P1)
- [ ] [settings-sound](../features/settings-sound/RFC.md) (P1)

## Implementation Tasks (after RFC approval)

- [ ] Board grid in engine
- [ ] Seeded RNG + board generator
- [ ] Match rules pipeline
- [ ] Echo board integration
- [ ] Levels + JSON loader + 10 level files
- [ ] First vertical slice: swap → match → echo fires → UI shows board

## Notes

Solo developer, AI-assisted. Documentation-first.
All MVP RFCs written 2026-07-09 — ready for review.
