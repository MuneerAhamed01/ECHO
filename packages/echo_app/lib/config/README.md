# config/

**Owner:** Application configuration  
**Status:** Implemented

## Purpose

Runtime environment and app configuration resolved from `--dart-define` flags.

## May contain

- `AppConfig`, `AppEnvironment`
- Freezed/json_serializable config models

## Must NOT contain

- Widgets or game logic
- Side effects (initialization belongs in `bootstrap/`)

## See also

- [docs/GETTING_STARTED.md](../../../../docs/GETTING_STARTED.md)
