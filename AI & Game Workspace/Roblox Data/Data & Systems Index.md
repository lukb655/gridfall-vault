# Roblox Data & Systems Index

Implementation truth lives in the game-code repository; accepted design truth lives in [[AI & Game Workspace/Game Design/Decisions Log]] and system documents.

## Implemented systems (per last documented status, 2026-10-14)
- Build/placement and save behavior
- Multitool + Scrap Piles resource acquisition
- Inventory and rarity/item definitions
- E-Forge and Generator, facility-level electricity, gas refueling
- Build costs and plot-ring layout

## Needs Studio verification
Consult [[AI & Game Workspace/Game Design/Project Status]] and [[AI & Game Workspace/Game Design/Test Plans]]. Offline tests are not Studio verification.

## Phase 1 data (designed 2026-10-15)
Ids, recipes, contracts, prices and the reusable interfaces are in [[AI & Game Workspace/Game Design/Phase 1 - Audit and Design Pack]]. Economy data + rules (`Contracts`, `Market`, `EconomyRules`, blueprint items) exist on review branch `feature/economy-core`, offline-tested only.

## Planned core-loop systems
- Additional manufacturing step and a fictional component recipe
- Order delivery that consumes output and awards Cells exactly once
- Meaningful Cells spending/reinvestment
- Progression, UI redesign, and first-session playtest

## Data design principles
- Keep persisted IDs stable.
- Prefer data-driven definitions for items, recipes, machines, costs, orders, and progression.
- Validate inventory/economy changes on the server.
- Preserve existing build/save systems; avoid rewrites without a demonstrated need.
- Test migration and rejoin behavior whenever saved schemas change.
