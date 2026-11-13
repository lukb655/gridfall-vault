---
title: Project Status
date: 2026-10-21
tags: [status]
---

# Project Status

What exists in the game today and how well it's been checked. **Rewritten 2026-10-21** (Claude, full audit against the game repo). Every commit since then: [[AI & Game Workspace/Changelog]]. What's next: [[AI & Game Workspace/Game Design/Roadmap]].

- Game code: `lukb655/ROBLOXGAME101226`, everything on **`main`**. The old branches still on GitHub (8 in the game repo, 24 in the vault) hold nothing `main` needs — they're safe to delete.
- Scripts reach Studio with **Script Sync**: Claude commits to `main` → `git pull` in `C:\Dev\gridfall` → Studio loads them. Rojo is retired.
- **Offline logic tests: 190 / 190 pass** (`bash tools/test.sh`, 2026-10-22). They cover the pure modules only — they are not a Studio test.

Status words: **Planned** · **Implemented** (code exists) · **Offline-tested** · **Studio-tested** (by Luke unless noted) · **Player-tested** (someone new played it).

## Fixed in the 2026-10-21 audit
- **Luke's last HUD pass was missing from `main`** (compact vertical power gauge, drawn D-pad tips, contract card in the top-right corner + a Settings toggle, and the `HudKit` fix that stopped side buttons spilling out of their frames). It had been pushed to a branch after that branch merged. Restored. → *Luke: quick HUD look in Studio.*
- **The Drill Press preview (D1a) was only on a branch.** Now on `main`.
- **Build menu** listed four placeholder boxes (Workbench, FDM Printer, Material Bin, Parts Shelf) that were free and did nothing. Removed from the menu; saves that placed one still load.
- CNC screen's "coming soon" cards teased parts from the old direction; now the first-gun parts.
- Removed: `InventoryDebug` (Studio print-out from before the inventory screen), stray `assets/Untitled.blend`. Comments pointing at old file names and the old GSD fixed.
- New `tools/test.sh` runs the offline tests anywhere (downloads the Luau CLI once).

## On `main`
| System | Status | Notes |
|---|---|---|
| **Blueprints are the build menu** (2026-10-22): Inventory → blueprint → **Place**; **Reorganize Shop** moves / removes (blueprint comes back); Terminal Blueprint (can't be destroyed, re-given on join if missing); CNC locked | Offline-tested | No Build side button or item bar any more. Studio checklist: [[AI & Game Workspace/Game Design/Test Plans]] → Blueprint build menu. |
| Plots in a ring, garage workshop, 16 × 16 cells; build / move / destroy with blueprints; session-locked saves with migrations | Studio-tested | Old saves' out-of-bounds machines are carried inside on load. |
| 3 save slots + autosave (5 min, after placing, on leave) | Studio-tested | DataStore `GridfallSlots_v1`; old `GridfallPlayer_v1` kept read-only. |
| Inventory (24 slots, stack 4, rarity), Cells, starter kit (1000 Cells + Generator / Bench Mill / E-Forge blueprints + Terminal) | Studio-tested | |
| Power: Generators (gas, hold to refuel), supply vs demand | Studio-tested | HUD gauge shows free kW. No Battery in the launch game (after launch). |
| E-Forge: Scrap Metal → Metal Billet | Studio-tested | Simple panel. |
| **Bench Mill** — 3D view, carved billet, drawing picker, pause menu, finish reveal, sounds | Studio-tested | Phase A gate passed. Drawings T-01 Mk1 Receiver, T-02 Rotor Mount. |
| CNC Mill ("Kestrel VM-1"): Metal Billet → Mk1 Receiver | Studio-tested | Hidden from players until automation (after launch); D1e checked (guard test). |
| Rugged Terminal: Mail (contracts + history), Market (buy, blueprints, sell) | Studio-tested | |
| Act 1 story contracts: First Cut → Rotor Mount (repairs Merv) → Mk1 Receiver | Studio-tested | Rewards TBD. |
| Loading screen, start screen (PLAY / SETTINGS / UPDATES) | Studio-tested | Not yet restyled to A+ (Roadmap L7). |
| Merv's tutorial (11 server-checked steps), Merv model, speech panel | Studio-tested | Only you see your Merv. |
| Player menu: SAVES · STATS · INFO · SETTINGS · SHOP (placeholder) | Studio-tested | Not yet restyled to A+ (Roadmap L7). |
| HUD A+ "Stencil Plate": side bar (Inventory + Build), multi-bar (power gauge, Cells, gear), contract card | Studio-tested before the restore | Square corners until the 3 sprite ids are in `Theme.SPRITES` (Roadmap L6). |
| **Drill Press (D1a–c)** — code-built model, vise, spindle, quill feed, hole marks, depth stop; scored server job (T-03: 1 Mk1 Receiver → Drilled Mk1 Receiver or Scrapped Part) with the Bench Mill's finish reveal | **Studio-tested** (Luke, 2026-11-03) | Blueprint arrives attached to Rosie's "Drill Press" mail; deliver 2 → 400 Cells, sells for 200 (D1d done). Bugs found: D1f (HUD showed the last slot's Cells — fixed 2026-11-03, waiting on Luke), D1g (placement facing — fixed 2026-11-03, waiting on Luke). |
| **Item stat cards (D2a1–2)** — every hand-made part keeps a log of each machine step (machine, drawing, score, rarity, rarity added), saved on the item; **Stat card** in the backpack shows it. Drilling lifts rarity at most 2 ranks. | **Studio-tested** (Luke, 2026-11-08) |  |
| **Item types, chip slots, Market layout (D3a)** — spec only: 4 item types + icons, 1 chip slot per machine (installed at the machine), 3-column Market with lock reasons and "For my machines" | **Specced** (D3a) · **data done** (D3b: `Items.categories` + `categoryOrder`, every drawing tagged `PartDrawing`; offline-tested) · **Studio-tested** (Luke, 2026-11-07) | D3 done. |
| **Machine chip slots (D3c)** — every machine (E-Forge, Bench Mill, Drill Press, CNC) has one chip slot behind a **Chips** prompt; install / swap / take out, saved on the placed machine, given back when the machine is removed; recipes and drawings with `needsChip` load only with that chip (`ChipRules`, `ChipService`, `ChipController`) | **Studio-tested** (Luke, 2026-11-07) | Install/swap with a real chip gets checked in the D4 playtest (D4b adds the first chip). |
| **Tutorial card centred (2026-11-07)** — Merv's card pops up mid-screen, bigger; OK (A / Select / Enter) puts a goal step's card away; the step shows on the HUD contract card ("TUTORIAL n / total", objective + controls) until done; skip = hold X | **Studio-tested** (Luke, 2026-11-07) | |
| **Mail simplified (2026-11-07)** — full screen, INBOX / OLD MAIL tabs (LB / RB), bigger subjects and headings, DELIVER + CLAIM side by side inside the screen; letters (nothing to deliver) show only CLAIM | **Studio-tested** (Luke, 2026-11-07) | |
| **Controller glyph standard (G1)** — one module (`ControlTip`) draws every glyph: round glossy A/B/X/Y, D-pad cross with lit arms, dark pills (LB/RB/LT/RT/LS/RS/View/Menu), cream key caps; hint lines use `{A}`-style tokens | **Done** | G playtest passed 2026-11-07. |
| **Button kit (G2)** — one glossy button (`HudKit.button`): gloss, bevel, hover / press / selected, control glyph on the left; E-Forge, Chips, Drill Press and Bench Mill (picker, pause menu, finish card, touch buttons) use it | **Done** | G playtest passed 2026-11-07. |
| **Kit everywhere (G3)** — Terminal, Inventory, Start screen, Settings, Info, tutorial card on the G2 button; leftover text hints (Build, Inventory, Stat card, Chips, Terminal, CNC) drawn as glyphs | **Done** | G playtest passed 2026-11-07. Inventory now opens from a backpack tile on the top bar. |
| **Icons: Metal Billet + Round Stock** — flat-shaded PNGs in the scrap icon's style (`assets/icons/MachinedMetal.png`, `RoundStock.png`) | **Uploaded** (ids in `Items.luau`, 2026-11-07) | |
| **Terminal Market rework (D3d)** — full-width 3 columns: Buy/Sell, categories (empty ones dimmed), item list with icons, rarity stripe and lock reasons ("Unlocks from: …"), details with a spinning 3D view (materials/parts), Used by, quantity stepper (buy up to 10 at once); Materials + Blueprints pinned on top, categories hidden until something in them is unlocked (filter button and Scrap x4 offer removed 2026-11-07); drawings show OWNED/locked, story blueprints "Arrives in Mail" (`MarketRules`, `TerminalController`) | **Studio-tested** (Luke, 2026-11-07) | Not yet: Sell-side stat card (sells lowest rarity first, so it lists held rarities instead); 3D views are code-built stand-ins. |
| **E-Forge Round Stock (D4a–b)** — `ForgeRoundStock` (2 Scrap → 1 Round Stock, 30 s, Rare) loads only with the **Round Die Chip** installed; chip arrives attached to its own letter **"Upgrade Chips"** (claiming finishes it); story contract **"Round Stock"** (2 → 300 Cells) | **Studio-tested** (Luke, 2026-11-07) | Lathe blueprint reward in D5d. |
| **Lathe turn engine (D5b)** — `LatheRules`: bar = 40 slices of radius cells, T-04 Mk1 Barrel profile; mill accuracy / overcut (limit 8) / time scoring, surface finish from the last pass (chatter if fast or jerky); server checks speed, bounds, spindle | **Studio-tested** (Luke, 2026-11-08) | `Mk1Barrel` item + contract in D5d. |
| **Lathe machine + server (D5c-1)** — `Lathe` placeable (2 × 1, 6 kW) from `LatheBlueprint`, code-built model (bed, chuck, tailstock, carriage + cross slide), server session on `LatheRules`, `Mk1Barrel` item; Dev robot turns T-04 | **Studio-tested** (Luke, 2026-11-08) | Player view in D5c-2. |
| **Lathe 3D view (D5c-2)** — `LatheController` + `LatheRig`: side camera, sliced spinning bar from the server snapshot, profile line (green on the line, red under), carriage + cross slide on the left stick / WASD / mouse, spindle, fine feed, chatter rings, pause / finish reveal with the barrel's score card | **Studio-tested** (Luke, 2026-11-08) | Tuning pass done 2026-11-08: shared top stat row on all machines (`MachineStats`), tool drawn to touch the metal, finer stick, previewing guide line, high-contrast tool. |
| **Barrel Run (D5d)** — "Round Stock" pays the Lathe Blueprint (older saves: CLAIM on the finished letter in Mail, once); story contract "Barrel Run" (1 Mk1 Barrel → 450 Cells); Mk1 Barrel sells for 220; Merv's line | **Studio-tested** (2026-11-12) | FDM Printer blueprint + Print Files joined the reward in D6d. |
| **FDM Printer spec (D6a)** — slicer screen; orientation / infill / speed with hints; score 40/30/30, perfect = Legendary; 45–90 s print; catchable faults; 4 kW | **Specced** (Luke, 2026-11-08) | D6b rules next. D6c (screen + faults) may split in two. |
| **Print rules (D6b)** — `PrintRules` + `PrintConfig`; print jobs on `MachineJobs` (settings → time / score / rarity, pause, cancel, fault save / miss) | **Offline-tested** (2026-11-08) | No Printer in game yet: D6c builds it and wires the remotes; D6d adds the Print Files. |
| **Printer machine + server (D6c-1)** — `Printer` placeable from `PrinterBlueprint`, code-built model with the growing print, slicer monitor text, print remotes, Fix fault prompt, prints pause on leave | **Studio-tested** (2026-11-12) | Full loop passed with D6c-2 / D6d. Luke: UI and models look bad — Parking lot, Phase 5. |
| **Slicer panel (D6c-2)** — `PrinterController`: 3D bed preview + orbit, hint arc / band, speed zones after first print, time + risk (`PreviewPrint`), best score (`printBest`), Print / Pause / Resume / Cancel / Collect, fault banner with countdown | **Studio-tested** (2026-11-12) | Full print loop passed. Slicer panel looks bad (Luke) — Parking lot, Phase 5. |
| **Print Files + Printed Furniture (D6d)** — `NylonFilament` (Market 15), Print Files for Mk1 Magazine / Grip / Stock (recipe lock `needsFile`), "Barrel Run" pays the Printer Blueprint + 3 Print Files (late CLAIM for older saves), contract "Printed Furniture" (one of each → 600 Cells + Assembly Bench Blueprint), sell prices 90 / 90 / 110 | **Studio-tested** (2026-11-12) | Buy filament → print all three parts → deliver "Printed Furniture" works. Assembly Bench Blueprint can't be placed until D7. |
| **Look-at interactions spec (LA1)** — every machine: part → action, status lines, name decals, one key (E / X / tap), front chip box + Chips in hands-on view, Terminal included | **Specced** (Luke, 2026-11-08) | LA2 builds the system on the Printer, E-Forge, Generator. |
| **Look-at prompts (LA2a)** — aim at a part → outline + brackets + one cream prompt plate; on the FDM Printer (screen = Use, drawer = Chips, head = Fix fault); one key E / X / tap (Chips = a press); name decal | **Studio-tested** (Luke, 2026-11-08) | LA2b: E-Forge + Generator. |
| **Look-at prompts on E-Forge + Generator (LA2b)** — E-Forge control strip = Use, chip box = Chips; Generator gas tank = Hold to Refuel; name decals | **Studio-tested** (2026-11-12) | LA2c: Generator Start / Stop. |
| **Generator Start / Stop (LA2c)** — control panel look-at prompt: Stop keeps the gas (saved, no burn), machines lose power; Start resumes; refused while machines run on it; refuel while stopped stays stopped | **Studio-tested** (2026-11-12) | LA3a done; LA3b done. |
| **Look-at prompts on Bench Mill, Drill Press, Lathe, Terminal (LA3a)** — Operate on saddle / feed handle / carriage, Log in on the screen, front chip box = Chips, name stencils, status lines | **Studio-tested** (Luke, 2026-11-08) | Chip boxes need a Blender redesign per machine (W4). |
| **Chips inside the hands-on views (LA3b)** — CHIPS row in the Bench Mill / Drill Press / Lathe pause menu opens the Chips panel over the paused cut; B returns to the cut | **Studio-tested** (2026-11-12) | Code-built chip boxes are uneven placeholders: redesign each in Blender with its machine (W4). |
| **Assembly Bench spec (D7a)** — fixed three-quarter camera, two trays, receiver first then free order, left stick move / right stick rotate / A snap, free retries (last snap counts); fit per slot → assembly score (mill bands); rifle rarity = weighted average of parts (barrel + receiver ×2) ± 1 for a Legendary / Common assembly; rifle entry keeps every part's full entry (`parts`, `fits`, `wear`); repair = pull one worn part (returns as-is), snap a fresh one, re-score | **Specced** (Luke, 2026-11-12) | D7b `AssemblyRules` next. `ItemHistory` gains an optional `kind` field in D7b. |
| **Assembly rules (D7b)** — `AssemblyRules` + `AssemblyConfig`: slot per part (module weight 0), receiver first, loose snap tolerance (0.6 stud / 25°) → fit per slot → assembly score (mean of five fits, mill bands, time weighs 0), rifle rarity (weighted ranks ± nudge), five stats (rarity base × 0.95–1.05), bench session (snap / unsnap / finish / abandon), durability word and repair-by-swap rescoring; `ItemHistory` steps take an optional `kind` | **Offline-tested** (2026-11-12) | 12 tests; save-safety check passed in Studio 2026-11-12. No bench in game yet: D7c-1 builds it, the remotes and the Dev kit; D7d adds the `Mk1Rifle` + `FireControlModule` items. |
| **Assembly Bench machine + server (D7c-1)** — `AssemblyBench` placeable (2 × 1, no power) from `AssemblyBenchBlueprint`, code-built bench (`AssemblyBenchModel`: cradle, metal tray, prints tray), `AssemblyService` session on `AssemblyRules` (remotes Get / Snap / Unsnap / Finish / Abandon, owner + uid + pose + cooldown checks, parts stay in the backpack until Finish), plain `FireControlModule` + `Mk1Rifle` rows, `InventoryCore` keeps `parts` / `fits` / `wear` / `stats` / `score` / `assemblyRarity` / `time`; Dev kits: bench blueprint, one of each part, bench robot perfect / sloppy / abandon | **Offline-tested** (2026-11-12) | 4 new tests (284). No bench view yet: Operate does nothing until D7c-2. Rifle sits under Weapon Parts until D7d. |
| Studio-only Dev panel (kits, mill robot, reset contracts / tutorial) | Studio-tested | |

## Parked in data (kept so saves load; not in the game)
- Items `RefinedMetal`, `FrameHousing`, `GripAssembly`, `SightingModule`, `ControlModule`, `PolymerComposite`, `ElectronicComponents` — old-direction ids. Never reuse them for something else; the Printer uses a new item, `NylonFilament` (D6d).
- Placeables `Workbench`, `MaterialBin`, `Shelf` (and `Printer` until D6 turns it into the real FDM Printer).

## Known issues / risks
- **Runtime mesh editing** must be allowed in Game Settings › Security or the carved billet won't work in a published game.
- Server clocks differ by seconds between servers; a timed job may finish slightly early/late after a server hop.
- A save over 5000 items refuses to load (by design, never truncates).
- Some sounds are free Creator Store clips; if one is blocked a built-in sound plays.

Related: [[AI & Game Workspace/Game Design/Roadmap]] · [[AI & Game Workspace/Game Design/Test Plans]] · [[AI & Game Workspace/Roblox Data/Data & Systems Index]]
