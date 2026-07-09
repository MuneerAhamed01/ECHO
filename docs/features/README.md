# features/

Feature specifications (RFCs) written before implementation.

## Template

Copy [_template/RFC.md](_template/RFC.md) when starting a new feature.

## MVP Feature RFCs

| Feature | Layer | Priority | Status | RFC |
|---------|-------|----------|--------|-----|
| Board grid | engine | P0 | Shipped | [board-grid/RFC.md](board-grid/RFC.md) |
| Seeded RNG | engine | P0 | Shipped | [seeded-rng/RFC.md](seeded-rng/RFC.md) |
| Match rules | engine | P0 | Shipped | [match-rules/RFC.md](match-rules/RFC.md) |
| Echo board integration | engine | P0 | Shipped | [echo-board-integration/RFC.md](echo-board-integration/RFC.md) |
| Levels and objectives | engine | P0 | Shipped | [levels-and-objectives/RFC.md](levels-and-objectives/RFC.md) |
| Progress persistence | app | P0 | Shipped | [progress-persistence/RFC.md](progress-persistence/RFC.md) |
| Level select | app | P0 | Shipped | [level-select/RFC.md](level-select/RFC.md) |
| Game board UI | app | P0 | Shipped | [game-board-ui/RFC.md](game-board-ui/RFC.md) |
| Echo indicator UI | app | P0 | Shipped | [echo-indicator-ui/RFC.md](echo-indicator-ui/RFC.md) |
| Match animations | app | P1 | Shipped | [match-animations/RFC.md](match-animations/RFC.md) |
| Settings sound | app | P1 | Shipped | [settings-sound/RFC.md](settings-sound/RFC.md) |

## Schema docs

| Doc | Feature |
|-----|---------|
| [LEVEL_SCHEMA.md](levels-and-objectives/LEVEL_SCHEMA.md) | Level JSON format |
| [PROGRESS_SCHEMA.md](progress-persistence/PROGRESS_SCHEMA.md) | Save game format |

## ADR dependency

| ADR | Required by |
|-----|-------------|
| [0003-echo-on-board-behavior.md](../decisions/0003-echo-on-board-behavior.md) | echo-board-integration, echo-indicator-ui |

## Recommended build order

1. ADR 0003 (done)
2. board-grid → seeded-rng → match-rules → echo-board-integration → levels-and-objectives
3. progress-persistence → level-select → game-board-ui → echo-indicator-ui
4. match-animations → settings-sound (P1)

## Rules

- RFC required before engine or UI implementation
- Update RFC status to `Shipped` when complete
- Review RFCs one at a time; status `Ready` means approved for implementation
