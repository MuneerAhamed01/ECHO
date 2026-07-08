# Widget Standards

## Presentation Only

Widgets render state. They do not contain game rules.

```dart
// Good — delegates to controller
onTap: () => ref.read(gameControllerProvider.notifier).onCellTap(row, col),

// Bad — match detection in widget
if (_isMatch(board, row, col)) { ... }
```

## Build Method

- Keep `build()` declarative — no async, no side effects
- Use `ref.watch` for reactive state
- Extract sub-widgets when `build()` exceeds ~80 lines

## Theme

- No `Color(0xFF...)` in widgets
- Use `Theme.of(context)` and `Theme.of(context).extension<EchoTheme>()`
- See [THEME.md](THEME.md)

## Strings

- No hardcoded user-facing strings long-term (prepare for l10n)
- OK for foundation scaffold screens

## Controllers

- Bridge `GameSession` → view state
- Live in `features/<name>/presentation/controllers/`
- Dispose engine sessions in `ref.onDispose`

See [../architecture/OVERVIEW.md](../architecture/OVERVIEW.md) and `.cursor/rules/20-flutter.mdc`.
