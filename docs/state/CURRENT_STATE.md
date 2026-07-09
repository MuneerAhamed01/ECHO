# Current State

> **Update this file after every meaningful change.**

Last updated: Board grid implemented (2026-07-09)

## Phase

**Engine Phase** — Board grid shipped. Next: seeded RNG.

## What Exists

### Monorepo
- [x] Melos workspace with `echo_engine` + `echo_app` packages
- [x] Root scripts: analyze, test, format
- [x] CI workflow (GitHub Actions)
- [x] `packages/README.md` — package map

### echo_engine (Pure Dart)
- [x] Package boundary — no Flutter dependency
- [x] `Coordinate`, `PlayerAction` (Swap, Tap)
- [x] `PieceColor`, `Piece`, `Cell`, `Board` — immutable board grid
- [x] `GamePhase`, extended `GameState` (board, score, moves, phase)
- [x] `LevelDefinition` with grid dimensions + move limit (stub)
- [x] `EchoConfig`, `EchoQueue`, `ScheduledEcho`
- [x] `EngineEvent` (ActionApplied, TurnAdvanced, EchoTriggered)
- [x] `GameSession` — apply actions, schedule echoes, drain on turn; initializes empty board
- [x] Unit tests for Echo scheduling, GameSession, and Board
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

### MVP Feature References (§16) — NEW
- [x] ADR-0003: Echo on board behavior (skip illegal, no chains)
- [x] 11 feature RFCs at status **Ready** — see [features/README.md](features/README.md)
- [x] LEVEL_SCHEMA.md, PROGRESS_SCHEMA.md
- [x] ECHO_MECHANIC.md open questions resolved

## What Does NOT Exist Yet

- [x] Game board grid and pieces
- [ ] Match detection / puzzle rules (RFC ready)
- [ ] Board rendering UI (RFC ready)
- [ ] Level select with real levels (RFC ready)
- [ ] Game save schema implementation (RFC ready; schema defined)
- [ ] riverpod_generator
- [ ] Echo replay applying to board (RFC ready)
- [ ] Production Firebase (`flutterfire configure`)
- [ ] Real brand assets (fonts, icons, audio)
- [ ] 10 level JSON files (schema defined, content not created)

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

1. Seeded RNG — [seeded-rng RFC](features/seeded-rng/RFC.md)
2. Match rules pipeline — [match-rules RFC](features/match-rules/RFC.md)
3. Echo board integration — [echo-board-integration RFC](features/echo-board-integration/RFC.md)
4. Levels + objectives — [levels-and-objectives RFC](features/levels-and-objectives/RFC.md)

See [backlog/MVP.md](backlog/MVP.md) and [vision/ROADMAP.md](vision/ROADMAP.md).
