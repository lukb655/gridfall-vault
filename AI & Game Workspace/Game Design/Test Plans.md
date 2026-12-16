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

## RW2 — Bench parts form (2026-12-16) — 10 minutes
Setup: an Assembly Bench placed, the Dev kit **+1 of each rifle part** twice (two of each), one Mk1 rifle with some wear, put away.
- [ ] Operate the bench → two big cards, **ASSEMBLE** and **REPAIR**; D-pad / A-D / click moves between them. Nothing else is open.
- [ ] ASSEMBLE → a flat drawing of the rifle with six boxes (receiver, barrel, module, grip, stock, magazine); all grey. Line under it says what the highlighted box holds. D-pad / WASD / left stick moves the highlight to the box in that direction.
- [ ] Select **Barrel** (A / Enter / click) → a list of your barrels, each **ATTACH · rarity · score · wear**. Pick one → toast **barrel on**, the box fills in its rarity colour, top right **1 / 6 ON**.
- [ ] Select Barrel again → top row **DETACH**, then the other barrel. Pick the other → it swaps. Pick DETACH → the box goes grey.
- [ ] Attach in any order (start with the stock). All six on → **ASSEMBLE RIFLE** lights up; select it → the rifle rises and spins, stat card with one row per part and five stat bars, no ASSEMBLY row. **BUILD ANOTHER** reopens the cards.
- [ ] Select ASSEMBLE RIFLE with parts missing → toast **Attach all six parts first (n / 6)**.
- [ ] Put 2 parts on → **CLEAR BENCH** once → warning toast; again → parts off (still in the backpack).
- [ ] B / Backspace / BACK: list → closes; outline → back to the cards; cards → leaves. Leave with parts on → toast **Parts left on the bench**; Operate again → still on. Walking away also closes it.
- [ ] With parts on the bench, the REPAIR card says **Assemble or clear the rifle on the bench first**. Clear it → REPAIR → **REPAIR WHICH RIFLE?** list → pick → the outline coloured by wear (green / yellow / orange / red), the worst box pulses and starts highlighted; the line under says e.g. **Worn · wear 42% · select to swap · 1 spare**.
- [ ] Select the worst box → **SWAP …** list of spares → ATTACH → toast **<part> swapped - rifle X -> Y**, the box turns green; backpack gets the old part back. Works on the receiver too.
- [ ] Draw the rifle, Operate → REPAIR → the list says **in your hands**; swapping says **Put the rifle away first**.
- [ ] Gamepad only, keyboard only and touch (Studio device emulator) can each do all of the above.
- [ ] Output: no red lines from AssemblyService or AssemblyBenchController.

## Next to be written (with their code)
- F6 writes the next one (needs M3). **Gate 1** is still open (Luke: testers' words into the Session Log).

## Passed (checklists in git history)
- F8c — Bench REPAIR view (2026-12-15) — replaced by RW2 before it was tested
- F8a + F8b — Rifle Rounds and repair by robot (2026-12-15) — passed 2026-12-15
- F7 — Proof run (2026-12-15) — passed 2026-12-15
- Y1 — Proving yard (2026-11-16) — passed 2026-12-15
- F5e — Sprint, crouch, lean, inspect (2026-11-16) — passed 2026-12-15
- F5d — Staged reload (2026-11-16) — passed 2026-12-15
- F5c — Bullets fly (2026-11-16) — passed 2026-12-15
- F5b — First person, aiming, recoil (2026-11-16) — passed 2026-12-15
- F5a — The rifle fires (2026-11-16) — passed 2026-12-15
- F4a — Hotbar and the held rifle (2026-11-16) — passed 2026-11-16
- E2 + E3 — Work orders in Mail (2026-11-13) — passed 2026-11-13
- D7d — Mk1 Rifle, Fire-Control Module and "Hold the Line" (2026-11-13) — passed 2026-11-13
- E1 — Quality pays + Market Sell by rarity, Mail-only items gone (2026-11-13) — passed 2026-11-13
- D7c-2 — Assembly Bench view (2026-11-12, fix pass 2026-11-13) — passed 2026-11-13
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
