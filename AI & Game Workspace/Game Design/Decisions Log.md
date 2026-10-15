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
- **Workflow:** Claude builds, pushes every change to GitHub and loads it into Studio directly, without asking; `main` always matches Studio. **Luke never runs git** — rollbacks come from GitHub history. **Luke runs the Studio playtests** from [[AI & Game Workspace/Game Design/Test Plans]] (Claude only playtests when asked).
- **Resource gathering uses the Multitool** (2026-10-13, Luke): an equippable tool every player carries. Players physically collect at resource nodes; the first node type is a **Scrap Pile** yielding **Scrap Metal** (not an ore cart, not Iron Ore). Each player has their own refill timer per node.
- **Material chain:** Scrap Metal → (Forge) → Refined Metal → (future machining) → **Machined Metal**. Every base resource gets **at least 3 machined tiers**; tier names/IDs are not created until that milestone (saved IDs are permanent).
- **World layout:** plots form a ring around a center spawn; the open middle is the resource area (salvage yard) with room for many nodes.
- **Iron Ore** is no longer a Forge input; the item stays in the catalog for saved inventories and a possible future source.
- **This vault is the single source of truth** (repo `lukb655/gridfall-vault`). The game repo's `docs/GSD.md` keeps technical change notes only.

### Locked 2026-10-13/14 (Luke; implemented on `main` `5f9c4a2`)
- **Rarity by category:** materials/ores have one fixed rarity per type (Scrap Metal Common, Machined Metal Rare when it exists; Refined Metal Uncommon TBD). Only components and weapons have their own rarity per item. Supersedes "rarity stored per instance" and "output copies the ore's rarity" for materials.
- **Forge:** one type display you toggle (LB/RB or ◀ ▶); its own deck of **3 on deck** that auto-crafts one after another; **hold** RT / mouse to start, with a small charge bar and quiet charging sound; finished units collected with the main button.
- **Multitool lives in a bottom hotbar** as a holdable tool (key 1, D-pad Left, tap).
- **Inventory** is a 24-slot box-style pop-up with placeholder icons; shows only name and rarity (never item ids); items can be destroyed (press twice to confirm).
- **No item IDs/#codes** anywhere in the UI.

### Locked 2026-10-14 (Luke; implemented on `main` `b94bb92`)
- **Inventory is a hard 24 slots.** Same item + rarity share a slot; **resources stack to 4 per slot**, components/weapons 1. Anything that needs a 25th slot is refused. (Answers the 24-slot capacity and slot-sharing questions; supersedes "resources stack up to 10".)
- **Iron Ore removed** — not a needed resource. Saved Iron Ore is cleaned up on join.
- **Forge renamed E-Forge.**
- **Build costs:** E-Forge **4 Refined Metal**, Generator **4 Refined Metal** (refunded when removed). New players start with 8 Refined Metal so they can build both.
- **Generators run on gas.** Gas isn't collected; a generator shuts off after a set time (5 min TBD) and the player refuels it by holding RT / mouse next to it (~2.5 s TBD), with a glug sound, an engine-start sound, a short timer and a progress bar.
- **Machine limit per character level** — wanted, but waits for character leveling/progression.

## Proposed, not locked
- First order is deterministic and consumes/pays exactly once.
- Starter grant: 8 Refined Metal + 5 Common Scrap Metal per new player (keep or change still open).
- Prototype values (TBD): gas tank 300 s, fill 2.5 s, refuel reach 12 studs, Generator 15 kW, E-Forge 10 kW.
- Resources are always Common for now; whether sources can roll other rarities is still open (see below).
- Prototype values (TBD): 1 Scrap Metal per collect, 20 s refill per pile, 8 piles, plot ring radius 220 studs, Multitool reach 11 studs.

## Open questions
- Names, IDs and recipes for the 3+ Machined Metal tiers, and which machine does the machining.
- What other base resources come next, and what does the Multitool do beyond salvaging (modes/upgrades)?
- Should players still spawn at the center and walk to their plot, or keep the current auto-move to their own plot on spawn?
- Should resource sources ever yield higher rarities, and how (fixed per node, or a roll)?
- What is the second machine/component recipe? Keep it fictional and abstract.
- What item and payout should the first order require?

## Answered
- *Does the active branch already contain vendor/machine-kit purchases?* — No (verified 2026-10-13).
- *Is 24 slots a real limit? Do identical items share a slot?* — Yes, hard 24; resources share a slot up to 4 (Luke, 2026-10-14).

## Change rule
When a decision changes, update this page and the relevant implementation task. Do not silently replace locked decisions.
