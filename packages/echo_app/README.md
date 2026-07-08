# echo_app

Flutter application shell for the Echo puzzle game.

## Rules

- **Rendering only** — no game rules in widgets or controllers.
- Use `GameSession` from `echo_engine` via application/controllers layer.
- Feature code lives under `lib/features/<feature>/`.

## Structure

```
lib/
  app/           # Bootstrap, root widget
  config/        # Environment, feature flags
  di/            # Riverpod provider graph
  navigation/    # go_router routes
  theme/         # Design tokens
  infrastructure/# Storage, analytics, logging
  application/   # Cross-feature use cases
  presentation/  # Shared widgets
  features/      # Feature modules
```

## Run

```bash
flutter run
```

## Documentation

See `docs/architecture/OVERVIEW.md` and feature READMEs.
