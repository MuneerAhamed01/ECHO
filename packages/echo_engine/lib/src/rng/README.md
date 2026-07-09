# rng/

**Owner:** Engine / game logic  
**Status:** Implemented

## Purpose

Seeded random number generation for reproducible boards, daily challenges, and replay verification.

## Contains

- `RandomSource` — injectable randomness interface
- `SeededRandom` — deterministic `RandomSource` implementation
- `BoardGenerator` — initial board generation and refill

## Must NOT contain

- `dart:math` `Random` used directly in `rules/` (inject via this module)
- Flutter or platform dependencies

## See also

- [docs/features/seeded-rng/RFC.md](../../../../docs/features/seeded-rng/RFC.md)
- [docs/architecture/ENGINE.md](../../../../docs/architecture/ENGINE.md)
