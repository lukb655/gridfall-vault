---
title: First Gun Spec
date: 2026-10-22
tags: [design, phase-1, machines]
aliases: [Phase D spec, Phase 1 spec, Mk1 rifle, Drill Press spec, Lathe spec, Printer spec, Assembly Bench spec, Upgrade chips, Item types]
---

# First Gun Spec (Roadmap Phase 1)

The design source for Roadmap Phase 1 (chunks D1–D7): which parts make the **Mk1 rifle**, which machine makes each one, the saved ids, the item types, upgrade chips and the Act 1 contract chain. **Rewritten 2026-10-22** from Luke's approved plan ([[Human Workspace/GRIDFALL Roadmap]]). Still locked from 2026-10-20: every machine makes a sellable part, every part goes into the rifle, story lives in the contracts. **Everything marked *proposal* waits for Luke**; ids are proposals until the chunk that adds them (then they're permanent).

ELI5: the first gun is a kit of big parts. Each new machine teaches you one or more parts. When you have them all, the Assembly Bench puts them together. The better you made each part, the better the rifle.

> [!important] Safe abstraction
> The rifle and its parts are fictional game objects with abstract stats and snap points. No real dimensions, tolerances, mechanisms or build steps. No true internals. Drawings are simple cell grids.

## Goal at launch (Luke, 2026-10-22)
Make a **Mk1 rifle with the highest stats possible**, all from how well you machined its parts. The Mk1 is the only gun at launch. This build chain is the tutorial and Act 1.

## The Mk1 rifle
| Part | Saved id (*proposal*) | Machine | Made from | Sells? |
|---|---|---|---|---|
| Mk1 Receiver | `Mk1Receiver` (exists) | Bench Mill | Metal Billet | yes |
| Drilled Mk1 Receiver (pin holes) | `DrilledMk1Receiver` | Drill Press | a Mk1 Receiver | yes, more than a blank |
| Mk1 Barrel | `Mk1Barrel` | Lathe | **Round Stock** | yes |
| Mk1 Magazine | `Mk1Magazine` | FDM Printer | **Nylon Filament** | yes |
| Mk1 Grip | `Mk1Grip` | FDM Printer | Nylon Filament | yes |
| Mk1 Stock | `Mk1Stock` | FDM Printer | Nylon Filament | yes |
| Fire-Control Module (sealed, bought; most likely never made in-game) | `FireControlModule` | Market | Cells | — |
| **Mk1 Rifle** (product) | `Mk1Rifle` | Assembly Bench | all of the above (drilled receiver, barrel, magazine, grip, stock, module) | big payout |

Later (after launch): mill **Part Drawings** for metal magazines, grips and stocks.

**Rarity and stats:** each part has its own rarity from how well it was made (stat cards, chunk D2a). The rifle's rarity and stats = parts + assembly quality (D7b). Drilling can only keep or lower a receiver's rarity. **The rifle's rarity sets how accurate its rounds are, especially under sustained fire**; which part drives which stat is locked in **K1** (proposal table: [[AI & Game Workspace/Game Design/Core Loop]] §4c), before `AssemblyRules` is written (re-ordered 2026-11-11; was F1).

**Which part drives which stat (locked K1, Luke 2026-11-11; amounts tuned in playtests):**

| Part | Machine | Drives |
|---|---|---|
| Barrel | Lathe | Accuracy (spread); surface finish → spread growth under sustained fire |
| Drilled receiver | Bench Mill + Drill Press | Reliability (wear rate, jams when Damaged) |
| Stock | FDM Printer | Stability (recoil) |
| Grip | FDM Printer | Handling (aim speed, sway) |
| Magazine | FDM Printer | Reload speed |
| Assembly | Assembly Bench | Scales everything a little; sets the rifle's rarity with the parts |

**Pay (locked K1):** sell price and order pay = base × rarity (Common ×1, Uncommon ×1.25, Rare ×1.6, Epic ×2.2, Legendary ×3; TBD). Detail: [[AI & Game Workspace/Game Design/Core Loop]] §4a–4b.

**Prices (*proposal*, tune in playtests):** a drilled receiver sells for at least 1.5× a blank; each made part sells for more than its materials; the rifle sells for more than its parts added up.

## Raw materials (E-Forge rework, D4)
The E-Forge smelts **Scrap Metal** into different raw materials. One machine, pick an output.

| Output | Saved id | Unlocked by | Used for |
|---|---|---|---|
| Metal Billet | `MetalBillet` (exists) | from the start | receivers, Bench Mill parts |
| **Round Stock** | `RoundStock` | Uncommon E-Forge upgrade chip | barrels (Lathe) |
| Wire | — | a later chip (after launch) | electrical components, more |
| Sheet | — | a later chip (after launch) | gun parts, more |

### E-Forge rework spec (D4a, locked 2026-11-07, Luke)
- **Output picker** on the E-Forge: Metal Billet · Round Stock · Wire (locked, "Coming later") · Sheet (locked, "Coming later"). A locked output shows the chip it needs.
- **Metal Billet** (`MachinedMetal`, recipe `ForgeBillet`): 2 Scrap Metal → 1, 30 s, always Rare. Unchanged, no chip needed.
- **Round Stock** (`RoundStock`, recipe `ForgeRoundStock`): 2 Scrap Metal → 1, 30 s, **always Rare** (the Lathe score sets the barrel's rarity). Needs the chip installed. Sells for 12 (same as a Billet); **not sold in the Market**, so the chip is the only way to get it.
- **Chip: Round Die Chip** (`EForgeRoundDieChip`), Upgrade Chip, **Uncommon**, fits E-Forge, unlocks `ForgeRoundStock`. Arrives attached to its own letter **"Upgrade Chips"** (`ActOneChips`, after "Drill Press"), which introduces chips; claiming it finishes the letter (Luke 2026-11-07).
- **Contract "Round Stock"**: deliver 2 Round Stock → 300 Cells + **Lathe blueprint** attached.

Luke used the name **Round Stock** (not bar stock). Printer material **Nylon Filament** (`NylonFilament`) is bought in the Market, not smelted.

## Item types (names locked 2026-10-22; icons locked D3a 2026-11-03)
Every item gets a type so players can tell them apart at a glance and the Market can sort by it. Icons are flat 2D Stencil Plate icons (cream plate, charcoal line art, rarity colour as a stripe), built in D3d.

| Type | What it does | Icon | Saved `category` (D3b) | Used up? |
|---|---|---|---|---|
| **Machine Blueprint** | Places a machine in your shop (today's blueprints) | rolled blue sheet | `Blueprint` (unchanged) | No: placing uses it, removing gives it back |
| **Part Drawing** | Lets a mill, drill press or lathe make a part (today's templates T-01…) | folded technical drawing | `PartDrawing` | No: owned for good |
| **Print File** | Lets the FDM Printer make a part | memory card | `PrintFile` | No: owned for good |
| **Upgrade Chip** | Upgrades one machine while installed; has a rarity | floppy disk, label in its rarity colour | `UpgradeChip` | No: never used up |

Other types the Market sorts by: Raw Materials (`Material`), Weapon Parts (`Component`), Ammo (and later Armor, Explosives, …). Saved item ids never change; D3b only adds the category field.

## Upgrade chips + machine inventory (locked 2026-10-22; slots locked D3a 2026-11-03)
- Machine upgrades are **floppy-disk-style chips with a rarity**. The first is **Uncommon** and unlocks Round Stock at the E-Forge.
- **One chip slot per machine** (Luke, D3a). More slots may come with later machine tiers — not in Phase 1.
- **Each chip names the machine type it fits** (an E-Forge chip only goes in an E-Forge). Wrong machine → the slot greys it out with "Fits: E-Forge".
- **No stacking:** a chip's effect counts once. A spare copy can go in a **second machine of the same type**.
- **Put in / take out at the machine** (Luke, D3a): the machine's prompt gets a **Chips** option → small panel with the slot + your backpack's chips that fit. Pick one → installed; slot full → it **swaps** (old chip back to the backpack). **Take out** → back to the backpack; backpack full → refused with "Backpack full". Controller-first: one button opens the panel, D-pad picks, A installs, X takes out.
- **Chips are never used up** and stay installed when the machine is moved (Reorganize Shop). Removing the machine returns its chip to the backpack along with the blueprint.
- **What a chip does is data** on the chip row: `fitsMachine`, plus `unlocks` (outputs or recipes the machine can now make) and later stat boosts. The server checks the installed chip every time the machine starts a job.
- **Saves** store the installed chip on the placed machine (chip uid + item id). A chip taken out mid-job: the running job finishes; the next one checks again.
- **Selling chips:** chips can't be sold in Phase 1 (a story chip sold by mistake would block Act 1). Revisit when chips drop from raids.
- Machines with no chips yet show the slot as empty with "No chips for this machine yet".

## Terminal Market (direction locked 2026-10-22; full layout specced in D3a → [[AI & Game Workspace/Game Design/UI & Screens]] §7)
- **Category list on the left:** Raw Materials · Weapon Parts · Ammo · Machine Blueprints · Part Drawings · Print Files · Upgrade Chips. A new item type later = a new category, no redesign.
- **Item list with icons** on the right: icon, name, rarity colour, price, 🔒 "Unlocks from: <contract>" when locked.
- **Details panel:** what it does, which machine uses it, stat card for parts. **Raw materials and components get a slowly spinning 3D view** (a ViewportFrame); prints, blueprints, drawings and chips show their icon.
- **Buy and Sell** use the same categories. **"For my machines"** filter shows only what your placed machines can use.
- Terminal apps: Mail, Market; a **Library** (owned drawings, files, chips) later if needed.

## Machines
| Machine | Saved id | Engine | Footprint | Power (TBD) | Built on |
|---|---|---|---|---|---|
| Drill Press | `DrillPress` (exists) | Cut — depth | 1 × 1 | 3 kW | `MachiningRules` + `MachiningService` (`handsOn.view = "drill"`) |
| E-Forge (rework) | `Furnace` (exists; key kept for old saves) | Process | 2 × 2 | 10 kW (as now) | existing `ForgeBillet` recipe + new recipes, an output picker gated by chips |
| Lathe | `Lathe` | Cut — round | 2 × 1 | 6 kW | same, `view = "lathe"` |
| FDM Printer | `Printer` (placeholder id, reused) | Process | 1 × 1 | 4 kW while printing | `MachineJobs` recipes + settings |
| Assembly Bench | `AssemblyBench` | Bench | 2 × 1 | none | new `AssemblyRules` |

- **No Battery in the launch game** (after launch unless Luke decides it's needed). The Printer's power draw must work with Generators alone.
- **CNC Mill hidden** until automation (after launch).
- Every machine is code-built first (like the Drill Press), so nothing waits on Blender. A Blender model named the same as `handsOn.model` (or `Printer` for the FDM Printer) in `ServerStorage.Models` replaces it later — planned for the Lathe, FDM Printer and Assembly Bench and the rest (Roadmap W4, Luke 2026-11-08).
- The garage holds exactly one of each launch machine (Roadmap M1/M2).

### Drill Press (D1)
- Built (D1a, preview): camera on the vise; **left stick** slides the vise, **A** spindle on/off, **RT** feed — how far you squeeze is how deep; vise locks while the bit is down; laser cross; depth gauge in thirds.
- D1b–c: drawing **T-03** marks hole spots and a target depth (1–3 thirds) on the receiver. Score = how close each hole is to its spot + right depth − holes in the wrong place. Too far off or too deep → warning, then Scrapped Part. Detail: [[AI & Game Workspace/Game Design/Drill Press Spec]].
- *Questions for Luke after the D1a playtest:* does the trigger-depth feel right? Should the vise move freely or snap to the drawing's hole spots (easier)?

### Lathe (D5) — specced D5a (2026-11-07, Luke)
Input **Round Stock** (Rare) → **Mk1 Barrel** (drawing **T-04**). Numbers are starting values (*TBD*, tuned in the D5 playtest).
- **Camera:** side view, square on to the bar, the chuck on the left and the tailstock on the right; the tool post comes in from the front (bottom of the screen). Right stick / right mouse orbits a little (±30°) and snaps back, like the mill. The drawing's profile line glows over the bar.
- **Controls (left stick, both axes):** left / right moves the **carriage** along the bar; up / down moves the **tool in / out** (in = cuts deeper). Mouse: the tool follows the mouse while left button is held; WASD also works. **A** spindle on/off (the bar only cuts while it spins), **LT** hold = fine feed (slow), **Start/Menu** pause (Finish / Abandon), same as the mill. Touch: drag pad left, spindle + Finish buttons right.
- **The profile drawing (T-04):** the bar is a row of **slices** along its length (Mk1 barrel: **40 slices**); each slice has a start radius (the stock) and a **target radius** from the drawing (the barrel's steps and taper). You cut each slice down to its line. Data shape: `Templates` row with `kind = "lathe"`, `slices = { targetRadius… }`, `stockRadius`, `overcutLimit`, `par`. Same Part Drawing category as T-01…T-03.
- **Clean = mill rules + surface finish (Luke):**
  - **Accuracy (40)**, **Overcuts (25)**, **Time (10)**: exactly the Bench Mill's formulas ([[AI & Game Workspace/Game Design/Bench Mill Spec]] §3), per slice instead of per cell. Under 90 % of slices at their line → scrapped on Finish; overcuts at the limit (**Mk1 barrel: 8**) → ruined.
  - **Surface finish (25):** what counts is the **last pass over each slice**: a slice finished at a steady feed (≤ the clean speed, no sudden stick jumps) is *smooth*; a fast or jerky last pass leaves **chatter** — visible dark rings on the barrel and in the reveal. Finish points = smooth slices / slices cut. You can fix chatter with another slow skim pass, if there's material left above the line.
  - Rarity bands as the mill. The barrel's **stat card** row: LATHE · T-04 · score · rarity change.
- **Feed:** rapid up to 10 slices/s (spindle off, tool clear), cutting up to 8, **clean ≤ 5**, fine feed caps at 2.5 — the mill's numbers.
- **Server authority:** the server owns the session and checks every move (speed, bounds, spindle on), same as the Bench Mill (`MachiningRules` pattern); the client only draws.

### FDM Printer (D6) — specced D6a (2026-11-08, Luke)
Input **Nylon Filament** (Common, bought in the Market) → **Mk1 Magazine / Grip / Stock**. Its recipes are **Print Files** (one per part, owned for good). Numbers are starting values (*TBD*, tuned in the D6 playtest).
- **Slicer screen:** a code-built monitor on an arm, bolted to the printer (like a small Terminal). Interact with it to open the **slicer panel**: a 3D preview (ViewportFrame) of the part sitting on the print bed, plus three settings. Right stick / right mouse orbits the preview. Uses the existing machine-panel style (`MillUiKit` / `HudKit`).
- **Three settings (all hands-on, all with hints):**
  - **Orientation** — the part **tips up off the bed** (0° lying flat, 90° standing on end; Luke 2026-11-08 — not a flat spin) through a full **360°** in **5° steps** (hold **LT** for **1° steps**). The Print File shows a **hint arc** (a glowing ±20° band) where the best angle lies; the exact best angle is hidden — trial and error finds it.
  - **Infill** — slider **0–100 %**, with a hint band (e.g. "40–60 %"). Exact best value hidden.
  - **Speed** — slider (**Slow → Insane**). Three zones per Print File: **clean** (up to the best speed: no penalty), **pushed** (a bit too fast: costs points, roughly one rarity step), **too fast** (very high fault chance — likely a Scrapped Part). The bar is coloured by zone only after you've printed that part once.
  - Controls: **D-pad up/down** (or Tab / click) picks a setting, **left stick / D-pad left-right** (or drag / A-D) changes it, **A Print**, **B close**. Touch: tap a setting, drag its slider, PRINT button.
  - The panel shows **estimated time**, **fault risk** (Low / Med / High) and your **best score so far** for that Print File, so trial and error is trackable.
- **Score (0–100) → rarity, same bands as the Bench Mill:** **Orientation 40** (full points within 1° of the best angle, falling to 0 at 45° off), **Infill 30** (full within ±2 % of best, 0 at ±30 %), **Speed 30** (full in the clean zone, falls off through *pushed*, 0 in *too fast*). Only a **perfect combo of all three → Legendary**.
- **Timed print you can watch:** the part builds up **layer by layer** on the bed (and on the screen). Time **45–90 s**: more infill = longer, faster speed = shorter (magazine shortest, stock longest). You can walk away and use other machines.
- **Pause / Cancel:** pause holds the print (no power drawn). Cancel gives the filament back.
- **Faults:** each print may throw **one fault** (layer shift / spaghetti) partway through. Chance grows with worse presets: speed in the pushed / too-fast zone and orientation far off the best angle (base chance small at good settings, ~TBD). A fault flashes the printer light + screen + a HUD prompt; press **A at the printer** (or the screen's SAVE button) **within 5 s** → saved (small quality cost, a few seconds added). Missed → the print fails → **Scrapped Part**. The server rolls and times the fault and checks the save press.
- **Power:** **4 kW while printing** (0 when idle or paused). Runs on Generators alone — one 15 kW Generator runs it next to the E-Forge (10 kW). No gas → the print pauses, it doesn't fail.
- **Data shape (D6b/D6d):** each Print File row carries `bestAngle`, `angleHint`, `bestInfill`, `infillHint`, `cleanSpeed`, `pushedSpeed`, `baseTime`; recipe runs on `MachineJobs`.
- **Server authority:** settings are validated (angle 0–359 integer, infill 0–100, speed in range, owns the Print File + filament, machine powered); the server computes score, time, fault and rarity — the client only draws.

### Assembly Bench (D7) — to be specced in D7a
- **Changed 2026-10-22:** big parts only — **no hand tools, no fasteners, no small internals.** Still hands-on: pick up each part, rotate it, snap it into its slot; limited camera angles; right stick rotates.
- Starting idea (*proposal*): parts sit in trays; pick one, a glow shows its slot; snap it close enough; quality = snap accuracy + right order.
- Also where a worn gun is repaired by swapping the worn part: **designed here in D7a** (the rifle keeps each part's rarity and history), built in F8.

## Act 1 contract chain (Wire Jockeys)
Rewards hand you what the next step needs. Names and amounts settle in the chunks; L1 then fits Merv's tutorial onto this chain.

| # | Contract | Deliver | Reward (*proposal*) | Chunk |
|---|---|---|---|---|
| 1 | First Cut | 1 Mk1 Receiver | 100 Cells | built |
| 2 | Rotor Mount | 1 Rotor Mount (repairs Merv) | Merv repaired | built |
| 3 | Mk1 Receiver | 2 Mk1 Receivers | 300 Cells | built |
| 4 | Drill Press (Rosie Hale; arrives with the **Drill Press blueprint** attached) | 2 Drilled Mk1 Receivers | 400 Cells | built (D1d) |
| 4b | **Upgrade Chips** (Rosie Hale; a *letter*: nothing to deliver, claiming the attachment finishes it) | — | **Round Die Chip** attached (Uncommon E-Forge chip, unlocks Round Stock) | built (Luke 2026-11-07: chips get their own letter, not bundled with the Drill Press) |
| 5 | Round Stock | 2 Round Stock | 300 Cells + **Lathe blueprint** | built (D4b, blueprint D5d; older saves claim it in Mail) |
| 6 | Barrel Run | 1 Mk1 Barrel | 450 Cells + **FDM Printer blueprint** + the three **Print Files** | built (D5d, D6d; older saves claim them in Mail) |
| 7 | Printed Furniture | Mk1 Magazine + Grip + Stock | 600 Cells + **Assembly Bench blueprint** (placeable from D7) | built (D6d) |
| 8 | Hold the Line | 1 Mk1 Rifle | big Cells; the build chain ends, shooting begins | D7d |

- Saves that already finished a contract get its new reward once, on load, in the chunk that adds it.
- **Merv's Sensor Housing moved to after launch** (after the first loop, once the player is hooked). It was contract "Merv's Housing" here.
- Merv mentions the broken forklift once in this chain ("We'll get that running when you're moving real volume").

Related: [[AI & Game Workspace/Game Design/Roadmap]] · [[AI & Game Workspace/Game Design/Bench Mill Spec]] · [[AI & Game Workspace/Game Design/Progression & Campaign]] · [[AI & Game Workspace/Game Design/Products Catalog]]
