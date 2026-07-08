# Design System

Visual specification for Echo Puzzle.

## Brand

- **Primary seed:** `#6B4EFF` (purple)
- **Echo accent:** `#00D4AA` (teal glow)
- **Style:** Premium, Material 3, clean puzzle aesthetic

## Token Files

| File | Tokens |
|------|--------|
| `app_colors.dart` | seed, echo, semantic (success, warning, error) |
| `app_typography.dart` | Material 3 text theme |
| `app_spacing.dart` | xs(4) sm(8) md(16) lg(24) xl(32) xxl(48) |
| `app_radius.dart` | sm(4) md(8) lg(16) xl(24) full |
| `app_shadows.dart` | sm, md, lg elevation |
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

See [ASSETS.md](ASSETS.md) for image, audio, and font conventions.

## Standards

See [../standards/THEME.md](../standards/THEME.md) and [../standards/ANIMATIONS.md](../standards/ANIMATIONS.md).
