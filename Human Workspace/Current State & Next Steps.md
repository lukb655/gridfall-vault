# Current State & Next Steps

> [!summary] Project in one minute
> GRIDFALL is a Roblox industrial manufacturing/progression game. The goal is a genuinely playable, maintainable game with a cohesive art direction—not an AI-generated asset showcase.

## Current state (updated 2026-10-15 evening by Claude)

- Game code repository: [ROBLOXGAME101226](https://github.com/lukb655/ROBLOXGAME101226) — `main` = `ca867bf`.
- Obsidian vault: [gridfall-vault](https://github.com/lukb655/gridfall-vault).
- On `main` since `b94bb92`: **Rugged Terminal v1** (place 1 per plot, log in, Mail + Market shells), the **Field Unit** UI look, machine detail parts and item icons. All still **need your Studio test**.
- **On `main` (2026-10-15):** economy rules core (no UI yet), blueprints + Move, **CNC Mill** (Machined Metal → Mk1 Receiver), new Generator look, Studio-only Dev panel. Tasks 2 and 3 Studio-tested by you.
- **Phase 1 design is locked** — full detail in [[AI & Game Workspace/Game Design/Phase 1 - Audit and Design Pack]].
- Offline logic tests: 93/93 on `main`. Offline tests are not Studio verification.

## Phase 1 in one minute (locked 2026-10-15)

- **Terminal = the economy.** Mail brings contracts; Market buys blueprints and sells items. The side bar gets a contract tracker (max 3), a Robux Shop and the Build button.
- **Every machine needs a blueprint.** You start with 1 E-Forge + 1 Generator blueprint and build them from Scrap Metal. Moving a machine is free; destroying it refunds materials, not the blueprint.
- **Chain:** Scrap Metal → (E-Forge) Refined Metal → (CNC Mill) Machined Metal → (CNC Mill) **Mk1 Receiver**.
- **Contracts:** C1 deliver 4 Refined Metal (200 Cells = the CNC Blueprint) → C2 deliver 2 Machined Metal (150) → C3 deliver 1 Mk1 Receiver (300). Numbers are TBD until playtest.
- **Later (Phase 2):** Battery + Lithium for stored power; next material family Alumiscrap → Refined Aluminum → Machined Aluminum.

## Core game loop

1. Salvage Scrap Metal with the Multitool.
2. Process Scrap Metal into Refined Metal in the powered E-Forge.
3. Mill Refined Metal into Machined Metal, then into a Mk1 Receiver, at the CNC Mill.
4. Deliver through a Terminal Mail contract and earn Cells exactly once.
5. Reinvest in blueprints at the Terminal Market; save/rejoin keeps everything.

The contract → Cells → reinvestment chain is designed and its rules exist, but it isn't playable until the Terminal UI is built and Studio-tested.

## Art direction

- Cohesive stylized industrial sci-fi; clear silhouettes and simplified geometry suitable for Roblox.
- Dark graphite/slate structure, safety orange framing, cool metal, blue UI, green power/status indicators, orange heat.
- E-Forge should read as an oven/furnace, without conveyor input/output. Generator must have a distinct silhouette.
- Concept images guide design; Meshy STL files are prototypes requiring Blender inspection and optimization before Studio use.

## Next steps — in order

1. **Task 4 — Terminal remotes:** deliver contracts, buy blueprints, sell — only while standing at your Terminal; Cells on its status bar.
2. **Task 5 — Mail + Market UI** and the side-bar contract tracker.
3. **Task 5b — CNC screen:** Terminal-style, Materials + Parts tabs, locked entries behind a lock icon; finishing contracts unlocks resource nodes + machining them. E-Forge keeps its simple panel.
4. **Phase 1 playtest**, then a cold playtest by someone new.
5. *Later, maybe:* a catalog of every resource, material and component (unlocked vs locked).

## Open decisions / risks

- Prices, rewards, times, kW and scrap costs are placeholders until the first playtest.
- Character leveling and per-level machine limits are deferred until progression exists.
- Changing the starter grant without the Scrap build costs would strand new players — they ship together in Task 2.
- UI is still partly placeholder; no first-session playtest yet.
- Server-hop job timing can vary by seconds; other risks are in [[AI & Game Workspace/Game Design/Project Status]].

## Session checklist

- [ ] Pull/sync the vault in Obsidian before assuming local notes are current.
- [ ] Open game repository and verify the current branch/commit before editing.
- [ ] Run offline tests and report results accurately.
- [ ] Complete outstanding Roblox Studio test plans.
- [ ] Update this page and `Human Workspace/Session Log.md` before stopping.

## Status language

Use **Planned**, **Implemented**, **Offline-tested**, **Studio-tested**, **Multiplayer-tested**, and **Released** distinctly. A passing offline test does not prove Roblox Studio behavior.
