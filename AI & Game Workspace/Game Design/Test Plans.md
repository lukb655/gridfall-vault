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

## Audit restore check (2026-10-21) — 3 minutes
- [ ] Load a slot → the top-centre bar shows a **small vertical power gauge + "N KW FREE"**, Cells and the gear, flush with the top of the screen.
- [ ] The Inventory side button sits **inside** its frame (nothing spills out to the right).
- [ ] Tracked contract card is in the **top-right corner**; Settings → **Contract card** off hides it, on brings it back.
- [ ] Controller: D-pad tips are drawn as D-pad icons, not text.
- [ ] CNC screen → Parts tab shows locked **Drilled Mk1 Receiver** and **Mk1 Barrel** cards.

## Blueprint build menu + Reorganize Shop (2026-10-22) — 8 minutes
- [ ] No **Build** button on the left side bar; B / controller Y do nothing outside a menu.
- [ ] New slot → Inventory holds **Terminal, Generator, E-Forge, Bench Mill** blueprints. Old slot with no Terminal placed → a **Terminal Blueprint** appears.
- [ ] Pick the Generator Blueprint → **Place** (controller **Y**) → the Inventory closes and a green ghost follows your aim → click / RT places it → build mode closes, the blueprint is gone.
- [ ] Place mode: **R / X** rotates; **B / Backspace** cancels and keeps the blueprint.
- [ ] Inventory → **Reorganize Shop** (controller **LT**) → aim at a machine (orange outline) → click / RT picks it up → drop it elsewhere; **B** while holding cancels the move.
- [ ] Reorganize → aim at the E-Forge → **X** (controller **Y**) removes it → toast "+1 E-Forge Blueprint" → the blueprint is back in the Inventory and places again.
- [ ] Remove the Terminal → its blueprint comes back; the Terminal Blueprint has **no Destroy button**.
- [ ] Market → Blueprints tab has **no CNC Blueprint**. A CNC Blueprint you already own shows **Locked** instead of Place.
- [ ] Touch (device emulator): Place / Rotate / Cancel buttons; in Reorganize: Pick up / Remove / Done.
- [ ] Tutorial steps "Place the Generator / E-Forge / Terminal / Bench Mill" say Inventory → Place and still tick off when placed.

## D1a — Drill Press 3D view (preview) — 10 minutes
Nothing here is scored or saved yet; it's about feel.
- [ ] Dev panel → **+1 Drill Press Blueprint** → Inventory → Drill Press Blueprint → **Place** → put the Drill Press (1 × 1) down → a code-built drill press appears.
- [ ] Walk up → **Operate** → the camera drops to the vise; your character stands still; the drill readouts (depth gauge, tips) appear.
- [ ] Left stick / WASD slides the vise; **LT / Ctrl** is slower; D-pad / arrows nudge one cell.
- [ ] **A / E** starts the spindle (sound + spin); RT / Space / left mouse feeds the bit down — **how far you squeeze = how deep**; let go → it springs back up.
- [ ] While the bit is in the metal the vise won't move; a hole and chips stay after it comes up; the depth gauge shows thirds.
- [ ] Right stick / right-drag looks around within limits; **Y** / wheel zooms; **R3 / R** resets; **X / C** gives a fresh billet; **B / Backspace** leaves and the normal camera comes back.
- [ ] Touch (Studio device emulator): stick, SPINDLE, FEED (hold), NEW, LEAVE all work.
- **Answer for D1b:** does trigger-depth feel right? Should the vise move freely or snap to the drawing's hole spots? Anything confusing?

## Next to be written (with their code)
- D1c Drill Press scored run · D2 Lathe · D3 Printer + Battery · D4 Assembly Bench · Phase D gate.

## Passed (checklists in git history)
- Phase C — HUD layout + A+ restyle (2026-10-20) — passed overall (Luke)
- B5 — Smaller base plot (PR #18, 2026-10-20) — passed
- B4 — Player menu tabs (PR #17, 2026-10-20) — passed
- B3.2 — Act 1 story contracts (PR #16, 2026-10-20) — passed
- B3.1 — Merv runs the tutorial (PR #13, 2026-10-19) — passed
- B3 — Popup tutorial (2026-10-19) — passed overall
- B2 — Save slots (PR #11, 2026-10-19) — passed
- Phase A — Bench Mill (2026-10-18) — gate passed

Related: [[AI & Game Workspace/Game Design/Project Status]] · [[AI & Game Workspace/Rules & Standards/Development Quality Gates]]
