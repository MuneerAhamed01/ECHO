# Start Here

Read this file first. It takes under 5 minutes.

## What Is This Project?

A premium mobile puzzle game built with Flutter. The unique mechanic is **Echo**: every player move is automatically replayed after a fixed number of turns.

## Non-Negotiable Architecture Rule

```
echo_engine  →  pure Dart, all game rules, zero Flutter imports
echo_app     →  Flutter UI only, renders engine state
```

If you break this boundary, stop and fix it before continuing.

## Monorepo Map

```
packages/
  echo_engine/    Game simulation, Echo mechanic, level logic
  echo_app/         UI, navigation, storage, analytics
docs/               Source of truth for humans and AI
.cursor/rules/      AI behavior rules (read automatically)
```

## Read Next (in order)

1. [PROJECT_OVERVIEW.md](PROJECT_OVERVIEW.md) — one-page project summary
2. [ECHO_MECHANIC.md](vision/ECHO_MECHANIC.md) — core product mechanic
3. [CURRENT_STATE.md](state/CURRENT_STATE.md) — what exists right now
4. [architecture/OVERVIEW.md](architecture/OVERVIEW.md) — layer diagram
5. [architecture/FOLDER_STRUCTURE.md](architecture/FOLDER_STRUCTURE.md) — repo tree and ownership
6. [workflow/DEFINITION_OF_DONE.md](workflow/DEFINITION_OF_DONE.md) — when is work complete?

## Before You Write Code

- [ ] Read the relevant feature RFC in `docs/features/` (or create one)
- [ ] Confirm which layer you are changing (engine / app / docs)
- [ ] Check [DOC_UPDATE_MATRIX.md](workflow/DOC_UPDATE_MATRIX.md) for required doc updates

## Key Commands

```bash
melos bootstrap
melos run test:engine    # fast — no Flutter needed
melos run analyze
cd packages/echo_app && flutter run
```

## For AI Agents

See [AGENTS.md](../AGENTS.md) and [ai/AI_WORKFLOW.md](ai/AI_WORKFLOW.md).
