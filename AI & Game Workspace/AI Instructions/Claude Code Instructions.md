---
title: Claude Code Instructions
date: 2026-10-20
tags: [agents, workflow]
aliases: [Agent brief, AI instructions, Claude instructions]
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

## Workflow (since 2026-10-20 — see [[AI & Game Workspace/AI Instructions/Workflow Switch Checklist]])
- **Main way of working:** the Claude chat app (Project ROBLOXGAME101226) with the **Roblox Studio connection**. Claude edits scripts directly in Studio; Studio's **Script Sync** writes them to `C:\Dev\gridfall`. Rojo is retired (escape hatch: tag `last-rojo`).
- **Claude Code** is optional, only for big logic-only jobs (data, server rules, offline tests). Never edit the same scripts from Claude Code and a Studio chat at the same time.
- One task per chat; **warn Luke first** if a request is too big for one chat.
- **UI and visual work:** check your own result with **one** Studio screenshot per change before handing over. Logic work: no screenshots, no playtesting.
- End with the test outline from `CLAUDE.md` plus the git commands for Luke to commit on a `feat/<name>` branch. Luke playtests and merges. Never push to `main`, never force-push.
- Do what Luke asks without re-asking permission.
- At the end of a task: 1–3 lines in `STATUS.md`; technical notes in `docs/CHANGES.md` (short, newest first). Vault pages only at milestones or when Luke asks.
- Models: Claude builds them in Blender from a script, exports FBX; Luke imports into Studio.

## Keep it cheap (Luke's usage)
- Read the files the task names. Find code with `script_grep` / `script_search` (in Studio) or Grep (in files) instead of opening many scripts.
- Don't re-read a script you just edited. Don't pull whole logs — ask for the exact console lines.
- Screenshots: UI tasks only, about one per change. No full game-tree dumps; no `generate_*` tools unless asked.
- **Small changes** (a colour, a label, a number): just make the edit, no exploration, no tests, short reply.
- Use Blender only when the task is a model.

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
