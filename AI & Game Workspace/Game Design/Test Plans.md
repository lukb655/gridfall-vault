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

## Tonight (2026-11-12) — about 25 minutes
Today's work was the Assembly Bench spec (D7a) and its rules (D7b): rules only, nothing new to see in Studio yet. So tonight is one quick safety check, then the older checklists still open below.
1. D7b safety check (2 min)
2. D5d Barrel Run (5 min)
3. LA2b E-Forge + Generator prompts (4 min)
4. LA2c Generator Start / Stop (3 min)
5. Chip box redesign (4 min)
6. LA3b Chips in the pause menu (3 min)

No checklist, just notes if something feels off: Drill Press feel (D1) and Lathe feel (D5).

## D7b — Assembly rules safety check (2026-11-12) — 2 minutes
D7b added one optional field to the step log every hand-made part carries (`ItemHistory`). This checks nothing old broke.
- [ ] After `git pull`, press Play: your save loads, no red errors in Output.
- [ ] Backpack → a part made before today → **Stat card**: every old step still shows (machine, drawing, score, rarity).
- [ ] Mill or drill one new part → its Stat card shows the new step.
- [ ] Leave and rejoin → both Stat cards read the same as before.

## D5d — Barrel Run contract (2026-11-08) — 5 minutes
- [ ] Your current save (Round Stock already done): Terminal → Mail → old mail "Round Stock" shows ATTACHED: Lathe Blueprint + CLAIM ATTACHMENT. Claim → Lathe Blueprint in the backpack; the button goes and can't be claimed again.
- [ ] Mail now has "Barrel Run" from Rosie (1 Mk1 Barrel → 450 Cells); Merv flies over with his lathe line (mentions the forklift).
- [ ] Turn a barrel, deliver it → +450 Cells, the barrel leaves the backpack.
- [ ] Market Sell tab lists Mk1 Barrel at 220.
- [ ] New save (Dev: reset contracts): deliver 2 Round Stock → "+300 Cells, +1 Lathe Blueprint" and no CLAIM on that letter afterwards.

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
- D7c-1 Assembly Bench machine · D7c-2 bench view · D7d Mk1 Rifle + "Hold the Line" · E3 work orders in Mail · Gate 1.

## Passed (checklists in git history)
- D6e — Printer fix pass (2026-11-08) — passed 2026-11-12
- D6d — Print Files + Printed Furniture, full print loop (2026-11-08) — passed 2026-11-12
- D6c-2 — Printer slicer panel (2026-11-08) — passed 2026-11-12
- D6c-1 — FDM Printer machine (2026-11-08) — passed 2026-11-12 (look parked for Phase 5)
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
