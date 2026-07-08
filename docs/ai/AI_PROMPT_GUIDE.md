# AI Prompt Guide

## Required Fields

Every task prompt must include:

| Field | Example |
|-------|---------|
| **Scope** | `packages/echo_engine/lib/src/core/` |
| **Layer** | `engine` |
| **Reference** | `docs/features/board-grid/RFC.md` |
| **Do NOT** | `No Flutter imports; no UI changes` |
| **Acceptance** | `Unit tests pass; grid serializes to JSON` |
| **Docs** | `CURRENT_STATE.md, RFC → Shipped` |

## Prompt Templates

Copy from [`.cursor/prompts/`](../../.cursor/prompts/):

| Template | Use when |
|----------|----------|
| `feature.md` | Implementing a new feature |
| `bug.md` | Fixing a bug |
| `refactor.md` | Refactoring without behavior change |
| `documentation.md` | Doc-only updates |
| `architecture.md` | ADR or RFC planning (no code) |
| `planning.md` | Sprint/roadmap planning |
| `testing.md` | Adding or fixing tests |
| `research.md` | Explore codebase, read-only |

## Examples by Layer

### Engine

```
Scope: packages/echo_engine/lib/src/core/board_grid.dart
Layer: engine
Reference: docs/features/board-grid/RFC.md
Do NOT: Flutter imports; UI types
Acceptance: BoardGrid unit tests pass; exported via echo_engine.dart
Docs: CURRENT_STATE.md, RFC → Shipped
```

### App

```
Scope: packages/echo_app/lib/features/game/presentation/widgets/
Layer: app
Reference: docs/features/board-grid/RFC.md
Do NOT: Match detection in widgets
Acceptance: Board renders from GameViewState; widget test passes
Docs: CURRENT_STATE.md
```

### Docs only

```
Scope: docs/vision/ROADMAP.md
Layer: docs
Reference: docs/sprints/CURRENT_SPRINT.md
Do NOT: Code changes
Acceptance: Phase 2 items reflect current sprint
Docs: CURRENT_STATE.md
```

## Related

- [AI_WORKFLOW.md](AI_WORKFLOW.md)
- [AI_REVIEW_CHECKLIST.md](AI_REVIEW_CHECKLIST.md)
