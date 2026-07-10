# RFC-013: Advanced Echo Mechanics

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-10
Layer: engine + app
Priority: P3
Phase: 4d

## Problem

Fixed-delay single-queue echo is the MVP foundation. Advanced variants differentiate late-game and live ops — but each changes core rules and needs ADR review.

## User Story

As an experienced player, I want new echo rules on later worlds so the mechanic stays fresh deep into the campaign.

## MVP Baseline (ADR-0003)

- Fixed `delayTurns` per level
- Single `EchoQueue`
- Echo replays do **not** schedule new echoes
- Illegal replay → `EchoSkipped`

## Dependencies

- [RFC-002](rfc-002-echo-system/RFC.md)
- [RFC-006](rfc-006-special-tiles-powerups/RFC.md) — echo-specific objects
- **Requires new ADR** for each variant that changes ADR-0003

## Proposed Variants (priority per MR-015)

| Variant | Description | ADR needed |
|---------|-------------|------------|
| Variable delay | Per-action or per-level delay | Extend `EchoConfig` |
| Double echo | Replay twice N turns apart | Yes |
| Reverse echo | Swap reversed coords | Yes |
| Random echo | Replay random adjacent legal swap | Yes |
| Echo chains | Replay schedules new echo | Yes — MR-014 |
| Multiple queues | PvE puzzle queues | Yes |
| Echo corruption | Replay wrong action | Yes |

**Manual review:** [MR-014](../MANUAL_REVIEW_REQUIRED.md#mr-014-echo-chain-reactions), [MR-015](../MANUAL_REVIEW_REQUIRED.md#mr-015-advanced-echo-variants-priority)

### Echo-specific objects (subset)

| Object | Behavior |
|--------|----------|
| Echo Crystal | Collect to charge one "replay echo now" |
| Echo Gate | Blocks echo until cleared |
| Echo Lock | Locks piece until echo fires |

Implement objects after first variant ADR accepted.

## Engine Impact

- [x] Engine changes required — **one variant per implementation slice**

## UI Impact

- [x] App changes required

- Distinct visuals per echo variant
- Tutorial callouts for new rules (world 8+)

## Acceptance Criteria

- [ ] ADR drafted and accepted for first variant (variable delay recommended)
- [ ] First variant implemented with full engine tests
- [ ] 5+ levels using variant in world 8+
- [ ] ADR-0003 updated or superseded explicitly
- [ ] `melos run test` passes

## Out of Scope

- Implementing all variants in one slice
- PvP echo races

## Manual Override

_(Fill after review — see MR-014, MR-015)_

## Feature Prompt

```
Scope: echo_engine echo config + one approved variant; levels; UI
Layer: engine + app
Reference: docs/features/phase4/rfc-013-advanced-echo/RFC.md, ADR-0003
Do NOT: Implement chains without ADR; multiple variants at once
Acceptance: One variant per ADR; 5+ levels; tests pass
Docs: New ADR, ECHO_MECHANIC.md, CURRENT_STATE.md
```
