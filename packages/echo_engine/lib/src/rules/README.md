# rules/

**Owner:** Engine / game logic  
**Status:** Scaffolded (Phase 2+)

## Purpose

Match detection, gravity, cascades, scoring, and other puzzle rule pipelines.

## May contain

- Pure functions operating on board state
- Rule pipeline steps (detect → clear → fall → refill)

## Must NOT contain

- Flutter imports
- UI or analytics code
- Storage or network calls

## See also

- [docs/architecture/ENGINE.md](../../../../docs/architecture/ENGINE.md)
- [docs/architecture/FOLDER_STRUCTURE.md](../../../../docs/architecture/FOLDER_STRUCTURE.md)
