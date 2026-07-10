# Phase 4 — Manual Review Required

> **Owner action:** Approve or override each item before the linked RFC moves to `Ready`.

Last updated: 2026-07-10 — All MR-001–018 Approved (plan defaults)

## How to Use


| Status       | Meaning                                                      |
| ------------ | ------------------------------------------------------------ |
| **Pending**  | Needs your decision                                          |
| **Approved** | Proceed as written in RFC                                    |
| **Override** | Document your choice in the RFC `## Manual Override` section |


---

## P0 — Blocks Phase 4a

### MR-001: Combo multiplier formula


| Field        | Value                                                |
| ------------ | ---------------------------------------------------- |
| RFC          | [RFC-001](rfc-001-core-match3/RFC.md)                |
| Question     | How should combo multiplier scale?                   |
| Proposal     | `1.0 + 0.25 × (cascadeStep - 1)`, cap at 3.0×        |
| Alternatives | Linear +100/score per step; fixed tiers (2×, 3×, 5×) |
| **Status**   | Approved                                             |




### MR-002: Win condition when multiple objectives


| Field        | Value                                                                  |
| ------------ | ---------------------------------------------------------------------- |
| RFC          | [RFC-003](rfc-003-level-objectives/RFC.md)                             |
| Question     | Must all objectives complete, or any one?                              |
| Proposal     | **All required** objectives; optional bonus objectives for extra stars |
| Alternatives | OR logic for tutorial levels only                                      |
| **Status**   | Approved                                                               |




### MR-003: Echo replay scoring


| Field        | Value                                               |
| ------------ | --------------------------------------------------- |
| RFC          | [RFC-002](rfc-002-echo-system/RFC.md)               |
| Question     | Do matches from Echo replays award score?           |
| Proposal     | **Yes**, same as player moves (encourages planning) |
| Alternatives | Half score; no score on echo matches                |
| **Status**   | Approved                                            |




### MR-004: Campaign structure (100 levels)


| Field        | Value                                                    |
| ------------ | -------------------------------------------------------- |
| RFC          | [RFC-007](rfc-007-progression-campaign/RFC.md)           |
| Question     | How many worlds and levels per world?                    |
| Proposal     | **10 worlds × 10 levels**                                |
| Alternatives | 5×20; 4×25; single linear list with world gates every 10 |
| **Status**   | Approved                                                 |




### MR-005: Level authoring pipeline


| Field        | Value                                                            |
| ------------ | ---------------------------------------------------------------- |
| RFC          | [RFC-007](rfc-007-progression-campaign/RFC.md)                   |
| Question     | Who creates 100 levels and in what tool?                         |
| Proposal     | JSON in repo; internal spreadsheet → export script (build later) |
| Alternatives | Manual JSON only; external level editor (RFC follow-up)          |
| **Status**   | Approved                                                         |


---



## P1 — Blocks Phase 4b



### MR-006: First obstacle type priority


| Field        | Value                                     |
| ------------ | ----------------------------------------- |
| RFC          | [RFC-004](rfc-004-board-obstacles/RFC.md) |
| Question     | Which obstacles ship first?               |
| Proposal     | **Ice → Crates → Stone** (in that order)  |
| Alternatives | Crates first for clearer visual feedback  |
| **Status**   | Approved                                  |




### MR-007: Special tile creation rules


| Field        | Value                                                                      |
| ------------ | -------------------------------------------------------------------------- |
| RFC          | [RFC-006](rfc-006-special-tiles-powerups/RFC.md)                           |
| Question     | Match-4/5 creation pattern?                                                |
| Proposal     | 4-in-row → line clear; 5-in-row → bomb; L/T → cross (Candy Crush standard) |
| Alternatives | Simpler: 4 → bomb only for v1                                              |
| **Status**   | Approved                                                                   |




### MR-008: Powerup economy (in-level)


| Field        | Value                                                   |
| ------------ | ------------------------------------------------------- |
| RFC          | [RFC-006](rfc-006-special-tiles-powerups/RFC.md)        |
| Question     | Free unlimited powerups in Phase 4, or limited charges? |
| Proposal     | **Unlimited free** in Phase 4; economy in RFC-010       |
| Alternatives | 3 charges per level from start                          |
| **Status**   | Approved                                                |




### MR-009: Board mechanics v1 subset


| Field        | Value                                     |
| ------------ | ----------------------------------------- |
| RFC          | [RFC-005](rfc-005-board-mechanics/RFC.md) |
| Question     | Which mechanics in first slice?           |
| Proposal     | **Portals only** (pair teleports)         |
| Alternatives | Conveyors; gravity switch                 |
| **Status**   | Approved                                  |


---



## P2 — Blocks Phase 4c



### MR-010: Daily challenge reset time


| Field        | Value                                            |
| ------------ | ------------------------------------------------ |
| RFC          | [RFC-008](rfc-008-recurring-challenges/RFC.md)   |
| Question     | Local midnight or UTC?                           |
| Proposal     | **UTC midnight** (consistent before server time) |
| Alternatives | Device local midnight                            |
| **Status**   | Approved                                         |




### MR-011: Achievement persistence


| Field      | Value                                           |
| ---------- | ----------------------------------------------- |
| RFC        | [RFC-009](rfc-009-missions-achievements/RFC.md) |
| Question   | Local Hive only until Phase 5 cloud?            |
| Proposal   | **Yes** — Hive `achievements` box               |
| **Status** | Approved                                        |




### MR-012: Coin earn rate


| Field        | Value                                             |
| ------------ | ------------------------------------------------- |
| RFC          | [RFC-010](rfc-010-economy-cosmetics/RFC.md)       |
| Question     | Coins per star / level win?                       |
| Proposal     | 10 coins per star earned; 5 bonus for first clear |
| Alternatives | Flat 50 per level; no coins until IAP designed    |
| **Status**   | Approved                                          |




### MR-013: Cosmetic unlock model


| Field      | Value                                        |
| ---------- | -------------------------------------------- |
| RFC        | [RFC-010](rfc-010-economy-cosmetics/RFC.md)  |
| Question   | Coins only, or stars + coins?                |
| Proposal   | **Stars unlock worlds**; coins buy cosmetics |
| **Status** | Approved                                     |


---



## P3 — Blocks Phase 4d (ADR required)



### MR-014: Echo chain reactions


| Field      | Value                                                   |
| ---------- | ------------------------------------------------------- |
| RFC        | [RFC-013](rfc-013-advanced-echo/RFC.md)                 |
| Question   | Should echo replays schedule new echoes?                |
| Proposal   | **No** — keep ADR-0003; revisit in RFC-013 with new ADR |
| ADR        | New ADR required before implementation                  |
| **Status** | Approved                                                |




### MR-015: Advanced echo variants priority


| Field        | Value                                                            |
| ------------ | ---------------------------------------------------------------- |
| RFC          | [RFC-013](rfc-013-advanced-echo/RFC.md)                          |
| Question     | Which variant first after fixed delay?                           |
| Proposal     | **Variable delay per level** (already in `EchoConfig` extension) |
| Alternatives | Double echo; reverse echo                                        |
| **Status**   | Approved                                                         |




### MR-016: Endless mode seed


| Field      | Value                                                   |
| ---------- | ------------------------------------------------------- |
| RFC        | [RFC-012](rfc-012-endless-seasonal/RFC.md)              |
| Question   | Daily seed from date string or random per run?          |
| Proposal   | `hash(YYYY-MM-DD)` for daily endless; random for arcade |
| **Status** | Approved                                                |


---



## Accessibility (cross-cutting)



### MR-017: Color blind mode approach


| Field      | Value                                                     |
| ---------- | --------------------------------------------------------- |
| RFC        | [RFC-001](rfc-001-core-match3/RFC.md) (app layer)         |
| Question   | Patterns on tiles vs palette swap?                        |
| Proposal   | **Shape/pattern overlay** per color (no palette-only fix) |
| **Status** | Approved                                                  |




### MR-018: Move confirmation


| Field      | Value                                 |
| ---------- | ------------------------------------- |
| RFC        | [RFC-001](rfc-001-core-match3/RFC.md) |
| Question   | Opt-in setting or default off?        |
| Proposal   | **Off by default**; Settings toggle   |
| **Status** | Approved                              |


---



## Summary Checklist


| ID     | Topic               | Priority | Status  |
| ------ | ------------------- | -------- | ------- |
| MR-001 | Combo formula       | P0       | Approved |
| MR-002 | Multi-objective win | P0       | Approved |
| MR-003 | Echo scoring        | P0       | Approved |
| MR-004 | World structure     | P0       | Approved |
| MR-005 | Level authoring     | P0       | Approved |
| MR-006 | Obstacle order      | P1       | Approved |
| MR-007 | Special tile rules  | P1       | Approved |
| MR-008 | Powerup limits      | P1       | Approved |
| MR-009 | Board mechanics v1  | P1       | Approved |
| MR-010 | Daily reset time    | P2       | Approved |
| MR-011 | Achievement storage | P2       | Approved |
| MR-012 | Coin earn rate      | P2       | Approved |
| MR-013 | Cosmetic unlock     | P2       | Approved |
| MR-014 | Echo chains         | P3       | Approved |
| MR-015 | Echo variants       | P3       | Approved |
| MR-016 | Endless seed        | P3       | Approved |
| MR-017 | Color blind mode    | P1       | Approved |
| MR-018 | Move confirmation   | P1       | Approved |


**Action:** All items Approved per Phase 4 development plan defaults (2026-07-10).