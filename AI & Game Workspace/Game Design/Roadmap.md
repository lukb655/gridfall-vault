---
title: Roadmap
date: 2026-10-22
tags: [plan, roadmap]
aliases: [Long-Term Roadmap, Task order]
---

# Roadmap

The working plan, broken into **chunks** — one chunk = one Claude session = one commit or a few. **Rebuilt 2026-10-22** from Luke's approved plan [[Human Workspace/GRIDFALL Roadmap]] (the plain-language version; read that for the why). The next task is the first unticked `- [ ]` box under the phase marked ← **now** (`tools/sync.sh` prints it). Boxes starting with **Luke:** are his (playtests, uploads, answers); Claude skips them.

**The launch game, GRIDFALL: WEAPONSMITH, is the tutorial + Act 1:** buy scrap → smelt (E-Forge) → machine → print → assemble → shoot → sell → upgrade. Goal: the best-stat Mk1 rifle you can machine. Mk1 only. Publishing after Phase 6 gives a complete game; Phase 7 is optional updates.

Chunk ids: **D** = make a gun (kept from the old Phase D so existing references still match) · **M** = map + garage · **F** = fire it · **L** = loop polish · **W** = world art · **P** = publish.

## How a chunk works (the Bench Mill recipe)
The Bench Mill was cheap and worked first time because it went **spec → pure rules + offline tests → server → 3D view → playtest → tune**. Every new system follows the same steps.

| Kind | What it is | Where | Model | Done when |
|---|---|---|---|---|
| **S** spec | Design answers written into one topic page | Claude app (chat), Luke present | Opus | Luke's answers are on the page; no code |
| **R** rules | Pure Luau module + tests in `tests/logic.spec.luau` | Claude Code | Opus for a new engine, Sonnet for extending one | `bash tools/test.sh` passes |
| **V** view / server | Remotes, service, 3D view, models built in code | Claude Code | Opus | Luke's test outline written |
| **C** content | Rows in `Shared/Data` (items, drawings, contracts, prices, Merv lines) | Claude Code | Sonnet | tests pass |
| **P** playtest + tune | Luke plays, reports numbers/feel; Claude edits config only | Luke, then Claude Code | Sonnet | Luke says it passes |

Rules that keep it cheap:
1. **One chunk per session**, then `/clear`. If a chunk grows past one session, stop, split it here, and finish only the first half.
2. **No UI restyles inside machine chunks.** Views reuse `MillUiKit` / `HudKit` as they are. A+ styling is done in Phase 4 (L chunks) with a reference image, **max two revision rounds**, Luke sends one screenshot per round. New screens (the Market rework) are built functional first in the existing kit style.
3. **Proposals stay proposals.** A chunk builds what the spec says; anything new goes to the spec page as *proposal* for Luke, not into code.
4. **Never rewrite a working system** to make a new one fit. Extend it (a new `view =` type, a new recipe kind, a new item field).
5. **Work ends on `main`.** Cloud sessions sometimes start on a branch — push to `main` before ending (`git push origin HEAD:main`).

## Done
- **Phase 1 loop** (Terminal, Mail + Market, contracts, CNC screen, blueprints) · Direction v2 tasks 1–4 (Bench Mill spec, buy-don't-gather, plot garage, `MachiningRules` + tests).
- **Phase A — Bench Mill playable** ✅ (gate 2026-10-18).
- **Phase B — Front door** ✅ (2026-10-20): loading + start screen, 3 save slots + autosave, Merv's tutorial, Act 1 story contracts (First Cut → Rotor Mount → Mk1 Receiver), player menu tabs, smaller plot.
- **Phase C — HUD + power** ✅ (2026-10-20): Steel Town palette, Inventory side bar, top-centre multi-bar, one tracked contract, A+ "Stencil Plate" style.
- **Blueprints are the build menu** ✅ (2026-10-22); CNC locked off the Market.

## Phase 1 — Make a gun ← **now**
Goal: every machine needed to go from bought scrap to a finished Mk1 rifle, all by hand; each part sells on its own; part quality feeds the rifle's stats. Design, ids and the contract chain: [[AI & Game Workspace/Game Design/First Gun Spec]].

### D1 Drill Press → Drilled Mk1 Receiver
- [x] **D1a** V — 3D view preview: code-built model, vise, spindle, quill feed, holes (client only, nothing scored). On `main` 2026-10-21.
- [x] **Luke:** playtest D1a ([[AI & Game Workspace/Game Design/Test Plans]] → D1a) and answer the control questions there.
- [x] **D1b** R — hole engine in `MachiningRules`, template **T-03**, offline tests. Done in game `b27f0c4` (2026-10-21; spec in [[AI & Game Workspace/Game Design/Drill Press Spec]]).
- [x] **D1c** V — server session for the Drill Press in `MachiningService` (input: one Mk1 Receiver; validate spindle on, feed speed, bounds, ownership), wire the D1a view to it, finish reveal → **Drilled Mk1 Receiver** (or Scrapped Part). *Server half in `b27f0c4`; view wired + hole marks + depth stop + Bench Mill finish reveal 2026-10-22.*
- [x] **Luke:** playtest D1c ([[AI & Game Workspace/Game Design/Test Plans]] → D1c).
- [x] **D1d** C — `DrilledMk1Receiver` item, sell price, Market listing rules, contract **"Drilled Blanks"** (deliver drilled receivers; reward Cells for now — its Uncommon E-Forge chip reward is attached in D4b), Drill Press blueprint as the reward of "Mk1 Receiver" (+ grant it to saves that already finished it), Merv lines. *All built in `b27f0c4` (checked 2026-11-03): "Drilled Blanks" shipped as Rosie Hale's story contract **"Drill Press"** (`ActOneDrillPress`) — it arrives after "Mk1 Receiver" with the blueprint attached (claim once; old saves get it automatically), deliver 2 Drilled Mk1 Receivers → 400 Cells, sell 200, sell-only, Merv line.*
- [x] **D1e** C — make sure the **CNC Mill is fully hidden** from players (already off the Market 2026-10-22): no blueprint in starter kits, contracts or Mail; saves with one placed still load. Small. *2026-11-03: already true; guard test added.*
- [x] **D1f** R+V — **bug (Luke's D1 playtest):** Cells carry over between save slots — a new slot starts with the Cells the player had in the last slot played. Each slot must keep its own Cells (new slot = starting Cells). Tests. *2026-11-03: saves were already separate; the HUD's Cells number kept watching the old slot's leaderboard value. Fixed in `HudBar`; slot test added.*
- [x] **Luke:** playtest D1f ([[AI & Game Workspace/Game Design/Test Plans]] → D1f). *Passed 2026-11-08.*
- [x] **D1g** V — **bug (Luke's D1 playtest):** the Generator, E-Forge and Terminal don't face the player when placed, and there's no way to see which side is the front while rotating. Place facing the player; show a front arrow / marker on the ghost while rotating (all machines). *2026-11-03: the ghost turns to face you until you press Rotate (then it's manual); orange FRONT stripe on its front face + a chevron on the floor in front, in Place and Reorganize Shop. `BuildController` only. Bench Mill fix after Luke's check: the marker follows the model's `modelYaw` (the mill's operator side is the other face).*
- [x] **Luke:** playtest D1g ([[AI & Game Workspace/Game Design/Test Plans]] → D1g). *Passed 2026-11-08.*
- [ ] **Luke:** D1 playtest + tune (feel, depth, scoring).

### D2 Item stat cards
- [x] **D2a1** R — every component remembers each process (mill, drill, lathe, print…) with its score and the rarity points it added: `ItemHistory` (saved as `history` on the item's inventory entry, max 12 steps, cleaned on load), written by the Bench Mill and Drill Press finish; a drilled receiver carries its blank's mill step forward. Tests. *Split from D2a 2026-11-03.*
- [x] **D2a2** V — the stat card: open any item from the backpack → its process list (machine, drawing, score, rarity, +points) in the mill's finish-card style; send `history` in the inventory snapshot; items in one stack can differ, so the card is per item. Needed before the Assembly Bench turns part quality into rifle stats. *Done 2026-11-03: `StatCard.luau` + "Stat card" button (controller Y) in the backpack; parts made before D2a1 say "No process log".*
- [x] **Luke:** playtest D2a ([[AI & Game Workspace/Game Design/Test Plans]] → D2a). *Passed 2026-11-08.*

### D3 Item types, machine inventory, upgrade chips, Market categories
- [x] **D3a** S — spec: the four item types (**Machine Blueprint, Part Drawing, Print File, Upgrade Chip** — names locked) with icons; **machine inventory** (how many chip slots, put in / take out, chips never used up); the Terminal Market layout (locked direction: category list on the left, item list with icons, details panel with a **spinning 3D view for raw materials and components only**, lock reason "Unlocks from: …", "For my machines" filter, Buy and Sell share the categories). Writes into [[AI & Game Workspace/Game Design/First Gun Spec]] (item types, chips) and [[AI & Game Workspace/Game Design/UI & Screens]] (Market). Luke present.
- [x] **D3b** C+R — an item **category** on every item row (existing blueprints → Machine Blueprint, mill templates → Part Drawing); saved ids unchanged. Tests.
- [x] **D3c** R+V — machine inventory with chip slots: put a chip in / take it out, a chip unlocks what its machine can make; saves keep installed chips. Tests.
- [x] **D3d** V — Market rework (functional, existing kit style): category list, item list with icons, details panel with the 3D view, lock reasons, filter. A+ styling comes in L. *Luke's D1 playtest: the Terminal is too cramped — text and buttons spill out the sides and some buttons are redundant. Fix the layout here (room for text, drop duplicates).*
- [x] **Luke:** D3 playtest (Market and chip slots). *Passed 2026-11-07.*

### D4 E-Forge rework → Round Stock
- [x] **D4a** S — E-Forge rework spec: pick an output (Billet always; **Round Stock** with the Uncommon E-Forge chip installed; Wire and Sheet listed as locked "coming later"), cost and time per output, the chip's name. Short; Luke present. *Done 2026-11-07: both outputs 2 Scrap → 1 in 30 s, always Rare; chip = **Round Die Chip** (`EForgeRoundDieChip`); "Round Stock" contract = deliver 2 → 300 Cells + Lathe blueprint. See [[AI & Game Workspace/Game Design/First Gun Spec]].*
- [x] **D4b** R+C — E-Forge outputs gated by installed chip; `RoundStock` item; the Uncommon E-Forge upgrade chip item; attach the chip as the reward of "Drill Press" (`ActOneDrillPress`) (+ grant to saves that already finished it); new contract **"Round Stock"** (deliver round stock → Lathe blueprint). Tests. *Done 2026-11-07: `ForgeRoundStock` (needs `EForgeRoundDieChip`), `RoundStock`, chip row; "Drill Press" now pays the chip, old finished saves get a CLAIM on the letter in Mail (`lateReward`); `ActOneRoundStock` (2 → 300 Cells; Lathe blueprint attached in D5d); Dev kit "+1 Round Die Chip".*
- [x] **D4c** V — E-Forge panel: output picker (locked outputs show the chip they need) + its chip slot. *Luke's D1 playtest: item icons in the E-Forge have no quantity marker (can't tell a slot holds 2) — add the count badge.* *Done 2026-11-07: OUTPUT row (Metal Billet · Round Stock · Wire · Sheet; locked tiles name the chip or say "Coming later"), chip-slot row with a Chips button (D-pad ↓), "×2" badges on deck slots and recipe icons.*
- [x] **Luke:** D4 playtest. *Passed 2026-11-07.*

### G Controller glyphs + buttons (pulled forward from Phase 4, Luke 2026-11-07)
- [x] **G1** V — one glyph standard: `ControlTip` draws every controller / key glyph (round Xbox-style A/B/X/Y, D-pad cross, pills for LB/RB/LT/RT/View/Menu, key caps); `MillUiKit` badges and `HudKit.glyph` use it; no more text arrows in hints. *Done 2026-11-07: every hint line (menus, pause, drawing picker, Bench Mill, E-Forge, tutorial tips) uses `{Token}` glyphs; E-Forge Chips button shows the D-pad-down glyph.*
- [x] **G2** V — one flashy button kit (`HudKit.button` / `MillUiKit.button`): glossy face, bevel, hover / press / selected states, glyph on the left; machine panels (E-Forge, Chips, Drill Press, Bench Mill) moved onto it. *Done 2026-11-07: `HudKit.button(parent, text, props, opts)` is the one button (`MillUiKit.button` calls it); `opts.glyph = {key, pad}` draws the glyph and slides the label over; `HudKit.setSelected` for own-cursor menus; old "(X)" / "A  CUT ANOTHER" text hints replaced by glyphs. G3 note: Info topics and the tutorial card add a UIPadding to their buttons, which insets the shine — move them to `opts.glyph` there.*
- [x] **G3** V — Terminal, Inventory, Build, menus and the tutorial card moved onto the G2 kit; remaining text hints use G1 glyphs. *Done 2026-11-07: Terminal buttons (screen colours kept: dark glass, phosphor text), Log out, Inventory buttons + slots, Start-screen and Settings rows, Info topics (`opts.padding`, no UIPadding), tutorial NEXT / SKIP (`HudKit.setGlyph`: B on card 1, hold X after) on the kit; glyph hints in Build, Inventory pages, Stat card, Chips, Terminal, CNC. `ControlTip.setText` skips redraws when the text is unchanged. Build's phone buttons stay Roblox's ContextActionService buttons (restyling them = own chunk); HUD side buttons keep their C2 look; save-slot cards are cards, not buttons.*
- [x] **Luke:** G playtest (one screenshot round). *Passed 2026-11-07. Follow-up: Inventory moved from the side bar to a backpack tile on the top bar.*

### D5 Lathe → Mk1 Barrel
- [x] **D5a** S — Lathe spec section (camera, controls, the profile drawing, what "clean" means). Input is **Round Stock**. Short, Luke present. *Done 2026-11-07: side camera, left stick = carriage + tool in/out, 40-slice T-04 profile, mill scoring + surface finish (chatter rings). See [[AI & Game Workspace/Game Design/First Gun Spec]] → Lathe.*
- [x] **D5b** R — turn engine: the bar is a row of radius cells along its length; the drawing is a target profile; same accuracy / overcut / scrap rules as the mill. Template **T-04** (Mk1 Barrel). Tests. *Done 2026-11-07: `Shared/LatheRules` (40 slices × whole radius cells; tool tip cuts a slice to `ceil(y − 0.5)`; scoring/finish/scrap reuse `MachiningRules`); finish = last pass that removed metal (≤ clean feed and feed change ≤ `lathe.jerkLimit` 3 cells/s per sample, TBD); `LatheTool` (width 1.2) + `MachiningConfig.lathe`; T-04 `Mk1Barrel` drawing (stock radius 8, kept out of `Templates.order` until D5c/D5d). 12 tests.*
- [x] **D5c-1** V — Lathe placeable + `LatheBlueprint`, code-built model (`Server/LatheModel`), server session (`MachiningService` runs kind = "lathe" drawings on `LatheRules`, `OpenLathe` remote), `Mk1Barrel` item row, Dev kits (Lathe robot clean / rough / ruin / half). *Done 2026-11-07 (split from D5c: the view is a session of its own). T-04 is now in `Templates.order` (Market lists it).*
- [x] **D5c-2** V — Lathe 3D view (`LatheController` + `LatheRig`): side camera, spinning sliced bar from the snapshot, carriage + cross slide on the left stick, spindle / fine feed / pause, profile line, chatter rings, HUD via `MillUiKit`/`HudKit`, finish reveal + stat card row LATHE · T-04. *Done 2026-11-07: camera from the operator's side looking down at the bar (orbit ±30°, snaps back); bar drawn as 40 slice cylinders (stock / bright smooth / dark chatter rings / red overcut) with spinning scribe marks; profile line drawn through the metal (gold → green on the line, red under); left stick / WASD / mouse-follow / D-pad nudge, LT fine, A spindle, hold X finish, B or Menu pause; keys ramp under the jerk limit, a slammed stick can chatter; the tool can't push into a still bar (spindle can't start or stop with the tool in metal); finish reveal reuses `MillReveal` (new opt-in `buildMesh` / `sweepRadius` / `cameraDistance`). Numbers in `MachiningConfig.latheView`.*
- [x] **D5d** C — `Mk1Barrel`, Lathe blueprint wired as the "Round Stock" reward, contract **"Barrel Run"** (→ FDM Printer blueprint), prices, Merv lines. *Done 2026-11-08: "Round Stock" now pays 300 Cells + the Lathe Blueprint (saves that finished it earlier get a CLAIM on that letter in Mail, once — generic late-reward claim in `EconomyRules`); new story contract **"Barrel Run"** (`ActOneBarrelRun`: 1 Mk1 Barrel → 450 Cells; FDM Printer blueprint joins in D6d); Mk1 Barrel sells for 220; Merv's line (lathe tips + the one forklift mention).*
- [ ] **Luke:** D5 playtest + tune.

### D6 FDM Printer → Mk1 Magazine, Grip, Stock
- [x] **D6a** S — Printer spec section: **Print Files** are its recipes; the short hands-on part (orientation + infill, then a timed print you can watch), what decides quality, power draw (must run on Generators — no Battery in the launch game). Luke present. *Done 2026-11-08: slicer screen on an arm; 360° orientation (5°/1° steps), infill 0–100 %, speed with clean/pushed/too-fast zones, all with hints; score 40/30/30 → mill bands, perfect combo = Legendary; 45–90 s layer-by-layer print; pause/cancel; catchable faults (5 s, else Scrapped); 4 kW. [[AI & Game Workspace/Game Design/First Gun Spec]].*
- [x] **D6b** R — print recipes on the existing process-machine code (`MachineJobs`): settings (angle, infill, speed) → time + score + fault chance → rarity; fault save / miss → Scrapped. Tests. *Done 2026-11-08: `Shared/PrintRules` + `Data/PrintConfig` (validate, zones, time, score 40/30/30, fault odds, risk label, preview without secrets, plan); `MachineJobs` runs print jobs (one unit, plan saved on the job, pause / resume, cancel = filament back, save fault in 5 s, missed fault → Scrapped Part, broken plans refunded on join). Print rows add `print = { bestAngle, hintAngle, angleHint, bestInfill, hintInfill, infillHint, cleanSpeed, pushedSpeed, baseTime }` (D6d). MachineService wiring (ctx.printRules / settings / rng, pause, save, no-gas pause) is D6c.*
- [x] **D6c-1** V — Printer machine (reuses saved id `Printer`), code-built model, print bed visual, server wiring. *Done 2026-11-08: `PrinterBlueprint`; `Printer` row (1 × 1, 4 kW, deck of 1, `printer = true`); `Server/PrinterModel` (cabinet, open frame, bed, gantry + head, spool, slicer monitor on an arm, lamp; the part grows layer by layer, head rises; red head + "spaghetti" on a failed print; screen text PRINTING % / PAUSED / FAULT! / DONE); remotes `StartPrint` (settings) / `PausePrint` / `ResumePrint` / `SaveFault` (at the printer); cancel = Unload; "Fix fault" prompt (A) only while a fault is open; prints pause when you leave. No-gas pause not needed: like every machine, a print only starts (or resumes) if the gas lasts the whole print plus a saved fault.*
- [x] **LA1** S — Look-at interactions for every machine (Luke 2026-11-08, before D6c-2): extend [[AI & Game Workspace/Game Design/UI & Screens]] §9 from the E-Forge + Generator to the FDM Printer, Bench Mill, Drill Press, Lathe (and the Terminal if wanted): which part of each model = which action (Use / Operate, Chips, Fix fault, Refuel…), the status line each prompt shows, the name decal, keys + glyphs, how the Chips panel opens on its own. Luke present.
- [x] **LA2a** V — Look-at prompt system (client `LookAtController` + server `LookAtService` + `Shared/LookAtRules`, tested) on the **FDM Printer**: screen = Use, drawer = Chips, print head = Fix fault; one key (E / X / tap), holds fill a bar; "FDM PRINTER" decal, no floating title. Prompts stay as Custom-style ProximityPrompts, so server checks are unchanged.
- [x] **LA2b** V — Same on the **E-Forge and Generator**: E-Forge control strip = Use, new **chip box** under its gauge = Chips (window glows orange with a chip in); Generator **gas tank** (whole tank) = Hold to Refuel (bar in the plate, old bottom prompt + RT / click binding gone); "E-FORGE" / "GENERATOR" decals, no floating titles. Tutorial + How-To text updated.
- [x] **LA2c** R+V — Generator **Start / Stop** on its control panel (UI & Screens §9): stopping keeps the gas left (saved), machines lose power; Start resumes. Rules + tests in `PowerService`, look-at prompt on `ControlPanel` with "RUNNING · 5 kW OUT / STOPPED".
- [x] **LA3a** V — Look-at prompts on the **Bench Mill, Drill Press, Lathe and Terminal** (UI & Screens §9a): Operate on the mill saddle / drill feed handle / lathe carriage, Log in on the Terminal screen; a front **chip box** on each hands-on machine (window glows with a chip in) opens its own Chips panel; "DRILL PRESS" / "LATHE" / "BENCH MILL" stencils; status lines (READY · BILLET LOADED / DRILLING / TURNING, ONLINE · 2 CONTRACTS).
- [x] **LA3b** V — **Chips inside the hands-on view** (Bench Mill, Drill Press, Lathe): a **CHIPS** row in the pause menu (B / Backspace / touch PAUSE → CHIPS) opens the same Chips panel over the paused cut; B returns to the cut.
- **Note (Luke 2026-11-08): every machine needs a redesign that builds the chip box in.** The code-built chip boxes (slot + floppy screen) are uneven and sloppy — placeholders only. Each machine's chip box gets customised to that machine in **Blender**, as part of its W4 model chunk.
- [x] **D6c-2** V — Slicer panel (client): 3D preview of the part on the bed (ViewportFrame, right stick orbits), orientation dial (5° / LT 1°) with hint arc, infill + speed sliders with hint bands, time + risk + best score, Print / Pause / Resume / Cancel / Collect, fault HUD prompt with the 5 s countdown. Existing machine-panel style (`MillUiKit` / `HudKit`). Opens from the printer's screen (look-at prompt, LA2) instead of the generic deck panel. *Done 2026-11-08: `Client/PrinterController` — slicer panel (3D bed view with a 72-tick dial + glowing hint arc, part turns and grows layer by layer; RS / right-drag / touch-drag orbits), Print File picker (LB/RB), three sliders with hint bands (speed zones coloured after your first print of that file), EST. TIME + FAULT RISK from new read-only remote `PreviewPrint` (server keeps the best values), BEST SCORE (new save field `printBest`, set on collect, failed print = 0), A Load / Print / Save / Collect · X Pause / Resume · Y Unload / Cancel · B close; red PRINT FAULT banner with the seconds left (any of your printers). Printer row `screen = "printer"` skips the generic panel. Full print loop testable once D6d adds the Print Files.*
- [x] **D6d** C — `NylonFilament` (Market), `Mk1Magazine`, `Mk1Grip`, `Mk1Stock` and their Print Files, Printer blueprint wired as the "Barrel Run" reward, contract **"Printed Furniture"** (→ Assembly Bench blueprint), prices. *Done 2026-11-08: Nylon Filament bought for 15 (sells 6); Print Files `Mk1MagazinePrintFile` / `Mk1GripPrintFile` / `Mk1StockPrintFile` (recipes `PrintMk1Magazine/Grip/Stock`, 1 filament → 1 part, base time 50 / 60 / 75 s, hidden best values off-centre in the hints) — new recipe lock `needsFile` (file must be in the backpack); "Barrel Run" now pays the FDM Printer Blueprint + all three Print Files (earlier finishers CLAIM them in Mail); new story contract **"Printed Furniture"** (`ActOnePrintedFurniture`: 1 magazine + grip + stock → 600 Cells + `AssemblyBenchBlueprint`, which can't be placed until D7); parts sell 90 / 90 / 110; Merv's printer line; Dev kit "+3 Print Files + 4 Nylon Filament".*
- [ ] **D6e** V — fix pass from Luke's D6d test (2026-11-08): slicer buttons (mouse + controller) dead after loading, no "no power" message, printer lights stuck when power goes off, panel glitchy; orientation tips the part up (0° flat, 90° on end) instead of spinning it flat. *First pass 2026-11-08: panel can no longer freeze on a server error (pcall + Output warning), server reply shows before redraw, NO POWER line on the panel, each machine refreshes on its own (one error can't stop the lamps), tilting voxel preview + upright dial. Luke re-tests; if still broken, send the red Output lines.*
- [ ] **D6f** S/V — **real 3D models for the prints**: Mk1 Magazine, Grip and Stock all show the same placeholder block (slicer preview + the part growing on the printer bed). Design each shape (code-built first, Blender later with W4), one per Print File row.
- [ ] **Luke:** D6 playtest.

### D7 Assembly Bench → Mk1 rifle (ends Act 1's build chain)
- [ ] **D7a** S — Assembly Bench spec section: **big parts only, no hand tools or fasteners** (receiver, barrel, magazine, grip, stock, sealed fire-control module); pick up, rotate, snap; how assembly quality is scored; how part stats become rifle stats. Luke present; mock up on Claude Design first, export a PNG.
- [ ] **D7b** R — `AssemblyRules`: slots, order, snap tolerance → assembly quality; rifle rarity and stats from parts + assembly. Tests.
- [ ] **D7c** V — bench view: camera, pick up / drag / rotate, glowing snap, finish reveal, server session. *Split in two if it outgrows a session.*
- [ ] **D7d** C — `FireControlModule` (Market, sealed, bought), `Mk1Rifle` (product), Assembly Bench blueprint wired as the "Printed Furniture" reward, contract **"Hold the Line"** (deliver a Mk1 rifle), Merv lines.
- [ ] **Luke:** **Phase 1 gate** — does each machine feel worth unlocking on its own? Is the first rifle the "this is GRIDFALL" moment? Note anything slow or confusing.

## Phase 2 — Map blockout + smaller garage
Goal: a grey-box world so shooting has a home, and a garage sized to hold exactly one of each launch machine.
- [ ] **M1** S — layout spec in [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]]: central spawn, plot ring, open shooting areas, paths; garage **same length, one door wide — widen only if one of each launch machine won't fit** (Generator, E-Forge, Bench Mill, Drill Press, Lathe, FDM Printer, Assembly Bench, Terminal); how the blockout is built (code-built parts, or Luke in Studio). Luke present.
- [ ] **M2** R+V — new garage size; **placement limits come from shop size** (no level gate); old saves' out-of-bounds machines carried inside (existing migration). Tests.
- [ ] **M3** V — grey-box blockout of spawn, plot ring and shooting areas.
- [ ] **Luke:** walk spawn → plot → shooting areas; sizes and distances feel right.

## Phase 3 — Fire it
Goal: shoot the rifle you built anywhere you have ammo; hits score; drones scan and fight back if you're armed. Design page: [[AI & Game Workspace/Game Design/Wave Defense & Test Range]].
- [ ] **F1** S — weapon spec: equip from the hotbar, fire, reload; which part drives which stat; **rarity sets round accuracy, especially under sustained fire** (a Common rifle can still crit); **criticals from weak points**; durability states (wear only from firing); ammo bought with Cells. Luke present.
- [ ] **F2** S — world spec: shootable props (bottles, signs, targets, more) with weak points; **score = hits, with multipliers for consecutive hits and criticals**; score → XP → **personal level (just a number in the first loop)**; drones (patrol, **scan when close, attack only if a gun is in your hotbar**); player health; death → **respawn at your garage with all your stuff** (no armor in the first loop); **PvP only when both players turn it on**, a marker with their level above their head, a **combat timer** that blocks switching it off right after dealing or taking damage. Luke present.
- [ ] **F3** R — `WeaponRules`: stats from parts + rarity, spread under sustained fire, fire rate, magazine, ammo use, crits, wear per shot. Tests.
- [ ] **F4** V — **hotbar**: 4 slots, holds anything; held items show a code-built model.
- [ ] **F5** V — equip / fire / reload as a Roblox Tool; client shows the shot, **server checks** it (rate, ammo, line of sight); bullets pass through other players unless PvP rules allow the hit.
- [ ] **F6** V+C — shootable props with weak points placed on the blockout; hit reactions.
- [ ] **F7** R+V — score with multipliers → XP → personal level (saved, shown on the HUD). Tests.
- [ ] **F8** C — ammo item + Market price (Cells); repair at the Assembly Bench (swap the worn part).
- [ ] **F9** R+V — drones: patrol, scan, attack if armed; player health; respawn at the garage. *Split if needed.*
- [ ] **F10** V — PvP setting (both players), above-head marker with level, combat timer.
- [ ] **Luke:** **Phase 3 gate** — is shooting your own rifle fun, and does build quality feel like it matters?

## Phase 4 — Core loop polish (the tutorial is Act 1)
Goal: a new player finishes Act 1, sells a gun and installs their first chip without help; nothing looks or sounds like a placeholder.
- [ ] **L1** S — Act 1 = the tutorial: map Merv's tutorial steps and the story contracts onto the whole loop, ending with the player's best Mk1. Luke present. Writes into [[AI & Game Workspace/Game Design/Progression & Campaign]].
- [ ] **L2** C+V — tutorial and contract changes from L1.
- [ ] **L3** C — Terminal contracts that buy guns (some with a quality bar).
- [ ] **L4** P — economy tuning: scrap, Nylon Filament, ammo, sell prices, chip value.
- [ ] **L5** C — sounds for every machine, the gun, drones and props.
- [ ] **Luke:** upload the 3 UI sprites from `assets/ui/` (Asset Manager) and send the ids.
- [ ] **L6** paste the sprite ids into `Theme.SPRITES` (cut corners appear everywhere at once).
- [ ] **L7** start screen + player menu restyled to A+. One reference PNG, two rounds max.
- [ ] **L8** Terminal (Mail + new Market) restyled to A+. One reference PNG, two rounds max.
- [ ] **Luke:** re-export the Bench Mill FBX in Steel Town colours.
- [ ] **Luke:** new-player test (someone who has never seen the game).

## Phase 5 — Map art pass
Goal: the grey-box turned into finished Kessler Valley art in the one house style. Can overlap Phase 4.
- [ ] **W1** S — art direction for spawn (with Merv), plot ring, shooting areas and props; one reference image. Luke present.
- [ ] **W2** Blender / Studio build chunks, split by area once W1 is done.
- [ ] **W3** V — performance check with full servers, many machines and drones.
- [ ] **W4** Blender machine models (Luke 2026-11-08): Lathe, FDM Printer, Assembly Bench, then every other code-built machine. **Each model builds in its own chip box** (card slot + screen named `ChipBox` / `ChipSlot` / `ChipLed` / `ChipScreen`, so the floppy screen code keeps working), shaped to fit that machine — the code-built boxes are uneven placeholders (Luke 2026-11-08). The code-built models are placeholders until then. One machine per chunk; each keeps its placeholder's part names (the code moves them by name), saved in `ServerStorage.Models` under the same name.
- [ ] **Luke:** the map looks finished and every reachable area is dressed.

## Phase 6 — 🚩 Publish gate: GRIDFALL: WEAPONSMITH
The loop and nothing else: buy scrap → smelt → machine → print → assemble → shoot → sell → upgrade.
- [ ] **P1** V — fix list from the new-player test and Phase 5 performance check.
- [ ] **Luke:** whole loop works on a fresh save, start to finish.
- [ ] **Luke:** saves safe (leave, rejoin, server hop).
- [ ] **Luke:** Game Settings › Security allows runtime mesh editing (or the carved billet breaks live).
- [ ] **Luke:** Maturity & Compliance questionnaire (guns → Moderate expected; answer PvP questions to match the opt-in setting).
- [ ] **Luke:** experience page — name GRIDFALL: WEAPONSMITH, icon, thumbnails, description.
- [ ] **Luke:** private alpha (5–10 players).
- [ ] **P2** V — alpha fixes.
- [ ] **Luke:** publish.

## Phase 7 — After launch (chunk each when it's next)
1. **Raids** first — MERIDIAN drones attack your plot, soon after players learn to shoot. Design: [[AI & Game Workspace/Game Design/Progression & Campaign]] §6b.
2. **Rooms** — the workshop grows room by room, including a **firing range room**. Design: [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]].
3. Then decide. Not ordered yet: Merv's bigger role (**Sensor Housing** after the first loop, scanner, supply crates, upgrades, weapon modules) · forklift + logistics · E-Forge Wire and Sheet (electrical parts, bullets, new gun parts) · more Print Files · mill Part Drawings for metal magazines, grips, stocks · Battery · Round Press · Finish Booth · Band Saw + armor · factions · more guns · automation (CNC rework + Crew) · Acts 2–4 and Relight · co-op wave-defense arena · Robux shop.

## Ordering rules (why this order)
1. **Prove fun before breadth** — every machine gets its own playtest before the next starts.
2. **Every machine makes something you can sell right away**, and in Phase 1 every one of those things goes into the Mk1.
3. **Systems before content:** build an engine once; new products are data rows.
4. **The launch loop first, everything else after:** nothing from Phase 7 becomes a dependency of Phases 1–6.
5. **A home before shooting:** the blockout (Phase 2) comes before the gun leaves the bench (Phase 3).

## Risks
- **Phase 1 is the biggest stretch so far** (four machines, the E-Forge rework, chips, the Market rework). Mitigation: Drill Press and Lathe reuse the Cut engine; the Printer reuses process-machine code; the Assembly Bench is simpler with big parts only.
- **Phase 3 is several new kinds of code at once** (Tools, hit checks, drones, health, PvP). Expect F5 and F9 to need a second session; split rather than push.
- **Save data:** every new item and machine is a new saved id. Never rename; never reuse a retired id; grant missed rewards to existing saves in the same chunk.
- **Published-game settings:** the carved billet needs runtime mesh editing allowed — check before any public test.

Related: [[Human Workspace/GRIDFALL Roadmap]] · [[AI & Game Workspace/Game Design/First Gun Spec]] · [[AI & Game Workspace/Game Design/Project Status]] · [[AI & Game Workspace/Game Design/Progression & Campaign]]
