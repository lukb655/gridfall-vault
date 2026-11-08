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

## Machine tuning pass: shared top row + lathe feel (2026-11-08) — 8 minutes
- [ ] Bench Mill, Drill Press and Lathe all show the same tile row at the top: PROGRESS · OVERCUTS · SURFACE · … · ON PACE, with a status line under it and the machine's name plate on the left below that. Nothing overlaps on a phone-size screen.
- [ ] Mill: FEED tile has a little gauge with a cream clean mark; goes red ROUGH past it.
- [ ] Drill: SPINDLE ON / OFF tile; DEPTH · STOP tile shows level and stop (e.g. 1/3 · THRU) with the gauge + stop mark; "Spindle off - A / E to start it" under the tiles while it's off.
- [ ] Lathe: the camera looks down more steeply; the tool's tip touches the bar's edge the moment chips start (no longer sinks in first).
- [ ] Lathe: small stick pushes creep; tool in / out is half the carriage speed; LT is slow (1.2).
- [ ] Lathe: the guide line is thicker; under the tool it's fatter and already shows the result (gold = still above, green = this depth lands on the line, red = too deep). A slice that reaches its line flashes.
- [ ] Lathe: TO LINE tile counts down (e.g. 1.5 … 0.3) → ON LINE (green) → OVER (red) as you push in; SURFACE shows the smooth %.

## D5c-2 — Lathe view (2026-11-07) — 12 minutes
Setup: as D5c-1 (Lathe placed, Round Stock in the backpack, T-04 unlocked).
- [ ] Hold E / X on the Lathe → drawing picker → T-04 → 1 Round Stock is taken, the camera drops to the bar from your side: chuck on the LEFT, tailstock on the RIGHT, tool at the bottom of the screen. A gold line runs along the bar's near side.
- [ ] HUD: "LATHE" plate top-left (T-04 · OVERCUTS 0/8 · pace), top-centre SPINDLE OFF · FEED gauge with a dark clean mark · CUT 0%; control tips along the bottom.
- [ ] Spindle off: push the tool into the bar (W / stick up) → it stops at the metal with "Turn the spindle on first".
- [ ] A / E → SPINDLE ON, the bar + chuck spin (scribe marks blur), motor sound. Push in slowly → chips fly, the slice under the tool shrinks and goes bright; the line turns green where you hit it.
- [ ] Go too deep → the line goes red there, the slice turns rust-red, overcut pulse + sound; OVERCUTS counts up.
- [ ] Slam the stick (or Shift + A/D while cutting) → feed gauge turns amber, "CHATTER", dark rings on the bar. A slow skim over them (with metal left above the line) makes them bright again.
- [ ] With the tool in the metal, A → "Back the tool out before you stop the spindle".
- [ ] Keyboard: hold left mouse → the tool follows the pointer; arrows nudge one cell; LT / Ctrl = slow; right-mouse drag orbits a little and snaps back; wheel / Y zooms toward the tool; R resets.
- [ ] B / Backspace / Menu → pause menu (spindle stops). Resume with the tool in metal → "Back the tool out, then start the spindle"; S backs it out.
- [ ] Step away from the pause menu → view closes; Operate again → the bar comes back exactly as cut.
- [ ] Turn every slice to its line, hold X / F → the barrel rises off the lathe in its rarity colour and turns; the card shows ACCURACY / OVERCUTS / FINISH / TIME; Mk1 Barrel in the backpack. Its stat card row says LATHE · T-04.
- [ ] Cut another bar and ruin it (8 overcuts) → red flash + crack, Scrapped Part card.
- [ ] Generator off mid-cut → NO POWER, the bar winds down; back the tool out; power back → spindle starts again.
- [ ] Phone (Studio device emulator): left-half drag moves the tool, SPINDLE / FINE / FINISH (hold) / PAUSE buttons work.

## Backpack on the top bar (2026-11-07) — 2 minutes
- [ ] The left side buttons are gone; the top bar shows POWER · CELLS · backpack · gear.
- [ ] Click / tap the backpack → Inventory opens and the tile gets an orange outline; close it → outline goes.
- [ ] I (keyboard) and D-pad Up (controller) still open it; the tile's corner shows the I key cap / D-pad Up glyph.
- [ ] The bar still fits on a phone screen.

## D5c-1 — Lathe machine + server (Dev robot) (2026-11-07) — 8 minutes
Setup: Dev panel → "+1 Lathe Blueprint" and "+2 Round Stock". Use "Mark next contract done" until "Round Stock" is finished (T-04 unlocks with it).
- [ ] Place the Lathe from the Inventory: a 2 × 1 machine with a long bed, a dark chuck with 3 orange jaws on your left, a tailstock on your right, and a carriage with the tool in the middle. Nothing floats or pokes through the cabinet.
- [ ] Its label says "Lathe / Ready" (or "No Power" without 6 kW spare).
- [ ] Hold E / X on it: no error in Output (the view comes in D5c-2, so nothing opens yet).
- [ ] Dev → "Lathe robot: clean barrel" (stand next to it): 1 Round Stock is taken, the grey bar appears in the chuck, the chuck lights orange, the label goes "Cutting". Output: `done cutting: 100% cleared, 0 overcuts, 100% clean`, then `Finish: OK Mk1 Barrel - … (100)`. A Mk1 Barrel is in the backpack.
- [ ] "Lathe robot: rough (chatter)" → finishes, score about 75 (finish 0 of 25), lower rarity.
- [ ] "Lathe robot: ruin it" → ends early with a Scrapped Part (too many overcuts).
- [ ] "Lathe robot: turn half, stop" → stays loaded; "Bench Mill: Finish" → Scrapped Part (not finished). Repeat and use "Bench Mill: Abandon" → Scrapped Part.
- [ ] Generators off mid-run: robot waits ("no power"), label "Paused"; power back → carries on.
- [ ] Terminal Market lists the T-04 Mk1 Barrel drawing (used by the Lathe).

## G3 — Kit on every screen (2026-11-07) — 8 minutes
- [ ] Terminal: desktop app buttons, Mail / Market buttons and rows are square with the shine, phosphor text and a dim green outline that turns bright green under the cursor; LOG OUT is red. Footer shows glyphs (D-pad, A, LB RB, B) on a controller.
- [ ] Market categories: picking one turns its name amber (not stuck green).
- [ ] Inventory: slots shine; the picked slot has the orange outline + edge. Controller: Place / Stat card show **Y**, Destroy 1 **X**, Reorganize Shop **LT**; page line shows LB RB glyphs; no "(Y)" text.
- [ ] Build mode on a controller: the hint line shows RT / X / Y / B glyphs.
- [ ] Start screen and Settings: rows have the shine; the picked row has the orange edge (Settings toggles still change value).
- [ ] Player menu > Info: topic buttons' shine reaches both edges; text starts 12 px in.
- [ ] Tutorial card: NEXT / OK shows **A** (ENTER on keyboard); card 1 SKIP shows **B** (BKSP); later cards on a controller show **X** + "HOLD TO SKIP" and holding X still skips.
- [ ] Stat card (Inventory, Y on a part): footer shows LB RB / B glyphs. Chips panel and CNC footers show glyphs.

## G2 — Button kit (2026-11-07) — 6 minutes
- [ ] Open an E-Forge: every button is square with a soft shine on its top half and a dark lip along the bottom (no rounded corners).
- [ ] Mouse over a button → the shine brightens; click and hold → the shine goes off and the label sinks a little.
- [ ] Controller: Load shows **X**, Unload **Y**, Hold to Start **RT**, Chips **D-pad down** on the left of the button; no "(X)" / "(RT)" text. Keyboard / touch: no glyphs, label centred.
- [ ] E-Forge output tiles: the picked output has an orange outline + orange left edge.
- [ ] Chips panel: Take out shows the X glyph on a controller; moving through chip rows with the D-pad shows the orange selected look (no blue rounded ring).
- [ ] Bench Mill drawing picker: LOAD / CLOSE show A / B (ENTER / BKSP on keyboard); LOAD dims when the drawing can't load.
- [ ] Bench Mill pause menu: the picked row has the orange edge; Abandon's confirm turns its outline red. Finish card: CUT ANOTHER / DONE with A / B glyphs.
- [ ] Phone: Drill Press FEED / SPINDLE / STOP / PAUSE are cream glossy buttons; Bench Mill CUT / FINE / PAUSE are see-through dark ones; tapping shows the press.

## G1 — Controller glyph standard (2026-11-07) — 5 minutes
- [ ] Controller plugged in: HUD tips (Inventory, Build, power, gear) show **round glossy** A/B/X/Y and a **D-pad cross** with the pressed arm orange.
- [ ] Start screen, player menu (Saves / Stats / Info / Settings), Bench Mill pause menu and drawing picker: the footer line shows glyphs, not "▲ ▼" text.
- [ ] Open an E-Forge: the **Chips** button has the D-pad-down glyph; the footer shows LB RB, X, Y, RT, D-pad down, B glyphs.
- [ ] Tutorial card + top-right tutorial card: control tips show glyphs (e.g. D-pad Up Inventory, Y Place).
- [ ] Switch to keyboard: glyphs turn into cream key caps / plain text; touch hides them.

---

## D2a — Item stat cards + drilling rarity limit (2026-11-03) — 8 minutes
- [x] Cut a fresh Mk1 Receiver on the Bench Mill → Inventory → click it → a **Stat card** button sits above Destroy 1.
- [x] Press **Stat card** → a card shows the receiver, its rarity, and one row: **BENCH MILL · T-01 · Mk1 Receiver**, score **N / 100**, **RAW STOCK → (rarity)**, **+N rarity**.
- [x] Drill that receiver on the Drill Press → open the Drilled Mk1 Receiver's card → **two rows**: the Bench Mill row first, then **DRILL PRESS · T-03**, its score, **(blank's rarity) → (new rarity)**.
- [x] Drill a **Common** receiver really cleanly (Dev panel: **+2 Mk1 Receiver (Common)**, then drill well, or the **Drill robot: clean holes**) → it comes out **Rare at best**, never Epic or Legendary.
- [x] Controller: on a part, **Y** opens the card, **B** closes the card (the Inventory stays open), **B** again closes the Inventory.
- [x] Touch: tap the slot → tap **Stat card** → tap **✕**.
- [x] Old parts (made before today) and Dev-panel receivers → no Stat card button (nothing logged).
- [x] Metal Billet, Scrap Metal and blueprints → no Stat card button.

---

## D1g — Machines face you when placed + front marker (2026-11-03) — 5 minutes
- [x] Inventory → a Generator / E-Forge / Terminal blueprint → **Place** → the ghost has an orange **FRONT** stripe on one side and an orange **chevron** on the floor pointing away from it, on the side toward you.
- [x] Walk around the ghost (or move the aim to the other side of you) → it turns so the FRONT side keeps facing you; the info line says **"Facing you (rotate to turn it)"**.
- [x] Press **R** / **X** (gamepad) / **Rotate** (touch) → it turns a quarter each press and stops following you; the info line shows **Rotation N°**; the stripe and chevron turn with it.
- [x] Place it → the real machine's front (E-Forge door, Generator panel, Terminal screen) is on the side the stripe was on.
- [x] Reorganize Shop → pick a machine up → stripe + chevron show its current front; rotating moves them; drop → front matches.
- [x] Bench Mill and Drill Press: same check (operator side = FRONT).

---

## D1f — Each save slot keeps its own Cells (2026-11-03) — 4 minutes
- [ ] Load a slot, spend or earn Cells so it isn't 1,000 (Dev panel **+200 Cells**) → the top-centre bar shows the new amount.
- [ ] Player menu → Saves → **New** in an empty slot → the top-centre bar shows **1,000** Cells, not the old slot's amount.
- [ ] Open the Terminal in the new slot → its status line shows the same 1,000 Cells.
- [ ] Buy something → the top-centre bar goes down straight away (it's following the new slot, not frozen).
- [ ] Load the first slot again → the top-centre bar shows that slot's saved amount.

---

## Next to be written (with their code)
- D2 Lathe · D3 Printer + Battery · D4 Assembly Bench · Phase D gate.

## Passed (checklists in git history)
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
