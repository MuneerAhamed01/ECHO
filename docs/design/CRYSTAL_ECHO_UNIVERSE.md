# Crystal Echo Universe

> **Adopted visual direction** for Echo Puzzle (2026-07-10).  
> Art, UI, and asset work must follow this guideline. Engine types stay unchanged — map Crystal names to existing enums in presentation only.

**Related:** [DESIGN_SYSTEM.md](DESIGN_SYSTEM.md) · [ASSETS.md](ASSETS.md) · [../vision/ECHO_MECHANIC.md](../vision/ECHO_MECHANIC.md)

---

## Story

The world is powered by ancient **Echo Crystals**. Every action leaves an energy imprint that resonates and repeats after a few moments — the same idea as the Echo mechanic.

Players do not match candy. They align **energy crystals**, **shards**, **glowing gems**, **light orbs**, and **echo cores** so resonance clears the board and echoes replay past moves.

---

## Visual pillars

| Pillar | Direction |
|--------|-----------|
| Motif | Crystals, shards, orbs, prism light — never food/candy |
| UI | Rounded crystal buttons, glassmorphism, soft glows |
| Atmosphere | Floating particles, magical lighting, cyan/purple gradients |
| Motion | Soft pulse, glow trails, resonance ripples (see [ANIMATIONS.md](../standards/ANIMATIONS.md)) |
| Brand anchors | Primary purple `#6B4EFF`, Echo cyan/teal `#00D4AA` |

---

## UI style

### Do

- Glass panels (frosted translucent surfaces over deep purple/cyan gradients)
- Soft outer glow on interactive crystals and Echo feedback
- Rounded crystal-cut buttons (large radius; avoid sharp rectangles)
- Magical lighting: rim light, specular highlights on gems
- Floating particle accents on home, world map, and win overlays (subtle)
- Cyan ↔ purple gradient backgrounds for menus and board frames

### Don’t

- Candy, sweets, gumdrops, or cartoon food motifs
- Flat single-color backgrounds with no atmosphere
- Harsh neon cyberpunk overload (keep premium / mystical, not arcade-loud)
- Hardcoded colors in widgets — use `EchoTheme` / `AppColors` tokens
- Rename or fork engine enums for art names

---

## Tile colors → `PieceColor`

Display names are for design and copy. **Code continues to use `PieceColor`.**

| Crystal name | Engine `PieceColor` | Suggested hex (art target) | Current token |
|--------------|---------------------|----------------------------|---------------|
| Pink Quartz | `red` | `#F48FB1` → keep readable as warm rose/pink quartz | `pieceRed` `#EF5350` |
| Blue Sapphire | `blue` | `#42A5F5` | `pieceBlue` |
| Green Emerald | `green` | `#66BB6A` | `pieceGreen` |
| Yellow Citrine | `yellow` | `#FFCA28` | `pieceYellow` |
| Purple Amethyst | `purple` | `#AB47BC` | `piecePurple` |
| Orange Amber | `orange` | `#FF7043` | `pieceOrange` |

**Art brief:** Each tile is a faceted crystal or orb of that gem type, readable at board cell size (`@2x` / `@3x` or vector). Color-blind mode keeps distinct silhouettes (existing pattern glyphs until custom patterns ship).

---

## Specials & powerups → engine types

### Board specials (`PieceKind`)

| Crystal name | Engine `PieceKind` | Visual idea |
|--------------|--------------------|-------------|
| Crystal Beam (horizontal) | `lineRow` | Horizontal light beam / shard lance |
| Crystal Beam (vertical) | `lineCol` | Vertical light beam / shard lance |
| Echo Bomb | `bomb` | Charged crystal that detonates in an area |
| Energy Cross / Orb Cross | `cross` | Cross-shaped energy burst |
| Rainbow Prism | `rainbow` | Multi-hue prism that clears a color |

### In-level powerups (player actions)

| Crystal name | Engine action | Visual idea |
|--------------|---------------|-------------|
| Crystal Hammer / Shatter | `TapAction` (hammer) | Tool that shatters one crystal cell |
| Energy Shuffle | `ShuffleAction` | Orb that re-scatters board energy |
| Echo Core Charge | `ExtraMoveAction` | Core that grants one extra move |

Echo **replay** itself is not a tile — use cyan glow / ghost imprint / resonance ripple (`EchoTheme.echo`, `echoGlow`).

---

## Obstacles → `ObstacleType`

| Crystal framing | Engine `ObstacleType` | Visual idea |
|-----------------|----------------------|-------------|
| Frost seal | `ice` | Icy crystal coating over a gem |
| Crystal crate / lattice | `crate` | Wooden or crystal lattice box |
| Stone / dead crystal | `stone` | Opaque rock or inert crystal block |

Show HP / damage states where the engine exposes `obstacleHp`.

---

## Worlds (art themes)

Campaign currently has **10** worlds (`world_01` … `world_10` in `assets/levels/worlds.json`). Crystal Echo defines **six primary art themes**; map them onto campaign worlds (display names may update later without changing `id`s).

| Art theme | Mood | Suggested use |
|-----------|------|---------------|
| Crystal Cave | Deep cavern, raw amethyst | Early worlds |
| Floating Crystal Isles | Sky islands, soft clouds + crystals | Mid campaign |
| Echo Temple | Sacred architecture, resonance runes | Mid–late |
| Neon Crystal Lab | Controlled glow, sci-mystic lab | Late |
| Frozen Cavern | Ice, blue sapphire light | Frost-heavy levels |
| Ancient Core | Dark core, maximum Echo energy | Endgame |

Remaining campaign slots reuse or blend these themes (e.g. portal grove → temple + isles; bomb barrens → lab + cave).

**Background assets:** one board/menu BG family per theme, e.g. `world_crystal_cave_bg.webp`.

---

## Screen & chrome checklist

| Surface | Design need |
|---------|-------------|
| Home / dashboard | Cyan–purple gradient, glass cards, soft particles |
| World map | Theme thumbnails, crystal lock/unlock, star gems |
| Level select | Crystal tiles for levels; star as small gems |
| Game board | Board frame + cell wells; piece sprites; obstacle overlays |
| HUD | Glass bar: score, moves, objectives, Echo queue |
| Powerup bar | Icons for hammer / shuffle / extra-move (Crystal names above) |
| Win / lose | Prism burst / dimmed core; glass modal |
| Shop / cosmetics | Board themes & tile skins in Crystal Echo language |
| Settings | Quiet glass panel; no candy iconography |

---

## Asset brief (P0 → P2)

### P0 — Playable art

| Asset | Example filename | Notes |
|-------|------------------|-------|
| 6 piece sprites | `piece_sapphire.webp`, … | One per `PieceColor` (use crystal names in filenames OK) |
| Specials | `special_beam_row.webp`, `special_bomb.webp`, … | Map table above |
| Obstacles | `obstacle_ice.webp`, `obstacle_crate.webp`, `obstacle_stone.webp` | + damaged variants if possible |
| Board background | `board_bg_default.webp` | Glass/crystal frame friendly |
| App-safe piece size | Readable at ~40–56 dp cell | High contrast vs board well |

### P1 — Juice & chrome

| Asset | Example filename |
|-------|------------------|
| Echo glow / replay | `echo_glow.riv` or `echo_glow.json` |
| Match burst | `match_burst.json` |
| HUD / button chrome | `ui_crystal_button.webp`, panel 9-slices |
| Powerup icons | `powerup_hammer.webp`, `powerup_shuffle.webp`, `powerup_extra_move.webp` |
| Portal overlay | `portal_ring.webp` |

### P2 — Worlds, brand, store

| Asset | Example filename |
|-------|------------------|
| World backgrounds | `world_crystal_cave_bg.webp`, … |
| World map nodes | `world_node_locked.webp`, `world_node_open.webp` |
| Brand font | `assets/fonts/` (register in pubspec) |
| App icon + store shots | Native + store listing |

Formats and folders: [ASSETS.md](ASSETS.md).

---

## Token alignment

Existing code tokens remain source of truth until a themed implementation pass:

| Role | Token / value |
|------|----------------|
| Brand primary | `AppColors.seed` `#6B4EFF` |
| Echo accent | `AppColors.echo` `#00D4AA` |
| Echo glow | `AppColors.echoGlow` |
| Piece colors | `AppColors.piece*` (may shift toward quartz/sapphire targets in a later theme change) |

Do **not** invent parallel color systems in widgets. Propose token updates via design docs + theme code in a scoped Feature prompt.

---

## Design Do / Don’t (summary)

| Do | Don’t |
|----|-------|
| Crystals, shards, orbs, prisms | Candy / food |
| Glassmorphism + soft cyan/purple glow | Flat grey Material-only look as final art |
| Map art names → engine enums in docs | Rename `PieceColor` / `PieceKind` for art |
| Distinct silhouettes for accessibility | Color-only differentiation |
| Echo replay = resonance / imprint | Treat Echo as a random VFX unrelated to story |

---

## Implementation note

This document is **design law** for visuals. Wiring sprites into `BoardCell`, restyling screens, or changing `AppColors` hex values requires a separate **Feature** prompt (app layer) — not this guideline alone.
