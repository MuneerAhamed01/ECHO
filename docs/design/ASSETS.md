# Asset Guidelines

Conventions for `packages/echo_app/assets/`.

## Directory Structure

```
assets/
  fonts/        Typography files
  audio/        SFX and music
  images/       UI images and sprites
  animations/   Lottie / Rive
  levels/       Level JSON
  icons/        Custom icons
```

## Naming

| Rule | Example |
|------|---------|
| snake_case | `match_clear.mp3` |
| Level prefix | `level_001.json` |
| No spaces | `echo_glow.riv` |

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
Image.asset('assets/images/board_bg.webp')

// Audio (when audio package added)
// AssetSource('audio/swap.mp3')

// Levels (future)
// rootBundle.loadString('assets/levels/level_001.json')
```

## pubspec.yaml

Directories registered under `flutter.assets`. Fonts need explicit `fonts:` block.

## Manual Setup (you)

| Asset | When to add |
|-------|-------------|
| Brand font files | Before custom typography |
| App icon | Before store submission (also iOS/Android native folders) |
| Piece sprites | Phase 3 game UI |
| SFX / music | Phase 4 polish |
| Level JSON | Phase 2 engine |

## Related

- [DESIGN_SYSTEM.md](DESIGN_SYSTEM.md)
- [../standards/NAMING.md](../standards/NAMING.md)
