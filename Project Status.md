# Project Status

Last reviewed: 2026-10-14 (Claude)

Code: `lukb655/ROBLOXGAME101226`, **`main` = `5f9c4a2`** — identical to all 26 scripts loaded in Studio (verified by hash, 2026-10-14). Includes forge-power, salvage and forge-v2 (Forge deck, hotbar, grid inventory). Claude pushes and loads into Studio; Luke doesn't run git.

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
| Forge v2: type toggle (Scrap / Iron), deck of 3, auto-craft one after another, hold-to-start with charge bar + sound, collect finished units | **Implemented — needs Luke's test** | Old single jobs upgrade to a one-unit deck on join. Charging sound is a free Creator Store clip with a click fallback. See [[Test Plans]]. |
| Side bar (Build, Inventory) replacing key toggles | Studio verified (Claude) | Clicking the bar never places objects underneath. |
| Hotbar at the bottom with the Multitool (1 / D-pad Left / tap) | **Implemented — needs Luke's test** | Custom bar (Roblox's own is hidden so its controller keys don't clash with build mode). Hidden in build mode. |
| Inventory: 24-slot grid pop-up, placeholder icons, name + rarity only, Destroy 1 / all (press twice) | **Implemented — needs Luke's test** | Identical items share a slot with a count; more than 24 kinds = pages. Capacity is still 5000 items (whether 24 is a hard limit is open). |
| Side bar shortcuts + device badges (B/Y build, I/D-pad Up inventory) | **Implemented — needs Luke's test** | See [[Test Plans]]. |
| Starter grant: 5 Common Scrap Metal, once per player (was Iron Ore) | Iron Ore version Studio verified (Claude); Scrap Metal version needs test | Players who already got the grant don't get it again. Keep or remove is open. |
| Multitool + Scrap Piles (central salvage yard, 8 piles) → 1 Common Scrap Metal, 20 s per-player refill per pile (TBD) | Studio verified (Luke: "it works", 2026-10-13) | Replaced the Ore Cart (never Studio-tested). Server-side `Tool.Activated`: tool must be equipped, nearest pile within 11 studs, refill timer (saved, survives rejoin), inventory room; grant + timer in one step. See [[Test Plans]]. |
| Forge recipes: Refine Scrap (Scrap Metal → Refined Metal) and Refine Iron (Iron Ore → Refined Metal) | Refine Scrap Studio verified (Luke); Refine Iron needs test | Iron Ore re-added 2026-10-14 so the type toggle has two types. |
| Plots in a ring around the center spawn (radius 220) | **Implemented — needs Luke's test** | Spawn/sign/front edge face the center; ~155 studs of open ground in the middle. Checked: 2048-stud baseplate centered on the spawn covers the ring. |

## Next systems to implement and verify
- [x] Resource acquisition — Multitool + Scrap Piles (Luke: works)
- [ ] Forge v2, hotbar, grid inventory — awaiting Luke's Studio test ([[Test Plans]])
- [ ] Machining: Refined Metal → Machined Metal (3+ tiers) — direction set, not designed yet
- [ ] Second manufacturing step for one fictional component
- [ ] Order delivery consumes output and awards Cells exactly once
- [ ] Spend Cells on a meaningful next step (verified: **no vendor or machine-kit flow exists yet**)
- [ ] First-session playtest by a new player
- [ ] UI redesign in Figma, then rebuild screens from it (see [[Figma UI Workflow]])

## Known issues / risks
- Server clocks can differ by a few seconds between servers; a job may finish slightly early/late after a server hop.
- A save with more than 5000 items refuses to load until the cap is raised (by design: never truncates).
- Machine panel, inventory, hotbar and side bar are placeholder UI (Figma later).
- The charging sound is a third-party free clip; if Roblox blocks it the Forge falls back to a click loop.
- Build-sound warning `swoosh.wav` "not approved" (pre-existing, harmless).

## Offline tests
48 Luau logic tests (`tests/logic.spec.luau`, Luau CLI), all passing on `main` (`5f9c4a2`), including the Forge deck (load/unload/start/partial collect, power, old-job upgrade, item conservation), fixed material rarity, and earlier migration, inventory normalization, power, jobs, ore picking, refunds, randomized item-conservation, salvage (pile data valid, grant once, 10 uses in one second pay once, separate timer per pile, refill timing, full inventory doesn't start the timer, per-item cap, junk/removed node ids, far-future times, timer surviving save/rejoin, older saves), and Scrap Metal → Refined Metal with rarity carried plus refund of old Iron Ore jobs. Offline tests are **not** Studio verification.
