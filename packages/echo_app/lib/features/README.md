# features/

**Owner:** Feature modules  
**Status:** Implemented (partial — presentation only)

## Purpose

Vertical feature slices. Each feature owns its screens, controllers, and feature-specific logic.

## Module pattern

Create subfolders only when needed:

```
features/<name>/
  presentation/     screens, widgets, controllers (required)
  application/      feature-specific use cases (when needed)
  domain/           view models, UI state types (when needed)
  infrastructure/   feature-specific adapters (when needed)
```

## Current features

| Feature | Route | Status |
|---------|-------|--------|
| [home/](home/) | `/` | Scaffold screen |
| [game/](game/) | `/play/:levelId` | Controller + scaffold screen |
| [settings/](settings/) | `/settings` | Scaffold screen |

## Must NOT contain

- Cross-feature use cases (belongs in `lib/application/`)
- Shared widgets used by 2+ features (belongs in `lib/presentation/`)
- Game rules (belongs in `echo_engine`)

## See also

- [docs/architecture/OVERVIEW.md](../../../../docs/architecture/OVERVIEW.md)
- [docs/architecture/FOLDER_STRUCTURE.md](../../../../docs/architecture/FOLDER_STRUCTURE.md)
