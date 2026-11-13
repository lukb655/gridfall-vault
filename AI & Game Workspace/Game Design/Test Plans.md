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

## D7c-1 — Assembly Bench machine + server (2026-11-12) — 5 minutes
No bench screen yet (D7c-2): Operate does nothing. The Dev robot drives the real server checks.
- [ ] Dev → **+1 Assembly Bench Blueprint** (or use the one from "Printed Furniture") → Backpack → Place. A plain steel table appears: orange cradle in the middle, a tray each side, "ASSEMBLY BENCH" on the front. It takes 2 × 1 cells; no power needed.
- [ ] Walk up: an **Operate** prompt shows. Pressing it does nothing yet (no error in Output).
- [ ] Dev → **+1 of each rifle part (Common)** → backpack has a Drilled Mk1 Receiver, Mk1 Barrel, Fire-Control Module, Mk1 Grip, Mk1 Stock, Mk1 Magazine.
- [ ] Stand at the bench → Dev → **Bench robot: perfect snaps + Finish**. Output prints six "robot <slot>: <slot> on" lines (fit 100 on all but the receiver) then "rifle Uncommon, assembly 100 (Legendary), ...". Backpack: the six parts are gone, one **Mk1 Rifle** (Uncommon: all-Common parts + a Legendary assembly) is there.
- [ ] Rifle → Stat card shows an ASSEMBLY BENCH step, score 100.
- [ ] Leave and rejoin → the rifle is still there with the same rarity (its parts are saved inside it).
- [ ] Give another set → **Bench robot: sloppy snaps + Finish** → a **Common** rifle, assembly about 60 (Uncommon assembly, no nudge).
- [ ] Walk away from the bench (> 14 studs) and run the robot → "Get closer to the bench", nothing taken.
- [ ] With no rifle parts left in the backpack, run the robot → "No DrilledMk1Receiver in your backpack".
- [ ] Output: no red errors.

## Next to be written (with their code)
- D7c-2 bench view · D7d Mk1 Rifle + "Hold the Line" · E3 work orders in Mail · Gate 1.

## Passed (checklists in git history)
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
