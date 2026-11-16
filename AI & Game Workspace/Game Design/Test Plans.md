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

## F4a — Hotbar and the held rifle (2026-11-16) — 10 minutes
Setup: a save with an Assembly Bench placed; Dev → **+1 of each rifle part** → **Bench robot: perfect snaps + Finish** (do it twice for two rifles if you can).
- [ ] After loading the slot, **four empty boxes numbered 1–4** sit at the bottom centre. They are not there on the start screen.
- [ ] Backpack → pick the Mk1 Rifle → a **To hotbar** button (controller: RT) is above Stat card → press it → status "Hotbar slot 1", the button now reads **Off hotbar (1)**, and box 1 shows the MK1 icon with a rarity stripe. A barrel or a blueprint has no such button.
- [ ] Close the backpack → press **1** (touch: tap box 1; controller: **D-pad Down**) → a blocky rifle appears in your right hand, arm held out, muzzle pointing forward; box 1 gets the orange selected look. Press again → it is gone.
- [ ] The held rifle is the six bench parts in the same places as on the bench (barrel in front, stock behind, grip and magazine under, module on top), just smaller.
- [ ] Second rifle → To hotbar → box 2. Press 1 then 2 → the rifle swaps. Controller: D-pad Down goes box 1 → box 2 → empty hands. An empty box's number puts the rifle away.
- [ ] Hold the rifle → open the backpack: the boxes hide and the rifle stays in hand. Walk to the Bench Mill and open it: **the rifle is put away** and the boxes hide; leave the machine → boxes back, hands empty. Build mode hides the boxes too.
- [ ] Hold a rifle → Terminal → Market → Sell it (or deliver it to an order) → the rifle leaves your hand and its box empties. The other rifle's box is untouched.
- [ ] Backpack → **Off hotbar** on a held rifle → hand empty, box empty, the rifle is still in the backpack.
- [ ] Reset your character while holding → you respawn empty-handed, the boxes still filled.
- [ ] Leave and rejoin (or switch slot and back) → the same boxes are filled, nothing in hand. A different save slot has its own hotbar.
- [ ] Assembly Bench still works (trays, ghosts, snaps in the same places as before): its part models moved to a shared file. Output: no red lines from HotbarService, HotbarController or AssemblyBenchController.
- [ ] Second player (Test → 2 players, if you have time): they see your rifle in your hand.

## Next to be written (with their code)
- F5 (the rifle fires) writes the next one. **Gate 1** is still open (Luke: testers' words into the Session Log).

## Passed (checklists in git history)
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
