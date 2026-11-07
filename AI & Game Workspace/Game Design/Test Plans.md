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

## D4 — Upgrade Chips letter, Round Stock, E-Forge panel (2026-11-07) — 10 minutes
- [ ] Finish "Drill Press" → +400 Cells only; Merv announces **Upgrade Chips**.
- [ ] Mail → "Upgrade Chips" shows only **CLAIM ATTACHMENT**; claim → Round Die Chip in the backpack, letter moves to OLD MAIL, **Round Stock** arrives.
- [ ] Open the E-Forge → **OUTPUT** row: Metal Billet, Round Stock (🔒 "Round Die Chip"), Wire and Sheet (🔒 "Coming later"). Chip row says **CHIP SLOT: empty**.
- [ ] Pick Round Stock → "Needs the Round Die Chip - install it with Chips"; Load does nothing useful.
- [ ] Press **Chips** (D-pad ↓ on controller) → the Chips panel opens for this forge; install the chip; reopen the E-Forge → chip row shows **CHIP: Round Die Chip (Uncommon)**, Round Stock unlocked.
- [ ] Load 2 units of Round Stock → each deck slot shows **×2**; the input icon shows ×2. Start, wait 30 s each, collect → 2 Round Stock (Rare).
- [ ] While loaded, LB/RB or clicking another tile → "Unload the deck before switching output".
- [ ] Deliver 2 Round Stock to "Round Stock" → +300 Cells.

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
