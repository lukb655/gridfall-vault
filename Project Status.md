# Project Status

Last reviewed: 2026-10-13 (Claude)

Code: `lukb655/ROBLOXGAME101226`
- **`milestone/forge-power`** (`f89e99b`): items, rarity, power, Forge, side bar. Not merged to `main` yet.
- **`milestone/salvage`** (`06b9899`): built on top of forge-power; adds the Ore Cart. Not merged.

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
| Starter grant: 5 Common Iron Ore, once per player | Studio verified (Claude) | Still active; keep or remove is an open question now that the Ore Cart exists. |
| Salvage source: Ore Cart → 1 Common Iron Ore, 20 s per-player cooldown (amount/cooldown TBD) | **Implemented — needs Luke's test** | One cart beside every plot, outside the build grid. Server checks owner, distance, cooldown (saved, survives rejoin), inventory room; grant + cooldown in one step. Not run in Studio by anyone yet. See [[Test Plans]]. |

## Next systems to implement and verify
- [ ] Resource acquisition — Ore Cart **implemented**, awaiting Studio test (see [[Resource Acquisition]], [[Test Plans]])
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
37 Luau logic tests (`tests/logic.spec.luau`, Luau CLI), all passing on `milestone/salvage`: migration, inventory normalization, power, jobs, ore picking, refunds, randomized item-conservation, and salvage (grant once, repeated/simultaneous presses, refill timing, full inventory doesn't start the cooldown, per-item cap, junk source ids, far-future refill times, cooldown surviving save/rejoin, older saves). Offline tests are **not** Studio verification.
