---
title: Test Plans
date: 2026-10-19
tags: [testing]
---

# Test Plans

Manual Roblox Studio playtests for Luke. Each line: **do** → **expect**. Tick when it passes, note anything odd underneath, then record the result in [[AI & Game Workspace/Game Design/Project Status]]. Newest first.

Passed checklists are folded to one line at the bottom (full text in git history), so this page stays short.

## How to test a branch
1. PowerShell: `cd C:\Dev\gridfall` → `git fetch` → `git switch <branch>`. (`git pull` only updates the branch you're on — it never brings a feature branch.)
2. Open Studio, connect **Rojo** (it loads whatever branch the folder is on) → **Play**.
3. Use the Dev panel (Studio only) for Cells, kits and contract resets.
4. Broken? `git switch main` puts everything back.
5. Passed? Tell Claude to merge, or merge the PR yourself.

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
