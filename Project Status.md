# Project Status

Last reviewed: 2026-10-13 (Claude)

Code: `lukb655/ROBLOXGAME101226`
- **`milestone/forge-power`** (`f89e99b`): items, rarity, power, Forge, side bar. Not merged to `main` yet.
- **`milestone/salvage`** (`ddacdda`): built on top of forge-power; Multitool, Scrap Piles, Scrap Metal → Refined Metal, plot ring. Not merged.

Statuses: **Implemented** = code exists · **Studio verified** = exercised in Roblox Studio with the expected result (who ran it is noted) · **Player tested** = real first-session playtest.

## Done
| System | Status | Notes |
|---|---|---|
| Build / placement / save (session lock, quick save, migrations) | Studio verified (Luke) | Pre-existing; preserved. |
| Count-based inventory + Cells + DevTools | Studio verified (Luke) | Was only in Studio; synced into git as commit `b898962`. |
| Individual item instances (quantity always 1, stable uid) | Studio verified (Claude + Luke) | Save schema 3. |
| Migration counts → instances | Studio verified (Claude) | Luke's real save: 10 Salvaged Metal + 3 Control Module → 13 single Common items; Cells, placed objects untouched. Pre-migration backup in DataStore key `backup_schema2_u_205701795`. |
| Rarity per instance (Common → Legendary) | Studio verified (Claude) | Output copies input rarity. |
| Facility-level electricity (Generator 15 kW, Forge 10 kW) | Studio verified (Claude + Luke) | No power → Forge refuses; can't remove a generator under running load. |
| Forge/Refinery: Iron Ore → Refined Metal, 20 s | Studio verified (Claude + Luke) | Consumes once, collects once (6 simultaneous starts/collects tested), survives leave/rejoin, finishes while offline. |
| Forge ore picker (choose the exact ore) | Studio verified (Claude) | Picked Epic ore → Epic Refined Metal; Commons kept; forged uids refused. |
| Side bar (Build, Inventory) replacing key toggles | Studio verified (Claude) | Clicking the bar never places objects underneath. |
| Side bar shortcuts + device badges (B/Y build, I/D-pad Up inventory) | **Implemented — needs Luke's test** | See [[Test Plans]]. |
| Starter grant: 5 Common Scrap Metal, once per player (was Iron Ore) | Iron Ore version Studio verified (Claude); Scrap Metal version needs test | Players who already got the grant don't get it again. Keep or remove is open. |
| Multitool + Scrap Piles (central salvage yard, 8 piles) → 1 Common Scrap Metal, 20 s per-player refill per pile (TBD) | **Implemented — needs Luke's test** | Replaced the Ore Cart (never Studio-tested). Server-side `Tool.Activated`: tool must be equipped, nearest pile within 11 studs, refill timer (saved, survives rejoin), inventory room; grant + timer in one step. See [[Test Plans]]. |
| Forge recipe: 1 Scrap Metal → 1 Refined Metal | **Implemented — needs Luke's test** | Replaced Iron Ore input; Iron Ore jobs saved earlier are refunded on join. |
| Plots in a ring around the center spawn (radius 220) | **Implemented — needs Luke's test** | Spawn/sign/front edge face the center; ~155 studs of open ground in the middle. Checked: 2048-stud baseplate centered on the spawn covers the ring. |

## Next systems to implement and verify
- [ ] Resource acquisition — Multitool + Scrap Piles **implemented**, awaiting Studio test (see [[Resource Acquisition]], [[Test Plans]])
- [ ] Machining: Refined Metal → Machined Metal (3+ tiers) — direction set, not designed yet
- [ ] Second manufacturing step for one fictional component
- [ ] Order delivery consumes output and awards Cells exactly once
- [ ] Spend Cells on a meaningful next step (verified: **no vendor or machine-kit flow exists yet**)
- [ ] First-session playtest by a new player
- [ ] UI redesign in Figma, then rebuild screens from it (see [[Figma UI Workflow]])

## Known issues / risks
- Server clocks can differ by a few seconds between servers; a job may finish slightly early/late after a server hop.
- A save with more than 5000 items refuses to load until the cap is raised (by design: never truncates).
- Machine panel, inventory and side bar are placeholder UI.
- Build-sound warning `swoosh.wav` "not approved" (pre-existing, harmless).

## Offline tests
41 Luau logic tests (`tests/logic.spec.luau`, Luau CLI), all passing on `milestone/salvage` (`ddacdda`): migration, inventory normalization, power, jobs, ore picking, refunds, randomized item-conservation, salvage (pile data valid, grant once, 10 uses in one second pay once, separate timer per pile, refill timing, full inventory doesn't start the timer, per-item cap, junk/removed node ids, far-future times, timer surviving save/rejoin, older saves), and Scrap Metal → Refined Metal with rarity carried plus refund of old Iron Ore jobs. Offline tests are **not** Studio verification.
