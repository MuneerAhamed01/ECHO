# serialization/

**Owner:** Engine / game logic  
**Status:** Scaffolded (Phase 2+)

## Purpose

Versioned JSON serialization for save games, replays, and cloud sync payloads.

## May contain

- `GameState` / `LevelDefinition` serializers
- Schema version constants and migration helpers

## Must NOT contain

- Flutter imports
- File I/O (serialization only; storage lives in `echo_app` infrastructure)

## See also

- [docs/architecture/ENGINE.md](../../../../docs/architecture/ENGINE.md)
- [docs/architecture/FOLDER_STRUCTURE.md](../../../../docs/architecture/FOLDER_STRUCTURE.md)
