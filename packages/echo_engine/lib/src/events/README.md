# events/

**Owner:** Engine / game logic  
**Status:** Implemented

## Purpose

Domain events emitted by the engine for the app layer to observe and project.

## May contain

- `EngineEvent` sealed hierarchy (`ActionApplied`, `TurnAdvanced`, `EchoTriggered`)

## Must NOT contain

- Widget rebuild logic
- Analytics calls

## See also

- [docs/architecture/ENGINE.md](../../../../docs/architecture/ENGINE.md)
