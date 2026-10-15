# Claude Code Instructions

## Before editing
1. Read `Home.md`, `Project Status.md`, `Roadmap.md`, `Core Loop - MVP.md`, and `Decisions Log.md`.
2. Read repository `CLAUDE.md`, `docs/GSD.md`, current code, current branch, and `git status`.
3. Verify what is implemented; do not assume vendor, machine kits, orders, or power already exist.
4. Preserve working save/build/inventory behavior. No broad rewrite unless approved.
5. Keep resource grants, item ownership, machine jobs, power checks, order submission, and Cells server-authoritative.
6. Keep component definitions fictional and abstract.

## Workflow
Luke never runs git: push every change yourself, load changed scripts into Studio directly (Studio MCP), verify Studio matches the repo, and keep `main` equal to what's in Studio.

Plan → summarize intended files/risks → implement one milestone → static/offline tests → give Studio playtest steps → wait for user verification → update docs.
Do not claim Studio tests were run unless they were.

Avoid per-frame server loops for timed jobs; prefer persisted timestamps and idempotent completion. Inventory migrations must preserve existing counts, Cells, placed objects, and valid progress; include recovery for unknown legacy items.

## After each milestone
Update `Project Status.md`, `Roadmap.md`, and `Decisions Log.md` with implementation status, Studio verification status, test results, branch/commit, and known issues. Put Luke's Studio playtest checklist in `Test Plans.md` (newest first).
