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

## D6c-1 — FDM Printer machine (2026-11-08) — 3 minutes
Only the machine itself: printing needs the slicer panel (D6c-2) and the Print Files (D6d).
- [ ] Dev panel → **+1 FDM Printer Blueprint** → it's in the backpack (Blueprints) → place it. It's a steel cabinet with an open printer frame on top, a black bed, gantry with an orange head, a filament spool on the right and a small monitor on an arm at the front-left reading "SLICER / READY".
- [ ] Rotate it while placing: the monitor and cabinet front always face you; the model stays inside its 1 × 1 square.
- [ ] The lamp on top follows the state (grey / red). (The floating "FDM Printer" label is gone since LA2a.)
- [ ] Walk up: "Use" prompt opens the old machine panel with no recipes (expected until D6c-2 / D6d). No "Fix fault" prompt shows.
- [ ] An old save that placed the greybox Printer before: it loads as the new printer model.
- [ ] Output window: no red errors from MachineService / MachineVisuals / PrinterModel.

## LA2a — Look-at prompts on the FDM Printer (2026-11-08) — 4 minutes
New: aim at a part of the Printer → orange outline + corner brackets + one cream prompt plate. Other machines still use the old prompts.
- [ ] Place an FDM Printer. No floating title above it; **"FDM PRINTER"** stencil on the cabinet front, under the drawer.
- [ ] Walk up and aim at the **monitor**: orange outline + brackets on it, plate "USE" with "IDLE · READY" (or "NO POWER" without gas). **E** (keyboard) / **X** (controller) opens the machine panel.
- [ ] Aim at the **drawer**: plate "CHIPS" / "CHIP SLOT · EMPTY". **Hold** E / X: orange bar fills, then the Chips panel opens. Put a chip in → the line shows its name.
- [ ] Aim away from the printer (floor, wall): no outline, no plate. Only one plate is ever on screen.
- [ ] Mouse: the pointer aims; controller + touch: the screen centre aims. Touch: tap the plate.
- [ ] Too far (over ~10 studs): nothing shows. A friend's printer: nothing shows.
- [ ] Build mode / a panel open: no plate.
- [ ] (Needs a print, D6c-2) During a fault the print head shows "FIX FAULT · FAULT · FIX IT · 4 S" and the monitor shows nothing.
- [ ] E-Forge, Generator, Bench Mill, Terminal next to it: their old prompts still work.
- [ ] Output window: no red errors from LookAtController / LookAtService.

## Next to be written (with their code)
- D6 FDM Printer · D7 Assembly Bench · Phase D gate.

## Passed (checklists in git history)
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
