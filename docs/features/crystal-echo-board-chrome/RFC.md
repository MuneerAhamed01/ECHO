# Crystal Echo Board Chrome

Status: Draft  
Owner: Muneer Ahamed  
Created: 2026-07-10  
Layer: app  
Priority: P0 (art polish)  
Phase: Crystal Echo visual pass

**Reference art:** Neon-framed recessed grid with intersection glow dots and pedestal base (Crystal Cave / Neon Crystal Lab mood).  
**Design law:** [CRYSTAL_ECHO_UNIVERSE.md](../../design/CRYSTAL_ECHO_UNIVERSE.md) · [DESIGN_SYSTEM.md](../../design/DESIGN_SYSTEM.md)

## Problem

`BoardGrid` / `BoardCell` render a flat Material grid. The play surface does not match Crystal Echo: no crystal frame, recessed cell wells, intersection resonance dots, or pedestal. Players see a functional board, not a premium crystal console.

## User Story

As a player, I want the puzzle board to look like a glowing Crystal Echo console so that the game feels mystical and on-brand while I still play the same match-3 rules.

## Decision: presentation vs engine

| Concern | Owner | Rule |
|---------|--------|------|
| Grid size (`rows` × `cols`) | **Engine** (`Board` / `LevelDefinition.grid`) | Unchanged. Levels remain variable; chrome must layout to any valid size. |
| Cell contents (piece, obstacle, special, portal, selection, echo highlight) | **Engine → `GameViewState` → `BoardCell`** | Unchanged. Widgets only render projected state. |
| Frame, neon strips, wells, intersection dots, pedestal | **App presentation only** | New chrome widgets around existing `BoardGrid`. |
| Hardcoded 6×7 from reference art | **Not adopted as engine truth** | Reference is a **visual composition** target. Campaign levels stay on existing schema sizes (typically 8×8; schema range 7–9). |

**Rationale:** Engine already supports arbitrary positive `rows`/`cols`. Locking UI or levels to 6×7 would fight [LEVEL_SCHEMA.md](../levels-and-objectives/LEVEL_SCHEMA.md) and shipped content. Chrome is decorative and must scale with `state.rows` / `state.cols`.

**Optional later (out of this RFC):** Widen schema min size to allow portrait 6×7 tutorial boards — that is an engine + content change with its own Feature prompt.

## Design interpretation (vs reference image)

Reference shows strong neon cyberpunk. Crystal Echo Do/Don’t forbids harsh arcade neon. Implement the **same composition** with **softer** mystical glow:

| Reference element | Crystal Echo treatment |
|-------------------|------------------------|
| Thick metallic rounded frame + cyan edge strips | Glass/metal frame using `EchoTheme` / `AppColors.echo` + seed purple; soft outer glow (not max-saturation neon) |
| Dark recessed square wells | Cell well background behind piece sprites; larger radius per design system |
| Cyan dots at grid intersections | Decorative `CustomPaint` / positioned dots; **not** interactive; pulse via [ANIMATIONS.md](../../standards/ANIMATIONS.md) soft pulse |
| Circular pedestal + diamond core | Optional under-board widget; echo accent rings; no gameplay |
| Crystal cave background | `GameScreen` / world BG asset (`board_bg_*` / world theme) — may ship in same or follow-on Feature |

## Dependencies

- [game-board-ui](../game-board-ui/RFC.md) — existing `BoardGrid` / `BoardCell` / `GameScreen`
- [CRYSTAL_ECHO_UNIVERSE.md](../../design/CRYSTAL_ECHO_UNIVERSE.md) — visual pillars, board chrome checklist
- [DESIGN_SYSTEM.md](../../design/DESIGN_SYSTEM.md) — tokens, radius, spacing
- Blocks / pairs with: Crystal Echo P0 piece sprites (separate Feature); world backgrounds

## Engine Impact

- [x] No engine changes

No new board model, no fixed 6×7, no Flutter in `echo_engine`.

## UI Impact

- [x] App changes required

### Widget structure

```
GameScreen
  └─ (optional) BoardAtmosphere / world BG
       └─ CrystalBoardChrome          ← NEW: frame + pedestal shell
            ├─ BoardFrame (neon strips, rounded metal/glass)
            │    └─ BoardGrid (existing) — N×M from GameViewState
            │         └─ BoardCell (existing + recessed well styling)
            ├─ IntersectionGlowOverlay  ← NEW: dots at (rows+1)×(cols+1) crossings
            └─ BoardPedestal            ← NEW: concentric rings + diamond mark
```

| Widget / file (proposed) | Responsibility |
|--------------------------|----------------|
| `crystal_board_chrome.dart` | Composes frame + grid + overlay + pedestal; takes `GameViewState` + `onCellTap` |
| `board_frame.dart` | Rounded frame, edge glow strips (top/bottom/side accents) |
| `intersection_glow_overlay.dart` | Non-hit-testable dots at cell corners; scales with rows/cols |
| `board_pedestal.dart` | Decorative base under the frame |
| `board_cell.dart` (update) | Recessed well look; keep piece/obstacle/special rendering |
| `board_grid.dart` (minor) | Spacing/padding so wells + dots align; no rules |
| `game_screen.dart` (minor) | Wrap `BoardGrid` with `CrystalBoardChrome` |
| Theme tokens (if needed) | Board well, frame edge, intersection glow — via `EchoTheme` / `AppColors`, not raw hex in widgets |

### Layout constraints (existing board)

- `BoardGrid` already uses `AspectRatio(cols / rows)` and `SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: cols)`.
- Chrome must **not** assume square boards; portrait and landscape grids both fit inside the frame.
- Cell size remains driven by available width/height (compact phones first); target readable piece size ~40–56 dp per Crystal Echo P0 brief.
- Intersection overlay must compute positions from the same grid metrics as `BoardGrid` (shared layout helper or `LayoutBuilder` + identical spacing).
- Pedestal sits below the frame; must not steal vertical space from HUD/powerups on compact breakpoints (`AppBreakpoints`).

### Input

- Unchanged: tap-to-select / tap-to-swap via `BoardCell` → `GameController`.
- Frame, dots, and pedestal: `IgnorePointer` / non-interactive.

### Assets (P0 chrome)

| Asset | Notes |
|-------|--------|
| Optional 9-slice / frame PNG-WebP | `images/ui/board_frame_default.webp` — or pure CustomPainter + tokens for v1 |
| Optional pedestal | `images/ui/board_pedestal.webp` — or painted rings for v1 |
| Board / world BG | Per [ASSETS.md](../../design/ASSETS.md); not required to ship chrome shell |

Prefer **token + CustomPainter** for v1 so chrome ships without blocking art; swap to assets when ready.

## Data / Storage

None. Ephemeral presentation only.

## Analytics Events

| Event | When |
|-------|------|
| — | None |

## Acceptance Criteria

- [ ] `CrystalBoardChrome` wraps the playable grid on `GameScreen` with frame + recessed wells + intersection glow dots + pedestal
- [ ] Chrome layouts correctly for any `GameViewState.rows` × `cols` (verify at least 7×7, 8×8, 9×9 — not only a mock 6×7)
- [ ] No game rules in chrome widgets; swaps still go through `GameController` / engine
- [ ] No Flutter imports in `echo_engine`; no engine API changes
- [ ] Colors/glows use `EchoTheme` / `AppColors` only (no hardcoded `Color(0xFF…)` in widgets)
- [ ] Visual tone matches Crystal Echo (soft cyan/purple glow), not harsh cyberpunk overload
- [ ] Intersection overlay does not intercept taps
- [ ] Widget test: chrome + grid render for an 8×8 mock `GameViewState`; optional golden/smoke for frame presence
- [ ] `melos run analyze` and `melos run test` pass after implementation

## Out of Scope

- Changing engine `Board` or level JSON grid sizes (including adopting 6×7 as default)
- Piece / special / obstacle sprite art (Crystal Echo P0 sprites — separate Feature)
- Match / Echo VFX beyond existing highlights ([match-animations](../match-animations/RFC.md), [echo-indicator-ui](../echo-indicator-ui/RFC.md))
- Cosmetics / purchasable board themes ([rfc-010](../phase4/rfc-010-economy-cosmetics/RFC.md) skins)
- Full world-theme background swap per campaign world (may follow)
- Drag-to-swap, new input modes
- Implementation code in this Architecture task

## Test Plan

- **Engine tests:** None
- **Widget tests:**
  - Chrome composes without throwing for 8×8 mock state
  - Existing `board_grid_test` still passes
  - Tap on cell still reaches `onCellTap` (overlay ignored)
- **Manual QA:**
  - Play an 8×8 campaign level: frame readable, pieces selectable, HUD not clipped
  - Rotate / compact width: pedestal does not push board off-screen
  - Compare against reference composition (frame, wells, dots, base) under Crystal Echo softness

## Doc Updates Required

- This RFC → `Ready` when approved, `Shipped` when implemented
- `docs/state/CURRENT_STATE.md`
- `docs/features/README.md` (index)
- On implement: `docs/design/CRYSTAL_ECHO_UNIVERSE.md` screen checklist note if needed; `packages/echo_app/lib/features/game/README.md`; `CHANGELOG.md` if user-visible

## Implementation phases (suggested)

1. **Shell:** `CrystalBoardChrome` + `BoardFrame` around existing `BoardGrid`
2. **Wells:** Restyle `BoardCell` recessed background
3. **Dots:** `IntersectionGlowOverlay` aligned to grid
4. **Pedestal:** `BoardPedestal` under frame
5. **Polish:** Soft pulse on dots/strips; optional frame asset swap

## Feature Prompt (for implementation)

```
## Feature: Crystal Echo Board Chrome

### Layer
app

### Reference
docs/features/crystal-echo-board-chrome/RFC.md
docs/design/CRYSTAL_ECHO_UNIVERSE.md
docs/design/DESIGN_SYSTEM.md

### Scope
- packages/echo_app/lib/features/game/presentation/widgets/ (chrome, frame, overlay, pedestal; BoardCell/BoardGrid/GameScreen wiring)
- packages/echo_app/lib/theme/ only if new EchoTheme board tokens are required
- packages/echo_app/test/widget/ for chrome tests

### Do NOT
- Change echo_engine or level JSON grid sizes
- Put match/swap rules in widgets
- Hardcode colors
- Ship piece sprites or world BG as part of this feature unless already in Scope

### Acceptance Criteria
- CrystalBoardChrome on GameScreen with frame, wells, intersection dots, pedestal
- Works for variable rows×cols (7–9 verified)
- Theme tokens only; taps still work; analyze + test pass

### Docs to Update
- docs/state/CURRENT_STATE.md
- docs/features/crystal-echo-board-chrome/RFC.md → Shipped
- packages/echo_app/lib/features/game/README.md
- CHANGELOG.md if user-visible
```
