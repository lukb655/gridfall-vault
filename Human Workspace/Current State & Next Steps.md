# Current State & Next Steps

Updated 2026-10-18 (Claude, afternoon).

> [!summary] GRIDFALL in one minute
> **Make it. Machine it. Assemble it. Fire it.** You run every machine yourself and build fictional guns, ammo, armor, accessories and explosives. Your workshop grows with premade rooms; a forklift moves crates to shipping trucks. You test what you built in **PvE wave defense** and on a **test range** — **no PvP**. Full picture: [[AI & Game Workspace/Game Design/Game Direction]].

## New today (2026-10-18)
- **More products:** weapons, ammunition, armor, accessories, explosives and more → [[AI & Game Workspace/Game Design/Products Catalog]].
- **No PvP.** **Wave defense first**, then a **test range** that reuses it → [[AI & Game Workspace/Game Design/Wave Defense & Test Range]].
- **Premade rooms** (storage, display, power, assembly, paint…), **crates, forklift, shipping trucks** → [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]].
- **Front door:** loading screen, main opening screen, **save-slot menu** (load / delete / save on command, Lumber Tycoon style; stats, info and settings later), **popup tutorial**; contracts start after the tutorial → [[AI & Game Workspace/Game Design/UI & Screens]].
- **HUD refresh:** cartoony icons in the same colours, controller button icons for control tips, a top-center bar with power + settings, one tracked contract upper right. Terminal stays as is for now.
- The vault was combed: outdated and duplicate pages removed, every remaining page updated.

## Where things stand
- Game `main` = `9909a48`: buy-don't-gather, plot garage and `MachiningRules` are all merged. 115 offline tests pass.
- **Task 5a:** Bench Mill, Mk1 Receiver, Metal Billet and Scrapped Part models are built and exported (branch `feature/bench-mill-models`). Not yet in Studio.
- Details: [[AI & Game Workspace/Game Design/Project Status]].

## Next steps — in order
1. **You:** check the exported files survived the crash, then import them into Studio → checklist in [[AI & Game Workspace/Game Design/Test Plans]]. Turn on runtime mesh editing in Game Settings › Security.
2. **Claude:** check the imported models, then **5b** (server) and **5c** (3D mill view) → playtest the Bench Mill.
3. **Phase B:** loading screen, main screen, save slots, popup tutorial.
4. **Phase C:** HUD refresh + Electricity screen.
5. **Phase D:** forklift repair chain (Drill Press, Lathe, snap assembly) → **Phase E:** Assembly Bench + first gun → wave defense → test range → rooms + logistics → more products.
Full plan: [[AI & Game Workspace/Game Design/Roadmap]].

## Answered today (2026-10-18)
- **HUD:** left side only Inventory + Build (control tips on the left); Contracts and Shop buttons removed; **top-center multi-bar** with Electricity + settings gear; **one tracked contract**, upper right but not the corner.
- **Electricity** lives on the HUD (the multi-bar).
- **Saves:** 3 slots; safety autosave every 5 minutes and when a machine is placed. The **Shop** is a tab in the settings menu.
- **Wave defense:** a teleport to another area, or a separate server if needed.
- **Rooms:** attach at player-chosen attachment points, like Fallout Shelter; the base plot can be a lot smaller.
- **Ammo:** buyable with Cells at first; crafting soon after the first gun.
- **Wave defense is multiplayer.** **Guns wear out:** Pristine → Worn → Damaged → Broken.
- **Rooms:** machines go anywhere; some specialized rooms, some empty ones to design yourself; **hallways** let you add more rooms than the square allows.
- **Forklift:** 1 per plot, own room slot, upgrades; you start with it **broken in the corner**. Repair = one machine per step: E-Forge + mill (cylinder head) → Drill Press (holes) → Lathe (axle shaft) → glowing snap-in assembly (no Assembly Bench). Then printers and electrical machines.
- **Rooms** are one standard size (special rooms bigger); **hallways** are room-sized.

## Still open (no rush)
- Wave-defense party size; repair cost per durability step.
- What each specialized room adds; how big special rooms are; hallway shapes and limits.
- Forklift step 1: Bench Mill or CNC? (Claude suggests the Bench Mill.)

## Status language
**Planned**, **Implemented**, **Offline-tested**, **Studio-tested**, **Player-tested** are different things. A passing offline test is not a Studio test.
