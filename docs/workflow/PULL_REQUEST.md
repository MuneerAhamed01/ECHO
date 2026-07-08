# Pull Request Workflow

Optional for solo development; **required** before adding collaborators.

## When to Use PRs

| Situation | PR? |
|-----------|-----|
| Solo dev, small fix on `main` | Optional |
| Feature branch with RFC | Recommended |
| Before adding team members | Required going forward |
| Engine API or architecture change | Required (needs ADR review) |

## Branch Naming

```
feature/<name>    # new feature (matches RFC name)
fix/<name>        # bug fix
docs/<name>       # documentation only
```

## PR Title Format

```
<type>(<layer>): <short description>

Types: feat | fix | docs | refactor | test | chore
Layers: engine | app | docs | infra
```

Examples:
- `feat(engine): add board grid model`
- `fix(app): crash on level load`
- `docs(docs): complete documentation system`

## PR Body Template

```markdown
## Summary
- [1-3 bullet points]

## Layer
engine | app | docs | both

## Reference
- RFC: docs/features/<name>/RFC.md
- ADR: docs/decisions/XXXX-<name>.md (if applicable)

## Test Plan
- [ ] melos run analyze
- [ ] melos run test
- [ ] Manual QA: [describe]

## Docs Updated
- [ ] CURRENT_STATE.md
- [ ] CHANGELOG.md (if user-visible)
- [ ] Other: [list]
```

## Review Checklist

Reviewer (or self-review) confirms [DEFINITION_OF_DONE.md](DEFINITION_OF_DONE.md):

- Correct layer — no game rules in UI, no Flutter in engine
- Tests pass
- Docs updated per [DOC_UPDATE_MATRIX.md](DOC_UPDATE_MATRIX.md)
- No hardcoded colors or user-facing strings

## Creating a PR (GitHub CLI)

```bash
git push -u origin feature/board-grid

gh pr create --title "feat(engine): add board grid model" --body "$(cat <<'EOF'
## Summary
- Adds BoardGrid to echo_engine

## Layer
engine

## Reference
- RFC: docs/features/board-grid/RFC.md

## Test Plan
- [x] melos run analyze
- [x] melos run test:engine

## Docs Updated
- [x] CURRENT_STATE.md
EOF
)"
```

## Merge Policy

- `main` must always be green (CI passing)
- Squash merge preferred for feature branches
- Delete branch after merge

## Related

- [DEVELOPMENT.md](DEVELOPMENT.md) — daily workflow
- [DEFINITION_OF_DONE.md](DEFINITION_OF_DONE.md)
- [RELEASE.md](RELEASE.md)
