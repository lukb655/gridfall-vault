# Decisions Log

## Locked
- GRIDFALL is a Roblox workshop/manufacturing progression game.
- Firearms manufacturing is central, but product/component definitions are fictional and abstract.
- Preserve working build/save systems; no rewrite from scratch.
- Inventory uses individual item instances; quantity is always 1 (no quantity stacks).
- Items/components have rarity metadata. Proposed ladder: Common, Uncommon, Rare, Epic, Legendary.
- All machines require electricity.
- First machine: Forge/Refinery, initially 1 Iron Ore → 1 Refined Metal.
- First electricity pass is a facility-level supply/demand budget; physical wiring/panels/breakers come later.
- PvE/PvP are future pillars, not core-loop dependencies.
- UI polish must not block core-loop completion.

## Proposed, not locked
- Begin with server-authoritative salvage nodes with cooldowns.
- First node grants Iron Ore directly.
- First order is deterministic and consumes/pays exactly once.

## Open questions
- Exact migration approach from count-based inventory to item instances.
- Should resources always be Common initially, or can sources yield different rarity?
- What is the second machine/component recipe? Keep it fictional and abstract.
- What item and payout should the first order require?
- Does the active branch already contain vendor/machine-kit purchases? Verify before adding another implementation.

## Change rule
When a decision changes, update this page and the relevant implementation task. Do not silently replace locked decisions.
