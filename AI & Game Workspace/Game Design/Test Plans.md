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

## D3d — Terminal Market rework (2026-11-07) — 8 minutes
- [ ] Log in at the Terminal → **MARKET** → it fills the whole screen: top **BUY | SELL**, **[ ] FOR MY MACHINES**, your Cells, **< BACK**. No text spills out of any box.
- [ ] Left: 7 categories (Raw Materials … Upgrade Chips). Empty ones (Ammo, Print Files, Upgrade Chips) are **dimmed but still there**.
- [ ] **Raw Materials** → Scrap Metal x4, Scrap Metal, Metal Billet, each with icon, rarity stripe and price. Pick one → right side: **slowly spinning 3D view**, name, rarity, **Used by:**, a line of what it does.
- [ ] Press **+** a few times → button reads **BUY <total> CELLS**; buy → Cells drop by the total and that many land in the backpack. Can't go past what you can afford (max 10).
- [ ] **Machine Blueprints** → Bench Mill / Generator / E-Forge with prices; **Drill Press Blueprint** greyed with 🔒 **Unlocks from: Drill Press** (or **MAIL** once that contract is done). Details show a big icon, not a 3D view.
- [ ] **Part Drawings** → T-01 **OWNED**; later drawings 🔒 with their contract until done.
- [ ] **SELL** → same categories; only what you hold. Pick Mk1 Receiver → "You hold: …" by rarity, stepper, **SELL 3 FOR …** works.
- [ ] **FOR MY MACHINES** on → only items your placed machines use (e.g. Scrap with an E-Forge placed). Log out, back in → still on. Settings page doesn't show it as a row.
- [ ] Controller: **LB/RB** switch Buy/Sell, **Y** toggles the filter, D-pad up/down in a column and left/right between columns, **A** buys/sells, **B** back to the desktop.
- [ ] Touch: rows and **− / +** are easy to tap; the item list scrolls by drag.
- [ ] Mail still looks as before (title row, < DESKTOP).

---

## D3c — Machine chip slots (2026-11-03) — 5 minutes
*No chip item exists yet (the first one comes in D4b), so today only the empty slot can be checked. Installing, swapping and taking out get tested in the D4 playtest.*
- [ ] Walk up to the E-Forge → two prompts: **Use** and, under it, **Chips** (hold **F** / **Y**).
- [ ] Hold **Chips** → a panel **E-FORGE · CHIPS**: cream slot plate says **Empty slot · 1 chip slot**, below it **No chips for this machine yet**.
- [ ] Same on the Bench Mill and Drill Press (their **Operate** prompt still works). Generator and Terminal have **no** Chips prompt.
- [ ] Close it: **✕**, **Esc**, controller **B**, or walk away → it closes; the HUD comes back.
- [ ] E-Forge **Use** still opens the forge panel, and controller **X/Y** inside it still load/unload (no Chips panel pops up).
- [ ] Touch: the Chips prompt can be tapped; ✕ is easy to hit.
- [ ] Reorganize Shop → move the E-Forge → the Chips prompt is still on it.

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
