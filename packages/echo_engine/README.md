# echo_engine

Pure Dart game engine for the Echo puzzle game.

## Rules

- **No Flutter imports** — enforced by package type (Dart SDK only).
- All game rules and state live here.
- Public API is exported only through `lib/echo_engine.dart`.

## Structure

| Folder | Responsibility |
|--------|----------------|
| `core/` | Board primitives (coordinates, grid) |
| `actions/` | Player intent types |
| `echo/` | Echo queue, scheduler, config |
| `rules/` | Match detection, gravity, scoring (future) |
| `state/` | Immutable game snapshots |
| `levels/` | Level definitions and objectives |
| `events/` | Engine domain events |
| `rng/` | Seeded randomness (future) |
| `serialization/` | Save/replay JSON (future) |

## Running Tests

```bash
# From repo root
melos run test:engine

# Or from this package
dart test
```

## Documentation

See `docs/architecture/ENGINE.md` and `docs/vision/ECHO_MECHANIC.md`.
