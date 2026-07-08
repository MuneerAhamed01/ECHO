# echo_app Folder

**Owner:** Product delivery / Flutter shell

## Responsibility

UI rendering, navigation, persistence, analytics. Never game rules.

## Structure

See `packages/echo_app/README.md` and `docs/architecture/OVERVIEW.md`.

## NEVER Put Here

- Match detection or scoring logic
- Echo scheduling logic
- Direct board state mutations

## Feature Module Pattern

```
features/<name>/
  presentation/    screens, widgets, controllers
  application/     use cases
  domain/          view models
  infrastructure/  adapters
```
