# Figma UI Workflow

## Goal
Establish visual consistency without delaying core gameplay systems.

## Design order
1. Machine interaction panel: recipe, input availability, power state, progress, blocked reason, collect action.
2. Inventory: individual items, rarity, item details.
3. Order board: required item/quality, reward, delivery.
4. Resource feedback: item gained and source cooldown/depletion.

## Workflow
- Define color tokens, type scale, spacing, corner radius, and button states.
- Design one representative screen and reusable components, not every screen at once.
- Account for PC, mobile, and controller navigation.
- Do not communicate power/rarity through color alone.
- Treat Figma as the UI specification; Claude implements it in Roblox UI. Figma does not automatically sync code unless a specific export/integration workflow is configured.
- Keep the current UI usable while the core loop is implemented.
