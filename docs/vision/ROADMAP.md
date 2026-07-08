# Roadmap

Phased delivery plan. Each phase ends when its [SUCCESS_METRICS.md](SUCCESS_METRICS.md) targets are met.

## Phase 1 — Foundation

**Status:** Nearly complete

| Deliverable | Status |
|-------------|--------|
| Melos monorepo (`echo_engine` + `echo_app`) | Done |
| Documentation system | Done |
| Flutter infrastructure (Riverpod, Hive, Firebase ports) | Done |
| Project structure (folders, READMEs, ownership) | Done |
| CI (analyze + test on push) | Done |
| Echo skeleton (queue, scheduler, events) | Done |

**Exit:** All Phase 1 checklist items complete. Ready for engine implementation.

## Phase 2 — Engine

**Status:** Next

| Deliverable | Priority |
|-------------|----------|
| Board grid model | P0 |
| Piece types and spawn rules | P0 |
| Match detection (3+ in a row) | P0 |
| Gravity, cascades, refill | P0 |
| Echo replay applying to board | P0 |
| Scoring and win/lose conditions | P1 |
| Level loader from JSON | P1 |

**Exit:** Engine unit tests cover full match pipeline + Echo on board.

## Phase 3 — MVP Slice

| Deliverable | Priority |
|-------------|----------|
| Game board widget | P0 |
| Input handling (swap/tap) | P0 |
| Echo visual indicator | P0 |
| Level select screen | P0 |
| Local progress persistence | P0 |
| 10+ levels | P0 |
| Settings (sound on/off) | P1 |

**Exit:** [MVP_SCOPE.md](MVP_SCOPE.md) acceptance criteria met.

## Phase 4 — Polish & Store Prep

| Deliverable | Priority |
|-------------|----------|
| Animations and juice | P0 |
| Audio (SFX, music) | P1 |
| App icon and store assets | P0 |
| Privacy policy | P0 |
| TestFlight / Play internal testing | P0 |
| Performance profiling | P1 |
| Firebase production setup | P1 |

**Exit:** Submitted to App Store and Google Play review.

## Phase 5 — Growth

See [../architecture/FUTURE_CAPABILITIES.md](../architecture/FUTURE_CAPABILITIES.md):

- Cloud save
- Daily challenges
- Leaderboards
- Achievements
- Live ops (Remote Config events)
- Community levels

## How to Update This Roadmap

1. Update this file when phase scope changes
2. Update [../state/CURRENT_STATE.md](../state/CURRENT_STATE.md)
3. Check off items in [../sprints/CURRENT_SPRINT.md](../sprints/CURRENT_SPRINT.md)
4. See [../workflow/DOC_UPDATE_MATRIX.md](../workflow/DOC_UPDATE_MATRIX.md)

## Related

- [MVP_SCOPE.md](MVP_SCOPE.md)
- [SUCCESS_METRICS.md](SUCCESS_METRICS.md)
- [../state/CURRENT_STATE.md](../state/CURRENT_STATE.md)
