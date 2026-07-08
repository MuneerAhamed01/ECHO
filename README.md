# Echo Puzzle

Premium mobile puzzle game with the **Echo** mechanic — every player move repeats automatically after a fixed number of turns.

## Monorepo Structure

| Package | Purpose |
|---------|---------|
| `packages/echo_engine` | Pure Dart game engine (no Flutter) |
| `packages/echo_app` | Flutter UI shell |

## Quick Start

See **[docs/GETTING_STARTED.md](docs/GETTING_STARTED.md)** for full setup instructions.

```bash
# 1. Install Melos globally (once)
dart pub global activate melos

# 2. Bootstrap workspace
cd echo_puzzle
melos bootstrap

# 3. Run engine tests (fast, no Flutter)
melos run test:engine

# 4. Run the app
cd packages/echo_app
flutter run
```

## Documentation

**Start here:** [docs/00-START-HERE.md](docs/00-START-HERE.md)

| Doc | Purpose |
|-----|---------|
| [AGENTS.md](AGENTS.md) | AI agent onboarding |
| [docs/PROJECT_OVERVIEW.md](docs/PROJECT_OVERVIEW.md) | One-page project summary |
| [docs/INDEX.md](docs/INDEX.md) | Full documentation map |
| [docs/state/CURRENT_STATE.md](docs/state/CURRENT_STATE.md) | What exists right now |
| [docs/workflow/DEFINITION_OF_DONE.md](docs/workflow/DEFINITION_OF_DONE.md) | Feature completion checklist |

## Development Rules

1. Game rules live in `echo_engine` only — never in Flutter widgets.
2. Read docs before implementing features.
3. Update `CURRENT_STATE.md` after every meaningful change.
4. Engine changes require unit tests.

## Commands

```bash
melos bootstrap      # Link packages and pub get
melos run analyze    # Static analysis
melos run test       # All tests
melos run test:engine # Engine only
melos run format     # Format all code
```
