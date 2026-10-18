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
- ~~**Workflow:** Claude builds, pushes every change to GitHub and loads it into Studio directly; Luke never runs git.~~ — superseded 2026-10-14 (below). **Luke runs the Studio playtests** from [[AI & Game Workspace/Game Design/Test Plans]] (Claude only playtests when asked) — still current.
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
- Discussed, not built: CNC machine (working name Kestrel VM-1); first product sells for Cells first, later becomes part of the first pistol. Concrete proposal in [[AI & Game Workspace/Game Design/Phase 1 - Audit and Design Pack]].

### Locked 2026-10-15 (Luke; answers to [[AI & Game Workspace/Game Design/Phase 1 - Audit and Design Pack]])
- **Saved ids:** `CncMill` (CNC machine) and `MachinedMetal`.
- **Machined Metal** is one resource, **Rare** only, **no tiers**. Next family: **Alumiscrap → Refined Aluminum → Machined Aluminum** (ids created at that milestone).
- **First component: Mk1 Receiver**, id `Mk1Receiver` (`FrameHousing` kept for a later part).
- ~~No starter grant~~ → **Starter grant = 1 E-Forge Blueprint + 1 Generator Blueprint**, nothing else. E-Forge and Generator are built from **Scrap Metal** (+ their blueprint), so a new player builds one of each.
- **Blueprints for every machine:** bought in the Market (CNC Blueprint first), kept in the backpack; one blueprint + materials places **one** machine. **Moving** a placed machine is free; **destroying** it returns the materials but **not** the blueprint — rebuilding needs a new one.
- **Side bar:** a **Shop for Robux** purchases, a **contract tracker** (max 3 contracts on screen), and the **Build** button with its controls shown. (Supersedes "Shop reserved H / D-pad Right" for a Cells shop.)
- **Sell** exists but isn't encouraged before the CNC: metal can be sold (e.g. toward the blueprint) but Mk1 components are worth much more.

### Locked 2026-10-15 (Luke; power direction)
- **Battery + Lithium come in Phase 2**, not Phase 1. Phase 1 players run the E-Forge and CNC one after another on one Generator.
- **Battery charges only from excess grid power** — whatever the Generators make beyond what running machines use, large or small. Never from gas directly. It stores that energy for later use. Placed with a blueprint like every machine.
- **Lithium:** **Lithium Scrap** (gathered like Scrap Metal but with a bit more effort — proposal: wrecked EV battery packs at the yard edge, ~3 s hold, longer refill) → refines into **Lithium**. Two steps only, no machined step. Refining machine: E-Forge (proposal).
- **Battery size (starting values):** output **15 kW** (one machine alone, not E-Forge + CNC together; Generator + Battery = 30 kW runs both). Store **15 kW·min** (= 900 kW·s in code), shown to players as "15 kWh" — game-time power. Means: 15 kW for 60 s, or a 10 kW E-Forge for 90 s (a full 3-unit deck is 60 s → fits with spare). Fills in 60 s from 15 kW of spare power; ~3 min while the Generator is also running a 10 kW machine (5 kW spare). Tune in playtest.
- **Gas is only for Generators** — the refuel chore is a deliberate small hoop that nudges new players to upgrade. Later power sources need no refuelling: **reactors, solar, wind**.
- **Generator upgrades** wait until machine upgrades exist.

### Locked 2026-10-15 (Luke; CNC screen, unlocks, audience)
- **CNC Mill gets its own full screen**, Terminal-style (Field Unit kit): a **Materials** tab (machining metals — every material shown, locked ones behind a lock icon so players want to unlock them all) and a **Parts** tab (receivers and later components, same lock treatment). Deck slots show what's inside, including "×2".
- **E-Forge keeps its simple panel** — a deliberate distinction between basic material processing (E-Forge) and complex machining (CNC).
- **Unlocks come from contracts:** finishing a contract unlocks a **resource node** and the ability to **machine that resource**.
- **Catalog (later, maybe):** a resource / material / component catalog where players track everything they've unlocked and what's still locked. Only restructure the item data for it if needed.
- **Theme stays firearms**, semi-realistic, never gory or perfectly realistic. A Moderate (16+ / 9–15 Select) maturity label is acceptable.

### Locked 2026-10-17 (Luke; Direction v2 — see [[AI & Game Workspace/Game Design/Direction v2 - Hands-on Manufacturing]])
- **Hands-on manufacturing is the game.** The player personally operates the machines and assembles the product; that is GRIDFALL's identity, not a factory + PvP game.
- **Blended model:** manual machines are hands-on (player drives the cutter); the CNC is setup + run (realistic, and the automation upgrade); the assembly bench is hands-on throughout (move parts into place, add fasteners).
- **All materials are purchased.** Resource gathering is removed: Multitool, Scrap Piles and the salvage yard go; planned gathering (Alumiscrap, Lithium Scrap) is dropped. Supersedes the 2026-10-13 Multitool / Scrap Pile / material-chain decisions and the Lithium gathering in the 2026-10-15 power decisions.
- **Kept:** electricity (Generators, gas, power budget), machines, contracts.
- **PvP is dropped as a focus.**
- **Answers to the Direction v2 questions (Luke, 2026-10-17):**
  - Starter grant: **1000 Cells** + Generator, Manual Mill and E-Forge blueprints (+ the free Terminal). Prices tuned from there.
  - Scrapped parts: a **Recycler** machine later returns wasted material; until then scrapped parts can be trashed or stored.
  - Machining: **one pass for now**, code supports up to **3 depth levels**; players follow **drawing templates** (outlines); slots and holes later.
  - Machine tier gates **which components** a machine can make; **rarity comes from accuracy and build quality** (like blade-smith games).
  - **E-Forge stays:** raw materials are cheaper to buy, refining yourself gives better margins; it also becomes a **heat-treat oven** for components with a tabbed screen like the CNC's. **The E-Forge turns Scrap Metal straight into Metal Billet.**
  - **Refined Metal removed for now; its id `RefinedMetal` is kept** for a possible return.
  - **One shared Scrapped Part item** for every failed part.
  - Map centre stays open; a new map comes later. **Each plot gets a placeholder garage-style workshop** with large open doors and windows.

### Locked 2026-10-17 (Luke; 3D machines + roster — see [[AI & Game Workspace/Game Design/Bench Mill Spec]])
- **Machines are 3D interactive views**, RoPair-style (a 3D workbench you can rotate, dragging parts on and off) — **nothing like the Terminal UI**. The mill shows a real 3D billet being cut; the lathe the same; the Assembly Bench is the drag-and-snap workbench.
- **Camera: limited angles, very simple controls** — easy to understand, hard to get lost in.
- **Right stick = rotation** (around 3 axes on the Assembly Bench); **LB / RB stay free** for other binds.
- **Mill = a benchtop mill** shaped like a regular mill, **styled futuristic**.
- **Bench Mill cuts clear the whole block** (no spare stock): everything that isn't the part is milled away. Other defaults OK'd: 1 Metal Billet per receiver; hitting the overcut limit ruins the part immediately (warning first). Because nothing is left to grip, the stock sits on a **magnetic chuck** instead of a vise (Claude). Saved id stays `ManualMill`; display name "Bench Mill" (working).
- **Machine roster and order** as in [[AI & Game Workspace/Game Design/Direction v2 - Hands-on Manufacturing]]: Bench Mill → Assembly Bench + hand tools → Drill Press → Finish Booth (paint → powder coat) → Lathe → Band Saw, Media Blaster, Laser Engraver, FDM Printer → Injection Molder, Metal Printer, CNC, Recycler; Welding Table maybe.

## Proposed, not locked
- **Direction v2 (Claude, 2026-10-17):** skill → rarity; Market sells Scrap and Billet; machines cost only their blueprint; ~~machine order~~ (locked 2026-10-17, above); CNC programs unlock from hand-made parts. Details and open questions in [[AI & Game Workspace/Game Design/Direction v2 - Hands-on Manufacturing]].
- First order is deterministic and consumes/pays exactly once.
- **Phase 1 pack (Claude, revised 2026-10-15) — see [[AI & Game Workspace/Game Design/Phase 1 - Audit and Design Pack]]:** Terminal = Cells economy (Mail = contracts, Market = buy blueprints + sell), side bar Shop = Robux only; 6 Scrap Metal per E-Forge/Generator, CNC = blueprint + 6 Refined Metal; CNC Blueprint 200 Cells, Generator Blueprint 100; moving allowed while a job runs; 3 fixed intro contracts (200 / 150 / 300 Cells); starting Cells 0; Contracts shortcut C / D-pad Down; economy actions require standing at your Terminal.
- ~~Starter grant: 8 Refined Metal + 5 Scrap Metal~~ — replaced by 2 starter blueprints (Luke, 2026-10-15).
- Prototype values (TBD): gas tank 900 s (was 300 s; Luke's Studio edit), fill 2.5 s, refuel reach 12 studs, Generator 15 kW, E-Forge 10 kW.
- Resources are always Common for now; whether sources can roll other rarities is still open (see below).
- Prototype values (TBD): 1 Scrap Metal per collect, 20 s refill per pile, 8 piles, plot ring radius 220 studs, Multitool reach 11 studs.

## Open questions
- ~~Names, IDs and recipes for the 3+ Machined Metal tiers~~ — answered: one `MachinedMetal`, made by the CNC Mill.
- What other base resources come next, and what does the Multitool do beyond salvaging (modes/upgrades)?
- Should players still spawn at the center and walk to their plot, or keep the current auto-move to their own plot on spawn?
- Should resource sources ever yield higher rarities, and how (fixed per node, or a roll)?
- ~~What is the second machine/component recipe?~~ / ~~What should the first order require?~~ — proposed in the Phase 1 pack; Luke to confirm.
- Phase 1: nothing blocking. Numbers stay TBD until the first playtest.

## Answered
- *Does the active branch already contain vendor/machine-kit purchases?* — No (verified 2026-10-13).
- *Is 24 slots a real limit? Do identical items share a slot?* — Yes, hard 24; resources share a slot up to 4 (Luke, 2026-10-14).

## Change rule
When a decision changes, update this page and the relevant implementation task. Do not silently replace locked decisions.
