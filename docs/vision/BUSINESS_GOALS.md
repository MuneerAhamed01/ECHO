# Business Goals

## Primary Goal

Ship a polished MVP that proves the **Echo mechanic** is fun, fair, and differentiated — on iOS and Android.

## Secondary Goals

1. **Maintainable codebase** — solo developer + AI assistance at 100k+ LOC scale without architectural decay.
2. **Store-ready foundation** — CI, observability hooks, offline-first, versioning, and release process in place before public launch.
3. **Engine independence** — pure Dart engine testable without Flutter; enables future desktop/web ports.

## Success Criteria (High Level)

- Players understand Echo within the first three levels without a tutorial wall.
- The app feels premium: cohesive theme, responsive UI, satisfying feedback.
- New contributors (human or AI) understand the architecture in under 30 minutes.

See [SUCCESS_METRICS.md](SUCCESS_METRICS.md) for measurable targets by phase.

## Non-Goals (MVP)

| Non-goal | Rationale |
|----------|-----------|
| Multiplayer / PvP | Complexity; Echo is the differentiator |
| Web / desktop launch | Engine supports it; not MVP priority |
| In-app purchases | Ship core loop first |
| Cloud save / accounts | Offline-first MVP; hooks designed in |
| Leaderboards / social | Post-MVP growth features |
| Live ops / events | Post-MVP; Remote Config port exists |

## Long-Term Direction

Achievements, cloud save, daily challenges, leaderboards, and community levels — designed in from foundation. See [../architecture/FUTURE_CAPABILITIES.md](../architecture/FUTURE_CAPABILITIES.md) and [ROADMAP.md](ROADMAP.md).

## Related

- [PRODUCT_VISION.md](PRODUCT_VISION.md)
- [MVP_SCOPE.md](MVP_SCOPE.md)
