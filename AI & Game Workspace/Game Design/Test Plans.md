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

## D7d — Mk1 Rifle, Fire-Control Module and "Hold the Line" (2026-11-13) — 5 minutes
Setup: a save that has finished "Printed Furniture" (Dev → contract resets if needed) with an Assembly Bench placed; Dev → **+1 of each rifle part**.
- [ ] Terminal → Mail: **Hold the Line** from Rosie Hale is the open story contract, wants 1 Mk1 Rifle, pays 2000 Cells. Merv flies to the Terminal and says his rifle line once.
- [ ] Terminal → Market → Buy → Weapon Parts: **Fire-Control Module**, 150 Cells, with a spinning view and "Used by: Assembly Bench". Buy one → it lands in the backpack as Common.
- [ ] Market → Sell: the module is **not** listed (can't be sold back). Build a rifle on the bench → Sell lists it under a **Weapons** category (not Weapon Parts) at 1200; the rifle's six parts are not listed on their own.
- [ ] Backpack: the rifle shows as MK1 RIFLE with its rarity; the six parts are gone.
- [ ] Mail → Hold the Line → **Deliver** → +2000 Cells, the rifle gone, the contract in history; Mail shows no new story contract (Act 1 is over). Output: no red errors.

## E1 follow-up — Market Sell by rarity, Mail-only items gone (2026-11-13) — 5 minutes
Setup: Dev → one Common and one Rare Mk1 Receiver (or cut two of different quality); a built rifle if you have one.
- [ ] Terminal → Market → Sell → Weapon Parts: **two rows** for the receiver, "MK1 RECEIVER - COMMON" (120 EA, YOU: 1) above "MK1 RECEIVER - RARE" (192 EA, YOU: 1), each with its rarity stripe. Details show the rarity under the name and "You hold: 1".
- [ ] Select the RARE row → SELL 1 FOR 192 → message "Sold 1 Rare Mk1 Receiver: +192 Cells"; the Common row stays, the Rare row is gone. Cells up by 192.
- [ ] Two rifles of different rarity → Sell → Weapons lists one row each at 1200 × the multiplier (Rare 1920, Epic 2640); selling one leaves the other.
- [ ] Market → Buy: **no** Drill Press / Lathe / Printer / Assembly Bench blueprint rows, no chip rows, no print-file rows, locked or "MAIL". Generator, E-Forge and Bench Mill blueprints are still on sale. Part Drawings still show locked drawings with "Unlocks from".
- [ ] Scrap Metal → Sell: still **one** row whatever you hold. Output: no red lines from TerminalService / MarketRules.

## Next to be written (with their code)
- E2 work orders · E3 work orders in Mail · Gate 1.

## Passed (checklists in git history)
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
