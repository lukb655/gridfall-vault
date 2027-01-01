---
title: First Gun Spec
date: 2026-10-22
tags: [design, phase-1, machines]
aliases: [Phase D spec, Phase 1 spec, Mk1 rifle, Drill Press spec, Lathe spec, Printer spec, Assembly Bench spec, Upgrade chips, Item types]
---

# First Gun Spec (Roadmap Phase 1)

> [!warning] Superseded in part (Luke 2026-12-18, R1)
> The first-gun path is now **Mill → Lathe → Bench** with starter stock, grip and magazine and pre-placed machines. The other machines below return later as shop upgrades. See [[AI & Game Workspace/Game Design/Rework Plan]].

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
| ~~Fire-Control Module~~ — **retired 2026-12-16** (the receiver does its job) | `FireControlModule` (id kept for old saves) | no longer sold | — | **150** (buy-back of old ones) |
| **Mk1 Rifle** (product) | `Mk1Rifle` | Assembly Bench | all of the above (Mk1 Receiver, barrel, magazine, grip, stock; an owned Drilled Mk1 Receiver is also accepted) | 1200 (D7d; its parts go with it). Item type **Weapons** |

Later (after launch): mill **Part Drawings** for metal magazines, grips and stocks.

**Custom-cut parts (Luke 2026-11-12):** the receiver and barrel become player-shaped (two lines, saved shape, weight); **stock and grip move to the Bench Mill** (plastic or wood blanks) and the printer keeps the magazine. Design and chunks: [[AI & Game Workspace/Game Design/Custom-Cut Parts]]. The tables on this page stay as built until Roadmap chunk CC6 changes them.

**Rarity and stats:** each part has its own rarity from how well it was made (stat cards, chunk D2a). The rifle's rarity and stats = parts + assembly quality (D7b). Drilling can only keep or lower a receiver's rarity. **The rifle's rarity sets how accurate its rounds are, especially under sustained fire**; which part drives which stat is locked in **K1** (proposal table: [[AI & Game Workspace/Game Design/Core Loop]] §4c), before `AssemblyRules` is written (re-ordered 2026-11-11; was F1).

**Which part drives which stat (locked K1, Luke 2026-11-11; amounts tuned in playtests):**

| Part | Machine | Drives |
|---|---|---|
| Barrel | Lathe | Accuracy (spread); surface finish → spread growth under sustained fire |
| Receiver | Bench Mill | Reliability (wear rate, jams when Damaged) |
| Stock | FDM Printer | Stability (recoil) |
| Grip | FDM Printer | Handling (aim speed, sway) |
| Magazine | FDM Printer | Reload speed (quality); magazine size and look (which Print File; F1 2026-11-15). Never wears |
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
Every item gets a type so players can tell them apart at a glance and the Market can sort by it. Icons (ICON1, Luke 2026-12-31) are a cream Stencil Plate with the real item inside and the rarity colour as a stripe; a receiver shows the side profile of the cells actually cut. Icons carry no words except a finished rifle's short name (WASP / MINI): no gun name, no company name or logo; counts stay, and rarity shows as a stripe on the tile. The company's name and logo go on the stat card, not the icon.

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
- **No stacking:** a chip's effect counts once. ~~A spare copy can go in a second machine of the same type.~~ (No second manual machines, Luke 2026-12-24.)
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
  - **Finer grid (built 2026-12-22, LP2e):** T-04 and T-06 now have **80 slices** and 0.05-stud depth steps; every cell-based number here (feeds, limits, tool width) doubled in cells and stays the same in studs; overcut limit 16. Old 40-slice barrels stay as they are. *Planned: a choosable barrel length (LP2g).*
- **Clean = mill rules + surface finish (Luke):**
  - **Accuracy (40)**, **Overcuts (25)**, **Time (10)**: exactly the Bench Mill's formulas ([[AI & Game Workspace/Game Design/Bench Mill Spec]] §3), per slice instead of per cell. Under 90 % of slices at their line → scrapped on Finish; overcuts at the limit (**Mk1 barrel: 8**) → ruined.
  - **Surface finish (25):** what counts is the **last pass over each slice**: a slice finished at a steady feed (≤ the clean speed, no sudden stick jumps) is *smooth*; a fast or jerky last pass leaves **chatter** — visible dark rings on the barrel and in the reveal. Finish points = smooth slices / slices cut. You can fix chatter with another slow skim pass, if there's material left above the line.
  - Rarity bands as the mill. The barrel's **stat card** row: LATHE · T-04 · score · rarity change.
- **Feed:** rapid up to 10 slices/s (spindle off, tool clear), cutting up to 8, **clean ≤ 5**, fine feed caps at 2.5 — the mill's numbers.
- **Server authority:** the server owns the session and checks every move (speed, bounds, spindle on), same as the Bench Mill (`MachiningRules` pattern); the client only draws.

### FDM Printer (D6) — specced D6a (2026-11-08, Luke)

> **Parked (Luke 2026-12-31):** nothing is printed now. Magazines are bought at the Black Market or found in camp crates; grips and stocks are cut on the Bench Mill. The text below is the old spec.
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

### Assembly Bench: the floating gun (Luke 2026-12-22, current; built in LP2d, LP2d2, LP2d3)
Replaces the chalk board, pills and parts bar of the 2026-12-15 / 16 rework below. Rules, remotes, saved data and rarity maths stay as they are.

ELI5: your gun floats over the bench. Pick a part from the row at the bottom, it hovers next to the gun, press it again and it slams on with a click.

**Asked for by Luke (locked)**
- The gun is **3D, floating in front of you over the working area**.
- A **fixed list along the bottom** (the slots). Selecting one **expands a list of the parts you own** for it.
- Pick a part → **its cards go away** and it **appears in the 3D space** beside the gun. **A again snaps it on; B goes back to the cards.**
- The snap comes **from the side with speed**, lands on the next part with a **satisfying click and effects**, and a **small, very short size pop**.
- **No outlines and no cubes** marking empty places.
- Do that for every part, then **finish**.
- The bench gun and the finish reveal are built by the same code (`PartModel.rifle`). Works on gamepad, keyboard/mouse and touch.

**How it works (proposal, Claude)**
- **View:** front-on at eye level (Bench & UI Refs 2026-12-20), gun big in the middle, a slow small hover and a soft shadow on the bench top. Drag / right stick turns it a little and it eases back.
- **Bottom row on the player's screen** (UiKit look, touch targets at least 44 px): Receiver, Barrel, Grip, Stock, Magazine. Each shows its part's rarity, "Empty", or "None owned" when you have no part for it. The open list sits just above it: name, rarity, and what each stat does compared with the part that's on (up / down). One list open at a time. No part owned → one big card, "No receiver in your backpack", with where to get it (`GunGuideRules.source`).
- **Receiver first:** everything snaps onto it, so its list opens by itself and the others wait. Screen only; the server still takes any order.
- **One big step line at the top** always says what to do next, and pops a little when it changes.
- **Bench guide** (`BenchGuide`, first time and on every new save's tutorial): step line → slots → pick a part → snap it on → FINISH. With no part to pick it only shows the step line and the empty card, and the full guide waits.
- **Beside the gun:** the hovering part waits on the side it will come from (stock left, barrel right, grip and magazine below, receiver above). While it hovers the cards are hidden and two small buttons sit in their place: **A Snap on**, **B Back** (Enter / Backspace; both can be clicked or tapped, and so can the part itself). Back sends the part away and reopens the cards with the same card selected. B on the cards closes them; B on the bottom row leaves the bench.
- After a snap the next empty slot opens by itself. All five on → **FINISH** → the existing reveal and stat card. A part that is on can be swapped or taken off from its list.

**The snap (about 0.3 s, every number TBD, one table in AssemblyConfig)**
| Beat | Time | What |
|---|---|---|
| Wind-up | 0.07 s | the part pulls back about 20 % |
| Dart | 0.11 s | flies in, speeding up |
| Contact | same frame | click, 10 to 14 small sparks at the joint, the gun is knocked a few hundredths of a stud the way the part was going, controller rumble |
| Pop | 0.1 s | the part is 1.1x size and shrinks back to 1x |

- "A millisecond" can't be seen: one frame at 60 fps is about 17 ms. 0.1 s reads as instant but still shows.
- The click starts on the contact frame, never before it: sound that comes early is noticed sooner than sound that comes late.
- One sound per part (receiver clunk, barrel ring, grip and stock thud, magazine `GunMagIn`), pitch varied about 5 % so it doesn't wear out.
- Press → the server is asked at once while the part winds up. Refused → the part drifts back to its hover spot with the reason in the step line, no click.
- Pressing fast never queues up: the next part can be picked during the pop.

**Same screen at every station**
- **Attach & Paint (built, LP2d2a):** slots Optic, Muzzle, Bottom, Paint; same float and snap. Paint washes over the gun instead of snapping. An optic then slides along its rail tooth by tooth with a small tick (built, LP2d2b).
- **Clean and Repair (built, LP2d3)** move to the same floating gun and bottom row (LP2d3). Clean: the parts come off the gun one at a time; your character holds each one and scrubs it with a hand and a rag that follows the mouse / finger / stick, grime comes off as you rub, then the part snaps back on. Repair: open a worn part's slot, pick a spare, it hovers and snaps on in its place. The pull-off order and server timings stay.

**Why (research 2026-12-22)**
- [Assemble with Care](https://weloveeverygame.com/games/1202900-assemble-with-care.html) and Gunsmith Simulator (our Rework Research page) are praised most for parts that lock in with a crisp sound.
- Modern Warfare's gunsmith shows [one detailed gun and a handful of places to change](https://www.pcgamer.com/why-gunsmithing-is-the-future-of-call-of-dutys-gun-customisation); its sequel was criticised for scattered menus and too little stat information, so: one row, one open list, stat changes on the card.
- Tarkov's modding is [powerful but overwhelming](https://viniciuspim.github.io/TarkovCaseStudy.html) (a student case study), so: five slots, no nested slots.
- Small feedback works at [about 100 ms](https://www.nngroup.com/articles/animation-duration), and overlong animation is the commoner mistake.
- Sound leading the picture is noticed from about 45 ms, lagging from about 125 ms ([ITU-R BT.1359](https://www.itu.int/dms_pubrec/itu-r/rec/bt/R-REC-BT.1359-1-199811-I!!PDF-E.pdf), measured on broadcast video, so a guide only).
- Roblox has ready-made [haptic effects](https://create.roblox.com/docs/reference/engine/enums/HapticEffectType) for controllers and phones.

### Assembly Bench (D7) — specced D7a (2026-11-12, Luke)

> **Rework (Luke 2026-12-15) — replaces the hands-on assembly below (pick up / slide / turn / snap, fits, assembly score, the 3D tray view).** Too much complexity for one game. Built in RW1–RW3. Kept: the bench's 3D model, the rifle storing its six parts with their history, and repair with wear bars.
> - **Opening the bench** shows two big cards side by side: **ASSEMBLE** and **REPAIR** (plain kit now; their logos are parked for Phase 5).
> - **Changing (Luke 2026-12-22, Roadmap LP2d):** the part list, buttons and stats move from the bench top onto the player's screen. The chalk rules below describe today's build.
> - **Chalk board (Luke 2026-12-16):** the camera looks **straight down** at the bench top and everything is **drawn in chalk on the bench** — no panels or popups over the screen. A **tab-style highlight** moves between parts, pills and buttons (D-pad / left stick / WASD; mouse hover; tap); the highlighted chalk thickens, a highlighted part glows. **A** opens that part's **parts bar** (cards along the front edge; **TAKE OFF** first if one is on); **LB / RB or the stick** choose and **A** selects; the highlight is locked while the bar is open; **B** closes. **Hold X (F) for a second to assemble**, like the mill. (Free cursor, then X-to-attach, both replaced the same day.) The cradle, trays and back rail go see-through on your screen while you work.
> - **ASSEMBLE** = the **rifle being built** lies in the middle of the bench (about two-thirds size). Each **missing** part is a chalk **pill** a little away from its spot (exploded view: stock left, barrel right, grip and magazine below, the receiver's pill where the receiver goes), named in chalk, no dashed lines. **Attaching wipes the pill and puts the part on the rifle** where it belongs (Luke 2026-12-16). Select a zone → **chalk cards along the front edge** of the bench: your matching parts (rarity · score · wear) → **ATTACH**, three to a page with ‹ ›. An attached zone fills in on the outline; select it again to swap or **DETACH**. **Any order** (no receiver-first). All six on → **ASSEMBLE RIFLE** button → the existing reveal + stat card.
> - **No fits, no assembly score.** Attach is instant and always the same. **Rifle rarity = the part rank** (the weighted average below, no assembly nudge); stats come from the parts only — "weapons have set stats from the machining". The stat card drops the ASSEMBLY row and the per-part fit. Saved rifles keep their `fits` / `score` fields (ignored, never renamed).
> - **REPAIR** uses the **same chalk board** (Luke 2026-12-16; was the 3D cradle): pick a rifle from the cards → its six parts lie in the outline, each zone chalked in its **wear colour**, the **worst one pulsing**; select one → cards of your spares → **ATTACH** swaps it (old part back to the backpack exactly as it is, rescore, `repair` history step). No pull-off-then-snap, no pose. Still refused while that rifle is drawn.
> - **Rules built (RW1, 2026-12-15):** `AssemblyRules.attach / detach / rescore / repair` take no pose; history steps for assembly / repair save `score = 0` (ItemHistory needs a number) and the card hides it.
> - **View built (RW2, 2026-12-16):** a SurfaceGui on a thin board lying on `Bench_Top`; zones from `PartModel.LAYOUT` / sizes. Remotes `AssemblyAttach(placedId, slot, uid)` / `AssemblyDetach(placedId, slot)`. Front-edge buttons: **CLEAR BENCH** (select twice), **ASSEMBLE RIFLE**, **BACK**.
> - ELI5: the bench becomes a parts form. Tap a spot on the rifle drawing, pick a part, press Attach. For repairs you still see the real rifle so you can spot the tired part.

Input **1 Mk1 Receiver + 1 Mk1 Barrel + 1 Mk1 Magazine + 1 Mk1 Grip + 1 Mk1 Stock** → **1 Mk1 Rifle** (five parts since 2026-12-16: the Fire-Control Module is retired, the receiver carries the fire control and **always has its trigger** — fixed hardware at the receiver's trigger mount, never cut, `PartModel` adds it). No power, no drawing. Big parts only — no hand tools, fasteners or small internals (2026-10-22). Numbers are starting values (*TBD*, tuned in the D7 playtest). Plain functional view first; the Claude Design mockup stays in the Parking lot.

**The bench view (D7c-2):**
- **Camera:** starts on a three-quarter view over the bench top (front-left, a little above): the **receiver cradle** in the middle, a **tray** on each side. **Right stick / right-drag orbits freely** round the cradle (all the way round, pitch clamped; touch: drag the view), wheel zooms, **R3** resets. Your own character is hidden while you work (Luke 2026-11-13 playtest; was ±30° spring-back).
- **Trays:** the left tray holds metal — receiver, barrel, module; the right tray holds prints — grip, stock, magazine. Each tray card shows the part's icon, rarity colour and best score; if you own more than one of a part (two barrels), the card opens a short list so you **pick which one goes on**. D-pad / left stick moves between cards, **A picks up**.
- **Receiver first** — it is the base and drops into the cradle. After that **any order, no order score** (Luke 2026-11-12). Six slots on the receiver: barrel (front), module (drops in from the top), grip (under), stock (back), magazine (under, front). Each slot is a glowing **ghost outline** until filled.
- **Pick up, rotate, snap:** the held part floats near its slot. **Left stick** slides it across the bench plane (relative to the camera), **LB / RB** turn it, **LT / RT** tilt it (analog), hold **Y** = fine, **A** snaps, **B** returns it to its tray (Luke 2026-11-13). Keyboard: WASD / drag slides, Q E / wheel turn, Z C / Shift+wheel tilt, Shift fine, click / Enter snaps. Touch: drag moves, two-finger twist turns, TILT buttons, SNAP. Every empty slot shows a **glowing snap point** (outline box + a diamond that shows through the bench, with the slot name); the held part draws a line to its slot, green once inside the **loose tolerance** (≤ 0.6 stud and ≤ 25° off the ghost). Outside it nothing happens and the ghost pulses red.
- **Free retries** (Luke 2026-11-12): hold **A** on a snapped part to pull it back off (not the receiver) and snap it again; **only the last snap counts**. There is no penalty for retrying — patience alone can make a good fit, so the skill here is speed with care, not nerve.
- **Hold X** (F, touch FINISH) finishes once all six are on. **B / Start** pauses: **Finish** (enabled once all six are on) / **Abandon** (every part goes back to the inventory, nothing is lost). Finish plays the reveal (reuse `MillReveal`): the rifle, its **stat card** (one row per part, then the ASSEMBLY row), the rifle's rarity and its five stats as bars.

**Assembly quality (D7b `AssemblyRules`):**
- **Fit per slot (0–100)** from the pose at the last snap: half for position (full points ≤ 0.1 stud off, falling to 0 at 0.6), half for angle (full ≤ 3°, falling to 0 at 25°). The receiver has no fit (it drops into the cradle). The module **does** count — it still has to seat.
- **Assembly score = mean of the five fits**, mapped to a rarity with the mill's bands (0–49 Common, 50–69 Uncommon, 70–84 Rare, 85–94 Epic, 95–100 Legendary). Time is recorded but weighs **0** (`timeWeight` in the D7b config, with a `par`): turn it on only if the playtest shows everyone hits 100.
- All of this goes in one `AssemblyConfig` table (tolerances, weights, bands, `rarityWeights`) so playtests change numbers in one place, like `MachiningConfig`.

**Rifle rarity and stats (locked D7a, Luke 2026-11-12; amounts TBD):**
- Rarity ranks: Common 0 … Legendary 4. **Part rank = weighted average** of the five made parts: **barrel ×2, receiver ×2** (the Mk1 Receiver, or an owned Drilled Mk1 Receiver), grip / stock / magazine ×1 each (total 7), rounded to nearest, halves up. The module is bought and **not counted** (Common only at launch; its slot still stores a rarity, so tiered modules can be sold later).
- **Assembly nudge:** assembly **Legendary → +1 rank**, assembly **Common → −1 rank**, otherwise no change; clamp 0–4. That is the rifle's rarity (sets its pay multiplier, see Pay above).
- **Stats:** five numbers 0–100 — **accuracy** and **spread growth** from the barrel, **reliability** from the receiver, **recoil** from the stock, **handling** from the grip, **reload** from the magazine (K1 table). Each starts from a per-rarity base (Common 40, Uncommon 55, Rare 70, Epic 85, Legendary 100; locked F1 2026-11-15) and the assembly scales every stat by **0.95 → 1.05** across score 0 → 100 ("scales everything a little"). `AssemblyRules.rifleStats(parts, fits) → { accuracy, spreadGrowth, reliability, recoil, handling, reload }`; F1 turns those into spread, sway and wear numbers when shooting.

**How the rifle item stores its parts (locked D7a — so the stat card, proof stamp and repair need no rework):**
- The rifle is **one inventory entry**: `{ uid, itemId = "Mk1Rifle", rarity, history, parts, fits }`. The six parts **leave the inventory list and move inside the rifle**; selling the rifle sells them with it.
- `parts = { receiver = …, barrel = …, module = …, grip = …, stock = …, magazine = … }` — each value is the part's **whole inventory entry as it was**: `{ uid, itemId, rarity, history, wear }`. Nothing is flattened or summarised: the barrel's lathe step, the receiver's mill + drill steps stay on the part. Slot keys and `Mk1Rifle` are saved ids: they never change.
- `fits = { barrel = 87, module = 100, grip = 64, stock = 91, magazine = 78 }` — the last snap's fit per slot, kept so a repair re-scores **one slot**, not the whole bench session.
- `wear = 0–100` on **every** part entry (0 = new; written as 0 by the bench, so no save migration later). Rifle durability = the **worst wear** among the parts that wear: Pristine < 25, Worn 25–59, Damaged 60–89, Broken ≥ 90 (**locked F1, 2026-11-15**). **The barrel, the drilled receiver and the fire-control module wear, from firing only; grip, stock and magazine stay at 0** (Luke, F1). The receiver's quality (reliability) sets how fast all three wear. Numbers: [[AI & Game Workspace/Game Design/Wave Defense & Test Range]] § Weapon spec 4.
- The rifle's own `history` gets one `ItemHistory` step per bench job: `{ machine = "AssemblyBench", drawing = "Mk1Rifle", score = assembly score, rarity = rifle rarity, from = nil, kind = "assembly" }`. D7b adds the optional `kind` field to `ItemHistory` (`"assembly" | "repair" | "proof"`; nil = a machining step, so old saves need nothing). The proof stamp (F3) and each repair add a step the same way, so the stat card is the rifle's full life in order.
- **Stat card for a rifle (D7c-2 grows the D2a2 card):** one row per part — slot · part name · its machine chain · rarity · wear word — then ASSEMBLY · score · rarity, then PROOF when stamped, then REPAIR rows. Durability is shown as colour **plus** the word.
- **Server authority:** the server owns the bench session and checks each snap: the player owns the part uid, its `itemId` fits that slot (`AssemblyConfig.slots` maps each slot to its part: `receiver → DrilledMk1Receiver`, `barrel → Mk1Barrel`…; D7b put it there instead of an `Items.slot` field), the pose is inside the loose tolerance, a short cooldown between snaps, Finish only with six parts on. It computes fit, score, rarity and stats; the client only draws. Dev kit "one of each part" lands with D7c-1.
- **No full disassembly at launch** — a rifle comes apart only one part at a time through repair below. **The receiver can be swapped too (F1, 2026-11-15, because it now wears):** the other five parts stay on the cradle and keep their `fits`; the rifle keeps its uid and history.

**Repair = swap one worn part (designed D7a, built F8):**
- At the bench, the left tray gains a **REPAIR** card listing your rifles with their durability word + colour. Pick one → it sits in the cradle with all six parts on and a **wear bar per slot**; the worst slot pulses.
- Hold **A** on a part to pull it off → it goes **back to your inventory exactly as it is** (same uid, rarity, history and wear; the backpack shows its wear word; sells at scrap value, *proposal* 25 % of its sell price). Nothing vanishes (Luke 2026-11-12). A worn part can go back on a rifle — it just brings its wear with it, so that is not a repair; a later chunk may let its machine re-finish it.
- Snap a fresh part into the empty slot (same pick up / rotate / snap, free retries). That slot's `fits` entry is replaced, then **assembly score, rifle rarity and stats are recomputed from the new part set** with the formula above, and the rifle's history gets a `kind = "repair"` step (`score` = new assembly score, `from` = the rifle's old rarity). Durability is the worst remaining part, so two worn parts need two swaps.
- **Cost:** the new part only (made or bought); no Cells, no timer. A swap after a proof stamp leaves the stamp in the history, but the proof bonus counts only if PROOF comes **after** the last REPAIR row (F3's rule to confirm; the ordered history gives it for free).
- **Built (F8b, 2026-12-15):** the server does a repair as **one swap request** (`RepairRifle`): the pull-off is only drawn by the view, so a rifle can never be saved with an empty slot. A receiver swap needs no pose. Refused while that rifle is in your hands. **View built (F8c, 2026-12-15):** REPAIR card under the metal tray; pulling another part puts the first back; no Finish step.
- ELI5: the rifle is a box holding its six parts with each part's logbook still inside. Repair opens the box, takes one tired part out and puts a fresh one in, then re-reads all the logbooks to work out the rifle's new score.

## Act 1 contract chain (Wire Jockeys)
Rewards hand you what the next step needs. Names and amounts settle in the chunks; L1 then fits Merv's tutorial onto this chain.

| # | Contract | Deliver | Reward (*proposal*) | Chunk |
|---|---|---|---|---|
| 1 | First Cut | 1 Mk1 Receiver | 100 Cells | built |
| 2 | ~~Rotor Mount~~ | cut 2026-12-19; First Cut repairs Merv | — | retired |
| 3 | Mk1 Receiver | 2 Mk1 Receivers | 300 Cells | built |
| 4 | Drill Press (Rosie Hale; arrives with the **Drill Press blueprint** attached) | 2 Drilled Mk1 Receivers | 400 Cells | built (D1d) |
| 4b | **Upgrade Chips** (Rosie Hale; a *letter*: nothing to deliver, claiming the attachment finishes it) | — | **Round Die Chip** attached (Uncommon E-Forge chip, unlocks Round Stock) | built (Luke 2026-11-07: chips get their own letter, not bundled with the Drill Press) |
| 5 | Round Stock | 2 Round Stock | 300 Cells + **Lathe blueprint** | built (D4b, blueprint D5d; older saves claim it in Mail) |
| 6 | Barrel Run | 1 Mk1 Barrel | 450 Cells + **FDM Printer blueprint** + the three **Print Files** | built (D5d, D6d; older saves claim them in Mail) |
| 7 | Printed Furniture | Mk1 Magazine + Grip + Stock | 600 Cells + **Assembly Bench blueprint** (placeable from D7) | built (D6d) |
| 8 | Hold the Line (Rosie Hale) | 1 Mk1 Rifle | 2000 Cells; the build chain ends, shooting begins | built (D7d) |

- Saves that already finished a contract get its new reward once, on load, in the chunk that adds it.
- **Merv's Sensor Housing moved to after launch** (after the first loop, once the player is hooked). It was contract "Merv's Housing" here.
- Merv mentions the broken forklift once in this chain ("We'll get that running when you're moving real volume").

Related: [[AI & Game Workspace/Game Design/Roadmap]] · [[AI & Game Workspace/Game Design/Bench Mill Spec]] · [[AI & Game Workspace/Game Design/Progression & Campaign]] · [[AI & Game Workspace/Game Design/Products Catalog]]
