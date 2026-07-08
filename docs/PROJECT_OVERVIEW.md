# Project Overview

Echo Puzzle is a premium mobile puzzle game built with Flutter. Its signature mechanic is **Echo**: every player move is automatically replayed after a fixed number of turns.

## Audience

Casual and puzzle players who want a polished, thoughtful experience — not a clone with a reskin. The Echo mechanic rewards planning several turns ahead.

## Repository Shape

| Package | Role |
|---------|------|
| `packages/echo_engine` | Pure Dart game engine — all rules, state, Echo logic |
| `packages/echo_app` | Flutter UI shell — rendering, navigation, platform services |
| `docs/` | Source of truth for humans and AI agents |

**Hard rule:** game rules live in `echo_engine` only. The app renders engine state; it never owns game truth.

## Current Phase

**Foundation Phase** (nearly complete) → **Engine Phase** → **MVP Slice** → Polish → Growth

See [vision/ROADMAP.md](vision/ROADMAP.md) for the full timeline and [state/CURRENT_STATE.md](state/CURRENT_STATE.md) for what exists today.

## Documentation Map

| Start here | Purpose |
|------------|---------|
| [00-START-HERE.md](00-START-HERE.md) | 5-minute onboarding |
| [INDEX.md](INDEX.md) | Full documentation index |
| [vision/PRODUCT_VISION.md](vision/PRODUCT_VISION.md) | Product direction |
| [architecture/OVERVIEW.md](architecture/OVERVIEW.md) | Layer diagram |
| [workflow/DEVELOPMENT.md](workflow/DEVELOPMENT.md) | Daily dev loop |

## Related

- [Business Goals](vision/BUSINESS_GOALS.md)
- [Success Metrics](vision/SUCCESS_METRICS.md)
- [MVP Scope](vision/MVP_SCOPE.md)
