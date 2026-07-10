# Sound Effects (Real Audio)

Status: Draft
Owner: Muneer Ahamed
Created: 2026-07-09
Layer: app
Priority: P1
Phase: 5 (holdable)

## Problem

[settings-sound](../settings-sound/RFC.md) shipped `AudioPort` and a mute toggle, but playback uses `NoOpAudio`. MVP polish requires real SFX for swaps, matches, echoes, and win/lose — gated by the user's sound preference.

## User Story

As a player, I want satisfying sound effects when I play so that the game feels responsive and premium.

## Dependencies

- [settings-sound](../settings-sound/RFC.md) — `AudioPort`, `sound_enabled` preference
- Blocks: [swap-action-feedback](../swap-action-feedback/RFC.md)

## Engine Impact

- [ ] No engine changes
- App listens to `EngineEvent` types for trigger mapping

## UI Impact

- [x] App changes required

### New types (`packages/echo_app/lib/`)

| Path | Type | Responsibility |
|------|------|----------------|
| `infrastructure/audio/asset_audio.dart` | `AssetAudio` | `audioplayers` or `just_audio` implementation |
| `infrastructure/audio/sfx_catalog.dart` | `SfxCatalog` | Asset path constants |
| `features/game/application/game_audio_controller.dart` | `GameAudioController` | Maps `EngineEvent` → SFX |

### Asset catalog (`assets/audio/`)

| File | Trigger |
|------|---------|
| `swap.mp3` | Valid swap committed |
| `match_clear.mp3` | Match resolved (first cascade step) |
| `cascade.mp3` | Subsequent cascade step (optional) |
| `echo_trigger.mp3` | `EchoTriggered` |
| `echo_skip.mp3` | `EchoSkipped` (subtle) |
| `invalid_swap.mp3` | Invalid swap attempt (app-level, pre-engine) |
| `level_win.mp3` | `GamePhase.won` |
| `level_lose.mp3` | `GamePhase.lost` |
| `ui_tap.mp3` | Button taps (optional, low priority) |

Document placeholders in `assets/audio/README.md` until final assets sourced.

### `AssetAudio` behavior

- Respect `setEnabled(false)` from settings
- Debounce rapid duplicate SFX (e.g. cascade spam)
- Preload short SFX on game screen init
- No music loop in this RFC (menu music = follow-up)

### Integration

- `GameController` (or listener provider) forwards `lastEvents` to `GameAudioController`
- Register `AssetAudio` in `providers.dart` replacing `NoOpAudio` in prod builds
- Keep `NoOpAudio` as fallback when assets missing (dev)

### Dependency note

Adding `audioplayers` or `just_audio` requires ADR update or note in `TECHNOLOGY_STACK.md`.

## Data / Storage

- No new keys; uses existing `sound_enabled`

## Analytics Events

| Event | When |
|-------|------|
| — | None |

## Acceptance Criteria

- [ ] `AssetAudio` implements `AudioPort` with real playback
- [ ] SFX play on swap, match, echo, win, lose when sound enabled
- [ ] No SFX when sound disabled
- [ ] Asset files declared in `pubspec.yaml`
- [ ] Unit test: `GameAudioController` maps events to correct SFX ids
- [ ] Manual QA: toggle sound off → silent
- [ ] `melos run test` passes

## Out of Scope

- Background music / menu loop
- Separate music vs SFX toggles
- Volume slider
- Haptic feedback (pair with swap-action-feedback)
- Asset authoring / licensing (use placeholder tones for dev)

## Test Plan

- **Engine tests:** None
- **App tests:**
  - `test/unit/game_audio_controller_test.dart`
  - `test/unit/asset_audio_enabled_test.dart` (mock player)
- **Manual QA:** Play level with sound on → hear swap + match + echo

## Doc Updates Required

- `docs/state/CURRENT_STATE.md`
- `docs/architecture/TECHNOLOGY_STACK.md` — audio package
- RFC → Shipped when complete

## Feature Prompt (for implementation)

```
Scope: packages/echo_app/lib/infrastructure/audio/, packages/echo_app/lib/features/game/application/, assets/audio/
Layer: app
Reference: docs/features/sound-effects/RFC.md
Do NOT: Engine changes; music loop; volume slider
Acceptance: Real SFX on game events; respects mute toggle; tests pass
Docs: CURRENT_STATE.md, TECHNOLOGY_STACK.md, RFC → Shipped
```
