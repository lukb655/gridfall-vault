---
title: Test Plans
date: 2026-10-19
tags: [testing]
---

# Test Plans

Manual Roblox Studio playtests for Luke. Each line: **do** → **expect**. Tick when it passes, note anything odd underneath, then record the result in [[AI & Game Workspace/Game Design/Project Status]]. Newest first.

Cleaned 2026-10-18: checklists for systems that were removed (Multitool, Scrap Piles, hotbar, Forge v2, Refined Metal build costs) or already passed are gone; they're in git history if ever needed.

## How to test a branch
1. PowerShell: `cd C:\Dev\gridfall` → `git fetch` → `git switch <branch>`. (`git pull` only updates the branch you're on — it never brings a feature branch.)
2. Open Studio, connect **Rojo** (it loads whatever branch the folder is on) → **Play**.
3. Use the Dev panel (Studio only) for Cells, kits and contract resets.
4. Broken? `git switch main` puts everything back.
5. Passed? Tell Claude to merge, or merge the PR yourself.

---

## B3.1 — Merv runs the tutorial (PR #13, 2026-10-19) — passed (Luke: "everything looks good and Merv functions well"; overall, with his Blender model)
- [ ] Load an old slot → no speech panel; a small cream drone with an orange eye floats behind your right shoulder and follows you; he lists to one side, one rotor sputters.
- [ ] Walk, jump, turn → he keeps up smoothly, never blocks the camera or bumps you; respawn → still there.
- [ ] Saves → NEW → panel shows MERV with a live mini-Merv portrait; "WHO'S THIS?" line types out with chirps; Merv turns to face you while talking.
- [ ] While a line is typing, A / Enter / click shows the whole line; the next press is LET'S GO.
- [ ] Place the Generator → "✓ DONE" + chirps → Merv flies over and hovers above the Generator for "FILL IT UP".
- [ ] Walk far from a target (40+ studs) → Merv stays a little ahead of you toward it instead of leaving you.
- [ ] Open a machine view / the Terminal → Merv disappears; close it → he's back.
- [ ] Every now and then a line glitches (a few letters scramble, eye flickers blue) — rare, not on every line.
- [ ] Finish or Skip → panel gone, Merv keeps following you. Load another slot → he comes along.

## B3 — Popup tutorial (`feat/tutorial`, 2026-10-19) — Luke: "the tutorial is working good" (overall; single items not reported, so boxes left open)
- [ ] Load an existing slot → no tutorial card; contracts still in Mail and the tracker.
- [ ] Saves → NEW in an empty slot → "WELCOME TO YOUR WORKSHOP", step 1 / 11; no contracts anywhere.
- [ ] LET'S GO (click / Enter / A) → "LOOK AROUND"; walk ~12 studs → moves on by itself.
- [ ] Place the Generator → "✓ DONE" flash → "FILL IT UP" with an arrow over the Generator.
- [ ] Refuel → E-Forge → Terminal → buy 2 Scrap → forge + collect a Billet → place the Bench Mill → finish a cut (a ruined one counts).
- [ ] "CONTRACTS ARE OPEN" → FINISH → card gone, first contract in Mail and the tracker.
- [ ] Rejoin mid-tutorial (after Save) → same step. Skip (button / hold View) → contracts open.
- [ ] Control tips swap between keyboard and controller. Dev panel "Restart the popup tutorial" works.

## B2 — Save slots (PR #11, 2026-10-19) — passed
Load / New / Save / Delete, red CONFIRM on Delete only, old save in slot 1, autosave — Luke playtested before the merge.

## 5a — Bench Mill models in Studio (2026-10-18) — done (Phase A passed its gate; boxes not ticked at the time)
Files: `C:\Users\mlj25\Documents\GRIDFALL\Models` (`BenchMill.fbx`, `Mk1Receiver.fbx`, `MetalBillet.fbx`, `ScrappedPart.fbx`, `GF_Palette.png`). First check they all survived the crash (size > 0).

- [ ] Home › **Import 3D** → `BenchMill.fbx`; scale unit **Stud**; "import only as a model" on; one model → the mill is about **8 × 4 studs, ~7.3 tall**.
- [ ] The model keeps its part names (`Mill_Table`, `Mill_Cutter`, `ChuckFace`, …) and has its palette colours.
- [ ] Note which way the drawer side faces (that's the operator side).
- [ ] Repeat for the other three models (Mk1 Receiver ~2.4 × 1.2 studs).
- [ ] Put all four in **ServerStorage › Models**.
- [ ] Tell Claude → it checks names, sizes, pivots and front direction through the Studio connection.
- [ ] Once: Game Settings › Security → allow runtime mesh editing (needed for 5c).

## Next to be written
- 5b + 5c Bench Mill playable slice (written with the code).
- B3.2 Act 1 story contracts incl. "Merv's Bracket", and B3.3 Merv's scanner + first story crate (written with the code).
- Palette Steel Town look-over (merged without its own checklist).

Related: [[AI & Game Workspace/Game Design/Project Status]] · [[AI & Game Workspace/Rules & Standards/Development Quality Gates]]
