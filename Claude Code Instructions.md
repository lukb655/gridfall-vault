# Claude Code Instructions

## Before editing
1. Read `Home.md`, `Project Status.md`, `Roadmap.md`, `Core Loop - MVP.md`, and `Decisions Log.md`.
2. Read repository `CLAUDE.md`, `docs/GSD.md`, current code, current branch, and `git status`.
3. Verify what is implemented; do not assume contracts, Market buy/sell, unlocks or machine kits already exist (power and the Terminal shell do).
4. Preserve working save/build/inventory behavior. No broad rewrite unless approved.
5. Keep resource grants, item ownership, machine jobs, power checks, order submission, and Cells server-authoritative.
6. Keep component definitions fictional and abstract.

## Workflow (current since 2026-10-14 — Luke)
The game repo's `CLAUDE.md` holds the exact steps; this is the summary.
- Claude writes changed files into Luke's local repo (`C:\Dev\gridfall`, via the device bridge); Roblox Studio **Script Sync** picks them up from disk.
- **Claude does not push to GitHub and does not load scripts into Studio.** Luke commits and pushes; Claude gives him the PowerShell commands.
- Without the device bridge (e.g. Luke away from his PC), Claude works on a local clone. Never push to `main`, force-push or reset anyone's branch; push a separate review branch only when Luke says so, otherwise hand over files/patches.
- Luke runs the Studio playtests from [[Test Plans]]; Claude playtests only when asked.
- Where things are logged: decisions, status, roadmap and test plans in this vault; technical change notes + progress log in the game repo's `docs/GSD.md`.

*Superseded:* "Luke never runs git; Claude pushes and loads into Studio" (2026-10-13).

Plan → summarize intended files/risks → implement one milestone → static/offline tests → give Studio playtest steps → wait for user verification → update docs.
Do not claim Studio tests were run unless they were.

Avoid per-frame server loops for timed jobs; prefer persisted timestamps and idempotent completion. Inventory migrations must preserve existing counts, Cells, placed objects, and valid progress; include recovery for unknown legacy items.

## After each milestone
Update `Project Status.md`, `Roadmap.md`, and `Decisions Log.md` (only at milestones or when Luke asks) with implementation status, Studio verification status, test results, branch/commit, and known issues. Put Luke's Studio playtest checklist in `Test Plans.md` (newest first).
