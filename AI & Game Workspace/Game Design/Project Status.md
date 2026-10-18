---
title: Project Status
date: 2026-10-18
tags: [status]
---

# Project Status

What exists in the game today and how well it's been checked. Last reviewed **2026-10-18** (Claude, against the game repo).

- Game code: `lukb655/ROBLOXGAME101226`, **`main` = `9909a48`** (PR #3, 2026-10-18).
- Open branch: `feature/bench-mill-models` (task 5a: Blender build script + exported models, `a813b33`) — not merged; models not yet imported into Studio.
- Offline logic tests: **115 / 115** on `main`.
- Old branches (`milestone/*`, `feature/economy-core`, `feature/inventory-economy`, `fix/shutdown-save`, …) are all merged or superseded — safe to delete on GitHub.

Status words: **Planned** · **Implemented** (code exists) · **Offline-tested** · **Studio-tested** (by Luke unless noted) · **Player-tested** (someone new played it).

## On `main`
| System | Status | Notes |
|---|---|---|
| Build / placement / plots / save (session lock, quick save, migrations) | Studio-tested | One save per player today — becomes save slots in Phase B. |
| Plots in a ring + **garage workshop** per plot (roof fades while inside) | Studio-tested | Task 3, PR #2. Sizes are placeholders. |
| Inventory: individual items, 24 slots, stack 4, rarity | Studio-tested | |
| Cells, starter grant 1000 Cells + Generator / Bench Mill / E-Forge blueprints | Studio-tested | Task 2, PR #1. The Bench Mill blueprint has nothing to place until task 5b. |
| Blueprints for every machine, Move, Destroy (refunds materials) | Studio-tested | |
| Power: Generators (gas, hold to refuel), facility supply vs demand | Studio-tested | No Electricity screen yet. |
| E-Forge: Scrap Metal → Metal Billet (`ForgeBillet`) | Studio-tested | Simple panel; heat-treat tab later. |
| CNC Mill ("Kestrel VM-1 CNC"): Metal Billet → Mk1 Receiver, Materials / Parts screen with locked entries | Studio-tested | Becomes the automation tier later. |
| Rugged Terminal: Mail (contracts + finished history, empty-inbox state), Market (Materials / blueprints / Sell) | Studio-tested | UI kept as is for now. |
| Contracts, contract tracker (≤ 3, right side), unlocks, temporary intro chain | Studio-tested | Phase C: one tracked contract, upper right; contracts move behind the tutorial in Phase B. |
| Side bar (Build, Inventory, Contracts, Robux Shop placeholder) | Studio-tested | Phase C: down to Inventory + Build with new icons; Shop moves to the settings menu; power + gear go in a top-center bar. |
| Studio-only Dev panel (kits, reset contracts) | Studio-tested | |
| `MachiningRules` + data (`MachiningTools`, `Templates` T-01, `MachiningConfig`), Scrapped Part item | Offline-tested | Logic only; nothing in the game calls it until task 5b. |
| Placeholder placeables: Workbench, FDM Printer, Material Bin, Parts Shelf | Implemented | Older placeholders; will be replaced by real machines and rooms. |

## In progress
| Work | Status |
|---|---|
| **5a** Bench Mill, Mk1 Receiver, Metal Billet, Scrapped Part models | Built + exported to `C:\Users\mlj25\Documents\GRIDFALL\Models` — **Luke imports into Studio next** |
| **5b** `MachiningService` + Bench Mill placeable | Planned |
| **5c** Bench Mill 3D view, controls, HUD, finish reveal | Planned |

## Not started (designed)
Front door screens + save slots + tutorial, HUD refresh, Electricity screen, Assembly Bench, wave defense, test range, rooms, forklift + trucks, more products — see [[AI & Game Workspace/Game Design/Roadmap]].

## Known issues / risks
- Server clocks can differ by seconds between servers; a timed job may finish slightly early/late after a server hop.
- A save over 5000 items refuses to load (by design: never truncates).
- Some sounds are free Creator Store clips; if one is blocked a built-in sound plays.
- The carved billet (task 5c) needs Game Settings › Security › allow runtime mesh editing, or it won't work in the published game.
- `C:\Dev\gridfall\assets\gridfall_parts.blend` sits untracked in the game folder — keep it in the repo or move it out.

Related: [[AI & Game Workspace/Game Design/Roadmap]] · [[AI & Game Workspace/Game Design/Test Plans]] · [[AI & Game Workspace/Roblox Data/Data & Systems Index]]
