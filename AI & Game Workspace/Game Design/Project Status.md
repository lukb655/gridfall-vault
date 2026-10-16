# Project Status

Last reviewed: 2026-10-15 (Claude — GitHub audit, see [[AI & Game Workspace/Game Design/Phase 1 - Audit and Design Pack]])

Code: `lukb655/ROBLOXGAME101226`, **`main` = `6717523`** (2026-10-13). On top of `b94bb92`: Rugged Terminal v1 (`37ebfd1`), login freeze fix (`9f8378c`), Field Unit look + Theme kit + machine detail parts + icon art (`4161ae7`, `9243144`, `6717523`) — committed by Luke. Whether Studio matches `6717523` was **not checked** (no Studio access on 2026-10-15). Workflow: **Luke commits and pushes; Claude writes files, never pushes or loads into Studio** (see [[AI & Game Workspace/AI Instructions/Claude Code Instructions]]). Branches `fix/shutdown-save` and `feature/inventory-economy` are stale (already superseded on `main`) — don't merge.

Statuses: **Implemented** = code exists · **Studio verified** = exercised in Roblox Studio with the expected result (who ran it is noted) · **Player tested** = real first-session playtest.

## Done
| System | Status | Notes |
|---|---|---|
| Build / placement / save (session lock, quick save, migrations) | Studio verified (Luke) | Pre-existing; preserved. |
| Count-based inventory + Cells + DevTools | Studio verified (Luke) | Was only in Studio; synced into git as commit `b898962`. |
| Individual item instances (quantity always 1, stable uid) | Studio verified (Claude + Luke) | Save schema 3. |
| Migration counts → instances | Studio verified (Claude) | Luke's real save: 10 Salvaged Metal + 3 Control Module → 13 single Common items; Cells, placed objects untouched. Pre-migration backup in DataStore key `backup_schema2_u_205701795`. |
| Rarity: fixed per material type; per item only for components/weapons | **Implemented — needs Luke's test** | Scrap Metal / Iron Ore Common, Refined Metal Uncommon (TBD). Saved materials are corrected on load (an Epic ore becomes Common). Replaced per-instance rarity for materials. |
| Facility-level electricity (Generator 15 kW, Forge 10 kW) | Studio verified (Claude + Luke) | No power → Forge refuses; can't remove a generator under running load. |
| Forge v1 (single job): Iron Ore → Refined Metal, 20 s | Studio verified (Claude + Luke) | Replaced by Forge v2 below. |
| Forge v2: type toggle (Scrap / Iron), deck of 3, auto-craft one after another, hold-to-start with charge bar + sound, collect finished units | **Implemented — needs Luke's test** | Old single jobs upgrade to a one-unit deck on join. Charging sound is a free Creator Store clip with a click fallback. See [[AI & Game Workspace/Game Design/Test Plans]]. |
| Side bar (Build, Inventory) replacing key toggles | Studio verified (Claude) | Clicking the bar never places objects underneath. |
| Hotbar at the bottom with the Multitool (1 / D-pad Left / tap) | **Implemented — needs Luke's test** | Custom bar (Roblox's own is hidden so its controller keys don't clash with build mode). Hidden in build mode. |
| Inventory: 24-slot grid pop-up, placeholder icons, name + rarity only, Destroy 1 / all (press twice) | **Implemented — needs Luke's test** | Now a hard 24-slot limit (see below). |
| Side bar shortcuts + device badges (B/Y build, I/D-pad Up inventory) | **Implemented — needs Luke's test** | See [[AI & Game Workspace/Game Design/Test Plans]]. |
| Starter grant: 5 Common Scrap Metal, once per player (was Iron Ore) | Iron Ore version Studio verified (Claude); Scrap Metal version needs test | Players who already got the grant don't get it again. Keep or remove is open. |
| Multitool + Scrap Piles (central salvage yard, 8 piles) → 1 Common Scrap Metal, 20 s per-player refill per pile (TBD) | Studio verified (Luke: "it works", 2026-10-13) | Replaced the Ore Cart (never Studio-tested). Server-side `Tool.Activated`: tool must be equipped, nearest pile within 11 studs, refill timer (saved, survives rejoin), inventory room; grant + timer in one step. See [[AI & Game Workspace/Game Design/Test Plans]]. |
| E-Forge recipe: Refine Scrap (Scrap Metal → Refined Metal) | Studio verified (Luke) | Refine Iron / Iron Ore existed briefly (`5f9c4a2`), then retired in `b94bb92` (see below). |
| Plots in a ring around the center spawn (radius 220) | **Implemented — needs Luke's test** | Spawn/sign/front edge face the center; ~155 studs of open ground in the middle. Checked: 2048-stud baseplate centered on the spawn covers the ring. |
| 24-slot hard backpack, resources stack 4 per slot | **Implemented — needs Luke's test** | Checked on every add (salvage, collect, unload, refunds, grants). Collect takes only what fits. Old saves over 24 can shrink, not grow. |
| Iron Ore retired; Forge renamed **E-Forge** | **Implemented — needs Luke's test** | Iron Ore refunded off old decks, then removed on join. E-Forge has one type (Refine Scrap). |
| Build costs: E-Forge + Generator 4 Refined Metal each, refunded on removal; starter 8 Refined Metal | **Implemented — needs Luke's test** | Paid in the same server step as placing; cost shown on build tiles. |
| Gas generators: run 15 min (`runTime = 900`, Luke's Studio edit; was 5 min), hold RT / click to refuel (bar, timer, glug + start sounds, gauge) | **Implemented — needs Luke's test** | Server checks own generator, distance, real hold time. A deck only starts if the gas lasts to the end. |
| Rugged Terminal v1: 1 per plot, free, pick up to move; login zoom; desktop with Mail (welcome note only) + Market (offline); battery/grid power status | **Implemented — needs Luke's test** | `37ebfd1`, `9f8378c` (login freeze fix, Backspace exits). No contracts, selling or buying yet. Checklist in [[AI & Game Workspace/Game Design/Test Plans]]. |
| Field Unit UI look (`Client/Theme.luau` kit), E-Forge + FDM Printer detail parts (`MachineVisuals`), item icon art | **Implemented — needs Luke's test** | `4161ae7`, `9243144`, `6717523`. Refined/Polymer/Electronics icon asset ids still TBD in `Items.luau`. |

## Next systems to implement and verify
- [x] Resource acquisition — Multitool + Scrap Piles (Luke: works)
- [ ] Forge v2, hotbar, grid inventory — awaiting Luke's Studio test ([[AI & Game Workspace/Game Design/Test Plans]])
- [ ] 24 slots, E-Forge, build costs, gas generator — awaiting Luke's Studio test ([[AI & Game Workspace/Game Design/Test Plans]])
- [ ] Character leveling + per-level machine limit (Luke: after leveling exists)
- [ ] Machining: Refined Metal → Machined Metal (one type, Rare — Luke 2026-10-15) at the CNC Mill
- [ ] Rugged Terminal v1 + Field Unit look — awaiting Luke's Studio test ([[AI & Game Workspace/Game Design/Test Plans]])
- [ ] Phase 1 loop — designed in [[AI & Game Workspace/Game Design/Phase 1 - Audit and Design Pack]] (Luke's answers locked 2026-10-15):
  - [x] Economy rules core (contracts, Market buy/sell, blueprint items, save fields) — **Implemented + offline-tested** (73/73) on review branch `feature/economy-core` (`044df96`, 2026-10-15); merge to `main` pending Luke. Nothing in the running game calls it yet, so no Studio change is expected.
  - [x] Blueprints for every machine (starter: E-Forge + Generator), Scrap costs, Move vs Destroy — **Studio-tested by Luke** 2026-10-15, merged to `main` (`bc11b8a`)
  - [x] CNC Mill: Machined Metal + Mk1 Receiver — **Studio-tested by Luke** 2026-10-15 (each Mk1 load takes 2; deck slot lacks a "×2" badge → Task 5b); merged to `main` with the Generator look, Refined Metal icon fix, `snap.wav` destroy sound and the Studio Dev panel
  - [ ] CNC screen (Terminal-style, Materials + Parts tabs, locked entries) — Task 5b
  - [ ] Terminal remotes + Mail / Market apps + contract tracker + Shop placeholder + CNC screen + contract unlocks (Tasks 4, 5, 5b) — **Implemented + offline-tested** (101/101) on branch `feature/phase1-ui` (`2123fc4`); awaiting Luke's Studio test
  - [ ] Terminal Mail contracts (3 fixed) consume output and pay Cells exactly once
  - [ ] Terminal Market: CNC Blueprint purchase + Sell; side bar contract tracker (≤ 3) + Robux Shop placeholder (verified 2026-10-15: **no contract, buy or sell code exists yet**)
- [ ] First-session playtest by a new player
- [ ] UI: Field Unit look chosen (Claude Design mockups, 2026-10-14); rebuild remaining screens with `Theme.luau` (see [[AI & Game Workspace/Game Design/Figma UI Workflow]])

## Known issues / risks
- Server clocks can differ by a few seconds between servers; a job may finish slightly early/late after a server hop.
- A save with more than 5000 items refuses to load until the cap is raised (by design: never truncates).
- Machine panel, inventory, hotbar and side bar are placeholder UI (Figma later).
- The charging, gas-glug and engine-start sounds are third-party free clips; if Roblox blocks one, a built-in sound plays instead.
- Holding left click near a generator refuels instead of swinging the Multitool (tool is put away).
- Build-sound warning `swoosh.wav` "not approved" (pre-existing, harmless).

## Offline tests
58 Luau logic tests (`tests/logic.spec.luau`, Luau CLI), all passing on `main` (`b94bb92`; re-run on `6717523` by Claude 2026-10-15: 58/58, no Terminal coverage), now also covering 24-slot stacking/limits, partial collect when full, Iron Ore purge, and gas (empty tank, refuel, deck must fit in the tank, bad saved times); including the Forge deck (load/unload/start/partial collect, power, old-job upgrade, item conservation), fixed material rarity, and earlier migration, inventory normalization, power, jobs, ore picking, refunds, randomized item-conservation, salvage (pile data valid, grant once, 10 uses in one second pay once, separate timer per pile, refill timing, full inventory doesn't start the timer, per-item cap, junk/removed node ids, far-future times, timer surviving save/rejoin, older saves), and Scrap Metal → Refined Metal with rarity carried plus refund of old Iron Ore jobs. Offline tests are **not** Studio verification.
