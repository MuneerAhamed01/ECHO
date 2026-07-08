# test/

Engine unit tests — fast, no Flutter required.

## Layout

| Folder | Purpose |
|--------|---------|
| `unit/` | Engine logic tests (Echo, GameSession, rules) |

## Commands

```bash
# From repo root
melos run test:engine

# From this package
dart test
```

Every new public engine API method requires a unit test here.
