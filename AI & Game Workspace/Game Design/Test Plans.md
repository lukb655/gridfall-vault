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

## D1g — Machines face you when placed + front marker (2026-11-03) — 5 minutes
- [ ] Inventory → a Generator / E-Forge / Terminal blueprint → **Place** → the ghost has an orange **FRONT** stripe on one side and an orange **chevron** on the floor pointing away from it, on the side toward you.
- [ ] Walk around the ghost (or move the aim to the other side of you) → it turns so the FRONT side keeps facing you; the info line says **"Facing you (rotate to turn it)"**.
- [ ] Press **R** / **X** (gamepad) / **Rotate** (touch) → it turns a quarter each press and stops following you; the info line shows **Rotation N°**; the stripe and chevron turn with it.
- [ ] Place it → the real machine's front (E-Forge door, Generator panel, Terminal screen) is on the side the stripe was on.
- [ ] Reorganize Shop → pick a machine up → stripe + chevron show its current front; rotating moves them; drop → front matches.
- [ ] Bench Mill and Drill Press: same check (operator side = FRONT).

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
