# RFC-002: Echo System

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-10
Layer: engine + app
Priority: P0
Phase: 4a

## Problem

Echo is the game identity but MVP only shows pending count and replay glow. Players need preview of upcoming echoes, queue visualization, and scoring clarity for echo-driven matches.

## User Story

As a player, I want to see what will echo back and when, so I can plan moves around future board changes.

## MVP Baseline (Shipped)

- `EchoQueue`, fixed `delayTurns`, schedule on player move
- Auto replay on trigger turn; `EchoSkipped` when illegal (ADR-0003)
- Echo indicator UI (pending count, replay highlight)
- No echo chains; echo replays do not schedule new echoes

## Dependencies

- Shipped: [echo-board-integration](../../echo-board-integration/RFC.md), [echo-indicator-ui](../../echo-indicator-ui/RFC.md)
- [ADR-0003](../../../decisions/0003-echo-on-board-behavior.md)
- Blocks: [RFC-003](rfc-003-level-objectives/RFC.md) (trigger X echoes objective)

## Engine Impact

- [x] Engine changes required (minor)

| Change | Detail |
|--------|--------|
| Echo scoring | Echo-triggered matches award score (if MR-003 approved) |
| `EchoPreview` value | Derived from queue: list of `(triggerTurn, action summary)` |
| Stats hook | Increment `echoesTriggered` counter in session stats |

**Manual review:** [MR-003](../MANUAL_REVIEW_REQUIRED.md#mr-003-echo-replay-scoring)

## UI Impact

- [x] App changes required

| Component | Detail |
|-----------|--------|
| `EchoQueuePanel` | Horizontal chips: turn N → swap coords |
| `EchoPreviewOverlay` | Ghost pieces at echo source cells (optional, level 2+) |
| Echo SFX hooks | Forward to `GameAudioController` (Phase 5) |

Extend [echo-indicator-ui](../../echo-indicator-ui/RFC.md) — do not duplicate logic in widgets.

## Data / Storage

None in engine. App may cache `echo_tutorial_seen` in onboarding (Phase 5).

## Acceptance Criteria

- [ ] Queue panel shows all pending echoes with trigger turn
- [ ] Echo-triggered matches update score per MR-003 decision
- [ ] `echoesTriggered` exposed in `GameViewState` for objectives
- [ ] Engine tests: echo scoring, preview derivation
- [ ] Widget test: queue panel with 3 pending echoes
- [ ] `melos run test` passes

## Out of Scope

- Echo chains (RFC-013 + new ADR)
- Variable/double/reverse echo (RFC-013)
- Echo-specific board objects (RFC-006)

## Test Plan

- **Engine:** echo scoring, stats counter
- **App:** `EchoQueuePanel` widget test
- **Manual QA:** Queue 3 moves → panel shows 3 entries with correct turns

## Manual Override

_(Fill after review — see MR-003)_

## Doc Updates Required

- `docs/state/CURRENT_STATE.md`
- `docs/vision/ECHO_MECHANIC.md` — echo scoring note if approved

## Feature Prompt

```
Scope: echo_engine echo stats/scoring; echo_app echo queue panel + preview
Layer: engine + app
Reference: docs/features/phase4/rfc-002-echo-system/RFC.md, ADR-0003
Do NOT: Echo chains; new ADR variants; Flutter in engine
Acceptance: Queue viz + echo scoring per MR-003; tests pass
Docs: CURRENT_STATE.md, ECHO_MECHANIC.md if scoring changes
```
