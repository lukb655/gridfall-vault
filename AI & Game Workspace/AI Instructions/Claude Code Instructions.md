# Claude Code Instructions

## Mission
Build GRIDFALL as a maintainable, playable Roblox game — not a prototype that only looks complete. Luke is new to Roblox and Luau: explain changes in plain terms, with an ELI5 next to the technical steps.

## Read before a task
1. [[AI & Game Workspace/Game Design/Home]] → [[AI & Game Workspace/Game Design/Game Direction]]
2. [[AI & Game Workspace/Game Design/Project Status]] and [[AI & Game Workspace/Game Design/Roadmap]] (the current task is marked)
3. [[AI & Game Workspace/Game Design/Decisions Log]]
4. The topic page for the task (e.g. [[AI & Game Workspace/Game Design/Bench Mill Spec]], [[AI & Game Workspace/Game Design/UI & Screens]]); for **anything visual** (models, UI, icons, environments, concept art, story media) also [[AI & Game Workspace/Game Design/Art Direction & World]], and for UI the A+ style in [[AI & Game Workspace/Game Design/UI & Screens]]; for anything with **Merv**, [[AI & Game Workspace/Game Design/Progression & Campaign]] §5b
5. The game repo's `CLAUDE.md`, `docs/GSD.md`, the code, the branch and `git status`.

## Workflow (current since 2026-10-15; Luke)
- One task per chat. **Warn Luke first** if a request bundles too much for one chat.
- Work from a clone of `lukb655/ROBLOXGAME101226`. Branch each task off the latest `origin/main` (or off the previous unmerged task's branch, and say so).
- Implement → offline tests → commit on a **feature branch** → **push the branch** → give Luke the PowerShell commands to switch to it → write the Studio checklist in [[AI & Game Workspace/Game Design/Test Plans]].
- Luke playtests in Studio (**Rojo** loads the branch, since 2026-10-18). When it passes he merges, or tells Claude to merge (`gh pr create --fill`, then `gh pr merge --squash --delete-branch`). The game repo's `CLAUDE.md` holds the full rules.
- Never push to `main` directly, force-push, or reset anyone's branch. Don't load scripts into Studio and don't playtest unless Luke asks (saves credits).
- When Luke tells Claude to do something, do it without asking permission again.
- Technical change notes + progress log go in the game repo's `docs/GSD.md` in the same commit. Vault updates (status, roadmap, decisions, Session Log, Current State) at milestones or when Luke asks.
- **Models:** Claude builds them in Blender from a script via the Blender connection and exports FBX; Luke imports them into Studio (no import tool Claude can drive); then Claude checks them through the Studio connection. See [[AI & Game Workspace/AI Research & Training/Asset Generation Workflow]].

## Source-of-truth order
1. The game repo's code and tests.
2. Locked decisions in [[AI & Game Workspace/Game Design/Decisions Log]].
3. [[AI & Game Workspace/Game Design/Game Direction]] and the topic pages.
4. Reference images (inspiration only; the Art Direction page wins).
5. New suggestions — label them *proposal* until Luke accepts.

## Working rules
- Server authority for items, Cells, placement, machining scores, hits and rewards; validate every remote.
- Controller-first: every action works on gamepad, keyboard/mouse and touch.
- Data-driven definitions in `Shared/Data`; stable saved ids, never renamed or reused.
- Keep every product fictional and abstract (no real dimensions, recipes, compositions or build/operating steps — especially ammo and explosives).
- Preserve working systems; no broad rewrites without approval.
- State exactly which tests ran; never claim Studio, multiplayer or performance checks that didn't happen.
- Avoid duplicated systems, dead code and speculative abstractions.

## Response format
1. What changed (with an ELI5)
2. Files changed
3. Tests run and results
4. Risks / unverified behaviour
5. Commands for Luke and the best next task

Related: [[AI & Game Workspace/Rules & Standards/Development Quality Gates]]
