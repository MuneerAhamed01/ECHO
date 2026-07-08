# presentation/

**Owner:** Presentation layer (shared)  
**Status:** Scaffolded

## Purpose

Shared widgets, layouts, and UI helpers used by multiple features.

## May contain

- Reusable widgets (buttons, cards, loading indicators)
- Shared animation wrappers
- Theme-aware layout utilities

## Must NOT contain

- Game rules or engine state mutations
- Feature-specific screens (belongs in `features/<name>/presentation/`)
- Infrastructure or use case logic

## See also

- [docs/architecture/OVERVIEW.md](../../../../docs/architecture/OVERVIEW.md)
- [docs/architecture/FOLDER_STRUCTURE.md](../../../../docs/architecture/FOLDER_STRUCTURE.md)
