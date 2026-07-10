# RFC-007: Progression & Campaign

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-10
Layer: engine + app
Priority: P0
Phase: 4a

## Problem

MVP has 10 levels in a flat list. Store-ready campaign needs 100 handcrafted levels, world grouping, and clear unlock progression.

## User Story

As a player, I want a world map with 100 levels and star gates so I feel long-term progression through the campaign.

## MVP Baseline (Shipped)

- 10 level JSON assets
- Level select with unlock chain (complete N to unlock N+1)
- Star rating per level (0–3)
- Progress persisted in Hive

## Dependencies

- [RFC-003](rfc-003-level-objectives/RFC.md) — varied objectives per world
- Shipped: [level-select](../../level-select/RFC.md), [progress-persistence](../../progress-persistence/RFC.md)

## Engine Impact

- [ ] No engine changes (levels are data)

### Level catalog metadata

```dart
class WorldDefinition {
  final String id;
  final String name;
  final int requiredStarsToUnlock;
  final List<String> levelIds;
}
```

## UI Impact

- [x] App changes required

| Screen | Detail |
|--------|--------|
| World map | 10 worlds, locked/unlocked by stars |
| Level select | Per-world grid; show objective icon |
| Continue | Lowest incomplete in current world |

**Manual review:** [MR-004](../MANUAL_REVIEW_REQUIRED.md#mr-004-campaign-structure-100-levels), [MR-005](../MANUAL_REVIEW_REQUIRED.md#mr-005-level-authoring-pipeline)

## Data / Storage

- `assets/levels/world_{n}/level_{m}.json` — 100 files
- `assets/levels/worlds.json` — world metadata
- Extend `PROGRESS_SCHEMA.md` with `currentWorld` optional field

## Acceptance Criteria

- [ ] 100 levels authored and loadable
- [ ] World structure per MR-004
- [ ] Unlock world N requires stars from world N-1
- [ ] Perfect completion (3★ all levels in world) tracked locally
- [ ] Level validator rejects broken JSON in CI
- [ ] `melos run test` passes

## Out of Scope

- Cloud level updates
- UGC levels
- Tablet multi-column world map (v1.1)

## Manual Override

_(Fill after review — see MR-004, MR-005)_

## Feature Prompt

```
Scope: level assets, world metadata, level select UI, progress schema
Layer: app (+ level data for engine)
Reference: docs/features/phase4/rfc-007-progression-campaign/RFC.md
Do NOT: Engine rule changes; cloud delivery
Acceptance: 100 levels + world map per MR-004/005; tests pass
Docs: PROGRESS_SCHEMA.md, LEVEL_SCHEMA.md, CURRENT_STATE.md
```
