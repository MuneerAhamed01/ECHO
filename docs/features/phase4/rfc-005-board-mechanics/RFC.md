# RFC-005: Board Mechanics

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-10
Layer: engine + app
Priority: P1
Phase: 4b

## Problem

Static grids limit puzzle variety. Directional and spatial mechanics (portals, conveyors) add depth without new piece types.

## User Story

As a player, I want tiles to move through portals or along conveyors so that levels surprise me with new spatial rules.

## MVP Baseline

- Standard gravity: refill from top of column
- No cell modifiers

## Dependencies

- [RFC-004](rfc-004-board-obstacles/RFC.md) — obstacle cells may block mechanics
- [RFC-006](rfc-006-special-tiles-powerups/RFC.md) — bombs interact with mechanics

## Engine Impact

- [x] Engine changes required

### v1 scope (per MR-009)

**Portals:** paired cells; piece exiting portal A enters portal B same turn after gravity step.

### Future slices (document only)

Conveyors, teleporters, direction arrows, gravity switch, rotating board, sliding rows/columns, tile generators.

**Manual review:** [MR-009](../MANUAL_REVIEW_REQUIRED.md#mr-009-board-mechanics-v1-subset)

### `BoardMechanic` on cell

```dart
sealed class BoardMechanic {}
class PortalMechanic extends BoardMechanic {
  final String pairId;
  final PortalDirection exitDirection;
}
```

### Gravity extension

After standard drop, resolve portal transfers in deterministic order (top-left scan).

## UI Impact

- [x] App changes required

- Portal visual (ring/glow) on cells
- Brief tween when piece teleports

## Acceptance Criteria

- [ ] Portal pairs in level JSON
- [ ] Gravity + portal resolution deterministic and tested
- [ ] 3+ levels use portals
- [ ] `melos run test` passes

## Out of Scope (v1)

All non-portal mechanics listed above

## Manual Override

_(Fill after review — see MR-009)_

## Feature Prompt

```
Scope: echo_engine rules/gravity, board mechanics; level JSON; board UI
Layer: engine + app
Reference: docs/features/phase4/rfc-005-board-mechanics/RFC.md
Do NOT: Conveyors until v2 slice approved
Acceptance: Portals per MR-009; 3+ levels; tests pass
Docs: LEVEL_SCHEMA.md, CURRENT_STATE.md
```
