# Asset Guidelines

Conventions for `packages/echo_app/assets/`.

**Art direction:** [CRYSTAL_ECHO_UNIVERSE.md](CRYSTAL_ECHO_UNIVERSE.md) — use crystal/gem naming in filenames; map to engine enums in code.

## Directory Structure

```
assets/
  fonts/        Typography files
  audio/        SFX and music
  images/       UI images and sprites (Crystal Echo)
  animations/   Lottie / Rive
  levels/       Level JSON
  icons/        Custom icons
```

### Suggested `images/` layout (Crystal Echo)

```
images/
  pieces/           piece_sapphire.webp, piece_amethyst.webp, …
  specials/         special_beam_row.webp, special_bomb.webp, …
  obstacles/        obstacle_ice.webp, obstacle_crate.webp, …
  backgrounds/      board_bg_default.webp, world_crystal_cave_bg.webp, …
  ui/               ui_crystal_button.webp, portal_ring.webp, …
  powerups/         powerup_hammer.webp, powerup_shuffle.webp, …
```

## Naming

| Rule | Example |
|------|---------|
| snake_case | `match_clear.mp3` |
| Level prefix | `level_001.json` |
| No spaces | `echo_glow.riv` |
| Crystal piece files | `piece_sapphire.webp` (→ `PieceColor.blue`) |
| Specials | `special_rainbow_prism.webp` (→ `PieceKind.rainbow`) |
| Worlds | `world_echo_temple_bg.webp` |

### Piece filename ↔ `PieceColor`

| Filename stem | `PieceColor` |
|---------------|--------------|
| `piece_quartz` / `piece_pink_quartz` | `red` |
| `piece_sapphire` | `blue` |
| `piece_emerald` | `green` |
| `piece_citrine` | `yellow` |
| `piece_amethyst` | `purple` |
| `piece_amber` | `orange` |

### Special filename ↔ `PieceKind`

| Filename stem | `PieceKind` |
|---------------|-------------|
| `special_beam_row` | `lineRow` |
| `special_beam_col` | `lineCol` |
| `special_echo_bomb` | `bomb` |
| `special_energy_cross` | `cross` |
| `special_rainbow_prism` | `rainbow` |

## Formats

| Type | Preferred format |
|------|------------------|
| Images | WebP or PNG |
| Audio SFX | MP3 or WAV (< 1s) |
| Audio music | MP3 loop |
| Animations | Lottie JSON or Rive |
| Levels | JSON (engine schema) |
| Fonts | TTF or OTF |

## Loading

```dart
// Images
Image.asset('assets/images/backgrounds/board_bg_default.webp')
Image.asset('assets/images/pieces/piece_sapphire.webp')

// Audio (when audio package added)
// AssetSource('audio/swap.mp3')

// Levels
// rootBundle.loadString('assets/levels/level_001.json')
```

## pubspec.yaml

Directories registered under `flutter.assets`. Fonts need explicit `fonts:` block.

## Manual Setup (you)

| Asset | When to add |
|-------|-------------|
| Brand font files | Before custom typography |
| App icon | Before store submission (also iOS/Android native folders) |
| Piece / special / obstacle sprites | Crystal Echo art polish (see P0 in CRYSTAL_ECHO_UNIVERSE) |
| Board & world backgrounds | With art polish / campaign theming |
| SFX / music | Phase 5 ([sound-effects RFC](../features/sound-effects/RFC.md)) |
| Level JSON | Ongoing content |

## Related

- [CRYSTAL_ECHO_UNIVERSE.md](CRYSTAL_ECHO_UNIVERSE.md)
- [DESIGN_SYSTEM.md](DESIGN_SYSTEM.md)
- [../standards/NAMING.md](../standards/NAMING.md)
