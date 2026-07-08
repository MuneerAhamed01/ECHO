# Getting Started

Follow these steps after cloning the repository.

## Prerequisites

- Flutter SDK (stable channel)
- Dart SDK ^3.12.0 (included with Flutter)
- Melos (`dart pub global activate melos`)

## Setup (one time)

```bash
# From repo root
cd candy_crush_new

# Install workspace dependencies
dart pub get
dart pub global activate melos
melos bootstrap
```

## Verify Foundation

```bash
# Engine tests (fast, no Flutter)
melos run test:engine

# Static analysis
melos run analyze

# App tests
melos run test:app
```

## Run the App

```bash
cd packages/echo_app
flutter run
```

You should see the Home screen with "Foundation Ready" and a button to play Level 1.

## Open in IDE

Open the **repo root** (`candy_crush_new/`) in Cursor or VS Code, not `packages/echo_app/`.

For Flutter run/debug, set the working directory to `packages/echo_app` or use a launch config.

## What to Read First

1. [00-START-HERE.md](00-START-HERE.md)
2. [AGENTS.md](../AGENTS.md) — especially if using Cursor AI
3. [state/CURRENT_STATE.md](state/CURRENT_STATE.md) — what exists now
4. [workflow/DEVELOPMENT.md](workflow/DEVELOPMENT.md) — daily workflow

## Using Cursor AI

Cursor rules are in `.cursor/rules/` and load automatically.

When prompting for a new feature, use the template in `.cursor/prompts/feature.md`.

Always include in your prompt:
- **Scope** — what to change
- **Layer** — engine or app
- **Reference** — link to RFC or doc
- **Docs** — list from DOC_UPDATE_MATRIX

## Next Development Steps

See [sprints/CURRENT_SPRINT.md](sprints/CURRENT_SPRINT.md):

1. Board grid model in engine
2. Match-3 rules pipeline
3. Game board widget
4. Echo visual indicator
