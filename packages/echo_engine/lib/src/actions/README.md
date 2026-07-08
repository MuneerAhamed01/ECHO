# actions/

**Owner:** Engine / game logic  
**Status:** Implemented

## Purpose

Player intent types — the sealed hierarchy of actions the engine accepts.

## May contain

- `PlayerAction` sealed class (`SwapAction`, `TapAction`, etc.)

## Must NOT contain

- UI gesture handling
- Side effects or analytics

## See also

- [docs/vision/ECHO_MECHANIC.md](../../../../docs/vision/ECHO_MECHANIC.md)
