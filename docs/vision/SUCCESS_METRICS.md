# Success Metrics

Measurable criteria by project phase. Update targets as MVP approaches and real data becomes available.

## Phase 1 — Foundation

| Metric | Target | How to verify |
|--------|--------|---------------|
| CI health | `melos run analyze` + `melos run test` green on every merge | GitHub Actions |
| Onboarding time | New dev/AI understands architecture in **< 30 min** | Walkthrough with docs only |
| Engine boundary | Zero Flutter imports in `echo_engine` | `dart analyze` + code review |
| Doc coverage | Every major folder has README; INDEX complete | Manual audit |
| Test baseline | Engine + app tests pass | `melos run test` |

**Status:** Foundation metrics largely met. See [../state/CURRENT_STATE.md](../state/CURRENT_STATE.md).

## Phase 2 — Engine

| Metric | Target | How to verify |
|--------|--------|---------------|
| Board model | Grid + pieces represented in `GameState` | Unit tests |
| Match rules | Detect, clear, gravity, refill pipeline | Unit tests |
| Echo on board | Echo replay mutates board correctly | Integration tests |
| Determinism | Same seed + actions → same result | Seeded RNG tests |

## Phase 3 — MVP Slice

| Metric | Target | How to verify |
|--------|--------|---------------|
| Vertical slice | Complete level loop: start → play → win/lose | Manual QA |
| Level count | ≥ 10 playable levels | Level data audit |
| Session length | Median session 3–8 minutes (TBD) | Analytics (post-launch) |
| Crash-free sessions | ≥ 99.5% (TBD) | Crashlytics (post-launch) |
| Echo comprehension | ≥ 80% of playtesters describe Echo correctly | Playtest survey |

## Phase 4 — Polish & Store Prep

| Metric | Target | How to verify |
|--------|--------|---------------|
| Store assets | Screenshots, description, privacy policy ready | Checklist |
| Performance | 60 fps on mid-range devices during gameplay | Profiling |
| App size | < 50 MB download (TBD) | Store console |

## Phase 5 — Post-Launch (Future)

| Metric | Target |
|--------|--------|
| Day-1 retention | TBD |
| Day-7 retention | TBD |
| Store rating | ≥ 4.5 stars |
| Monthly active users | TBD |

## Review Cadence

- **Foundation / Engine:** check at end of each sprint
- **MVP:** define final targets before TestFlight
- **Post-launch:** monthly review against analytics

## Related

- [BUSINESS_GOALS.md](BUSINESS_GOALS.md)
- [ROADMAP.md](ROADMAP.md)
- [../sprints/CURRENT_SPRINT.md](../sprints/CURRENT_SPRINT.md)
