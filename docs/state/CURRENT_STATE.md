# Current State

> **Update this file after every meaningful change.**

Last updated: Prompt gate Cursor rule added (65-prompt-gate.mdc)

## Phase

**Foundation Phase** — complete. Ready for **Engine Phase** (Phase 2).

## What Exists

### Monorepo
- [x] Melos workspace with `echo_engine` + `echo_app` packages
- [x] Root scripts: analyze, test, format
- [x] CI workflow (GitHub Actions)
- [x] `packages/README.md` — package map

### echo_engine (Pure Dart)
- [x] Package boundary — no Flutter dependency
- [x] `Coordinate`, `PlayerAction` (Swap, Tap)
- [x] `EchoConfig`, `EchoQueue`, `ScheduledEcho`
- [x] `GameState`, `LevelDefinition`
- [x] `EngineEvent` (ActionApplied, TurnAdvanced, EchoTriggered)
- [x] `GameSession` — apply actions, schedule echoes, drain on turn
- [x] Unit tests for Echo scheduling and GameSession
- [x] Scaffolded modules: `rules/`, `rng/`, `serialization/`
- [x] Per-module READMEs in all `src/` folders

### echo_app (Flutter)
- [x] Riverpod + go_router setup
- [x] Design system tokens (colors, typography, spacing, radius, shadows, EchoTheme)
- [x] Home, Game, Settings screens (scaffold)
- [x] `GameController` bridging engine → UI
- [x] Widget smoke test
- [x] Environment config, Freezed, Hive, Firebase ports, logger, bootstrap
- [x] Asset folder scaffold (`assets/fonts|audio|images|...`)
- [x] Per-folder READMEs in all `lib/` folders

### Project Structure (§3)
- [x] Full folder tree, READMEs, FOLDER_STRUCTURE.md, ownership docs

### Documentation System (§4)
- [x] Vision, architecture, workflow docs complete

### AI Knowledge Base (§5)
- [x] `docs/ai/` — PROJECT_CONTEXT, collaboration, prompt guide, review, workflow

### Cursor Rules (§6)
- [x] 8 rules: project, engine, flutter, docs, testing, review, prompting, **prompt gate**

### Prompt Library (§7)
- [x] 8 prompts in `.cursor/prompts/`

### Templates (§8)
- [x] `docs/templates/` — ADR, changelog, sprint, state, bug, release

### Coding Standards (§9)
- [x] `docs/standards/` — 11 topic documents

### Design System (§10)
- [x] Theme token files + `docs/design/DESIGN_SYSTEM.md`

### Doc Automation (§11)
- [x] DOC_UPDATE_MATRIX + DOC_AUTOMATION.md

### Backlog (§12)
- [x] `docs/backlog/` — MVP, v1.1, future, nice-to-have, debt

### Assets Foundation (§14)
- [x] `packages/echo_app/assets/` scaffold + ASSETS.md

### Definition of Done (§15)
- [x] `docs/workflow/DEFINITION_OF_DONE.md`

## What Does NOT Exist Yet

- [ ] Game board grid and pieces
- [ ] Match detection / puzzle rules
- [ ] Board rendering UI
- [ ] Level select with real levels
- [ ] Game save schema (Hive ready)
- [ ] riverpod_generator
- [ ] Echo replay applying to board
- [ ] Production Firebase (`flutterfire configure`)
- [ ] Real brand assets (fonts, icons, audio)

## Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| flutter_riverpod | ^2.6.1 | State management + DI |
| go_router | ^14.8.1 | Navigation |
| freezed_annotation | ^3.1.0 | Immutable models |
| json_annotation | ^4.12.0 | JSON serialization |
| hive / hive_flutter | ^2.2.3 / ^1.1.0 | Local storage |
| logger | ^2.6.1 | Structured logging |
| firebase_* | see pubspec | Optional telemetry |
| melos | ^6.3.0 | Monorepo management |

## How to Run

```bash
melos bootstrap
melos run test:engine
cd packages/echo_app && flutter run
```

## Next Up (Engine Phase)

1. Board grid model in engine — [board-grid RFC](features/board-grid/RFC.md)
2. Match-3 rules pipeline
3. Game board widget
4. Echo visual indicator in UI

See [backlog/MVP.md](backlog/MVP.md) and [vision/ROADMAP.md](vision/ROADMAP.md).
