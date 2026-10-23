---
title: Project Status
date: 2026-10-20
tags: [status]
---

# Project Status

What exists in the game today and how well it's been checked. Last reviewed **2026-10-20** (Claude, against the game repo).

- Game code: `lukb655/ROBLOXGAME101226`, **`main` at PR #18** (`daaa90f`, 2026-10-20): #16 Act 1 story contracts, #17 player menu tabs, #18 smaller plot. Earlier: PR #11 (`4b888ec`, save slots, 2026-10-19). PR #10 start screen. PR #9 fixed CLAUDE.md. Before that `c28f025` (PR #8, 2026-10-18). Tasks 5a, 5b, 5c, mill sounds v2 and the **Rojo switch** are all merged.
- Scripts load into Studio with **Script Sync** (since 2026-10-20; Rojo files removed 2026-10-21, tag `last-rojo` keeps the last Rojo `main`). LocalScripts end in `.local.luau`, the server entry is `Main.legacy.luau`. Everything is on `main`; `git pull` in `C:\Dev\gridfall` brings Claude's changes into Studio.
- **Open branches (game):** `feat/hud-refresh` — C1 HUD layout (2026-10-20), built in the old rounded look; restyle to A+ (C2) before merging. `docs/art-direction-pointer` — obsolete (pointed to the reverted art pass); safe to delete.
- Old feature branches were deleted on GitHub on 2026-10-18 after they merged (nothing was lost; `main` has all of it).
- Offline logic tests: 172 / 172 on the combined B3.2–B5 build (run inside Studio, 2026-10-20).

Status words: **Planned** · **Implemented** (code exists) · **Offline-tested** · **Studio-tested** (by Luke unless noted) · **Player-tested** (someone new played it).

## On `main`
| System | Status | Notes |
|---|---|---|
| Build / placement / plots / save (session lock, migrations) | Studio-tested | |
| **Save slots (B2):** 3 slots in DataStore `GridfallSlots_v1`; Load / New / Save / Delete (red CONFIRM for Delete); autosave every 5 min, 2 s after a placement, on leave; old single save copied into slot 1 (old store `GridfallPlayer_v1` only read, kept as backup); "Saves" side-bar button (M / D-pad ←); Shop tab placeholder | Studio-tested | PR #11. `SaveSlots` (pure), `PlayerData`, `SaveService`, `Client/SaveMenu`. Offline tests not run. |
| Plots in a ring + **garage workshop** per plot (roof fades while inside) | Studio-tested | Task 3, PR #2. **B5 (PR #18):** plot 16 × 16 cells (64 studs), ring radius 160, garage scaled; old saves' machines past the edge carried inside on load (`BuildRules.fitToPlot`). Luke playtested 2026-10-20. |
| Inventory: individual items, 24 slots, stack 4, rarity | Studio-tested | |
| Cells, starter grant 1000 Cells + Generator / Bench Mill / E-Forge blueprints | Studio-tested | Task 2, PR #1. The Bench Mill blueprint has nothing to place until task 5b. |
| Blueprints for every machine, Move, Destroy (refunds materials) | Studio-tested | |
| Power: Generators (gas, hold to refuel), facility supply vs demand | Studio-tested | No Electricity screen yet. |
| E-Forge: Scrap Metal → Metal Billet (`ForgeBillet`) | Studio-tested | Simple panel; heat-treat tab later. |
| CNC Mill ("Kestrel VM-1 CNC"): Metal Billet → Mk1 Receiver, Materials / Parts screen with locked entries | Studio-tested | Becomes the automation tier later. |
| Rugged Terminal: Mail (contracts + finished history, empty-inbox state), Market (Materials / blueprints / Sell) | Studio-tested | UI kept as is for now. |
| Contracts, contract tracker (≤ 3, right side), unlocks; **Act 1 story contracts** First Cut → Rotor Mount (drawing T-02, repairs Merv) → Mk1 Receiver, one at a time, Merv's story card | Studio-tested | B3.2, PR #16, Luke playtested 2026-10-20. Intro chain retired. Phase C: one tracked contract, upper right. |
| **Player menu (B4):** tabs SAVES · STATS · INFO · SETTINGS · SHOP; per-workshop stats (`StatsRules`); how-to pages (`Data/HowTo`); settings (master volume, menu beeps, Merv's voice, look speed, control tips) once per player in the slots binder; start-screen SETTINGS | Studio-tested | PR #17, Luke playtested 2026-10-20. Not yet: UI scale, waves survived. |
| Side bar (Build, Inventory, Contracts, Robux Shop placeholder, Saves) | Studio-tested | Phase C: down to Inventory + Build with new icons; Shop moves to the settings menu; power + gear go in a top-center bar. |
| Studio-only Dev panel (kits, reset contracts) | Studio-tested | |
| `MachiningRules` + data (`MachiningTools`, `Templates` T-01, `MachiningConfig`), Scrapped Part item | Offline-tested | Logic only; nothing in the game calls it until task 5b. |
| Placeholder placeables: Workbench, FDM Printer, Material Bin, Parts Shelf | Implemented | Older placeholders; will be replaced by real machines and rooms. |

## In progress
| Work | Status |
|---|---|
| **5a–5c** Bench Mill models, `MachiningService` + placeable, 3D view, picker, pause menu, finish reveal, mill sounds v2 | Merged; Luke playtested ("pretty fun", Phase A gate passed). The table above still needs a full re-review. |
| **D1a** Drill Press 3D view, preview only (`DrillPressModel`, `DrillRig`, `DrillPressController`, `OpenDrillPress`; dev-panel blueprint) | Branch `d1-drill-press-3d-view`, not merged; Luke to playtest. Next: depth cut engine, receiver hole drawing, blueprint + contract. |
| Rojo switch | Retired 2026-10-20 (back to Script Sync); Rojo files removed 2026-10-21 |
| **B1** Loading screen (`ReplicatedFirst/LoadingScreen`) + start screen (`Client/StartScreen`: PLAY / SETTINGS placeholder / UPDATES from `Data/Updates`) | Merged (PR #10, 2026-10-19); Luke playtested ("front door works"). PLAY now opens the save-slot menu (B2). |
| **B3** Popup tutorial: 11 steps (`Data/Tutorial`), server-checked (`TutorialRules`, `TutorialService`), card + arrow (`Client/TutorialController`); contracts hidden until FINISH / Skip; pre-B3 saves count as finished | Merged (PR #12, 2026-10-19); Luke playtested OK. Offline tests written, not run. |
| **B3.1 Merv** runs the tutorial: Luke's Blender model (`ServerStorage.Models.Merv`, copied to `ReplicatedStorage.ClientModels` by Main; parts placeholder as fallback), scale 0.6; follows you, flies to each step's machine, hides in machine views (`Client/Merv`, `Client/MervRig`, `Data/Merv`); speech panel with live portrait, typed lines + chirps, rare glitch | Merged (PR #13, 2026-10-19); Studio-tested by Luke ("everything looks good and Merv functions well"). Only you see your own Merv (local). |
| **Palette B "Steel Town"** (charcoal / weathered steel / rust / cream + orange) in `Theme.luau`, loading screen, garage, Terminal, machine placeholders, Blender palette | Merged (PR #15, 2026-10-19) on Luke's say-so; not separately playtested. Bench Mill FBX still olive until re-exported. |

## Not started (designed)
Phase D First Gun (Drill Press, Lathe, FDM Printer, Assembly Bench → Mk1 rifle), then the weapon line, forklift + trucks, hub map + raids, automation, rooms, more products — see [[AI & Game Workspace/Game Design/Roadmap]].

## Known issues / risks
- Server clocks can differ by seconds between servers; a timed job may finish slightly early/late after a server hop.
- A save over 5000 items refuses to load (by design: never truncates).
- Some sounds are free Creator Store clips; if one is blocked a built-in sound plays.
- The carved billet (task 5c) needs Game Settings › Security › allow runtime mesh editing, or it won't work in the published game.
- `C:\Dev\gridfall\assets\gridfall_parts.blend` sits untracked in the game folder — keep it in the repo or move it out.

Related: [[AI & Game Workspace/Game Design/Roadmap]] · [[AI & Game Workspace/Game Design/Test Plans]] · [[AI & Game Workspace/Roblox Data/Data & Systems Index]]
