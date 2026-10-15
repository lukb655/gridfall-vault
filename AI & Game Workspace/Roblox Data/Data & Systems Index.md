# Roblox Data & Systems Index

Use this page as a navigation/index layer. Keep implementation truth in the game repository and accepted design truth in the vault's Decisions Log and system documents.

## Current implemented systems (per Project Status, 2026-10-14)

- Build/placement and save behavior
- Multitool + Scrap Piles resource acquisition
- Item-instance inventory with a hard 24-slot limit and resource stack rules
- E-Forge and Generator, facility-level electricity, gas refueling
- Build costs and plot-ring layout

## Needs Studio verification

- E-Forge v2 deck/type-toggle/charge/collect behavior
- Hotbar and shortcuts
- 24-slot inventory, stacking/partial collect
- E-Forge/Generator build costs and refunds
- Gas generator timing/refueling
- Plot ring and center salvage area

See the original root-level `Project Status.md` and `Test Plans.md` until their content is deliberately migrated.

## Planned core-loop systems

- Machining: Refined Metal → Machined Metal tiers
- One fictional component recipe
- Order delivery that consumes output and awards Cells exactly once
- Meaningful Cells spending / reinvestment
- Character leveling and per-level machine limits
- Figma-led UI redesign and first-session playtest

## Data design principles

- Keep IDs stable once persisted; never casually rename saved item IDs.
- Prefer data-driven definitions for items, recipes, machines, costs, orders, and progression.
- Validate inventory/economy changes on the server.
- Preserve existing build/save systems; avoid rewrites without a demonstrated need.
- Test migration and rejoin behavior whenever saved schemas change.
