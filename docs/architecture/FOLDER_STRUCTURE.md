# Folder Structure

Canonical repository layout, ownership, and dependency rules.

## Repo Tree

```
candy_crush_new/
├── packages/
│   ├── echo_engine/          # Pure Dart game engine
│   └── echo_app/             # Flutter UI shell
├── docs/                     # Source of truth (see docs/README.md)
├── tools/                    # Scripts and automation
├── .cursor/                  # AI rules and prompts
├── .github/workflows/        # CI
├── AGENTS.md                 # AI agent onboarding
├── melos.yaml                # Monorepo scripts
└── README.md
```

## Package: echo_engine

```
packages/echo_engine/
├── lib/
│   ├── echo_engine.dart      # Public barrel — only export path
│   └── src/
│       ├── core/             # Coordinates, grid primitives
│       ├── actions/          # PlayerAction sealed hierarchy
│       ├── echo/             # EchoQueue, scheduling
│       ├── engine/           # GameSession orchestrator
│       ├── state/            # Immutable GameState
│       ├── levels/           # LevelDefinition
│       ├── events/           # EngineEvent types
│       ├── rules/            # Match detection, gravity (scaffolded)
│       ├── rng/              # Seeded randomness (scaffolded)
│       └── serialization/    # Save/replay JSON (scaffolded)
└── test/
    └── unit/                 # Fast engine tests
```

| Module | Owner | Layer | Status |
|--------|-------|-------|--------|
| `core/` | Engine | Domain | Scaffolded |
| `actions/` | Engine | Domain | Implemented |
| `echo/` | Engine | Domain | Implemented |
| `engine/` | Engine | Domain | Scaffolded |
| `state/` | Engine | Domain | Scaffolded |
| `levels/` | Engine | Domain | Scaffolded |
| `events/` | Engine | Domain | Implemented |
| `rules/` | Engine | Domain | Scaffolded |
| `rng/` | Engine | Domain | Scaffolded |
| `serialization/` | Engine | Domain | Scaffolded |

## Package: echo_app

```
packages/echo_app/
├── lib/
│   ├── main.dart             # Entry point
│   ├── app/                  # Root widget
│   ├── bootstrap/            # Startup wiring
│   ├── config/               # AppConfig, environment
│   ├── di/                   # Riverpod providers
│   ├── firebase/             # Firebase init + options
│   ├── navigation/           # go_router routes
│   ├── theme/                # Design tokens
│   ├── infrastructure/       # Ports + adapters
│   ├── application/          # Cross-feature use cases (scaffolded)
│   ├── presentation/         # Shared widgets (scaffolded)
│   └── features/
│       ├── home/
│       ├── game/
│       └── settings/
└── test/
    ├── unit/
    └── widget/
```

| Folder | Owner | Layer | Status |
|--------|-------|-------|--------|
| `app/` | Presentation | UI shell | Implemented |
| `bootstrap/` | Infrastructure | Startup | Implemented |
| `config/` | Application | Configuration | Implemented |
| `di/` | Infrastructure | DI | Implemented |
| `firebase/` | Infrastructure | Platform | Implemented |
| `navigation/` | Presentation | Routing | Implemented |
| `theme/` | Presentation | Design | Implemented |
| `infrastructure/` | Infrastructure | Adapters | Implemented |
| `application/` | Application | Use cases | Scaffolded |
| `presentation/` | Presentation | Shared UI | Scaffolded |
| `features/` | Feature | Vertical slices | Partial |

### Feature module pattern

```
features/<name>/
  presentation/     screens, widgets, controllers
  application/      feature use cases (when needed)
  domain/           view models (when needed)
  infrastructure/   feature adapters (when needed)
```

Create subfolders only when a feature needs them. See [features/README.md](../../packages/echo_app/lib/features/README.md).

## Documentation layout

```
docs/
├── 00-START-HERE.md
├── INDEX.md
├── architecture/       # Technical design
├── vision/             # Product direction
├── workflow/           # Process and DoD
├── features/           # Feature RFCs
├── state/              # CURRENT_STATE.md
├── sprints/            # Active sprint
├── decisions/          # ADRs
├── folders/            # Package ownership
├── glossary/
├── changelog/
├── known-issues/
└── releases/
```

## Dependency rules

See [DEPENDENCY_RULES.md](DEPENDENCY_RULES.md) for the full import matrix, forbidden patterns, and ADR requirements.

## Adding new folders

1. Create folder with `README.md` (and `.gitkeep` if empty)
2. Update this file and the relevant `docs/folders/*.md`
3. Update `docs/state/CURRENT_STATE.md`
4. See [DOC_UPDATE_MATRIX.md](../workflow/DOC_UPDATE_MATRIX.md)

## See also

- [OVERVIEW.md](OVERVIEW.md) — layer diagram
- [DEPENDENCY_RULES.md](DEPENDENCY_RULES.md) — import boundaries
- [DATA_FLOW.md](DATA_FLOW.md) — runtime data movement
- [ENGINE.md](ENGINE.md) — engine module details
- [docs/folders/](../folders/) — package ownership docs
