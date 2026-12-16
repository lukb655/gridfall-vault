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

## RW2c — Bench highlight + building on the rifle (2026-12-16) — 5 minutes
Setup: Dev kit **+1 of each rifle part** twice; a rifle with some wear.
- [ ] Operate → ASSEMBLE → five chalk pills round an empty middle (stock left, barrel right, grip and magazine below, receiver in the middle), each named, **no dashed lines**. One is highlighted (thick chalk); no free cursor.
- [ ] D-pad / left stick / WASD jump the highlight between pills and the front buttons. Mouse: pointing at a pill highlights it.
- [ ] A on the Barrel pill → cards along the front edge, the first one outlined orange. LB / RB (Q / E) move the orange outline (wraps round). X (F) → toast **barrel on**, the barrel pill is wiped and the barrel appears where it goes on the rifle.
- [ ] Attach the receiver → it sits in the middle with its trigger and guard; the barrel lines up with it.
- [ ] Highlight the barrel on the rifle → it glows. X → it comes off and its pill comes back. A on it while it's on → cards say **SWAP IN**; X swaps.
- [ ] B: cards → closed; rifle → home; home → leave.
- [ ] All five on → ASSEMBLE RIFLE (the highlight goes there) → reveal.
- [ ] REPAIR → LB / RB choose a rifle, A repairs it → the rifle lies on the bench, the worst part pulsing in its wear colour. A on it → spares, X swaps. X on a part without cards → **Press A on a part to swap it**.
- [ ] Mouse: clicking a card attaches it; touch: tapping works.

## RW2b — Five-part rifle, trigger, chalk diagram (2026-12-16) — 5 minutes
Setup: Dev kit **+1 of each rifle part** twice; an Assembly Bench.
- [ ] The Dev kit gives five parts, no Fire-Control Module. The Market no longer sells the module; an old module in your backpack sells for **150**.
- [ ] Operate → ASSEMBLE → five chalk boxes spread apart (stock left, receiver middle, barrel right, grip and magazine below), dashed lines to the receiver, names under the boxes. Nothing overlaps.
- [ ] Attach a receiver → it lies in its box **with a trigger and trigger guard** underneath. Attach the rest → each lies inside its own box.
- [ ] Barrel on → select Barrel again → ATTACH the other barrel → it **swaps** (no "Slot full").
- [ ] All five on → status **5 / 5 ON · READY** → ASSEMBLE RIFLE → the spinning rifle and the held rifle both show the trigger. Stat card has five part rows.
- [ ] An old rifle (built before today) still draws, fires and repairs; its stat card shows five rows.

## RW2 — Bench chalk board (2026-12-16) — 10 minutes
Setup: an Assembly Bench placed, the Dev kit **+1 of each rifle part** twice (two of each), one Mk1 rifle with some wear, put away.
- [ ] Operate → the camera looks straight down at the bench; the cradle, trays and rail vanish (your screen only); **ASSEMBLE** and **REPAIR** boxes and a **LEAVE** box are chalked on the bench top. No panel over the screen; only the control line at the bottom.
- [ ] Mouse: the Windows cursor hides, an orange chalk **+** follows the mouse on the bench; over a box it thickens and beeps. Gamepad: left stick drives the **+** (slower over a box). WASD / arrows drive it too.
- [ ] **The chalk reads the right way round** (not mirrored, not upside down) and fills the screen.
- [ ] ASSEMBLE → a chalk parts diagram, five labelled boxes. Hover a zone → the line above the front edge says what it holds.
- [ ] Select **Barrel** → chalk cards along the front edge, **ATTACH · rarity · score · wear**. Pick one → toast **barrel on**, a barrel lies in its zone, the zone is chalked in its rarity colour, **1 / 6 ON** top right. Hover it → the barrel glows.
- [ ] Select Barrel again → **DETACH** card first, then the other barrel. Swap works; DETACH empties the zone.
- [ ] Any order; all five on → **ASSEMBLE RIFLE** turns green → select → the chalk goes, the rifle rises and spins, stat card. **BUILD ANOTHER** reopens.
- [ ] ASSEMBLE RIFLE with parts missing → toast **Attach all six parts first**. **CLEAR BENCH** once → warning; again → all parts off.
- [ ] B / Backspace / BACK: cards → gone; outline → home; home → leave. Leaving with parts on → **Parts left on the bench**; walking away also closes it.
- [ ] REPAIR (bench empty) → rifle cards → pick → the rifle's parts lie in the outline, zones in wear colours, the worst pulses. Select it → spare cards → ATTACH → toast **swapped**, the zone turns green; old part back in the backpack. Receiver too.
- [ ] Draw the rifle → REPAIR → its card says **in your hands**; swapping says **Put the rifle away first**.
- [ ] Touch (device emulator): tapping a box selects it.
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
