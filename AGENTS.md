# AGENTS.md — AI Agent Onboarding

> Read this before writing any code in this repository.

## Project

Premium Flutter puzzle game with the **Echo** mechanic: player moves replay after N turns.

## Hard Constraints

1. **NEVER import Flutter in `packages/echo_engine`** — it is pure Dart
2. **NEVER put game rules in Flutter widgets or controllers** — use `echo_engine`
3. **ALWAYS read `docs/00-START-HERE.md` first**
4. **ALWAYS update `docs/state/CURRENT_STATE.md` after changes**
5. **ALWAYS write engine tests when touching `echo_engine`**
6. **NEVER create folders without updating `docs/folders/`**
7. **NEVER make architectural changes without an ADR**

## Read Order (5 minutes)

1. This file (AGENTS.md)
2. `docs/00-START-HERE.md`
3. `docs/ai/PROJECT_CONTEXT.md` — consolidated AI context
4. `docs/vision/ECHO_MECHANIC.md`
5. `docs/state/CURRENT_STATE.md`
6. Relevant feature RFC or folder doc

## AI Knowledge Base

Full AI docs in `docs/ai/`:

| Doc | Purpose |
|-----|---------|
| [PROJECT_CONTEXT.md](docs/ai/PROJECT_CONTEXT.md) | Project summary and key files |
| [AI_COLLABORATION.md](docs/ai/AI_COLLABORATION.md) | How to work with AI |
| [AI_PROMPT_GUIDE.md](docs/ai/AI_PROMPT_GUIDE.md) | Prompt templates and examples |
| [AI_REVIEW_CHECKLIST.md](docs/ai/AI_REVIEW_CHECKLIST.md) | Pre-merge review |
| [AI_WORKFLOW.md](docs/ai/AI_WORKFLOW.md) | End-to-end dev loop |

## Monorepo Map

```
packages/echo_engine/   Pure Dart — GameSession, EchoQueue, rules
packages/echo_app/      Flutter — widgets, Riverpod, navigation
docs/                   Source of truth
.cursor/rules/          Your behavior rules (auto-loaded)
```

## Prompt Standards

Every task prompt should include:

```
Scope: [files/areas to change]
Layer: [engine | app | docs]
Reference: [RFC, ADR, or doc link]
Do NOT: [explicit exclusions]
Acceptance: [testable criteria]
Docs: [from DOC_UPDATE_MATRIX]
```

## Layer Rules

| Layer | Location | Contains |
|-------|----------|----------|
| Engine | `packages/echo_engine/` | Rules, state, Echo, levels |
| Application | `packages/echo_app/lib/application/` | Use cases |
| Presentation | `packages/echo_app/lib/features/*/presentation/` | Widgets, controllers |
| Infrastructure | `packages/echo_app/lib/infrastructure/` | Storage, analytics |

## Common Mistakes to Avoid

- Putting match detection in a Widget
- Using `print()` instead of LoggerPort (when added)
- Hardcoding colors instead of theme tokens
- Creating `GameService` god objects — use use cases
- Importing `echo_engine/src/` directly — use barrel `echo_engine.dart`
- Skipping doc updates after implementation

## Commands

```bash
melos bootstrap
melos run test:engine    # Fast — no Flutter
melos run analyze
melos run test
cd packages/echo_app && flutter run
```

## Definition of Done

See `docs/workflow/DEFINITION_OF_DONE.md` — feature is not complete until all items checked.

## If Undocumented

Stop. Draft an ADR or RFC before implementing.
