---
title: Test Plans
date: 2026-10-19
tags: [testing]
---

# Test Plans

Manual Roblox Studio playtests for Luke. Each line: **do** → **expect**. Tick when it passes, note anything odd underneath, then record the result in [[AI & Game Workspace/Game Design/Project Status]]. Newest first.

Passed checklists are folded to one line at the bottom (full text in git history), so this page stays short.

## How to test a branch
1. Claude's changes are already in Studio (it edits there; Script Sync saved them to `C:\Dev\gridfall`). Save a `.rbxl` backup at the **start** of each task, before Claude edits.
2. In Studio → **Play**.
3. Use the Dev panel (Studio only) for Cells, kits and contract resets.
4. Broken? Tell Claude what you saw (exact console lines). To undo: reopen the `.rbxl` backup, then `git restore .` in `C:\Dev\gridfall` so the folder matches.
5. Passed? Commit on a branch (`git switch -c feat/<name>` → `git add -A` → `git commit` → `git push -u origin feat/<name>`) and merge the PR.

---

## Next to be written
- **C1 + C2** HUD refresh, checked against the A+ reference image (written with the code).
- **D1** Merv's scanner + first story crate (written with the code).
- Palette Steel Town look-over (merged without its own checklist).


## Passed (checklists in git history)
- B5 — Smaller base plot (PR #18, 2026-10-20) — passed (Luke: "it works good", overall; boxes not reported one by one)
- B4 — Player menu tabs (PR #17, 2026-10-20) — passed (Luke: "it works good", overall)
- B3.2 — Act 1 story contracts (PR #16, 2026-10-20) — passed (Luke: "it works good", overall)
- B3.1 — Merv runs the tutorial (PR #13, 2026-10-19) — passed (Luke: "everything looks good and Merv functions well"; overall, with his Blender model)
- B3 — Popup tutorial (`feat/tutorial`, 2026-10-19) — Luke: "the tutorial is working good" (overall; single items not reported, so boxes left open)
- B2 — Save slots (PR #11, 2026-10-19) — passed
- 5a — Bench Mill models in Studio (2026-10-18) — done (Phase A passed its gate; boxes not ticked at the time)

Related: [[AI & Game Workspace/Game Design/Project Status]] · [[AI & Game Workspace/Rules & Standards/Development Quality Gates]]
