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

## D7c-2 — Assembly Bench view (2026-11-12, fix pass 2026-11-13) — 10 minutes
Setup: Dev → **+1 Assembly Bench Blueprint** → place it (an old bench from D7c-1 is fine — re-place it so its trays swap sides); Dev → **+1 of each rifle part** twice (so there are two of each).
- [ ] Operate the bench → your character stands still and **disappears** (your screen only; back when you leave), the camera looks down from the front-left: cradle in the middle, metal parts in the **left** tray, prints in the **right** tray. Six cards: receiver / barrel / module on the left, grip / stock / magazine on the right.
- [ ] Right stick (or right-drag, or a touch drag) **orbits all the way round** the bench and stays where you leave it; up / down tilts the view; mouse wheel zooms; R3 snaps it back to the start.
- [ ] D-pad / left stick (WASD / arrows on keyboard) moves the orange cursor between cards. Each card shows rarity · score · wear and "x2".
- [ ] Pick the barrel first → "Receiver first", nothing happens. Pick the receiver → a short list of your two → A → it drops into the cradle, "Receiver in the cradle". Five glowing orange **snap points** appear round it: a see-through outline box, an orange diamond (visible through the bench) and the slot name.
- [ ] Pick the barrel → it floats beside its slot, turned a bit, with a white dot and an orange line to its diamond. Left stick slides it (relative to the camera), **LB / RB turn**, **LT / RT tilt**, hold **Y** = slow; right stick still orbits. The other slots dim. The top line says TOO FAR (stud · degrees) until close, then SNAP OK · FIT ~N and the line, box and diamond turn green.
- [ ] A while TOO FAR → the ghost pulses red, nothing sent. A while green → it snaps where you left it, toast "barrel on - fit N", card says ON · fit N.
- [ ] Hold A on the fitted barrel's card → the bar fills → it comes off back to the tray; snap it again (only the last snap counts). Hold A on the receiver → "The receiver stays in".
- [ ] B while holding a part → it goes back to the tray. B with nothing held → pause menu: Resume / Finish / Abandon / Step away. Finish says "Snap all six parts first (N / 6)" in red until all six are on.
- [ ] Step away with 3 parts on → Operate again → the 3 parts are still on (now sitting dead-centre).
- [ ] Abandon (press twice) → every part off, all still in the backpack.
- [ ] Mouse: drag slides the held part, wheel turns it, Shift+wheel tilts, Q E / Z C too, a click snaps; right-drag looks. Touch (Studio device emulator): drag slides, two-finger twist turns, TILT ▲ ▼, SNAP, BACK, MENU, FINISH.
- [ ] All six on → the top says ALL SIX ON · HOLD X TO FINISH → **hold X** (F on keyboard) → FINISHING % → the rifle lifts and turns in its rarity colour (no crash; Finish in the pause menu does the same); the card shows MK1 RIFLE, its rarity, the assembly score, six part rows (machine chain · rarity · wear · fit), ASSEMBLY, six stat bars and "IN YOUR BACKPACK".
- [ ] BUILD ANOTHER reopens the bench (empty); DONE gives the camera back with a toast "... · in your backpack". Backpack: one Mk1 Rifle, the six parts gone.
- [ ] Bench Mill / Drill Press / Lathe: Finish card and pause menu look and work as before.
- [ ] Walk away mid-build → the view closes, "the parts stay on it". Output: no red errors.

## Next to be written (with their code)
- D7d Mk1 Rifle + "Hold the Line" · E3 work orders in Mail · Gate 1.

## Passed (checklists in git history)
- D7c-1 — Assembly Bench machine + server (2026-11-12) — passed 2026-11-12
- D7b — Assembly rules safety check (2026-11-12) — passed 2026-11-12
- LA3b — Chips inside the hands-on views (2026-11-08) — passed 2026-11-12
- Chip box redesign (2026-11-08) — passed 2026-11-12
- LA2c — Generator Start / Stop (2026-11-08) — passed 2026-11-12
- LA2b — Look-at prompts on the E-Forge + Generator (2026-11-08) — passed 2026-11-12
- D5d — Barrel Run contract (2026-11-08) — passed 2026-11-12 (Drill Press + Lathe feel: no notes)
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
