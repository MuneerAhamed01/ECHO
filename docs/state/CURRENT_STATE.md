# Current State

> **Update this file after every meaningful change.**

Last updated: Foundation Phase — initial implementation

## Phase

**Foundation Phase** — in progress

## What Exists

### Monorepo
- [x] Melos workspace with `echo_engine` + `echo_app` packages
- [x] Root scripts: analyze, test, format
- [x] CI workflow (GitHub Actions)

### echo_engine (Pure Dart)
- [x] Package boundary — no Flutter dependency
- [x] `Coordinate`, `PlayerAction` (Swap, Tap)
- [x] `EchoConfig`, `EchoQueue`, `ScheduledEcho`
- [x] `GameState`, `LevelDefinition`
- [x] `EngineEvent` (ActionApplied, TurnAdvanced, EchoTriggered)
- [x] `GameSession` — apply actions, schedule echoes, drain on turn
- [x] Unit tests for Echo scheduling and GameSession

### echo_app (Flutter)
- [x] Riverpod + go_router setup
- [x] Theme tokens (light/dark)
- [x] Home, Game, Settings screens (scaffold)
- [x] `GameController` bridging engine → UI
- [x] Widget smoke test

### Documentation
- [x] Full docs skeleton (vision, architecture, workflow)
- [x] AGENTS.md for AI onboarding
- [x] Cursor rules (.cursor/rules/)
- [x] ADR-0001 monorepo architecture
- [x] Prompt templates

## What Does NOT Exist Yet

- [ ] Game board grid and pieces
- [ ] Match detection / puzzle rules
- [ ] Board rendering UI
- [ ] Level select with real levels
- [ ] Persistence / save game
- [ ] Analytics, logging adapters
- [ ] riverpod_generator / freezed
- [ ] Echo replay applying to board (only events emitted)

## Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| flutter_riverpod | ^2.6.1 | State management + DI |
| go_router | ^14.8.1 | Navigation |
| melos | ^6.3.0 | Monorepo management |

## How to Run

```bash
melos bootstrap
melos run test:engine
cd packages/echo_app && flutter run
```

## Next Up

1. Board grid model in engine
2. Match-3 rules pipeline
3. Game board widget
4. Echo visual indicator in UI
