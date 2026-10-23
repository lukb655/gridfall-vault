---
title: Roadmap
date: 2026-10-20
tags: [plan, roadmap]
aliases: [Long-Term Roadmap, Task order]
---

# Roadmap

The whole plan on one page (the old Long-Term Roadmap and its 2026-10-13 dates are retired). Rewritten 2026-10-18 for [[AI & Game Workspace/Game Design/Game Direction]]. **Re-planned 2026-10-20 (Luke): weapons come first.** After the Bench Mill, the next job is setting up the rest of the shop to make the first gun; then raids, drops, the forklift, bulk deliveries and automation follow. Each task is about **one session**; commits go straight to `main` (no branches); Luke playtests. The next task is the first unticked box in the phase marked ← **now**. No dates yet.

> [!success] Re-plan (Luke, 2026-10-20)
> **D First Gun → E Weapon line → F Logistics (forklift) → G Hub map + threat → H Automation**, then factions, rooms and Relight. The old Phase D (Merv's scanner + forklift repair chain) and the old Phase E (hub map) moved later. The broken forklift still sits in the corner from day one; fixing it waits until there's volume to haul.

## Ordering rules
1. **Prove the core is fun first** (the Bench Mill) before adding breadth.
2. **Front door before strangers:** a new player needs a start screen, saves and a tutorial before any outside playtest.
3. **Weapons early (2026-10-20):** every new machine makes something you can **sell right away**, and every one of those things is **also a part of the first gun**. No machine arrives with nothing to make.
4. **Story lives inside the work:** contract emails, Merv's lines when a machine unlocks, faction requests. No separate story missions yet.
5. **Systems before content:** build an engine once; new products are rows of data.
6. **Playtest at the end of every phase.**
7. **Something to haul before the forklift:** logistics comes after players make guns in quantity.
8. **The map before the fights:** central spawn, random crates and raid drones all need the Kessler hub.
9. Optional modules (arena, range, market) never become dependencies of the core loop.

## Done
- Phase 1 loop (Terminal, Mail + Market, contracts, CNC screen, blueprints) — on `main` 2026-10-15.
- Direction v2 task 1: Bench Mill spec — [[AI & Game Workspace/Game Design/Bench Mill Spec]].
- Task 2: buy, don't gather (PR #1) · Task 3: plot garage + Mail history (PR #2) · Task 4: `MachiningRules` + 115 offline tests (PR #3). All on `main` (`9909a48`).
- **Phase A — Bench Mill playable** ✅ (gate passed 2026-10-18): models, `MachiningService`, 3D view, controls, finish reveal.
- **Phase B — Front door** ✅ (2026-10-20): B1 loading + start screen (PR #10) · B2 3 save slots + autosave (PR #11) · B3 tutorial (PR #12) · B3.1 Merv runs it (PR #13/#14) · B3.2 Act 1 story contracts First Cut → Rotor Mount → Mk1 Receiver (PR #16) · B4 player menu tabs (PR #17) · B5 smaller plot 16 × 16 (PR #18).
- **Phase C — HUD refresh + power** ✅ (Luke, 2026-10-20): palette Steel Town (PR #15) · C1 HUD layout (PR #20): Inventory + Build side bar, top-centre power meter + detail panel + gear, one tracked contract · C2 A+ "Stencil Plate" restyle. *Carried to polish:* main screen and player menu restyled to A+; the 3 UI sprite ids in `Theme.SPRITES`.

## Phase D — Act 1 "First Gun" ← **now**
Each step unlocks one machine, makes one sellable part, and that part goes into the **Mk1 rifle**. Blueprints arrive as **contract rewards in Terminal Mail** (*proposal*; story crates wait for Merv's scanner in Phase G). Each step is a Wire Jockeys story contract with a Merv line. Full story: [[AI & Game Workspace/Game Design/Progression & Campaign]] §2.

| Step | Machine | Makes | Sells? | Story hook |
|---|---|---|---|---|
| — | Bench Mill (done) | Mk1 Receiver | yes | already built (B3.2) |
| D1 | **Drill Press** | Drilled Mk1 Receiver (pin + screw holes) | yes, worth more than a blank | Wire Jockeys: "blanks are no good to us — we need them drilled" |
| D2 | **Lathe** | Mk1 Barrel | yes | a survivor contract for barrels |
| D3 | **FDM Printer** | Mk1 Grip / Stock **+ a Merv part** | yes | Merv needs a part only a printer can make — the printer arrives through Merv |
| D4–D5 | **Assembly Bench** + hand tools | **Mk1 rifle** = drilled receiver + barrel + grip/stock + Market hardware kit | big payout | the Wire Jockeys need it to hold off drones — ends Act 1 |

- [ ] **D1 Drill Press** — Cut engine with depth (reuses `MachiningRules`); 3D view like the Bench Mill; drawing for the receiver's holes; blueprint + contract. Spec: [[AI & Game Workspace/Game Design/Drill Press Spec]] (proposal). Split: **D1a** spec + rules + server ✅ 2026-10-21 · **D1b** 3D view + controls · **D1c** model + playtest
  - D1b head start: a client-only **3D view preview** is on `main` (game `8b72d3b`, merged in `b689bb9`), waiting on Luke's playtest. Code-built model (saved id `DrillPress`, 1 × 1 cell), Operate → camera on the vise; stick slides the vise, **A** spindle on/off, **RT** feed (how far you squeeze = how deep), vise locks while the bit is down; holes, chips, laser cross, depth gauge in thirds. Nothing scored or saved yet, no billet used. *Controls are proposals.* D1b wires it to the D1a server rules.
- [ ] **Item stat cards + rarity points** (Luke 2026-10-21; *proposal: right after D1, before the Assembly Bench needs part rarities*) — every component remembers each process (mill, drill, lathe…) with its score and the rarity points it added; viewable from the backpack like the mill's finish card. Replaces the drill's rarity cap.
- [ ] **Machine placement limits** (Luke 2026-10-21: by level "or something like it, maybe not XP") — design task; *proposal:* before Phase E so new machines can't be spammed. Today the only gate is the blueprint.
- [ ] **D2 Lathe** — Cut engine round a spinning bar; Mk1 Barrel drawing; blueprint + contract
- [ ] **D3 FDM Printer** — Process engine (settings + timing, a short hands-on part such as choosing infill/orientation — *proposal*); prints the grip/stock and Merv's part; its power draw introduces the **Battery** (charges only from spare grid power; can split into its own task)
- [ ] **D4 Assembly Bench spec** — drag, rotate, snap, fasten; hand tools; product rarity from part rarities + assembly quality
- [ ] **D5 Assembly Bench playable** — hardware kit in the Market; Mk1 rifle built and delivered; Act 1 ending contract
- [ ] **Playtest gate:** does each machine feel worth unlocking on its own? Is building the first rifle the "this is GRIDFALL" moment?

## Phase E — Act 2 "First Iron": the weapon line
- [ ] Weapon framework: equip, fire, reload, server hit check, stats from parts — [[AI & Game Workspace/Game Design/Wave Defense & Test Range]]
- [ ] **Simple test lane** at the workshop so players can shoot what they built (moved ahead of wave defense, 2026-10-20); grows into the full range later
- [ ] Ammo for sale in the Market (Cells)
- [ ] Gun durability: Pristine / Worn / Damaged / Broken + repair
- [ ] More parts and variants as data rows (new drawings, Mk2 parts) — [[AI & Game Workspace/Game Design/Products Catalog]]
- [ ] Side contracts from all three factions start arriving; first ranks unlock **Finish Booth** (paint, Brownstone) and **Round Press** (ammo crafting, 23rd Regiment) — *proposal:* rank 1 is reachable in Act 2

## Phase F — Logistics: forklift + bulk deliveries
The forklift has sat broken in its bay since day one (Merv mentions it once: "We'll get that running when you're moving real volume"). Now there's volume to move.
- [ ] Glowing snap-into-place system (reused for upgrades) — [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]]
- [ ] Forklift repair quest using machines the player already knows: cylinder head (E-Forge + Bench Mill) → holes (Drill Press) → axle shaft (Lathe) → snap in
- [ ] Driveable forklift (lift/lower), shipping crates, **shipping truck** at the loading spot
- [ ] **Batch / bulk contracts** (5–20 of one part) delivered by truck; small orders still go through the Terminal

## Phase G — Hub map + threat: Merv's scanner, drops, raids, arena
Plot raids — [[AI & Game Workspace/Game Design/Progression & Campaign]] §6b; arena — [[AI & Game Workspace/Game Design/Wave Defense & Test Range]].
- [ ] **Kessler hub map** in the open centre: the dark Kessler Substation, Rail Depot shell, the plot ring, map edges for raid drones (*proposal:* layout drawn on the canvas first)
- [ ] **Central spawn:** Merv flies up and guides new players to their plot; the tutorial starts when they arrive
- [ ] **Merv's scanner** comes online (an upgrade, since the Rotor Mount only fixed his rotor): scan action, ping on screen and in the world, Merv flies to the find
- [ ] **Supply crates:** story crates at set spots + random drops on a timer (*proposal:* one per player per drop); points of interest (wrecks, dead transformers, trucks)
- [ ] **Plot raids:** first raid is scripted and **ends Act 2**; Merv warns first, waits while you're in a machine view, power → machines → crates, knocked offline never deleted, neighbours can help, Peaceful toggle
- [ ] **Merv's first weapon module** (*proposal:* stun zap)
- [ ] Multiplayer co-op wave-defense arena (teleport; separate place if needed), unlocks after the first raid
- [ ] Merv sensor upgrades (scan range, crate quality)

## Phase H — Automation + technical machines
- [ ] **CNC rework:** runs programs recorded from your best hand-made part (quality capped by your manual run) — moved up from the first post-launch update (2026-10-20)
- [ ] **Crew** (Level 15): run CNC programs, haul crates, refuel generators, tend the E-Forge — never the hands-on work
- [ ] **Wiring Bench** (Wire Jockeys rank 1): electrical components — optics, battery packs, forklift upgrades
- [ ] Power track: Breaker Panel → Solar Array

## Phase I — Act 3 ("Open Valley"): factions + progression systems
- [ ] Factions (23rd Regiment, Brownstone Logistics, Wire Jockeys): contracts, reputation, 4 ranks each. Everyone **starts with the Wire Jockeys**; at the end of Act 2 you stay or **switch** (then any time at the Terminal)
- [ ] **Re-flash** (locked): switching faction re-flashes Merv — paint, voice lines, faction module slot; Merv and his upgrades stay
- [ ] Merv upgrade tree: sensor, utility and combat modules built from parts you make
- [ ] Character level + per-level machine cap + Trades skill trees (4 trees, maxable)

## Phase J — Rooms
- [ ] Premade rooms at player-chosen attachment points (Fallout Shelter style): one standard size (special rooms bigger); specialized + empty rooms; machines anywhere
- [ ] Room-sized hallways for more attachment points — [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]]
- [ ] Forklift upgrades, more truck bays

## Phase K — Act 4 ("Relight") + launch content
- [ ] Relight chain (one masterwork per product family + grid parts), Relight Night finale, MERIDIAN, Merv's reveal (MERIDIAN's first drone) and his choice to stay, ending → **New Grid** rebirth (facility tier 2)
- [ ] Full test range (target lanes + stat readouts, comparison with the previous gun)
- [ ] Ammunition, armor, accessories, explosives as their machines arrive — [[AI & Game Workspace/Game Design/Products Catalog]]
- [ ] E-Forge heat-treat tab

## After launch — updates (Progression & Campaign §3)
1) Band Saw + armor · 2) Laser Engraver + Maker's Mark · 3) Media Blaster, Recycler, Injection Molder · 4) Metal Printer + Charge Bench with the next campaign chapter. (The CNC rework moved into Phase H.)

## Polish → alpha → launch
- [ ] Main screen and player menu restyled to A+ (carried from Phase C); Bench Mill FBX re-exported in Steel Town colours
- [ ] Bug bash, performance with many placed objects, balance pass
- [ ] Experience setup: icon, thumbnails, description, **Maturity & Compliance questionnaire** (weapons + explosives content → Moderate label expected), console settings
- [ ] Private alpha (5–10 players), then soft launch; Robux shop / passes

## Risks
- **Four new machines in one phase** — Phase D is the biggest build so far. Each machine is its own task and its own playtest; the Drill Press and Lathe reuse the Cut engine, so they should be quicker than the Bench Mill.
- **Merv carries a lot** (guide, scanner, weapons, faction re-flash): one ability per task, each playtested.
- **Act 4 needs machines that ship as updates** (Metal Printer, Charge Bench): at launch the Relight chain only asks for what the 9 launch machines make.
- Menus, art and combat are slower per item than systems.
- Save slots touch every player's data: back up and migrate carefully.

Related: [[AI & Game Workspace/Game Design/Game Direction]] · [[AI & Game Workspace/Game Design/Project Status]] · [[Human Workspace/Current State & Next Steps]]
