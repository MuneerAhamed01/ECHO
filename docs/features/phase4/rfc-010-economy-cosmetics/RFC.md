# RFC-010: Economy, Collectibles & Cosmetics

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-10
Layer: app (+ engine hooks)
Priority: P2
Phase: 4c

## Problem

Stars only gate level unlock. A soft currency and cosmetic unlocks add motivation without pay-to-win in Phase 4.

## User Story

As a player, I want to earn coins and unlock board themes so I can personalize my experience.

## Dependencies

- [RFC-007](rfc-007-progression-campaign/RFC.md) — stars for world unlock
- [RFC-009](rfc-009-missions-achievements/RFC.md) — mission coin rewards
- [RFC-006](rfc-006-special-tiles-powerups/RFC.md) — pre-level boosters (future slice)

## Engine Impact

- [ ] No engine changes

Cosmetics are presentation-only; engine remains theme-agnostic.

## UI Impact

- [x] App changes required

| Feature | Detail |
|---------|--------|
| Wallet | Coins balance in HUD / profile |
| Shop | Cosmetic catalog (themes, tile skins, echo effects) |
| Equip | Selected theme tokens via `ThemeExtension` |

**Manual review:** [MR-012](../MANUAL_REVIEW_REQUIRED.md#mr-012-coin-earn-rate), [MR-013](../MANUAL_REVIEW_REQUIRED.md#mr-013-cosmetic-unlock-model)

## Collectibles

| Type | Earned from |
|------|-------------|
| Coins | Stars, missions, first clear |
| Stars | Level performance (existing) |
| Theme tokens | World perfect completion |
| Seasonal collectibles | RFC-012 events |

## Data / Storage

```json
{
  "coins": 0,
  "owned_cosmetics": ["theme_default", "theme_neon"],
  "equipped": { "board_theme": "theme_default", "tile_skin": "classic" }
}
```

## Acceptance Criteria

- [ ] Coin earn rules per MR-012
- [ ] Stars vs coins split per MR-013
- [ ] At least 3 purchasable board themes
- [ ] Equipped theme applies via design tokens
- [ ] Unit tests for wallet transactions
- [ ] `melos run test` passes

## Out of Scope

- IAP / real money
- Trading or gifting
- NFT / blockchain

## Manual Override

_(Fill after review — see MR-012, MR-013)_

## Feature Prompt

```
Scope: echo_app economy, shop, theme extensions
Layer: app
Reference: docs/features/phase4/rfc-010-economy-cosmetics/RFC.md
Do NOT: IAP; engine changes; hardcoded colors
Acceptance: Coins + 3 themes per MR-012/013; tests pass
Docs: DESIGN_SYSTEM.md, PROGRESS_SCHEMA.md, CURRENT_STATE.md
```
