# Decisions Log

## Locked
- GRIDFALL is a Roblox workshop/manufacturing progression game.
- Firearms manufacturing is central, but product/component definitions are fictional and abstract.
- Preserve working build/save systems; no rewrite from scratch.
- Inventory uses individual item instances; quantity is always 1 in the save (the UI groups up to 4 materials per slot).
- Items/components have rarity metadata: Common, Uncommon, Rare, Epic, Legendary. ~~stored per instance~~ — superseded 2026-10-14: fixed per material type; per item only for components/weapons.
- All machines require electricity.
- First machine: Forge/Refinery (now **E-Forge**), ~~1 Iron Ore → 1 Refined Metal~~ — now 1 Scrap Metal → 1 Refined Metal (Iron Ore removed 2026-10-14).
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
- ~~**Workflow:** Claude builds, pushes every change to GitHub and loads it into Studio directly; Luke never runs git.~~ — superseded 2026-10-14 (below). **Luke runs the Studio playtests** from [[Test Plans]] (Claude only playtests when asked) — still current.
- **Resource gathering uses the Multitool** (2026-10-13, Luke): an equippable tool every player carries. Players physically collect at resource nodes; the first node type is a **Scrap Pile** yielding **Scrap Metal** (not an ore cart, not Iron Ore). Each player has their own refill timer per node.
- **Material chain:** Scrap Metal → (Forge) → Refined Metal → (future machining) → **Machined Metal**. ~~Every base resource gets at least 3 machined tiers~~ — superseded 2026-10-15: one Machined Metal, no tiers (below).
- **World layout:** plots form a ring around a center spawn; the open middle is the resource area (salvage yard) with room for many nodes.
- **Iron Ore** is no longer a Forge input; the item stays in the catalog for saved inventories and a possible future source.
- **This vault is the single source of truth** (repo `lukb655/gridfall-vault`) for decisions, status, roadmap and tests. The game repo's `docs/GSD.md` keeps technical change notes + progress log only (repo `CLAUDE.md` aligned 2026-10-15).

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

### Locked 2026-10-14 (Luke; Rugged Terminal, `main` `37ebfd1`–`6717523`; logged here 2026-10-15 from `docs/GSD.md`)
- **Workflow:** Luke commits and pushes himself. Claude writes files into the local repo (Script Sync loads them into Studio), gives Luke the git commands, and **never pushes or loads into Studio**. Supersedes the 2026-10-13 workflow.
- **Rugged Terminal:** one desk + computer per plot, placed by the player anywhere on the plot (1 max, free, pick up to move). Replaces a contract board.
- **Apps on one desktop:** Mail = contracts as emails from random survivors; Market = instant sell at base price. Later systems become more apps.
- **Camera zoom + flat screen overlay** (green phosphor look), controls off while logged in.
- **Terminal power:** internal battery keeps Mail + Market working; grid power from a running Generator unlocks extra features later.
- **UI look:** "Field Unit" (olive + safety orange) from the Claude Design mockups; `Client/Theme.luau` is the kit.
- Discussed, not built: CNC machine (working name Kestrel VM-1); first product sells for Cells first, later becomes part of the first pistol. Concrete proposal in [[Phase 1 - Audit and Design Pack]].

### Locked 2026-10-15 (Luke; answers to [[Phase 1 - Audit and Design Pack]])
- **Saved ids:** `CncMill` (CNC machine) and `MachinedMetal`.
- **Machined Metal** is one resource, **Rare** only, **no tiers**. Later material families use the same 3 steps, e.g. Exotic Metal → Refined Exotic Metal → Machined Exotic Metal (fictional vs. real metal open).
- **First component** is called **Mk1 Receiver** or **Mk1 Frame** (pick pending) — not "Frame Housing".
- **No starter grant.** Players start with the Multitool and Scrap Piles only.
- **Blueprints:** the CNC is unlocked by a **CNC Blueprint** bought in the shop. It goes into the backpack; one blueprint + the materials places **one** CNC; another CNC needs another blueprint.
- **Side bar:** a **Shop for Robux** purchases, a **contract tracker** (max 3 contracts on screen), and the **Build** button with its controls shown. (Supersedes "Shop reserved H / D-pad Right" for a Cells shop.)
- **Sell** exists but isn't encouraged before the CNC: metal can be sold (e.g. toward the blueprint) but Mk1 components are worth much more.

## Proposed, not locked
- First order is deterministic and consumes/pays exactly once.
- **Phase 1 pack (Claude, revised 2026-10-15) — see [[Phase 1 - Audit and Design Pack]]:** Terminal = Cells economy (Mail = contracts, Market = buy blueprints + sell), side bar Shop = Robux only; **E-Forge + Generator cost Scrap Metal** (6 each) so new players aren't stuck without the starter grant; CNC cost = 1 CNC Blueprint + 6 Refined Metal, blueprint returned when the CNC is picked up; blueprint 200 Cells; 3 fixed intro contracts (200 / 150 / 300 Cells); starting Cells 0; new id for the Mk1 (don't reuse `FrameHousing`); Contracts shortcut C / D-pad Down; economy actions require standing at your Terminal.
- ~~Starter grant: 8 Refined Metal + 5 Scrap Metal~~ — removed (Luke, 2026-10-15). Needs the Scrap Metal build-cost change above, or new players can't build anything.
- Prototype values (TBD): gas tank 900 s (was 300 s; Luke's Studio edit), fill 2.5 s, refuel reach 12 studs, Generator 15 kW, E-Forge 10 kW.
- Resources are always Common for now; whether sources can roll other rarities is still open (see below).
- Prototype values (TBD): 1 Scrap Metal per collect, 20 s refill per pile, 8 piles, plot ring radius 220 studs, Multitool reach 11 studs.

## Open questions
- ~~Names, IDs and recipes for the 3+ Machined Metal tiers~~ — answered: one `MachinedMetal`, made by the CNC Mill.
- What other base resources come next, and what does the Multitool do beyond salvaging (modes/upgrades)?
- Should players still spawn at the center and walk to their plot, or keep the current auto-move to their own plot on spawn?
- Should resource sources ever yield higher rarities, and how (fixed per node, or a roll)?
- ~~What is the second machine/component recipe?~~ / ~~What should the first order require?~~ — proposed in the Phase 1 pack; Luke to confirm.
- Phase 1 still open: Mk1 **Receiver** or **Frame**? Build the E-Forge + Generator from Scrap Metal? Blueprint returned when a CNC is picked up? Exotic metal fictional or real?

## Answered
- *Does the active branch already contain vendor/machine-kit purchases?* — No (verified 2026-10-13).
- *Is 24 slots a real limit? Do identical items share a slot?* — Yes, hard 24; resources share a slot up to 4 (Luke, 2026-10-14).

## Change rule
When a decision changes, update this page and the relevant implementation task. Do not silently replace locked decisions.
