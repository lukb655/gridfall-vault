# Current State & Next Steps

Updated 2026-10-19 (Claude, late night).

## Done tonight (2026-10-19, late)
- **Merv runs the tutorial** with your Blender model — merged (game PR #13), you playtested it: "Merv functions well".
- Merv's Blender build script (PR #14) and **palette Steel Town** (PR #15) merged too. `main` = PR #15.

## New (2026-10-19, night) — saves, tutorial, Merv
- **Save slots merged** (game PR #11): 3 slots, Load / New / Save / Delete (red CONFIRM only on Delete), autosave; your old save is slot 1.
- **Popup tutorial works** (merged as game PR #12). Contracts appear only after it's finished or skipped.
- **Decided:** **Merv runs the tutorial from the very start** (not a popup first and Merv later). Next task **B3.1** gives the tutorial to Merv: speech bubble, a placeholder drone that flies to each target, lines in his voice.
- **Vault caught up:** Roadmap re-ordered to follow the four campaign acts (Act 2 = printer + battery → Assembly Bench → first gun → first plot raid; Act 3 = factions + levels + Trades; Act 4 = Relight). Stale lines fixed on Game Direction, Decisions Log, UI & Screens, Project Status, Test Plans, Data & Systems Index.

> [!summary] GRIDFALL in one minute
> **Make it. Machine it. Assemble it. Fire it.** You run every machine yourself and build fictional guns, ammo, armor, accessories and explosives. Your workshop grows with premade rooms; a forklift moves crates to shipping trucks. You test what you built in **PvE wave defense** and on a **test range** — **no PvP**. Full picture: [[AI & Game Workspace/Game Design/Game Direction]].

## New (2026-10-19, evening) — look and world
- **New identity:** *Alternate-History American Industrial Retro-Futurism* — a familiar American factory-town world with cassette-era tech, technical-manual graphics, and atompunk / solarpunk / Y2K used only where they fit → [[AI & Game Workspace/Game Design/Art Direction & World]].
- Gameplay, roadmap and MVP scope **unchanged**; Kessler is the Home District; other American regions are future ideas.
- **Answered:** Brownout late 2030s; survivors stays, shops work together; Home District = old middle-class farming town with not-yet-existing tech; tech-tier ladder locked; one house style for all models, map and UI (period-right, Roblox-simple); orange `#FF7A1A` stays; old neon references deleted.
- **Your call:** pick palette **A, B or C** (Art Direction §3); OK building the shared detail kit before the next models; region names later.

## New (2026-10-19)
- **Front door works:** loading screen + start screen merged (game PR #10). Rojo is in use.
- **Draft progression + campaign** for review → [[AI & Game Workspace/Game Design/Progression & Campaign]]: an end goal (relight the Kessler Substation), 4 acts, the exact 17-machine unlock order, factions, skill trees, crew, events. All *proposal* until you lock it.

## New (2026-10-18)
- **More products:** weapons, ammunition, armor, accessories, explosives and more → [[AI & Game Workspace/Game Design/Products Catalog]].
- **No PvP.** **Wave defense first**, then a **test range** that reuses it → [[AI & Game Workspace/Game Design/Wave Defense & Test Range]].
- **Premade rooms** (storage, display, power, assembly, paint…), **crates, forklift, shipping trucks** → [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]].
- **Front door:** loading screen, main opening screen, **save-slot menu** (load / delete / save on command, Lumber Tycoon style; stats, info and settings later), **popup tutorial**; contracts start after the tutorial → [[AI & Game Workspace/Game Design/UI & Screens]].
- **HUD refresh:** cartoony icons in the same colours, controller button icons for control tips, a top-center bar with power + settings, one tracked contract upper right. Terminal stays as is for now.
- The vault was combed: outdated and duplicate pages removed, every remaining page updated.

## Where things stand
- Phase A (Bench Mill) passed its gate. B1 (loading + start screen) and B2 (save slots) merged. B3 (popup tutorial) playtested, waiting to merge. Rojo loads scripts.
- Details: [[AI & Game Workspace/Game Design/Project Status]].

## Next steps — in order
1. **You:** decide on the unmerged vault branch `claude/revert-art-direction` (another session: back to the Appalachian Kessler Valley look) — merge it or drop it.
2. **B3.2** Act 1 story contracts replace the intro chain (Merv hands over to the first one) → B4 menu tabs → B5 smaller plot.
3. Re-export the Bench Mill FBX with the Steel Town palette.
4. Phase C: HUD refresh + Electricity bar. Phase D: forklift repair chain (rest of Act 1).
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
- **Forklift:** 1 per plot, own room slot, upgrades; you start with it **broken in the corner**. Repair = one machine per step: E-Forge + Bench Mill (cylinder head) → Drill Press (holes) → Lathe (axle shaft) → glowing snap-in assembly (no Assembly Bench). Then printers and electrical machines.
- **Rooms** are one standard size (special rooms bigger); **hallways** are room-sized.

## Still open (no rush)
- Wave-defense party size; repair cost per durability step.
- What each specialized room adds; how big special rooms are; hallway shapes and limits.

## Status language
**Planned**, **Implemented**, **Offline-tested**, **Studio-tested**, **Player-tested** are different things. A passing offline test is not a Studio test.
