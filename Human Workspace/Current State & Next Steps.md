# Current State & Next Steps

Updated 2026-10-18 (Claude).

> [!summary] GRIDFALL in one minute
> **Make it. Machine it. Assemble it. Fire it.** You run every machine yourself and build fictional guns, ammo, armor, accessories and explosives. Your workshop grows with premade rooms; a forklift moves crates to shipping trucks. You test what you built in **PvE wave defense** and on a **test range** — **no PvP**. Full picture: [[AI & Game Workspace/Game Design/Game Direction]].

## New today (2026-10-18)
- **More products:** weapons, ammunition, armor, accessories, explosives and more → [[AI & Game Workspace/Game Design/Products Catalog]].
- **No PvP.** **Wave defense first**, then a **test range** that reuses it → [[AI & Game Workspace/Game Design/Wave Defense & Test Range]].
- **Premade rooms** (storage, display, power, assembly, paint…), **crates, forklift, shipping trucks** → [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]].
- **Front door:** loading screen, main opening screen, **save-slot menu** (load / delete / save on command, Lumber Tycoon style; stats, info and settings later), **popup tutorial**; contracts start after the tutorial → [[AI & Game Workspace/Game Design/UI & Screens]].
- **HUD refresh:** cartoony side-bar icons in the same colours, controller button icons for control tips, contracts in the top right, and a simple cartoony **Electricity screen** (supply vs demand). Terminal stays as is for now.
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
5. **Phase D:** Assembly Bench + first gun → then wave defense → test range → rooms + forklift → more products.
Full plan: [[AI & Game Workspace/Game Design/Roadmap]].

## Decisions waiting on you
- Electricity screen: on the HUD (from a small power pill) or in the Terminal? *Claude suggests HUD.*
- Save slots: how many? Keep an automatic safety save as well as Save-on-command? *Claude suggests 3 slots + safety autosave.*
- Wave defense: separate arena or on the main map? Solo first or co-op?
- Rooms: fixed attach points or free placement around the garage? Do some machines require their room?
- Ammo: free basic ammo at first, crafted ammo better? (*Claude suggests yes.*)

## Status language
**Planned**, **Implemented**, **Offline-tested**, **Studio-tested**, **Player-tested** are different things. A passing offline test is not a Studio test.
