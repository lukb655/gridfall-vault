# Project Status

Last reviewed: 2026-10-13

## Reported working
- Existing build/placement and save foundation is in place.
- Inventory/economy foundation has been implemented on `feature/inventory-economy`; user reports current work is functioning well.
- Claude is currently adjusting the UI.
- Existing greybox catalog began with Workbench, Furnace, Printer, MaterialBin, and Shelf.
- Preserve working build/save/inventory systems rather than rewriting them.

## Next systems to implement and verify
- [ ] Resource acquisition (salvage/resource nodes or equivalent)
- [ ] Individual item instances: each item is a single inventory entry, quantity = 1
- [ ] Item rarity metadata and presentation
- [ ] Facility-level electricity capacity and machine power demand
- [ ] Forge/Refinery timed job: Iron Ore → Refined Metal
- [ ] Second manufacturing step for one fictional component
- [ ] Contract/order delivery consumes output and awards Cells exactly once
- [ ] Spend Cells on a meaningful next step (verify vendor/kit flow does not already exist)
- [ ] Save/rejoin tests for inventory, placed machines, and in-progress job
- [ ] First-session playtest by a new player

## Verification statuses
- **Implemented** — code exists.
- **Studio verified** — exercised in Roblox Studio with expected result.
- **Player tested** — a real first-session playtest was completed.
