# theme/

**Owner:** Presentation layer  
**Status:** Implemented

## Purpose

Design tokens, `ThemeData`, and `EchoTheme` ThemeExtension.

## Files

| File | Purpose |
|------|---------|
| `app_colors.dart` | Semantic colors |
| `app_typography.dart` | Text theme |
| `app_spacing.dart` | 4px grid spacing |
| `app_radius.dart` | Border radius |
| `app_shadows.dart` | Elevation shadows |
| `app_icons.dart` | Icon sizes |
| `app_breakpoints.dart` | Responsive breakpoints |
| `app_theme_extension.dart` | `EchoTheme` extension |
| `app_theme.dart` | Light/dark ThemeData |

## Usage

```dart
Theme.of(context).extension<EchoTheme>()!.spacing.md
```

## See also

- [docs/design/DESIGN_SYSTEM.md](../../../../docs/design/DESIGN_SYSTEM.md)
- [docs/standards/THEME.md](../../../../docs/standards/THEME.md)
