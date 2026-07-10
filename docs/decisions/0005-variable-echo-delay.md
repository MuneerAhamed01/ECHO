# ADR-0005: Variable Echo Delay Per Level

Date: 2026-07-10
Status: Accepted

## Context

ADR-0003 fixed Echo behavior: illegal replays skip; echoes do not chain. RFC-013 (MR-015) prioritizes **variable delay per level** as the first advanced Echo variant. `EchoConfig.delayTurns` already supports per-level delay; this ADR confirms that as the approved Phase 4d slice.

## Decision

1. **Variable delay** is configured only via `LevelDefinition.echoConfig.delayTurns` (already shipped).
2. **No echo chains** — ADR-0003 remains in force (MR-014).
3. Further variants (double, reverse, random) require a new ADR each.

## Consequences

- Level designers may set delay 1–5 turns in JSON (`echoDelayTurns`).
- UI queue panel already shows per-echo trigger turns.
- No engine API change required beyond documentation.

## Related

- [0003-echo-on-board-behavior.md](0003-echo-on-board-behavior.md)
- [RFC-013](../features/phase4/rfc-013-advanced-echo/RFC.md)
