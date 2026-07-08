# application/

**Owner:** Application layer  
**Status:** Scaffolded

## Purpose

Cross-feature use cases that orchestrate `echo_engine` with infrastructure ports (storage, analytics, remote config).

## May contain

- Use case classes (e.g. `StartLevelUseCase`, `SaveProgressUseCase`)
- Application-level coordination logic

## Must NOT contain

- Flutter widgets or `BuildContext`
- Direct Firebase / Hive calls (use ports via DI)
- Game rules (belongs in `echo_engine`)

## See also

- [docs/architecture/OVERVIEW.md](../../../../docs/architecture/OVERVIEW.md)
- [docs/architecture/FOLDER_STRUCTURE.md](../../../../docs/architecture/FOLDER_STRUCTURE.md)
