---
title: Test Plans
date: 2026-10-21
tags: [testing]
---

# Test Plans

Manual Roblox Studio playtests for Luke. Each line: **do** → **expect**. Tick what passes, write anything odd underneath, then tell Claude (it updates [[AI & Game Workspace/Game Design/Project Status]] and ticks the Roadmap). Newest first. Passed checklists fold to one line at the bottom.

## How to test
1. PowerShell: `cd C:\Dev\gridfall` → `git pull` (everything is on `main`).
2. Open Studio — Script Sync loads the new scripts (if it asks, choose **Keep Disk**) → **Play**.
3. Dev panel (Studio only) for Cells, blueprints, kits and contract resets.
4. Broken? Tell Claude what you saw; it rolls back with `git revert` if needed.

---

## D5d — Barrel Run contract (2026-11-08) — 5 minutes
- [ ] Your current save (Round Stock already done): Terminal → Mail → old mail "Round Stock" shows ATTACHED: Lathe Blueprint + CLAIM ATTACHMENT. Claim → Lathe Blueprint in the backpack; the button goes and can't be claimed again.
- [ ] Mail now has "Barrel Run" from Rosie (1 Mk1 Barrel → 450 Cells); Merv flies over with his lathe line (mentions the forklift).
- [ ] Turn a barrel, deliver it → +450 Cells, the barrel leaves the backpack.
- [ ] Market Sell tab lists Mk1 Barrel at 220.
- [ ] New save (Dev: reset contracts): deliver 2 Round Stock → "+300 Cells, +1 Lathe Blueprint" and no CLAIM on that letter afterwards.

## D6e — Printer fix pass (2026-11-08) — 5 minutes
- [ ] Open the slicer, load filament (A or click): status READY, **PRINT** + **UNLOAD** buttons show; both work with mouse and controller.
- [ ] Stop the Generator with the panel open: red **NO POWER · …** line, Print greyed; press Print → red message from the server. Start it again → line clears.
- [ ] With the Generator stopped: printer's screen power light goes dark, status icon red (panel shut too).
- [ ] ORIENTATION: 0° = part flat on the bed; turning it tips the part up (90° on end), dial stands behind the bed, needle follows the part.
- [ ] Print → the part builds up in layers at its tilt.
- [ ] Anything still dead: copy any red / orange `[PrinterController]` or `[MachineService]` lines from Output to Claude.

## D6d — Print Files + Printed Furniture (2026-11-08) — 8 minutes
Also the full print loop the D6c-2 checklist couldn't test.
- [ ] Your current save (Barrel Run done): Mail → "Barrel Run" shows ATTACHED: FDM Printer Blueprint + 3 Print Files → CLAIM (needs 4 free slots) → all four in the backpack; can't claim again.
- [ ] Mail has "Printed Furniture" from Rosie (magazine + grip + stock → 600 Cells + Assembly Bench Blueprint); Merv's printer line plays.
- [ ] Market Buy → Raw Materials lists **Nylon Filament** (15). Buy 3. Print Files show under Print Files, locked (not for sale).
- [ ] Place the printer → screen → Use: the picker shows the three files (LB/RB). A loads a spool; set angle / infill / speed → A Print. Part grows on the bed; EST. TIME counts down.
- [ ] If a PRINT FAULT shows: A within 5 s saves it; let one run out once → Scrapped Part.
- [ ] Collect → part in the backpack with a rarity; BEST SCORE updates; speed zones now coloured.
- [ ] Print all three and deliver → +600 Cells + Assembly Bench Blueprint (it can't be placed yet — expected until D7).
- [ ] Dev panel **+3 Print Files + 4 Nylon Filament** works on a fresh save.

## D6c-1 — FDM Printer machine (2026-11-08) — 3 minutes
Only the machine itself: printing needs the slicer panel (D6c-2) and the Print Files (D6d).
- [ ] Dev panel → **+1 FDM Printer Blueprint** → it's in the backpack (Blueprints) → place it. It's a steel cabinet with an open printer frame on top, a black bed, gantry with an orange head, a filament spool on the right and a small monitor on an arm at the front-left reading "SLICER / READY".
- [ ] Rotate it while placing: the monitor and cabinet front always face you; the model stays inside its 1 × 1 square.
- [ ] The lamp on top follows the state (grey / red). (The floating "FDM Printer" label is gone since LA2a.)
- [ ] Walk up: "Use" prompt opens the old machine panel with no recipes (expected until D6c-2 / D6d). No "Fix fault" prompt shows.
- [ ] An old save that placed the greybox Printer before: it loads as the new printer model.
- [ ] Output window: no red errors from MachineService / MachineVisuals / PrinterModel.

## D6c-2 — Printer slicer panel (2026-11-08) — 4 minutes
No Print Files exist until D6d, so this checks the panel itself; the full print → fault → collect loop joins the D6d checklist.
- [ ] Aim at the printer's screen → **Use** → the **FDM PRINTER · SLICER** panel opens (not the old machine panel). Left: a 3D bed with a ring of ticks and an orange needle; right: Print File box reading **NO PRINT FILES**, three sliders, EST. TIME / FAULT RISK / BEST SCORE (all "—"), no main button.
- [ ] Controller: D-pad up/down moves the orange edge between ORIENTATION / INFILL / SPEED; left stick / D-pad left-right changes the value in 5s (hold for repeat); hold **LT** → steps of 1. ORIENTATION wraps 355° → 0°, and the part + needle on the bed turn with it.
- [ ] Right stick orbits the 3D view (the world camera doesn't spin). Keyboard: W/S pick, A/D change (Shift = 1s), right-drag the view orbits. Touch: drag a slider; drag the view to orbit.
- [ ] Speed reads SLOW / STEADY / FAST / INSANE and "ZONES SHOW AFTER YOUR FIRST PRINT".
- [ ] B (or Backspace / CLOSE) closes it; walking ~16 studs away closes it; the screen's Use prompt comes back.
- [ ] Output: no red errors from PrinterController / MachineService.

## LA2b — Look-at prompts on the E-Forge + Generator (2026-11-08) — 4 minutes
- [ ] E-Forge: no floating title; **"E-FORGE"** stencil above the door. A small dark **chip box** (stencil "CHIPS", little window) under the gauge on the right-hand strip.
- [ ] Aim at the right-hand **control strip**: outline + plate "USE" / "IDLE · EMPTY" (or "LOADED · READY", "NO POWER"). E / X opens the Forge panel.
- [ ] Aim at the **chip box**: plate "CHIPS"; a press opens the Chips panel. Install a chip → its window turns orange and the line shows the chip's name.
- [ ] Generator: no floating "Generator / kW" title; **"GENERATOR"** stencil on the yellow tank. The gas gauge above it still counts down.
- [ ] Aim at the **yellow gas tank** (not full): plate "HOLD TO REFUEL" / "FUEL 40% · 2:10 LEFT" (or "OUT OF GAS · FUEL 0%"). Hold E / X: glug sound + bar fills; at full, "Refueled" toast and the engine starts. Let go early → nothing.
- [ ] Full tank: aiming at the tank shows nothing. Left click / RT no longer refuel on their own.
- [ ] Touch: aim the centre at the tank, hold the plate.
- [ ] Tutorial step "FILL IT UP" shows the new key hint and still completes.
- [ ] Output window: no red errors / LookAtService warnings.

## LA2c — Generator Start / Stop (2026-11-08) — 3 minutes
- [ ] Fuel a Generator. Aim at the small olive **control panel** on its front: plate "STOP" / "RUNNING · 15 KW OUT".
- [ ] Press E / X: toast "Generator stopped"; panel screen says **STOPPED**, lamp red, gauge above reads "Stopped 3:40" and stops counting down. Plate now "START" / "STOPPED · FUEL 70%".
- [ ] While stopped: a machine's Start says "Generator is stopped - start it at its control panel". HUD Electricity panel shows the generator as STOPPED.
- [ ] Press Start: toast "Generator running"; gas carries on from the same amount; machines can start again.
- [ ] Start a deck (or spin the Bench Mill), then try Stop → refused "Machines are running on this power - wait for them to finish".
- [ ] Stop, then hold to refuel: tank fills, generator stays STOPPED until you press Start.
- [ ] Rejoin while stopped: still stopped, same gas left.
- [ ] Output window: no red errors / LookAtService warnings.

## Chip box redesign (2026-11-08) — 4 minutes
- [ ] Printer, E-Forge, Bench Mill, Drill Press, Lathe each show the same chip box on the **operator side**: slot on top, small LED, screen below. Bench Mill's is now on the front, not the rear (its "BENCH MILL" plate moved with it).
- [ ] Empty: screen reads "CHIP SLOT / ▲ INSERT CHIP", LED dark.
- [ ] Install the Round Die Chip in the E-Forge: LED orange; screen shows a **green** (Uncommon) floppy with a ◎ on its label, "UNCOMMON" + "ROUND DIE". Remove it → back to empty.
- [ ] Aim at each chip box → "CHIPS" prompt; press opens the Chips panel. Printer: Chips is the box now, not the whole drawer.
- [ ] Nothing clips badly: E-Forge box sits between the deck tray and the (raised) gauge; Drill box over the drawers' right end; Lathe box on the right cabinet door; Printer box on the drawer's right.
- [ ] Output: no red errors.

## LA3b — Chips inside the hands-on views (2026-11-08) — 3 minutes
- [ ] Bench Mill: load a billet, press B (or Backspace / touch PAUSE) → pause menu shows RESUME, **CHIPS**, FINISH, ABANDON, STEP AWAY.
- [ ] Pick CHIPS → pause menu hides, the Chips panel opens over the cut. D-pad / A install a chip, X takes it out, the machine's chip screen updates.
- [ ] Press B (or ✕ / Esc) → the panel closes and you're straight back in the cut (not the pause menu); the cut carries on normally.
- [ ] Same on the Drill Press and Lathe.
- [ ] Touch: PAUSE → tap CHIPS → tap ✕ returns to the cut.
- [ ] Output: no red errors.

## Next to be written (with their code)
- D6 FDM Printer · D7 Assembly Bench · Phase D gate.

## Passed (checklists in git history)
- LA3a — Look-at prompts on Bench Mill, Drill Press, Lathe, Terminal (2026-11-08) — passed 2026-11-08
- LA2a — Look-at prompts on the FDM Printer (2026-11-08) — passed 2026-11-08
- Machine tuning pass — shared top stat row + lathe feel (2026-11-08) — passed
- D5c-2 — Lathe view (2026-11-07) — passed 2026-11-08
- Backpack on the top bar (2026-11-07) — passed 2026-11-08
- D5c-1 — Lathe machine + server (2026-11-07) — passed 2026-11-08
- G1 + G2 + G3 — Controller glyphs, button kit, kit on every screen (2026-11-07) — passed 2026-11-08
- D2a — Item stat cards + drilling rarity limit (2026-11-03) — passed 2026-11-08
- D1g — Machines face you when placed (2026-11-03) — passed 2026-11-08
- D1f — Each save slot keeps its own Cells (2026-11-03) — passed 2026-11-08
- D4 — Upgrade Chips letter, Round Stock, E-Forge output picker + chip slot, Mail tabs, centred tutorial card (2026-11-07) — passed
- D3c + D3d — Machine chip slots, Terminal Market rework (2026-11-07) — passed
- D1c — Drill Press scored run (2026-11-03) — passed (bugs → Roadmap D1f, D1g, D3d, D4c)
- D1a — Drill Press 3D view (2026-11-03) — passed
- Blueprint build menu + Reorganize Shop (2026-11-03) — passed
- Audit restore check (2026-11-03) — passed
- Phase C — HUD layout + A+ restyle (2026-10-20) — passed overall (Luke)
- B5 — Smaller base plot (PR #18, 2026-10-20) — passed
- B4 — Player menu tabs (PR #17, 2026-10-20) — passed
- B3.2 — Act 1 story contracts (PR #16, 2026-10-20) — passed
- B3.1 — Merv runs the tutorial (PR #13, 2026-10-19) — passed
- B3 — Popup tutorial (2026-10-19) — passed overall
- B2 — Save slots (PR #11, 2026-10-19) — passed
- Phase A — Bench Mill (2026-10-18) — gate passed

Related: [[AI & Game Workspace/Game Design/Project Status]] · [[AI & Game Workspace/Rules & Standards/Development Quality Gates]]
