# Documentation Update Matrix

After every implementation, update the required docs.

| Change Type | Required Updates |
|-------------|------------------|
| **New feature** | Feature RFC, feature README, `CURRENT_STATE.md`, `CHANGELOG.md` (if user-visible) |
| **Engine API change** | `architecture/ENGINE.md`, `echo_engine/README.md`, ADR if breaking |
| **Echo mechanic change** | `vision/ECHO_MECHANIC.md`, ADR, engine tests, glossary |
| **New dependency** | ADR, `CURRENT_STATE.md`, `TECHNOLOGY_STACK.md` |
| **Roadmap / metrics change** | `vision/ROADMAP.md`, `vision/SUCCESS_METRICS.md`, `CURRENT_STATE.md` |
| **Backlog item done/added** | Relevant `docs/backlog/*.md`, `CURRENT_SPRINT.md` |
| **Design token change** | `docs/design/DESIGN_SYSTEM.md`, `theme/README.md` |
| **New standard** | `docs/standards/`, `CURRENT_STATE.md` |
| **Bug fix** | Remove from `known-issues/` if listed, `CHANGELOG.md` if shipped |
| **Refactor (no behavior change)** | Folder README if structure changed |
| **Sprint task done** | `sprints/CURRENT_SPRINT.md` checkbox |
| **Release** | `releases/`, `CHANGELOG.md`, `CURRENT_STATE.md` |
| **New folder** | `docs/folders/<name>.md` |
| **Architectural decision** | New ADR in `docs/decisions/` |

## Post-Implementation Checklist

```
1. Code + tests pass
2. Update CURRENT_STATE.md (mandatory)
3. Update feature RFC status
4. Update CHANGELOG.md if user-visible
5. Write ADR if decision was made
6. Run melos analyze && melos test
```
