# Project Context

Consolidated context for AI agents. Hard constraints live in [AGENTS.md](../../AGENTS.md).

## What This Is

Echo Puzzle — premium mobile match-style puzzle game with the **Echo** mechanic (player moves replay after N turns).

| Package | Role |
|---------|------|
| `packages/echo_engine` | Pure Dart — all game rules, state, Echo logic |
| `packages/echo_app` | Flutter — UI, navigation, platform services |

## Non-Negotiable Rules

1. **Never** import Flutter in `echo_engine`
2. **Never** put game rules in widgets or controllers
3. **Always** read `docs/00-START-HERE.md` before coding
4. **Always** update `docs/state/CURRENT_STATE.md` after changes
5. **Always** write engine tests when touching `echo_engine`
6. **Never** create folders without updating `docs/folders/`
7. **Never** make architectural changes without an ADR

## Key Files

| File | Purpose |
|------|---------|
| `docs/state/CURRENT_STATE.md` | What exists right now |
| `docs/sprints/CURRENT_SPRINT.md` | Active tasks |
| `docs/architecture/FOLDER_STRUCTURE.md` | Repo tree and ownership |
| `docs/architecture/DEPENDENCY_RULES.md` | Import boundaries |
| `docs/workflow/DOC_UPDATE_MATRIX.md` | Required doc updates |
| `docs/workflow/DEFINITION_OF_DONE.md` | Feature completion checklist |
| `.cursor/rules/` | Auto-loaded AI behavior rules |
| `.cursor/prompts/` | Prompt templates |

## Layer Map

```
Presentation  →  widgets, controllers (echo_app)
Application   →  use cases (echo_app)
echo_engine   →  GameSession, rules, state
Infrastructure →  ports/adapters (echo_app)
```

## Current Phase

**Foundation Phase** — nearly complete. Next: engine board grid and match rules.

See [../state/CURRENT_STATE.md](../state/CURRENT_STATE.md) and [../vision/ROADMAP.md](../vision/ROADMAP.md).

## Commands

```bash
melos bootstrap
melos run analyze
melos run test
melos run test:engine    # fast — no Flutter
cd packages/echo_app && flutter run
```
