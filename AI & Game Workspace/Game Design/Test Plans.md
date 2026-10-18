---
title: Test Plans
date: 2026-10-18
tags: [testing]
---

# Test Plans

Manual Roblox Studio playtests for Luke. Each line: **do** → **expect**. Tick when it passes, note anything odd underneath, then record the result in [[AI & Game Workspace/Game Design/Project Status]]. Newest first.

Cleaned 2026-10-18: checklists for systems that were removed (Multitool, Scrap Piles, hotbar, Forge v2, Refined Metal build costs) or already passed are gone; they're in git history if ever needed.

## How to test a branch
1. PowerShell: `cd C:\Dev\gridfall` → `git fetch` → `git switch <branch>`.
2. Open Studio (Script Sync loads the files) → **Play**.
3. Use the Dev panel (Studio only) for Cells, kits and contract resets.
4. Broken? `git switch main` puts everything back.
5. Passed? Tell Claude to merge, or merge the PR yourself.

---

## 5a — Bench Mill models in Studio (2026-10-18) — not yet run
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
- Phase B: loading screen, main screen, save slots (load / delete / save, old save shows up as slot 1), tutorial.

Related: [[AI & Game Workspace/Game Design/Project Status]] · [[AI & Game Workspace/Rules & Standards/Development Quality Gates]]
