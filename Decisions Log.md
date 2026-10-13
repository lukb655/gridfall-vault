# Decisions Log

## Locked
- GRIDFALL is a Roblox workshop/manufacturing progression game.
- Firearms manufacturing is central, but product/component definitions are fictional and abstract.
- Preserve working build/save systems; no rewrite from scratch.
- Inventory uses individual item instances; quantity is always 1 (no quantity stacks).
- Items/components have rarity metadata: Common, Uncommon, Rare, Epic, Legendary — stored **per instance**.
- All machines require electricity.
- First machine: Forge/Refinery, initially 1 Iron Ore → 1 Refined Metal.
- First electricity pass is a facility-level supply/demand budget; physical wiring/panels/breakers come later.
- PvE/PvP are future pillars, not core-loop dependencies.
- UI polish must not block core-loop completion.

### Locked 2026-10-13 (implemented on `milestone/forge-power`)
- **Migration approach:** on load, each count (`{ SalvagedMetal = 10 }`) becomes that many single Common items with new uids; Cells, placed objects and other fields untouched. Invalid entries dropped (logged), unknown item IDs kept. A save over the 5000-item cap **refuses to load** rather than truncating. Back up a real save before a migration first runs.
- **Output rarity** copies the rarity of the ore used.
- **Players choose which ore to smelt** in the Forge panel (default: most common rarity first, so rare ore isn't spent by accident).
- **Jobs** are saved with start/end timestamps and the exact consumed items; they finish while the player is offline; collect is required before a new start or removing the machine.
- **Modes open from a left-edge side bar** (Build, Inventory; Shop later) with shortcuts: Build B / Y, Inventory I / D-pad Up, Shop reserved H / D-pad Right. Controls *inside* build mode stay on keys.
- **UI visuals** will be designed in Figma; current screens are placeholders.
- **Workflow:** Claude builds, loads scripts into Studio and pushes to GitHub without asking; **Luke runs the Studio playtests** from [[Test Plans]] (Claude only playtests when asked).
- **This vault is the single source of truth** (repo `lukb655/gridfall-vault`). The game repo's `docs/GSD.md` keeps technical change notes only.

## Proposed, not locked
- Begin with server-authoritative salvage nodes with cooldowns.
- First node grants Iron Ore directly.
- First order is deterministic and consumes/pays exactly once.
- Starter grant of 5 Common Iron Ore per player (prototype only; remove or keep once a salvage node exists).
- Resources are always Common for now; whether sources can roll other rarities is still open (see below).

## Open questions
- Should resource sources ever yield higher rarities, and how (fixed per node, or a roll)?
- What is the second machine/component recipe? Keep it fictional and abstract.
- What item and payout should the first order require?

## Answered
- *Does the active branch already contain vendor/machine-kit purchases?* — No (verified 2026-10-13).

## Change rule
When a decision changes, update this page and the relevant implementation task. Do not silently replace locked decisions.
