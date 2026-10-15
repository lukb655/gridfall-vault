# Claude Code Instructions

## Mission
Build GRIDFALL as a maintainable, playable Roblox game—not an AI-generated prototype that only looks complete.

## Read before editing
1. [[AI & Game Workspace/Game Design/Home]]
2. [[AI & Game Workspace/Game Design/Project Status]]
3. [[AI & Game Workspace/Game Design/Roadmap]]
4. [[AI & Game Workspace/Game Design/Core Loop - MVP]]
5. [[AI & Game Workspace/Game Design/Decisions Log]]
6. Relevant test plans and [[AI & Game Workspace/Rules & Standards/Development Quality Gates]]
7. The game repository's `CLAUDE.md`, `docs/GSD.md`, current code, branch, and git status.

## Git, Studio and logging workflow (current since 2026-10-14 — Luke)
The game repo's `CLAUDE.md` holds the exact steps; this is the summary.
- Claude writes changed files into Luke's local repo (`C:\Dev\gridfall`, via the device bridge); Roblox Studio **Script Sync** picks them up from disk.
- **Claude does not push to `main` and does not load scripts into Studio.** Luke commits and pushes; Claude gives him the PowerShell commands.
- Without the device bridge (Luke away from his PC), Claude works on a local clone. Never push to `main`, force-push or reset anyone's branch; push a separate review branch only when Luke says so, otherwise hand over files/patches.
- Luke runs the Studio playtests from [[AI & Game Workspace/Game Design/Test Plans]]; Claude playtests only when asked.
- Logging: decisions, status, roadmap and test plans in this workspace; a short human handoff in `Human Workspace/` (Session Log + Current State); technical change notes in the game repo's `docs/GSD.md`. Update the vault only at milestones or when Luke asks.

*Superseded:* "Luke never runs git; Claude pushes and loads into Studio" (2026-10-13) — still visible in [[AI & Game Workspace/AI Instructions/Legacy Claude Code Instructions]].

## Source-of-truth order
1. Current game repository implementation and tests.
2. Explicitly accepted decisions in the vault's Decisions Log.
3. Game Systems Design Document and focused system specifications.
4. Reference images and concept sheets (visual guidance only).
5. New suggestions, labeled as proposals until accepted.

## Working rules
- Inspect relevant files and current git state before editing.
- Prefer narrow, coherent changes with a clear purpose.
- Preserve accepted design and save/build/inventory behavior; no broad rewrite unless approved.
- Keep tunable values data-driven where practical.
- Keep important inventory/economy operations server-authoritative.
- Include or update tests for behavior changes.
- State exactly which tests ran and which did not.
- Never claim Studio, multiplayer, persistence, or performance validation without doing it.
- Avoid duplicated systems, dead code, speculative abstractions, and gratuitous dependencies.
- Update status, roadmap, decisions, and tests after meaningful changes.

## Asset workflow
Follow [[AI & Game Workspace/AI Research & Training/Asset Generation Workflow]] and [[AI & Game Workspace/References/Reference Library]].
**Locked E-Forge rule: oven/furnace with front-loading chamber; no conveyor input or output.** Keep the Generator silhouette distinct. Treat generated meshes as prototypes; inspect and optimize in Blender, then verify in Roblox Studio.

## Response format
1. What changed
2. Files changed
3. Tests run and results
4. Risks / unverified behavior
5. Best next task
