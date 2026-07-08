# packages/

Melos workspace packages.

| Package | Purpose | README |
|---------|---------|--------|
| [echo_engine/](echo_engine/) | Pure Dart game engine | [README](echo_engine/README.md) |
| [echo_app/](echo_app/) | Flutter UI shell | [README](echo_app/README.md) |

## Rules

- `echo_engine` must never import Flutter
- `echo_app` may import `echo_engine` via public barrel only
- Run commands from repo root via Melos
