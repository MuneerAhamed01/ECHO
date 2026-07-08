# rng/

**Owner:** Engine / game logic  
**Status:** Scaffolded (Phase 2+)

## Purpose

Seeded random number generation for reproducible boards, daily challenges, and replay verification.

## May contain

- `Rng` interface and seeded implementations
- Board shuffle / spawn logic helpers

## Must NOT contain

- `dart:math` Random used directly in rules (inject via this module)
- Flutter or platform dependencies

## See also

- [docs/architecture/ENGINE.md](../../../../docs/architecture/ENGINE.md)
- [docs/architecture/FOLDER_STRUCTURE.md](../../../../docs/architecture/FOLDER_STRUCTURE.md)
