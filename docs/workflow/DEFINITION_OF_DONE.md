# Definition of Done

A feature is **not complete** until every applicable item is checked.

## Code

- [ ] Implements RFC acceptance criteria
- [ ] Correct layer (no game rules in UI, no Flutter in engine)
- [ ] No `print()` or debug leftovers
- [ ] No unresolved `TODO` without backlog link
- [ ] `melos run analyze` passes

## Tests

- [ ] Engine unit tests (if `echo_engine` touched)
- [ ] Use case tests (if application layer touched)
- [ ] Widget test for new screens (if UI touched)
- [ ] All tests pass: `melos run test`

## Documentation

- [ ] Feature RFC status → `Shipped`
- [ ] `docs/state/CURRENT_STATE.md` updated
- [ ] `docs/changelog/CHANGELOG.md` updated (if user-visible)
- [ ] `docs/glossary/GLOSSARY.md` updated (if new terms)
- [ ] ADR written (if architectural decision made)
- [ ] Folder README updated (if new folder created)

## Quality

- [ ] Manual smoke test on device/simulator
- [ ] No hardcoded colors (use theme tokens)
- [ ] No hardcoded user-facing strings (prepare for l10n)

## Process

- [ ] Sprint task checked off in `CURRENT_SPRINT.md`
- [ ] Known issues updated (if bug fix)
