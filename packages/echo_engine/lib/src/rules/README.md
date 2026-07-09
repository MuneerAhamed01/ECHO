# rules/

**Owner:** Engine / game logic  
**Status:** Implemented

## Purpose

Match-3 rules pipeline: detect, clear, gravity, refill, swap validation, scoring.

## Contains

- `findMatches` / `findMatchRuns`
- `resolveBoard`
- `ActionApplier`

## Must NOT contain

- Flutter imports
- Echo scheduling logic (`GameSession` owns orchestration)

## See also

- [docs/features/match-rules/RFC.md](../../../../docs/features/match-rules/RFC.md)
