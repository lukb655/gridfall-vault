# Roadmap

Big picture (phases 0–7, estimates to soft launch): [[AI & Game Workspace/Game Design/Long-Term Roadmap]]. This page is the current milestone only.

## Current milestone — Complete the core loop
1. ~~Confirm current branch and inventory/UI work in Studio; preserve a known-good commit.~~ Done — Studio work synced to git (`b898962`).
2. ~~Add a simple resource acquisition mechanic.~~ Done — Multitool + Scrap Piles (Luke: works). 2b. UI/usability pass from Luke's feedback: Forge v2, hotbar, grid inventory — **implemented, awaiting Luke's test**.
3. ~~Add/confirm individual-item inventory migration and rarity.~~ Done
4. ~~Add facility-level electricity and a powered Forge/Refinery.~~ Done
5. ~~Make one server-authoritative timed recipe work end-to-end.~~ Done
6. Add one fictional component manufacturing step using existing greybox machinery where practical. (Likely first machining tier: Refined Metal → Machined Metal I — needs the tier design first.)
7. Add one deterministic order: submit eligible output, consume it once, receive Cells once.
8. Test persistence, duplicate requests, build/remove, and rejoin. (Done for items/Forge; repeat for steps 2, 6, 7.)
9. Conduct a first-session playtest and fix the largest comprehension/friction issues.

Next: Luke runs the **Forge v2 / hotbar / inventory** checklist in [[AI & Game Workspace/Game Design/Test Plans]] (and the older side bar shortcut one). Then start step 6 (the code is already on `main` and in Studio). Open decision before step 6: keep or remove the 5-ore starter grant.

## After the core loop
- Machined Metal tiers (3+ per base resource) and more base resources / node types in the central yard.
- Expand recipes and component families.
- Add vendor or machine-kit purchase flow (none exists yet).
- Improve authored machine models and environment.
- Use Figma to systematize UI after core interaction requirements are stable.
- Add deeper electrical systems (wiring, panels, breakers, circuits).
- Add facility tiers and progression.
- PvE and PvP remain long-term pillars, not prerequisites.

## Scope guard
No open-world combat, PvP, dynamic economy, detailed wiring, large recipe catalog, rebirth, or broad visual-polish pass is required to prove the first loop.
