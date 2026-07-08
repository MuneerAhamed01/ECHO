# AI Review Checklist

Use before marking any AI-generated work complete.

## Architecture

- [ ] Correct layer — no game rules in UI, no Flutter in engine
- [ ] Imports follow [DEPENDENCY_RULES.md](../architecture/DEPENDENCY_RULES.md)
- [ ] Public engine API exported only via `echo_engine.dart`
- [ ] No god objects — use cases over monolithic services

## Code Quality

- [ ] `melos run analyze` passes
- [ ] No `print()` — use `LoggerPort`
- [ ] No hardcoded `Color(0xFF...)` — use theme tokens
- [ ] No unresolved `TODO` without backlog link
- [ ] No duplicated logic across layers

## Tests

- [ ] Engine changes have unit tests in `test/unit/`
- [ ] New screens have widget smoke tests where applicable
- [ ] `melos run test` green

## Documentation

- [ ] `docs/state/CURRENT_STATE.md` updated
- [ ] RFC status updated if feature work
- [ ] [DOC_UPDATE_MATRIX.md](../workflow/DOC_UPDATE_MATRIX.md) items addressed
- [ ] ADR written if architectural decision made
- [ ] Glossary updated if new domain terms

## UI / UX

- [ ] Uses `Theme.of(context)` and `EchoTheme` extension
- [ ] No hardcoded user-facing strings (prepare for l10n)
- [ ] Responsive layout considered for different screen sizes

## Process

- [ ] [DEFINITION_OF_DONE.md](../workflow/DEFINITION_OF_DONE.md) satisfied
- [ ] Sprint task checked off if applicable
- [ ] Manual smoke test on simulator/device
