# Animation Standards

## Durations

Use tokens from `EchoTheme` (see `app_theme_extension.dart`):

| Token | Duration | Use |
|-------|----------|-----|
| `fast` | 150ms | Micro-interactions, highlights |
| `normal` | 300ms | Swaps, falls |
| `slow` | 500ms | Echo replay, level transitions |

## Performance

- Prefer `AnimatedContainer` / `ImplicitlyAnimatedWidget` for simple transitions
- Use `AnimationController` only when necessary; always dispose
- Avoid animating entire board — animate affected cells only
- Target 60 fps on mid-range devices

## Echo Animations

Echo replay should be visually distinct (glow, delay, ghost piece) — implement in Phase 3+.

## Reduced Motion

Respect `MediaQuery.disableAnimationsOf(context)` when adding motion (future).
