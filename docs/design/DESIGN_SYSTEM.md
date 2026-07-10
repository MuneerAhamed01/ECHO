# Design System

Visual specification for Echo Puzzle.

**Art direction:** [CRYSTAL_ECHO_UNIVERSE.md](CRYSTAL_ECHO_UNIVERSE.md) — energy crystals, glassmorphism, cyan/purple glow (not candy).

## Brand

- **Primary seed:** `#6B4EFF` (purple / amethyst energy)
- **Echo accent:** `#00D4AA` (cyan–teal resonance glow)
- **Style:** Premium Material 3 + Crystal Echo — glass panels, soft glows, magical lighting
- **Motif:** Crystals, shards, orbs, prisms — never candy or food

## Piece colors (tokens ↔ Crystal names)

| Token | Hex | Crystal display name | Engine `PieceColor` |
|-------|-----|----------------------|---------------------|
| `pieceBlue` | `#42A5F5` | Blue Sapphire | `blue` |
| `piecePurple` | `#AB47BC` | Purple Amethyst | `purple` |
| `pieceGreen` | `#66BB6A` | Green Emerald | `green` |
| `pieceYellow` | `#FFCA28` | Yellow Citrine | `yellow` |
| `pieceRed` | `#EF5350` | Pink Quartz (art may shift rose/pink) | `red` |
| `pieceOrange` | `#FF7043` | Orange Amber | `orange` |

Full mapping, specials, worlds, and Do/Don’t: [CRYSTAL_ECHO_UNIVERSE.md](CRYSTAL_ECHO_UNIVERSE.md).

## Token Files

| File | Tokens |
|------|--------|
| `app_colors.dart` | seed, echo, semantic (success, warning, error), piece* |
| `app_typography.dart` | Material 3 text theme |
| `app_spacing.dart` | xs(4) sm(8) md(16) lg(24) xl(32) xxl(48) |
| `app_radius.dart` | sm(4) md(8) lg(16) xl(24) full — prefer larger radii for crystal UI |
| `app_shadows.dart` | sm, md, lg elevation (pair with soft glow for Echo) |
| `app_icons.dart` | sm(16) md(24) lg(32) xl(48) icon sizes |
| `app_breakpoints.dart` | compact(600) medium(840) expanded(1200) |
| `app_theme_extension.dart` | `EchoTheme` ThemeExtension |

## Usage

```dart
final echoTheme = Theme.of(context).extension<EchoTheme>()!;

Padding(
  padding: EdgeInsets.all(echoTheme.spacing.md),
  child: Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(echoTheme.radius.lg),
      color: echoTheme.echo.withValues(alpha: 0.1),
    ),
  ),
)
```

## Responsive

```dart
if (AppBreakpoints.isCompact(MediaQuery.sizeOf(context).width)) {
  // phone layout
}
```

## Assets

See [ASSETS.md](ASSETS.md) for image, audio, and font conventions (Crystal Echo filenames).

## Standards

See [../standards/THEME.md](../standards/THEME.md) and [../standards/ANIMATIONS.md](../standards/ANIMATIONS.md).
