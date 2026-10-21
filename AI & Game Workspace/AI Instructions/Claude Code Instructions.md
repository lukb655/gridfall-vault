---
title: Claude Code Instructions
date: 2026-10-20
tags: [agents, workflow]
aliases: [Agent brief, AI instructions]
---

# Claude Code Instructions — the agent brief

Short on purpose. Every agent session reads **this page**, then only what its task needs. Luke is new to Roblox and Luau: explain changes in plain terms with a short ELI5 next to the technical steps.

## Read order (keep it small — every page read costs Luke usage)
1. The game repo's `CLAUDE.md` (loads by itself) and `STATUS.md`.
2. This page.
3. **Only the topic page(s) for the task:**

| Task touches… | Read |
|---|---|
| Any UI, HUD, menu, icon | [[AI & Game Workspace/Game Design/UI & Screens]] (Look section) **and open the image** `AI & Game Workspace/References/Assets/UI/GRIDFALL_HUD_Aplus_reference.png` |
| Merv, story contracts, factions, crates, raids | [[AI & Game Workspace/Game Design/Progression & Campaign]] (the § you need, e.g. §5b Merv) |
| Bench Mill / machining | [[AI & Game Workspace/Game Design/Bench Mill Spec]] |
| Drill Press / drilling | [[AI & Game Workspace/Game Design/Drill Press Spec]] (+ Bench Mill Spec for what it reuses) |
| Models, Blender | [[AI & Game Workspace/AI Research & Training/Asset Generation Workflow]] + [[AI & Game Workspace/References/Reference Library]] |
| Rooms, forklift, trucks | [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]] |
| Combat | [[AI & Game Workspace/Game Design/Wave Defense & Test Range]] |
| Products | [[AI & Game Workspace/Game Design/Products Catalog]] |
| Which task is next | [[AI & Game Workspace/Game Design/Roadmap]] (current phase only) |

4. Need a past decision? **Search** [[AI & Game Workspace/Game Design/Decisions Log]] for the keyword instead of reading all of it.

**Don't read:** `docs/archive/` in the game repo (the old v0.3 design document — wrong about most things now), the vault's `.obsidian/` folder, `Human Workspace/` (Luke's pages), or whole pages "for context".

## If sources disagree
1. The game repo's code and tests (what exists).
2. The vault topic page + [[AI & Game Workspace/Game Design/Decisions Log]] (what Luke decided).
3. `STATUS.md` (what's next) — if its plan disagrees with the vault Roadmap, **the Roadmap wins**; fix `STATUS.md`.
4. Anything else, including older chat prompts — **if a prompt asks for something the vault has replaced (e.g. "cartoony icons", Field Unit olive, rounded panels), stop and ask Luke.**
5. New ideas are *proposals* until Luke accepts them.

## Workflow
- One task per chat; **warn Luke first** if a request is too big for one chat.
- **No branches (Luke, 2026-10-20):** everything goes straight to `main`. Implement in Studio (Script Sync saves to `C:\Dev\gridfall`) → give Luke the commit commands for `main` → end with the test outline from `CLAUDE.md`. If something breaks, roll back with git (`git revert <commit>`). Never force-push.
- Luke playtests in Studio. Don't playtest yourself.
- Do what Luke asks without re-asking permission.
- At the end of a task: 1–3 lines in `STATUS.md`; technical notes in `docs/CHANGES.md` (short, newest first). Vault pages only at milestones or when Luke asks.
- Models: Claude builds them in Blender from a script, exports FBX; Luke imports into Studio.

## Keep it cheap (Luke's usage)
- Read the files the task names; use Grep to find code instead of opening many files.
- Don't re-read a file you just edited; don't paste whole logs — ask for the exact console lines.
- **Small changes** (a colour, a label, a number): just make the edit, no exploration, no tests, short reply.
- Don't use the Studio or Blender connections unless the task needs them (see `CLAUDE.md`).

## Working rules
- Server authority for items, Cells, placement, machining scores, hits and rewards; validate every remote.
- Controller-first: gamepad, keyboard/mouse and touch.
- Data-driven definitions in `Shared/Data`; saved ids are permanent.
- Products stay fictional and abstract (no real dimensions, recipes, compositions or build steps — especially ammo and explosives).
- Preserve working systems; no broad rewrites without approval.
- Say exactly which tests ran; never claim Studio or multiplayer checks that didn't happen.

## Reply format
What changed (with ELI5) · files changed · tests run · risks · Luke's commands + the next task. Keep it short.

Related: [[AI & Game Workspace/Rules & Standards/Development Quality Gates]]
