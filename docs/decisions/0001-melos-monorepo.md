# ADR-0001: Melos Monorepo with Pure Dart Engine

Date: 2026-07-08
Status: Accepted

## Context

The Echo puzzle game requires a game engine completely independent from Flutter UI. A solo developer needs fast iteration with AI assistance while building toward a long-term commercial product (100k+ LOC).

## Decision

Use a **Melos monorepo** with two packages:

1. `echo_engine` — pure Dart SDK package (no Flutter)
2. `echo_app` — Flutter application depending on `echo_engine`

State management: **Riverpod 2.x**
Navigation: **go_router**

## Consequences

### Positive
- Engine/UI boundary enforced by compiler (no Flutter in engine pubspec)
- Engine tests run without Flutter SDK overhead
- Clear ownership per package
- Scales to team development

### Negative
- Melos setup overhead for solo dev (mitigated by scripts)
- Two pubspec.yaml files to maintain
- Flutter project lives in subdirectory (`packages/echo_app`)

## Alternatives Considered

1. **Single package with lib/engine/** — rejected: boundary enforced by convention only, AI easily breaks it
2. **BLoC instead of Riverpod** — rejected: Riverpod better for DI + state in one tool
3. **App at repo root** — rejected: inconsistent with long-term multi-package growth
