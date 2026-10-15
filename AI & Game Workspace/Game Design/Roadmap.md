# Roadmap

Big picture (phases 0–7, estimates to soft launch): [[AI & Game Workspace/Game Design/Long-Term Roadmap]]. This page is the current milestone only.

## Current milestone — Complete the core loop
1. ~~Confirm current branch and inventory/UI work in Studio; preserve a known-good commit.~~ Done — Studio work synced to git (`b898962`).
2. ~~Add a simple resource acquisition mechanic.~~ Done — Multitool + Scrap Piles (Luke: works). 2b. UI/usability pass from Luke's feedback: Forge v2, hotbar, grid inventory — **implemented, awaiting Luke's test**.
3. ~~Add/confirm individual-item inventory migration and rarity.~~ Done
4. ~~Add facility-level electricity and a powered Forge/Refinery.~~ Done
5. ~~Make one server-authoritative timed recipe work end-to-end.~~ Done
6. ~~Add one fictional component manufacturing step: CNC Mill → Machined Metal → Mk1 Receiver.~~ Done 2026-10-15 (Luke tested).
7. Add three fixed contracts in the Terminal's **Mail** app (replaces the order board): submit eligible output, consume it once, receive Cells once. First purchase (CNC Blueprint item) in the Terminal's **Market** app; contracts also show in a side-bar tracker (max 3).
8. Test persistence, duplicate requests, build/remove, and rejoin. (Done for items/Forge; repeat for steps 2, 6, 7.)
9. Conduct a first-session playtest and fix the largest comprehension/friction issues.

Next (2026-10-15, evening): Tasks 1–3 are on `main` (economy rules core, blueprints + move, CNC Mill). Next Claude task: **Task 4 — Terminal remotes** (deliver / buy / sell, stand-at-your-Terminal check, Cells on the status bar), then **Task 5** (Mail + Market UI, side-bar tracker) and **Task 5b** (CNC screen with Materials / Parts tabs and locked entries) — see pack §6.

## After the core loop
- More material families (next: Alumiscrap → Refined Aluminum → Machined Aluminum) and node types in the central yard.
- Expand recipes and component families.
- More Market stock (more machine blueprints, materials); Robux Shop with monetization.
- Improve authored machine models and environment.
- Use Figma to systematize UI after core interaction requirements are stable.
- Add deeper electrical systems (wiring, panels, breakers, circuits).
- Add facility tiers and progression.
- PvE and PvP remain long-term pillars, not prerequisites.

## Scope guard
No open-world combat, PvP, dynamic economy, detailed wiring, large recipe catalog, rebirth, or broad visual-polish pass is required to prove the first loop.
