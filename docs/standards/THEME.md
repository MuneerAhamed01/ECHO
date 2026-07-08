# Theme Standards

## Tokens

Use design tokens from `packages/echo_app/lib/theme/`:

| Token file | Purpose |
|------------|---------|
| `app_colors.dart` | Semantic colors |
| `app_typography.dart` | Text styles |
| `app_spacing.dart` | Padding/margin grid |
| `app_radius.dart` | Border radius |
| `app_shadows.dart` | Elevation |
| `app_icons.dart` | Icon sizes |
| `app_theme_extension.dart` | `EchoTheme` extension |

## Usage

```dart
final echoTheme = Theme.of(context).extension<EchoTheme>()!;
Padding(padding: EdgeInsets.all(echoTheme.spacing.md), ...)
```

## Forbidden

```dart
Color(0xFF6B4EFF)           // use tokens
Colors.purple               // use colorScheme
TextStyle(fontSize: 14)     // use typography tokens
```

## Light / Dark

Both themes must define all tokens. Test screens in both modes.

See [../design/DESIGN_SYSTEM.md](../design/DESIGN_SYSTEM.md).
