# echo_engine

Pure Dart game engine for the Echo puzzle game.

## Rules

- **No Flutter imports** — enforced by package type (Dart SDK only).
- All game rules and state live here.
- Public API is exported only through `lib/echo_engine.dart`.

## Structure

| Folder | Responsibility | Status |
|--------|----------------|--------|
| `core/` | Board primitives (coordinates, grid) | Scaffolded |
| `actions/` | Player intent types | Implemented |
| `echo/` | Echo queue, scheduler, config | Implemented |
| `rules/` | Match detection, gravity, scoring | Scaffolded |
| `state/` | Immutable game snapshots | Scaffolded |
| `levels/` | Level definitions and objectives | Scaffolded |
| `events/` | Engine domain events | Implemented |
| `engine/` | GameSession orchestrator | Scaffolded |
| `rng/` | Seeded randomness | Scaffolded |
| `serialization/` | Save/replay JSON | Scaffolded |

Every `src/` module has a `README.md`. See [FOLDER_STRUCTURE.md](../../docs/architecture/FOLDER_STRUCTURE.md).

## Running Tests

```bash
# From repo root
melos run test:engine

# Or from this package
dart test
```

## Documentation

- [docs/architecture/FOLDER_STRUCTURE.md](../../docs/architecture/FOLDER_STRUCTURE.md)
- [docs/architecture/ENGINE.md](../../docs/architecture/ENGINE.md)
- [docs/vision/ECHO_MECHANIC.md](../../docs/vision/ECHO_MECHANIC.md)
