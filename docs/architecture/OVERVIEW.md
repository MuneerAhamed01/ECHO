# Architecture Overview

## Layer Diagram

```
┌─────────────────────────────────────────────────────────┐
│  PRESENTATION — Flutter widgets, Riverpod controllers   │
│  Renders GameViewState. Captures input.                 │
└───────────────────────────┬─────────────────────────────┘
                            │
┌───────────────────────────▼─────────────────────────────┐
│  APPLICATION — Use cases orchestrate engine + repos     │
└───────────────┬─────────────────────────┬───────────────┘
                │                         │
┌───────────────▼──────────────┐  ┌─────────▼───────────────┐
│  echo_engine (Pure Dart)     │  │  INFRASTRUCTURE         │
│  GameSession, EchoQueue      │  │  Storage, Analytics     │
└──────────────────────────────┘  └─────────────────────────┘
```

## Package Boundaries

| Package | May Import | Must NOT Import |
|---------|-----------|-----------------|
| `echo_engine` | Dart SDK packages | `flutter`, `echo_app` |
| `echo_app` | `flutter`, `echo_engine`, Riverpod | — |

## Data Flow (Game Screen)

```
User tap → GameController → GameSession.apply(action)
         → EngineEvent emitted → GameViewState updated → Widget rebuilds
```

## Feature Module Structure

```
features/<name>/
  presentation/    screens, widgets, controllers
  application/     use cases
  domain/          view models (not engine domain)
  infrastructure/  feature-specific adapters
```

## State Ownership

| State | Owner | Example |
|-------|-------|---------|
| Game truth | `echo_engine` `GameState` | turn, echo queue |
| UI projection | Riverpod `GameViewState` | display values |
| App settings | Riverpod providers | sound on/off |

## Navigation

`go_router` with typed routes. Game session lives in provider scope, not route state.
