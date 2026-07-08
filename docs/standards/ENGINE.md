# Engine Standards

## Pure Dart

- Zero Flutter imports
- Zero platform SDK imports
- Enforced by `pubspec.yaml` (SDK only)

## State

- Immutable snapshots — use `copyWith`
- `GameSession` is the single mutation entry point
- Deterministic: same seed + actions → same result

## Public API

- Export only through `lib/echo_engine.dart`
- Internal code in `lib/src/`
- Never import `src/` from `echo_app`

## Echo Mechanic

Read [../vision/ECHO_MECHANIC.md](../vision/ECHO_MECHANIC.md) before changes.

- Actions schedule via `EchoQueue`
- Events emitted via `EngineEvent`

## Tests

Every new public method → unit test in `test/unit/`.

See [TESTING.md](TESTING.md) and `.cursor/rules/10-engine.mdc`.
