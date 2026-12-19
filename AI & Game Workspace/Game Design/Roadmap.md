---
title: Roadmap
date: 2026-11-11
tags: [plan, roadmap]
aliases: [Long-Term Roadmap, Task order]
---

# Roadmap

The working plan, broken into **chunks** — one chunk = one Claude Code session = one commit or a few. **Re-ordered 2026-11-11** (Fable design pass, Luke's request) so the game becomes playable and makes sense first, and detail comes after. Why, and the loop this builds: [[AI & Game Workspace/Game Design/Core Loop]]. The 2026-10-22 version with every finished chunk's notes is in git history.

The next task is the first unticked `- [ ]` box under the phase marked ← **now** (`tools/sync.sh` prints it). Boxes starting with **Luke:** are his (playtests, uploads, answers); Claude skips them.

**The launch game, GRIDFALL: WEAPONSMITH:** take an order → buy stock → smelt → machine → print → assemble → proof-fire → deliver → upgrade. Goal: the best-stat Mk1 rifle you can machine. Mk1 only. Publishing after Phase 6 gives a complete game; Phase 7 is optional updates.

Chunk ids: **D** = make a gun · **K** = loop spec · **E** = economy + orders · **F** = fire it · **Y** = proving yard · **U** = upgrades + rank · **L** = teach + polish · **M** = map + garage · **W** = world art · **P** = publish · **O** = first five minutes (loaner rifle) · **AN** = analytics. Old ids are kept where the chunk survived, so earlier references still match.

## The order, in one table
| Phase | Delivers | Gate question for real testers |
|---|---|---|
| 1 **Close the loop** | Assembly Bench, the Mk1 rifle, pay that scales with quality, repeatable work orders | "Do you want to build a second rifle?" |
| 2 **Fire it** (minimum) | Equip, shoot, reload, proving yard, proof stamp, ammo, repair | "Could you feel your good rifle from your bad one?" |
| 3 **Give Cells a job** | Shop Rank, chips with real effects, order tiers, a harder drawing, economy tuning | "What were you saving up for?" |
| 4 **Teach it + lay out the world** | Tutorial = Act 1 on the finished loop, garage size, map blockout, **wrecks + supply crates**, the launch extras Luke keeps | A new player finishes Act 1 alone |
| 5 **Character and detail** | Sounds, A+ restyles, Blender machines, print models, map art, performance | Nothing looks or sounds like a placeholder |
| 6 🚩 **Publish** | GRIDFALL: WEAPONSMITH | Private alpha |
| 7 After launch | Raids, rooms, the rest | — |

## How a chunk works (the Bench Mill recipe)
**spec → pure rules + offline tests → server → 3D view → playtest → tune.** Every new system follows the same steps.

| Kind | What it is | Where | Model | Done when |
|---|---|---|---|---|
| **S** spec | Design answers written into one topic page | Claude app (chat), Luke present. Fable for a new system or a re-plan ([[AI & Game Workspace/AI Instructions/Fable Design Brief]]), Opus for one machine | — | Luke's answers are on the page; no code |
| **R** rules | Pure Luau module + tests in `tests/logic.spec.luau` | Claude Code | Opus for a new engine, Sonnet for extending one | `bash tools/test.sh` passes |
| **V** view / server | Remotes, service, 3D view, models built in code | Claude Code | Opus | Luke's test outline written |
| **C** content | Rows in `Shared/Data` | Claude Code | Sonnet | tests pass |
| **P** playtest + tune | Luke plays, reports numbers/feel; Claude edits config only | Luke, then Claude Code | Sonnet | Luke says it passes |

Rules that keep it cheap and stop rebuilds:
1. **One chunk per session**, then `/clear`. If a chunk grows past one session, stop, split it here, and finish only the first half.
2. **Needs.** A chunk that says *Needs:* something unticked or unanswered is not ready: stop and tell Luke what's missing. (`sync.sh` skips **Luke:** boxes, so it can't check this for you.)
3. **Function before detail.** Until its phase comes up, nothing about models, icons, prompts, decals, glyphs, lights or restyles gets built. If Luke asks for one early, add it to the **Parking lot** below and say so in one line; build it only if he says "do it now".
4. **Proposals stay proposals.** A chunk builds what the spec says; anything new goes to the spec page as *proposal* for Luke, not into code.
5. **Never rewrite a working system** to make a new one fit. Extend it (a new `view =` type, a new recipe kind, a new item field).
6. **Specs before the code that reads them.** Stat tables, pay formulas and data shapes are locked in an S chunk before the R chunk that uses them.
7. **Work ends on `main`.** Cloud sessions sometimes start on a branch — push to `main` before ending (`git push origin HEAD:main`).

## Done
- **Phase 1 loop (old)** · **Phase A Bench Mill** ✅ · **Phase B Front door** ✅ · **Phase C HUD + power** ✅ · **Blueprints are the build menu** ✅.
- **D1 Drill Press** (D1a–g) ✅ · **D2 Item stat cards** ✅ · **D3 Item types, chip slots, Market rework** ✅ · **D4 E-Forge Round Stock + Round Die Chip** ✅ · **G1–G3 glyphs + button kit** ✅ · **D5 Lathe + Barrel Run** (D5a–d) ✅ built · **LA1–LA3b look-at prompts + chip boxes** ✅ built · **D6 FDM Printer** (D6a–d, D6e first pass) ✅ built.
- What each one is and how it was tested: [[AI & Game Workspace/Game Design/Project Status]].

## Phase 1 — Close the loop
Goal: a fresh save can take an order, build a Mk1 rifle from bought scrap, get paid more for doing it well, and be offered another order. Ugly is fine. Design: [[AI & Game Workspace/Game Design/Core Loop]], [[AI & Game Workspace/Game Design/First Gun Spec]].

- [x] **R0** C — *done 2026-11-12.* bring the game repo's `CLAUDE.md` in line with this page (5 lines): controller glyphs are round Xbox-style (not octagon); restyling happens in "Phase 5", not "Phase 4 L chunks"; add `Core Loop.md` (loop, pay, orders, rank, proof) to the one-page list; add rules 2 and 3 above (*Needs* and the Parking lot). No code.
- [x] **Luke:** re-test the printer (D6e fix + the D6c / D6d checklists in [[AI & Game Workspace/Game Design/Test Plans]]). Function only: can you buy filament, print all three parts and deliver "Printed Furniture"? If something is still dead, send the red Output lines and Claude re-opens D6e. *Passed 2026-11-12: full loop works. UI and models look bad → Parking lot.*
- [x] **Luke:** answer the six questions in [[AI & Game Workspace/Game Design/Core Loop]] §5. *All yes, 2026-11-11, plus scavenging (Core Loop §4g → chunks X1–X4 in Phase 4).*
- [x] **K1** S — *done 2026-11-11.* Record Luke's answers: lock the part → stat table, the rarity pay multipliers and the work-order shape in Core Loop; copy the stat table into First Gun Spec; one Decisions Log line each. *Needs: Luke's §5 answers.* Chat, short.
- [x] **D7a** S — *done 2026-11-12.* Assembly Bench spec section in First Gun Spec: big parts only (drilled receiver, barrel, magazine, grip, stock, sealed fire-control module); pick up, rotate, snap; how assembly quality is scored; **how the rifle item stores its parts** (each part's rarity and history stay on the rifle, so the stat card and repair-by-swap need no rework later); **repair = swap one worn part** designed now, built in F8. No mockup first — a plain functional view. *Needs: K1.* Luke present.
- [x] **D7b** R — *done 2026-11-12.* `AssemblyRules` + `AssemblyConfig`: slots, order, snap tolerance → assembly quality; rifle rarity and stats from parts + assembly using K1's table. Tests. *Needs: D7a.*
- [x] **D7c-1** V — *done 2026-11-12 (plain `FireControlModule` + `Mk1Rifle` item rows added so the bench can finish; D7d adds Market price, sell price, contract, item type).* `AssemblyBench` placeable (blueprint already paid by "Printed Furniture"), plain code-built bench, server session on `AssemblyRules`, Dev kit "one of each part"; `InventoryCore` must keep `parts`, `fits`, `wear`, `stats`, `score` on a rifle entry (today it saves only uid / itemId / rarity / history). *Needs: D7b.*
- [x] **D7c-2** V — *done 2026-11-12, Studio playtest passed 2026-11-13 (`PartModel`, `AssemblyUi`, `AssemblyBenchController`; `MillReveal` + `MillPauseMenu` got opt-in hooks; D7c-1 had the trays mirrored — metal now on the operator's left).* Bench view: fixed camera, part trays, pick up / rotate / snap with a glow, finish reveal (reuse `MillReveal`) showing the rifle's stat card. Existing kit, no styling. **Get every part model from one `PartModel.build(entry)` function** (returns the placeholder today; the seam for custom-cut shapes). *Needs: D7c-1.*
- [x] **D7d** C — *done 2026-11-13 (new item type `Weapon` "Weapons" for the rifle; module 150 Cells in the Market, always Common, never sold back; rifle sells 1200; "Hold the Line" from Rosie, 2000 Cells; all TBD).* `FireControlModule` (Market, bought, one per rifle), `Mk1Rifle` item, story contract **"Hold the Line"** (deliver 1 Mk1 Rifle), sell price, Merv's line. *Needs: D7c-1.*
- [ ] **Luke:** build a Mk1 rifle on a fresh save with no Dev panel.
- [x] **E1** R — *done 2026-11-13.* **quality pays**: `EconomyRules` sell price and contract pay × rarity multiplier (data in `Market.luau`); pay over the bar when a delivered part beats `minRarity`. Tests. *Needs: K1.*
- [x] **E2** R+C — *done 2026-11-13.* **work orders**: new data file `Orders.luau` (sender pool, item, count, quality bar, base pay) and a pure generator; up to 3 open with the story contract, deliver or decline → a new one; saved on the slot with a migration for existing saves; reuses the contract deliver code. Tests. *Needs: E1.*
- [x] **E3** V — *done 2026-11-13.* Mail lists work orders (who, what, quality bar, pay, DELIVER / DECLINE); the Market's Sell side shows what each rarity you hold will pay. Existing kit, no styling. *Needs: E2.*
- [ ] **Luke:** 🚩 **Gate 1** — two or three testers play to their first rifle and one work order. Ask: "Do you want to build a second rifle? Why?" Write their words into [[Human Workspace/Session Log]]. *Proposal 2026-12-15: run it together with Gate 2 — the rifle, proof run and ammo exist now ([[AI & Game Workspace/Game Design/Launch & Growth]] § 2).*

## Phase 2 — Fire it (minimum)
Goal: shoot the rifle you built, feel its build quality. (Proof stamp removed 2026-12-15: the range is for testing only.) Only what that needs. Design page: [[AI & Game Workspace/Game Design/Wave Defense & Test Range]] (F1 rewrites it).

- [x] **F1** S — *done 2026-11-15 (Luke: first person when aiming; AUTO / SEMI switch; barrel, receiver and module wear; magazine = size; proof 70 / 30. Started while Gate 1 testers are still playing — Gate 1 stays open for their words).* weapon spec: equip, aim, fire, reload; how each K1 stat shows up when shooting (spread, spread growth, recoil, sway, reload time, wear); the 4 durability states (wear only from firing); ammo bought with Cells; **the proof run** (one magazine at the proof plate → score → stamp); criticals from weak points. Luke present. *Needs: Gate 1.*
- [x] **F3** R — *done 2026-11-15 (`Shared/WeaponRules` + `Shared/Data/WeaponConfig`, 14 tests; also the server's fire check, the proof step and the proof pay multiplier for F5 / F7 to call).* `WeaponRules` + `WeaponConfig` (spec § 9): stats → spread under sustained fire, recoil, sway, aim-in / equip / reload times, fire rate per mode (AUTO / SEMI), magazine size from the magazine item, ammo use, crits, wear per shot; proof score. Tests. *Needs: F1.*
- [x] **F4a** V — *done 2026-11-16 (`HotbarRules` + `HotbarService` + `HotbarController`; `PartModel` moved from Client to Shared and gained `PartModel.rifle`; the held rifle is already a Roblox Tool the server builds, so F5 adds firing to it; controller cycles with D-pad Down because the other three are taken; ammo gets its `holdable` flag in F8. Checklist in Test Plans).* **hotbar**: 4 slots, built to hold anything later, but only items flagged `holdable` go in for now (rifle, ammo); one code-built held rifle model, **assembled from the same `PartModel.build(entry)` the bench uses** (so Phase 2b edits it, not rebuilds it). *Needs: F1.*
- [x] **F5a** V — *done 2026-11-16 (split from F5: `WeaponService` + `WeaponController`; `WeaponRules.fire` / `canReload` / `clearJam` / `aimOk`, 7 tests; the rifle saves `ammo`; **reloading is free until F8** adds Rifle Rounds; AUTO / SEMI is **V / controller B**; every shot is from the hip until F5b. Checklist in Test Plans).* fire / reload / AUTO–SEMI switch / jam + clear on the held rifle; **server checks** every shot (holds and owns it, ready, a round, rate, start point, unit direction), rolls the spread, ray-casts for line of sight, takes the round, adds wear; bullets pass through other players; clients draw the streak and the hit mark; plain HUD plate (rounds · mode · durability · JAMMED). *Needs: F3, F4a.*
- [x] **WF** S — *done 2026-11-16 (Luke: fast bullets with slight drop; staged, resumable reload; first person with a viewmodel whenever the rifle is drawn; inspect, sprint lowers the rifle, lean, crouch steadies. Spec: [[AI & Game Workspace/Game Design/Wave Defense & Test Range]] § Weapon feel).* realistic gunplay design session, held before F5b so nothing is built twice.
- [x] **F5b** V — *done 2026-11-16 (`WeaponController` first person + viewmodel cloned from the held Tool, `WeaponAim` remote, `WeaponRules.isAimed`, view numbers in `WeaponConfig.view`; 1 test; bullets are still the instant yellow streak until F5c. Checklist in Test Plans).* **first person + viewmodel** whenever the rifle is drawn (§ W3): a copy of the rifle in front of the camera, aim (LT / right mouse / AIM) over the aim-in time with the server told, recoil kick, sway, draw and reload dips. Plain blocks. *Needs: F5a, WF.*
- [x] **F5c** R+V — *done 2026-11-16 (`WeaponRules.flight` / `bulletAlive` / `flightTime`, numbers in `WeaponConfig.bullet`, 1 test; `WeaponService` steps every bullet each frame and sends `WeaponShot` at launch + `WeaponHit` on impact; `onShot` hooks now fire when the bullet lands or runs out. Checklist in Test Plans).* **bullets fly** (§ W1): pure flight step in `WeaponRules` + tests; the server flies each bullet and reports the hit; clients fly the same bullet (replaces the yellow streak). *Needs: F5b.*
- [x] **F5d** R+V — *done 2026-11-16 (`WeaponRules.nextStage` / `stageDone` / `stageTime` / `fireable` / `chains` replace `canReload`; shares in `WeaponConfig.reloadStages`; 4 tests; one press runs all stages, putting the rifle away or opening a menu keeps the finished ones; sprint interrupts in F5e. Checklist in Test Plans).* **staged reload** (§ W2): magazine out → in → bolt as server steps, kept when interrupted, chambered round skips the bolt; jam clear = bolt stage. Tests. *Needs: F5b.*
- [x] **F5e** V — *done 2026-11-16 (all four in `WeaponController`; `WeaponSprint` remote so the server refuses shots, aim and reload while sprinting; `WeaponRules.walkSpeed` / `steady` / `raisedAt`, numbers in `WeaponConfig.handling`, 1 test; **only while a rifle is out**; inspect on a controller is the View button. Checklist in Test Plans).* handling (§ W4): sprint lowers the rifle, crouch steadies, lean, inspect; plain. *Split if needed.* *Needs: F5b.*
- [x] **Y1** V — *done 2026-11-16 (`Server/ProvingYard`: 60-stud lane through the map centre, firing line, `ProofStand`, backstop, `ProofPlate` with Outer / Inner / Centre rings carrying `ProofPoints` 1 / 2 / 3; 3 bottles, 2 hanging signs, 2 pop-up targets, weak points in orange; reactions run on the server from `WeaponService.onShot`. The stand has no prompt until F7. Checklist in Test Plans).* **proving yard** grey-box in the open map centre: one lane, the proof plate, a handful of props with weak points (bottles, signs, targets) that react to hits. Code-built. *Needs: F5a.*
- [x] **F7** R+V — *done 2026-12-15 (`Server/ProofRun` + `Client/ProofRunController`; hold **E / controller Y** at the proof stand with the rifle drawn and a full magazine, standing in the firing box (lane floor behind the line); every round of that rifle that lands counts; ends when the magazine has landed or at 60 s; leaving the box or putting the rifle away = no stamp. A proof straight after a proof **replaces** it. `WeaponRules.proofCanStart` / `proofEnd` / `withProof`, `OrderRules.def` sets `proofPays`, `EconomyRules.contractPay` reads `ctx.proofBonus`; 5 tests (342). Checklist in Test Plans).* proof run: score from `WeaponRules`, stamped on the rifle as an `ItemHistory` step (shows on the stat card); rifle work orders pay a proof bonus (`EconomyRules`). Tests. *Needs: Y1, E2, F5c.*
- [x] **F8a** C — *done 2026-12-15 (split from F8).* **Rifle Rounds** (`RifleRounds`, category Ammo, 100 a backpack slot, one entry per round, holdable); Market: a box of 20 for 20 Cells, not sold back; `WeaponConfig.ammoItem` set, so reloads take rounds now; Dev kit "+100 Rifle Rounds". *Needs: F5d.*
- [x] **F8b** R+V — *done 2026-12-15 (split from F8).* repair rules + server: `AssemblyRules.repair` now swaps the **receiver** too (no pose, the other five keep their fits); remote `RepairRifle(placedId, rifleUid, slot, newUid, offset)` does the whole swap in one step (old part back to the backpack as it is, new part in, rescore, `repair` history step); refused while that rifle is drawn. Dev robot "swap the worst part of a rifle". 1 test (343).
- [x] **F8c** V — *done 2026-12-15 (REPAIR card is row 4 of the left column; pulling a part off is only drawn, pulling another puts the first back; the receiver can come off too; snapping the fresh part sends `RepairRifle`; no Finish in repair. Checklist in Test Plans).* bench **REPAIR** view (First Gun Spec, Repair): REPAIR card in the left tray listing rifles with durability word + colour; rifle in the cradle with a wear bar per slot, worst slot pulses; pull a part off (drawn only), snap a fresh one → calls `RepairRifle`. Existing kit, no styling. *Needs: F8b.*

### Rework (Luke 2026-12-15) — simpler bench, no proof, freer movement, plain prompts
Decided in one design pass (2026-12-15); pages: First Gun Spec (Assembly Bench rework), Wave Defense & Test Range §6, UI & Screens §9, Decisions Log. Do these before O1 (the loaner opening used the proof run).
- [x] **RW0** S — *done 2026-12-15.* design pass: all five changes written into the vault.
- [x] **RW1** R — *done 2026-12-15 (`attach` / `detach` replace snap / unsnap; `rescore(parts)` = rarity + stats only; config keeps `attachCooldown`, everything about poses, bands, nudge and scale is gone; the stat card hides PROOF rows and shows ASSEMBLY / REPAIR without a score; the server still uses the old remote names with the offset ignored, so the current 3D view keeps working until RW2 (any pose attaches); Dev robot "sloppy" removed. 343 tests).* `AssemblyRules`: attach with no pose (no fits), any order, rifle rarity = part rank (no assembly nudge), repair = swap with no pose; `AssemblyUi` stat card without ASSEMBLY / fit rows and hiding PROOF; old saved `fits` / `score` ignored; tests rewritten. *Needs: RW0.*
- [x] **RW2** V — *done 2026-12-16, reworked the same day after Luke's look (chalk board: top-down camera, everything drawn in chalk on the bench top, free cursor that lights up what it's over, part cards along the front edge, attached parts lie in the outline as models; repair on the same board). First pass: `AssemblyBenchController` rewritten as a parts form: two cards, outline drawn from `PartModel.LAYOUT` / sizes, a list per zone (DETACH + ATTACH rows), ASSEMBLE RIFLE lights once all six are on, CLEAR BENCH = press twice (Abandon); B / BACK steps back, from the cards it leaves. Remotes `AssemblyAttach(placedId, slot, uid)` / `AssemblyDetach(placedId, slot)`; `RepairRifle` drops the offset; the last part off frees the bench. REPAIR uses the same board (rifle cards → wear colour per zone, worst pulses → spares → ATTACH). Pause menu, held parts, ghosts, 3D trays gone. 343 tests. Checklist in Test Plans).* bench opens on **ASSEMBLE / REPAIR** cards (plain kit, no logos yet); ASSEMBLE = 2D outline of the Mk1 with six zones, highlight moves between zones, nothing open until one is selected → parts list → ATTACH / DETACH → ASSEMBLE RIFLE → existing reveal. Server remotes become attach / detach by uid (validated as now). Delete the slide / snap code. *Needs: RW1.*
- [x] **RW2b** R+V — *done 2026-12-16 (Luke after the RW2 playtest).* Five-part rifle: Fire-Control Module retired (slot removed, Market stops selling it and buys old ones back for 150, old rifles' module ignored, receiver wear 0.09); `PartModel` adds a fixed trigger + guard to every drilled receiver; the bench's chalk rifle is an exploded diagram of five generic boxes (no overlaps, any part shape); attaching to a filled slot now swaps on the server (was "Slot full"); Hold the Line text updated. 343 tests.
- [x] **RW2c** V — *done 2026-12-16 (Luke after the RW2b playtest).* Bench controls: tab-style highlight instead of the free cursor; A select → part cards, LB / RB choose, X attach; X on an attached part takes it off; attached parts go on the rifle being built in the middle (pills wiped), missing parts are exploded pills; dashed lines removed; repair the same (worst part pulses). No rules changed (343 tests).
- [x] **RW2d** V — *done 2026-12-16 (Luke).* Bench controls: A opens the parts bar, LB / RB / stick choose, A selects; highlight locked while the bar is open; TAKE OFF card; X only finishes (hold 1 s, like the mill). 343 tests.
- ~~**RW3**~~ — *dropped (Luke 2026-12-16): repair stays on RW2's chalk board, no 3D cradle.*
- [x] **RW4** R+V — *done 2026-12-16 (ProofRun + client gone, stand removed, pay bonus out of orders and Mail, proof rules + config removed; 338 tests).* remove the proof run: `ProofRun` / `ProofRunController`, the proof pay multiplier in orders and Mail's preview, `WeaponRules.proofScore`; PROOF history steps stay saved but are ignored. Tests updated. *Needs: RW0.*
- ~~**RW5**~~ — *dropped (Luke 2026-12-15): the range rewards nothing for now; it is only a place to test a rifle. The targets keep reacting to hits.*
- [x] **RW6** V — *done 2026-12-16 (`Movement` module + `MovementController` own sprint / crouch, speeds and the crouch drop; `WeaponController` reads them, keeps lean / inspect and lowers the rifle while sprinting; 338 tests).* sprint (Shift / L3) and crouch with nothing in hand: move the F5e sprint / crouch out of `WeaponController` into a small movement controller; the rifle still lowers while sprinting. *Needs: RW0.*
- [x] **RW7** V — *done 2026-12-16 (camera rework in `WeaponController`: shoulder offset + facing + mouse lock at the hip, first person while aiming / inspecting, muzzle-to-crosshair hip shots; `WeaponConfig.view.shoulder` / `hipZoom`; server check was already head-based; 338 tests).* third-person firing: drawing the rifle keeps third person (over-the-shoulder offset), hip fire aims at the crosshair's world point from the muzzle; aiming = first-person sights as now. Server's start-point check uses the character, not the camera. *Needs: RW6.*
- [x] **RW8** V — *done 2026-12-16.* generator always on while it has gas: remove Start / Stop (prompt, remote, saved stopped flag ignored). *Needs: RW0.*
- [x] **RW9** V — *done 2026-12-17 (look-at service/controller/rules + outlines deleted; NameTag name + status floats again; default ProximityPrompts: Open E/X, Chips F/Y, Terminal Log in, Printer Fix fault R/pad A only while faulted, Generator Hold to Refuel E/X driving RefuelBegin/RefuelFinish; 326 tests).* prompts back: floating name + status line above every machine, proximity prompts Open (E / X) and Chips (F / Y), Generator Hold to Refuel, Terminal Log in, Printer Fix fault while faulted; remove the look-at code and outlines. Default Roblox prompt look. *Needs: RW8.*
- [x] **Luke:** playtest RW1–RW9 together. *Passed 2026-12-17.*

- [x] **O1** S — *done 2026-12-17 (beat this = rarity, Common; yard = 3 bottles + plate; loaner kept as keepsake).* loaner rifle spec in [[AI & Game Workspace/Game Design/Launch & Growth]] § 3: item, when Merv hands it over, the proving-yard steps, the "beat this" goal (no proof run since RW4: what to beat is open), rules (no sell / deliver / repair / take apart), taken back or kept, new saves only. Goal: first shot within 2 minutes of joining. Luke present, short. *Needs: F8a, RW4.*
- [x] **O2** R+C — *done 2026-12-17 (`LoanerMk1` "Merv's Loaner" row, loaner flag; server `LoanerRules` builds 5 fixed Common parts, wear 40 = Worn; grant with 40 Rifle Rounds (2 mags) once on new saves inside the starter grant, saved as `loanerGranted`; sell, delivery, repair refuse it and the Market sell list skips it; in the backpack until O3 moves it to hotbar slot 1; 329 tests).* `LoanerMk1` item row (Weapon type, flags that `MarketRules` / `OrderRules` / `AssemblyRules` refuse) with fixed Common parts and Worn wear; one-time grant on new saves (with 2 magazines of Rifle Rounds) saved on the slot, so it is never given twice; the loaner stays as a keepsake (never taken back). Tests. *Needs: O1.*
- [x] **O3** V — *done 2026-12-17 (new tutorial steps welcome → loaner → bottles → plate → better before the old first step; loaner goes to hotbar slot 1 if empty, else first empty slot; server counts bottle / plate hits from its own shot reports only while that step is current; Merv flies to the bottle table then the plate; stat card "BEAT THIS: COMMON", "✓ BEATEN" at Uncommon+, never on the loaner; old saves skip it; 335 tests).* Merv's opening: greeting → loaner in hotbar slot 1 → Merv leads to the proving yard → 3 bottles and the plate → "build one better than this" → the existing first Bench Mill step. Stat cards of the player's own rifles show "beat this: Common" (lit once Uncommon or better). Plain, existing kit. L1 later keeps this opening. *Needs: O2, RW4.*
- [ ] **Luke:** fresh save, stopwatch: join → first shot. Target under 2 minutes.
- [x] **AN1** S — *done 2026-12-18 (12 funnel steps, new saves only via saved `funnelStep`; Cells economy events logged in `TerminalService` + starter grant; custom events `PartMade`, `PartRuined`, `RifleBuilt`; all through a new `Server/Analytics`).* analytics spec in [[AI & Game Workspace/Game Design/Launch & Growth]] § 4: lock the onboarding funnel steps, economy events (Cells in / out by source) and a few custom events, and which server code fires each. Short; Luke reviews the list. *Needs: O1.*
- [x] **AN2** R+V — *done 2026-12-18 (new `Server/Analytics`, all pcall'd, no-op in Studio; pure `FunnelRules` helper; `funnelStep` saved only on brand-new slots as a set of "sN" keys + `rifles` count; hooks in Main, WeaponService, TutorialService, MachineService, MachiningService, AssemblyService, TerminalService; start Cells logged once on new saves, never from DevTools; 338 tests).* `Server/Analytics` wraps `AnalyticsService` (onboarding funnel, economy and custom events); funnel steps logged once per player, the "already logged" set saved on the slot (pure helper + tests); calls added at each hook (loaner shot, E-Forge job, mill / drill / lathe / print finish, bench finish, order delivered, Market buy / sell). Safe no-op in Studio. Data shows from live servers only (private alpha on). *Needs: AN1, O3.*
- [ ] **Luke:** 🚩 **Gate 2** — testers build two rifles (one careful, one sloppy) and shoot both. Ask: "Could you feel the difference?" and "Was shooting it worth the work?"

## Phase 2b — Custom-cut parts (Luke 2026-11-12)
Goal: receiver, barrel, stock and grip keep the shape the player cut, on the bench, on the rifle and in hand. Design and the test outline: [[AI & Game Workspace/Game Design/Custom-Cut Parts]]. After Phase 2 on purpose (Luke): the held rifle exists first, and these chunks edit it.

- [x] **CC1** S — *done 2026-12-18, before Gate 2 at Luke's call (Time 0 pts (Accuracy 45, Overcuts 35, Finish 20); Polymer Block 20 / −15, Hardwood Blank 30 / +15; Light / Medium / Heavy at 33 / 66; grid 64 × 40; Fast 30 and Extended 40 magazines; T-05 receiver, T-06 barrel; part weights ×3/×3/×3/×1; Custom-Cut Parts § 8b).* whether Time keeps its 10 score points; names, ids, prices and weight numbers for the plastic and wood blanks; weight classes for orders; grid size after CC2's block counts (64 × 40 or 96 × 60); first extra magazine Print Files; the custom receiver and barrel drawings (core, band, waste, mounts, par, overcut limit); weight rows for the K1 stat table. Chat, Luke present. *Needs: Gate 2, CC2 (block counts).*
- [x] **CC2** R — *done 2026-12-18, before Gate 2 at Luke's call (`Shared/PartShape`: base64 cell mask, island drop from kept core, weight + material shift, greedy rectangles, barrel cylinders; blocks at 64 × 40 / 96 × 60: smooth 17 / 25, sloppy 141 / 226; 345 tests).* `PartShape` (pure): encode / decode the kept-cell mask, drop islands, weight, merge cells into rectangles, barrel radii → cylinders. Tests report block counts at 64 × 40 and 96 × 60. Works for any grid size, so it runs **before** CC1. *Needs: Gate 2.*
- [x] **CC3** R — *done 2026-12-18 (T-05 `Mk1ReceiverCustom` 64 × 40 generated from T-01, `customShape` flag, per-drawing score split 45/35/20/0; band counts in Finish; Finish writes `shape` + `weight`, Drill Press keeps them; save keeps them validated; T-05 locked until CC6 (`unlockedBy = "CC6Pending"`); 349 tests).* `MachiningRules` counts band cells in Finish and emits the shape; the mill session writes `shape` + `weight` on the part entry (optional fields, no migration); the Drill Press carries them through. Tests. *Needs: CC1.*
- [x] **CC4** V — *done 2026-12-18 (`PartModel.build` builds cut receivers from blocks, uniform scale on the stock mount, trigger always added; over 80 blocks → `PartShape.fit` coarsens 2 × 2 until it fits, core kept; bench trays, rifle and held rifle use it; stat card "WEIGHT n · CLASS", rifle weight = ×3/×3/×3/×1 mean; billet orange band line; T-05 feed speeds scaled to T-01; Studio dev robot starts T-05; 355 tests).* `PartModel.build` builds merged blocks from a shape; billet shows both lines; mill reveal, bench view, held rifle and stat card show the cut shape and weight. **Parts over the 80-block cap** (a sloppy cut is ~141 at 64 × 40, CC2): pick a fallback (e.g. merge nicks on the drawing's thickness, or coarser blocks). Mill feed speeds and margins are in cells, not yet rescaled for T-05's 0.05-stud grid: check feel here. *Needs: CC3, F4a.*
- [x] **CC5** R+V — *done 2026-12-18 (T-06 `Mk1BarrelCustom`: per-slice min / max radius, locked until CC6; Finish saves `radii` + weight; cut barrels build as merged cylinders at stock thickness; Lathe view adds an orange max line; Studio dev robot turns T-06; T-04 unchanged; 360 tests).* Lathe: minimum / maximum radius per slice, saved radii, cylinder model. *Split if needed.* *Needs: CC2.*
- [x] **CC6a** C — *done 2026-12-18 (Polymer Block 20 / Hardwood Blank 30 in the Market, sell 8 / 12; T-07 Custom Stock, T-08 Custom Grip take either blank, blank sets weight shift and look; Mk1 Fast (30, reload ×0.8) and Extended (40, ×1.2) magazines with Print Files; contract `CustomWork` after Hold the Line unlocks T-05–T-08 + 1 of each blank; `BiggerMags` pays both magazine Print Files; orders `LightReceiver`, `HeavyStock` use weight classes; 368 tests).* stock and grip drawings for the mill, plastic and wood blanks in the Market, order and contract wording, extra magazine Print Files. *Needs: CC4.*
- [x] **CC6b** V — *done 2026-12-18 (picker blank line, cycle with W/S · Up/Down · D-pad up/down · tap; server checks the blank is the drawing's and owned; preview weight uses the blank's shift; Studio dev robots for T-07 / T-08; repair robot and empty slot accept Fast / Extended magazines; 368 tests).* blank choice in the Bench Mill drawing picker (client sends `blank` on load; server already validates and today defaults Polymer → Hardwood); client preview weight uses the blank's shift; dev robots for T-07 / T-08; dev repair robot and the empty magazine slot label also accept Fast / Extended magazines. *Needs: CC6a.*
- [x] **CC7** R — *done 2026-12-18 (rifle weight = `PartShape.rifleWeight` of its parts now feeds the existing recoil / handling trade in play; orders take optional `weightClass` Light / Medium / Heavy, checked on deliver, shown in Mail; no order rows use it yet (CC6); 362 tests).* weight feeds `WeaponRules` (recoil and handling trade); work orders can carry a weight class. Tests. *Needs: CC3.*
- [ ] **Luke:** run the Custom-Cut Parts test outline. Ask testers: "Show me your rifle. Why did you cut it that way?"

## Phase R — Rework: make it playable (Luke 2026-12-18) ← **now**
Goal: simple to play, lots of content, modern look and feel. Plan and decisions: [[AI & Game Workspace/Game Design/Rework Plan]]. Research: [[AI & Game Workspace/AI Research & Training/Rework Research — Gun Feel, Building, UI (2026-12)]]. Chunk id **R**. Luke lifts "function before detail" for this phase where a chat says so.

- [x] **R1** S — design chat 1, the build path: Mill → Lathe → Bench; drilling inside the receiver drawing; blanks bought ready; power, E-Forge, Printer, chips, Drill Press become later shop upgrades; starter stock + grip + magazine; machines pre-placed; Terminal stays a station; roof solar fix at the start and again after the first gun. *done 2026-12-18.*
- [x] **R2** S — design chat 2, gun feel: *done 2026-12-18 (first person always; one-press reload, jams only when worn, lean kept; gloves + shirt-colour sleeves; bob / sway / tilt, punchy recoil + sounds, inspect + idle, sprint / slide / crouch).*
- [x] **R3** S — design chat 3, attachments: *done 2026-12-18 (Optic, Muzzle, Magazine, Paint + one Bottom spot (grips, bipod, laser, light); side spots later as upgrades; no handguard for now; tiers with trade-offs; any fits any; Terminal, Printer, raid drops).*
- [x] **R4** S — design chat 4, UI look: *done 2026-12-18 (clean dark + safety orange, rounded, Montserrat; Mill / Lathe picker Format → Part → Material on big centred cards; weapon classes as data, Handgun next; Terminal tabs + big cards; HUD standard + minimap).*
- [x] **R5** S — design chat 5, tutorial: *done 2026-12-18 (loaner bottles → Mill receiver on leftover charge → one roof solar fix → Lathe barrel → Bench reveal + first shots; Merv ≤ 8 words, instant; drone + arrow + glowing trail).*
- [x] **R6** S — design chat 6, cleaning: *done 2026-12-18 (in for launch at the Bench: 30–60 s pull off → scrub → snap back; restores wear + shine; cleaning jobs as paid work orders).*
- [x] **R7** S — design chat 7: *done 2026-12-18 (code first with grey-box placeholders, Blender models after, built by Claude through the Blender connection while Luke is at the laptop; 3-station path and first-person viewmodel go first).*

**Build (code first, placeholder models; each chunk may split).** Plan: [[AI & Game Workspace/Game Design/Rework Plan]].
- [x] **R8a** R — *done 2026-12-18.* 3-station rules + starter: the Mill's Mk1 receiver drawing outputs the drilled receiver (Drill Press step folded in; Drill Press drawing kept for later); Metal Billet and Round Stock both bought ready at the Terminal; new saves get one starter Mk1 stock, grip and magazine (once, flag saved; old saves untouched). *Split from R8 2026-12-18.* *Needs: R1.*
- [x] **R8b** V — *done 2026-12-18.* new garage has Mill, Lathe and Bench pre-placed; new saves stop getting the Generator / E-Forge blueprints; Generator, E-Forge, Printer, chips and Drill Press leave the first path (kept in code, offered later as shop upgrades). Old saves keep what they own. *Needs: R8a.*
- [x] **R9** V — *done 2026-12-18.* first person always: camera locked to first person outside machine views; viewmodel under the camera (grey-box gloves, sleeves tinted to shirt colour) holding a copy of the held gun built by `PartModel`; ADS as a fast lerp between idle and aim offsets; wall-clip push-back; other players see the third-person gun. Replaces the over-the-shoulder camera (RW7). *Needs: R2.*
- [x] **R10** V — *done 2026-12-18.* gun feel: springs for bob / sway / tilt (deltaTime-scaled); camera kick + gun kick with recovery (base pattern + a little random); one-press animated reload (replaces the staged reload); jams only on worn guns; layered shot sounds, shell casings, hit tick. Stats keep driving the numbers. *Needs: R9.*
- [x] **R11** V — *done 2026-12-18.* movement and show-off: gun-down sprint, short slide, crouch; inspect key; idle fidgets. *Needs: R10.*
- [x] **R12a** V — *done 2026-12-19.* UI theme kit: one module `UiKit` (dark translucent panels, rounded corners, white text, safety-orange accent, Montserrat, tweened hover / press / selected / disabled with sounds, big picker cards with a locked reason, reward pop) + `Theme.UI` tokens + pure `UiButtonState` rules. *Split from R12 2026-12-19. Needs: R4.*
- [x] **R12b** V — *done 2026-12-19.* HUD restyle in the UiKit look (hotbar tiles with an orange selected outline; ammo panel with a big count and an orange mode word; top bar with power / Cells / backpack / gear, Cells pop on gain) + objective line pill at top-left (tutorial step, else the tracked contract). *Needs: R12a.*
- [x] **R12c** V — *done 2026-12-19.* minimap at top-left (the 180 px square reserved above the objective line). *Needs: R12b.*
- [x] **R13** R+V — *done 2026-12-19.* Mill / Lathe picker Format → Part → Material: weapon classes as data (Rifle now), big centred cards with a step bar, locked cards say why, one START. *Needs: R8b, R12a.*
- [x] **R14a** R+V — *done 2026-12-19.* Terminal Market in the UiKit look: tabs (Materials, Attachments, Upgrades, Orders, Sell; LB / RB), big item cards with the spinning 3D preview and price + BUY / SELL, pinned "needed for your next step" card first (pure rule + tests). Attachments and Orders tabs show an empty state for now. Mail unchanged. *Split from R14 2026-12-19. Needs: R12a.*
- [x] **R14b** V — *done 2026-12-19 (Orders tab only; the Attachments tab keeps its empty state until attachment items exist — fills with the attachment data chunk).* Terminal Orders tab lists work orders (DELIVER / DECLINE, same server calls as Mail); Attachments tab fills once attachment items exist. *Needs: R14a.*
- [x] **R15a** R — *done 2026-12-19.* power state: leftover charge (new saves) runs machines until the first Mill receiver is collected, then dies ("Out of power - fix the roof solar"); `fixSolar` (dead → solar) on the server for R15b to call; old saves start on solar; charge / solar 12 kW each (TBD), stacking with Generators. *Split from R15 2026-12-19. Needs: R8b.*
- [x] **R15b** V — *done 2026-12-19.* roof solar fix minigame (20–40 s: swap the cracked panel, reconnect wires) with placeholder roof panels + broken panel; remote calls `fixSolar`; HUD power pill shows the source. *Needs: R15a.*
- [x] **R16a** V — *done 2026-12-19.* onboarding steps: Merv's tutorial re-sequenced to the 9 beats (loaner bottles → Mill receiver on charge → solar fix → Lathe barrel → Bench assemble → first shots), replacing the old generator / E-Forge / Terminal steps; starter grants so each beat can be done; Merv lines ≤ 8 words, instant, one at a time; each step completes from the server event. *Split from R16 2026-12-19. Needs: R13, R15b.*
- [ ] **R16b** V — onboarding guidance: drone flies ahead with an arrow over it and a glowing trail; HUD objective line; just-in-time hints afterwards; AN2 funnel steps re-mapped. *Split from R16 2026-12-19. Needs: R16a.*
- [ ] **R17** R+C+V — attachments: data rows (slot Optic / Muzzle / Magazine / Paint / Bottom, tier, stat plus / minus, weight, price, rank, sources); fit at the Bench; Terminal Attachments tab; first set (optics, muzzles, grips, laser, flashlight, bipod, paints) with grey-box models. *Split if needed.* *Needs: R3, R14.*
- [ ] **R18** R+V — cleaning: Bench minigame (pull 3–4 parts → scrub to 100 % → snap back) restores wear and shine; cleaning jobs as paid work orders. *Needs: R6.*

**Playtest fixes + custom-part polish (Luke 2026-12-19, after the first rework clip).** Refs and diagnosis: [[AI & Game Workspace/References/Style Refs 2026-12-19]]. Order = R22 first (it fixes the ugliest thing and the bench / mill mismatch).
- [ ] **R22** R+V — part proportions: each part type gets a fixed envelope in rifle space; `PartModel` maps every drawing in at **one shared studs-per-cell scale**, fitted inside the envelope (never stretched, replaces the per-part "core length = stock length" scale); the Mill reveal, bench trays, rifle on the bench and held rifle all show the same model at the same scale. Tests: receiver / stock / grip / magazine sizes stay inside their envelopes for stock, smooth and sloppy cuts. *Needs: nothing.*
- [ ] **R23** V — Mill and Lathe cleanup: any material no longer connected to the main piece drops off the billet (short fall + fade) and counts as cut, so big waste areas don't have to be machined; remove the orange outside-tolerance outline on both machines (keep the white line). *Needs: nothing.*
- [ ] **R24** C+V — cutting feel by material: data rows per blank (hardwood: brown curled chips, lower whine, dust; polymer: pale stringy curls, soft hiss; steel: hot sparks, high whine) for Mill and Lathe. *Needs: nothing.*
- [ ] **R25** V — redraw the part blueprints: correct rifle proportions per R22's envelopes, clean lines, labelled mount points (trigger, mag well, barrel seat, stock seat). *Needs: R22.*
- [ ] **R26** R+V — edge finishing at the Bench: chamfer or round all edges or picked edges of a finished part (size small / medium / large), saved as an optional `edges` field on the part's shape (no migration); `PartModel` builds the bevels. Later chunk: holes / shapes stamped anywhere. *Needs: R22, R27.*
- [ ] **R27** V — Bench as an in-world seat (Build an AI style): walk to the bench, character sits, camera never leaves the character and tilts down at the bench top (top-down framing kept); parts lie on the bench as 3D objects, pick one up and attach it to the gun; Weird-Gun-Game-style part list + stat arrows panel beside it. Replaces the chalk-board view; cleaning (R18) reuses it. *Split if needed. Needs: R22.*
- [ ] **R28** V+P — inspect rework: the arms stay upright and the gun twirls in the hands (roll + flip about its own axis, hands follow), never rotating the whole viewmodel over the camera; base accuracy up a little (tune the spread numbers). *Needs: nothing.*
- [ ] **R29** — Blender: fixed rifle hardware (sights, muzzle, bolt handle, screws, mag-well lip, sling loop) that sits on custom parts at their mount points. *Needs: R22, R25.*

**Models (Blender, built by Claude through the Blender connection; Luke at the laptop to review and import).** Each swaps a placeholder by id, no code change.
- [ ] **R19** — first-person gloves + sleeves (viewmodel arms). *Needs: R9.*
- [ ] **R20** — Mk1 parts and the first attachments, stylized "machined metal + anodised colour", ~100–400 triangles a part, one colour atlas, clean mount points. *Needs: R17.*
- [ ] **R21** — roof solar panels + broken panel, and Merv's drone. *Needs: R15b, R16b.*
- [ ] **Luke:** play the rework start to finish on a fresh save: first own gun in about 5 minutes, and it feels good to shoot.

## Phase 3 — Give Cells a job
Goal: the "upgrade" step exists. A player always knows what they are saving for.

- [ ] **U1** S — pick the launch chips (4–6 from Core Loop §4e) **and which are found-only in wrecks and crates (§4g)**, the Shop Rank ladder (what each rank unlocks), work-order tiers by rank, and one harder receiver drawing. Luke present. *Needs: Gate 2.*
- [ ] **U2** R+V — **Shop Rank**: points from delivered work (weighted by rarity and proof), saved on the slot, shown in the existing top multi-bar; `MarketRules` lock reason "Unlocks at Rank n". Tests. *Needs: U1.*
- [ ] **U3a** R+C — chips for the Cut engine (Bench Mill, Lathe): effect fields on the chip row, read by `MachiningRules` / `LatheRules` at session start. Market rows. Tests. *Needs: U2.*
- [ ] **U3b** R+C — chips for process machines and power (FDM Printer, E-Forge, Generator): read by `PrintRules` / `MachineJobs` / `PowerService`. Tests. *Needs: U2.*
- [ ] **U4** C — work-order tiers by rank; harder Part Drawing (**T-05**, second receiver style) sold in the Market. *Needs: U2.*
- [ ] **U5** P — economy tuning (was L4): starting Cells, scrap, filament, Fire-Control Module, ammo, sell prices, order pay, chip prices, rank points. Config only.
- [ ] **Luke:** 🚩 **Gate 3** — three to five testers, 45 minutes, nobody helping. Ask: "What were you saving up for?" If this passes, the game is worth dressing.

## Phase 4 — Teach it + lay out the world
Goal: the loop is final, so the things that depend on it get built once: the tutorial, the garage size and the map layout.

- [ ] **Luke:** decide which launch extras stay in the launch game and which move to Phase 7: **drones + player health + respawn (F9)**, **opt-in PvP (F10)**, **hotbar holds every item with its own model (F4b)**. All three are locked for launch today (2026-10-22); none is needed for the loop.
- [ ] **Luke:** pick one play-with-friends feature for launch (*proposal:* visit a friend's garage, or a per-server best-proof-score board at the proving yard) — [[AI & Game Workspace/Game Design/Launch & Growth]] § 2.
- [ ] **L1** S — Act 1 = the tutorial (**keeps O3's loaner opening**): map Merv's steps and the story contracts onto the finished loop (first order, first proof stamp, first bought chip), ending with the player's best Mk1. Writes into [[AI & Game Workspace/Game Design/Progression & Campaign]]. Luke present. *Needs: Gate 3.*
- [ ] **L2** C+V — tutorial and contract changes from L1; update the AN2 funnel steps if the order changed.
- [ ] **M1** S — layout spec in [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]]: central spawn, plot ring, where the proving yard and other shooting areas sit, paths; garage **same length, one door wide — widen only if one of each launch machine won't fit** (Generator, E-Forge, Bench Mill, Drill Press, Lathe, FDM Printer, Assembly Bench, Terminal). Luke present.
- [ ] **M2** R+V — new garage size; **placement limits come from shop size**; old saves' out-of-bounds machines carried inside (existing migration). Tests. *Needs: M1, and every launch machine's footprint final (D7c-1).*
- [ ] **M3** V — grey-box blockout of spawn, plot ring and shooting areas; the Y1 yard moves to its final spot.
- [ ] **X1** S — scavenging spec (Core Loop §4g) into [[AI & Game Workspace/Game Design/Progression & Campaign]] §5b: wreck and crate types, how many per map, the search action (hold to search), per-player loot and refill timer, loot tables (chips, small material amounts, pre-made parts at random rarity, Cells), backpack-full rule, where they sit on the blockout. Luke present. *Needs: M1, U1.*
- [ ] **X2** R+C — `ScavengeRules` (pure) + `Loot.luau` tables: seeded per-player rolls, refill timer, rarity weights; state saved on the slot. Tests. *Needs: X1, U3a, U3b.*
- [ ] **X3** V — wrecks and supply crates placed at random spots on the blockout (code-built), look-at prompt "Search", server gives the find. *Needs: X2, M3.*
- [ ] **X4** P — scavenging tuning against U5's economy: a trip should feel worth it without replacing the Market.
- [ ] **F2** S — world spec for the extras Luke kept: more shootable props around the map; drones (patrol, scan when close, attack only if a gun is in the hotbar); player health; death → respawn at the garage with all your stuff; PvP only when both players turn it on, level marker, combat timer. Luke present.
- [ ] **F6** V+C — shootable props placed around the blockout. *Needs: M3.*
- [ ] **F9** R+V — drones, health, respawn *(only if kept)*. *Split if needed.*
- [ ] **F10** V — PvP setting, marker, combat timer *(only if kept)*.
- [ ] **F4b** V — remaining holdable items and their held models *(only if kept)*.
- [ ] **Luke:** new-player test — someone who has never seen the game finishes Act 1 alone.

## Phase 5 — Character and detail
Goal: nothing looks or sounds like a placeholder. This is where everything in the Parking lot gets built. Order inside the phase is flexible; one item per chunk.

- [ ] **L5** C — sounds for every machine, the rifle, props (and drones if kept).
- [ ] **Luke:** upload the 3 UI sprites from `assets/ui/` and send the ids.
- [ ] **L6** paste the sprite ids into `Theme.SPRITES` (cut corners appear everywhere at once).
- [ ] **L7** start screen + player menu restyled to A+. One reference PNG, two rounds max.
- [ ] **L8** Terminal (Mail, orders, Market) restyled to A+. One reference PNG, two rounds max.
- [ ] **D6f** real shapes for the printed Mk1 Magazine, Grip and Stock (slicer preview + the growing print).
- [ ] **W1** S — art direction for spawn (with Merv), plot ring, shooting areas, props; one reference image. Fable graphics pass ([[AI & Game Workspace/AI Instructions/Fable Design Brief]]). Luke present.
- [ ] **W2** Blender / Studio map build chunks, split by area once W1 is done.
- [ ] **W4** Blender machine models, one machine per chunk: Assembly Bench, Lathe, FDM Printer, then every other code-built machine. **Each builds in its own chip box** (parts named `ChipBox` / `ChipSlot` / `ChipLed` / `ChipScreen`) and keeps its placeholder's part names; saved in `ServerStorage.Models` under the same name.
- [ ] **Luke:** re-export the Bench Mill FBX in Steel Town colours.
- [ ] **W3** V — performance check with full servers, many machines (and drones if kept). Fable performance audit with real MicroProfiler numbers.
- [ ] **Luke:** the map looks finished and every reachable area is dressed.

## Phase 6 — 🚩 Publish gate: GRIDFALL: WEAPONSMITH
- [ ] **P1** V — fix list from the new-player test and the W3 performance check.
- [ ] **Luke:** whole loop works on a fresh save, start to finish.
- [ ] **Luke:** saves safe (leave, rejoin, server hop).
- [ ] **Luke:** Game Settings › Security allows runtime mesh editing (or the carved billet breaks live).
- [ ] **Luke:** Maturity & Compliance questionnaire (guns → Moderate expected; answer the PvP questions to match what shipped).
- [ ] **Luke:** experience page — name GRIDFALL: WEAPONSMITH, icon, **custom** thumbnails that match real gameplay (required for home-page reach), description. Ideas: [[AI & Game Workspace/Game Design/Launch & Growth]] § 5.
- [ ] **Luke:** private alpha (5–10 players).
- [ ] **Luke:** after the alpha, read the onboarding funnel on the Creator Dashboard; the biggest drop is the first fix.
- [ ] **P2** V — alpha fixes (funnel drop-off first).
- [ ] **Luke:** publish.

## Phase 7 — After launch (chunk each when it's next)
1. **Raids** first — MERIDIAN drones attack your plot. Design: [[AI & Game Workspace/Game Design/Progression & Campaign]] §6b. (Brings drones and health if they were moved here.)
2. **Rooms** — the workshop grows room by room, including a **firing range room**. Design: [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]].
3. Then decide. Not ordered yet: Merv's bigger role (Sensor Housing, scanner, supply crates, upgrades, weapon modules) · forklift + logistics · E-Forge Wire and Sheet · more Print Files · mill Part Drawings for metal magazines, grips, stocks · Battery · Round Press · Finish Booth · Band Saw + armor · factions · more guns · automation (CNC rework + Crew) · Acts 2–4 and Relight · co-op wave-defense arena · Robux shop.

## Parking lot (detail waiting for Phase 5)
Add a line here instead of building early. Luke can pull any line forward by saying "do it now".
- **Colour script + living map** (Luke 2026-12-19; plan in [[AI & Game Workspace/AI Research & Training/Colour, Ambience & Living Map (2026-12)]]): (a) colour pass — quieter walls, orange only on usable things, warm light pool per station, rarity colours kept out of the map, per-zone ColorCorrection + hazy Atmosphere, power-back brightening at the solar fix; (b) `AmbientLife` client controller for tagged fans / flicker lights / dust shafts / spot sounds, only near the camera; (c) layered garage soundscape (bed + spot + random one-shots); (d) small reactions (lights on when you enter, machine spin-down on power loss, mill chips that fade, kickable cones, drone looks at you).
- **Toon look pass** (Luke 2026-12-19, refs in [[AI & Game Workspace/References/Style Refs 2026-12-19]]): outlined glossy icons for Cells / kW / parts / attachments / passes; loading screen in the Mallard Creek layout (map backdrop, GRIDFALL title, orange rule, tip line); yard dressing from the Cartoon Warehouse Pack (local only, license forbids sharing the files); outline variant to match.
- Analytics funnel step 6 (FirstReceiverDrilled) only logs from the Drill Press, which is off the path since R8a — re-map in R16 with the AN2 funnel steps.
- Chip boxes shaped per machine (with W4) — the code-built ones are placeholders.
- Real 3D models in the Market's spinning view (code-built stand-ins today).
- Handguard part with rail types (Slim / Bottom / Side / Full) and side rail spots for side lights and canted optics (R3, parked 2026-12-18).
- 2026-12-19 — Onboarding beat 1: 3 bottles right in front of spawn + loaner auto-equipped (R16a still uses the yard table bottles, loaner in slot 1).
- 2026-12-19 — Beat 3/7 control-tip wording is placeholder (R16a).
- Custom-cut parts (CC4 leftovers): 3D preview of the cut shape on the stat card; orange band line on the mill reveal; part material following its Finish score; per-cell chatter marks.
- D6f print shapes · Bench Mill FBX recolour · A+ restyles L7 / L8 · sprites L6.
- Assembly Bench mockup on Claude Design (D7a builds a plain view first).
- Sell-side stat card in the Market.
- Terminal pin (R14a follow-ups): use the tutorial step's needs too, and show the NEEDED card even when the item sits in Upgrades; card BUY should grey out when you can't afford it (server already refuses).
- **Assembly Bench chalk board polish** (Luke 2026-12-16, after the RW2 playtest: "works, but very sloppy"): chalk look and font, card design, cursor, spacing. (The overlapping rifle drawing was fixed in RW2b.) Function is done; the look waits for Phase 5.
- Roof access (ladder/hatch up to the roof) for the solar fix — R15b put the prompt on a floor hatch because the roof is 24 studs up (2026-12-19).
- **Crouch rework** (Luke 2026-12-16, after the RW6 playtest; "save for later"): gamepad crouch on **B** instead of the right-stick click (B is the rifle's AUTO / SEMI switch today: that needs a new button), and crouching **lowers the character model** (pose / hip height) instead of only dropping the camera in third person.
- **Assembly Bench ASSEMBLE / REPAIR card logos** matching the theme (Luke 2026-12-15; RW2 ships plain cards).
- **Custom-styled proximity prompt plate** (Luke 2026-12-15; RW9 uses Roblox's default prompt).
- Build's phone buttons restyle (still Roblox's default buttons).
- **Realistic gunplay art** (Luke 2026-11-16; rules locked in the WF session and built plain in F5b–F5e) — working Mk1 part models with pivots and first-person arms (Blender), animations for draw / fire / staged reload / jam clear / inspect, casings, muzzle flash, impact dust and marks, the weapon / attachment menu, sounds with L5. See [[AI & Game Workspace/Game Design/Wave Defense & Test Range]] § W5.
- **Mill screen reference session** (Luke 2026-12-19): the mill UI still doesn't look how he wants. Before any more mill restyling, sit with Luke and collect reference images / examples of the look he wants, write them into `UI & Screens.md`, then restyle from those. Also asked for (2026-12-19): **shinier buttons** (gloss / gradient look, not flat), and **icons on the picker cards** (Format / Part / Material show text only).
- Printer UI (slicer panel) and the printer / print models look bad (Luke 2026-11-12) — restyle with D6f / the L chunks; works, so it waits.

## Built but not yet Studio-tested (Luke, any time — none blocks Phase 1 except the printer)
Nothing open: D1 feel, D5 lathe tune, D5d, LA2b, LA2c, chip boxes, LA3b and the D7b safety check all passed 2026-11-12.

## Ordering rules (why this order)
1. **Close the loop before widening it.** One rifle and one repeatable order beat five more features.
2. **Function → loop → feel → look.** A system is built plain, proven with testers, then dressed.
3. **Gates are answered by real testers**, in their words, not by Claude or by Luke alone.
4. **Build-once items wait for what they depend on:** the tutorial after the loop is final (L1 after Gate 3), the garage size after every launch machine exists (M2 after D7), map art after the blockout, Blender models after the machine's behaviour is settled.
5. **Systems before content:** build an engine once; new products, orders and chips are data rows.
6. **Nothing from Phase 7 becomes a dependency of Phases 1–6.**

## What moved on 2026-11-11 and why
| Was | Now | Why |
|---|---|---|
| L3 "contracts that buy guns" in Phase 4 polish | E2–E3 work orders, Phase 1 | It's the loop, not polish |
| L4 economy tuning in Phase 4 | E1 pay-by-quality in Phase 1, U5 tuning in Phase 3 | Skill had no effect on pay |
| "Which part drives which stat" decided in F1 | K1, before D7b | `AssemblyRules` (D7b) computes rifle stats; deciding after would mean writing it twice |
| Repair designed in F8 | Designed in D7a, built in F8 | Keeps the bench from being reopened |
| Phase 2 map blockout + garage before shooting | Small proving yard (Y1) in Phase 2; full blockout + garage in Phase 4 | Shooting only needs one lane to be proven; layout and garage are build-once |
| F2 / F6 / F9 / F10 (props everywhere, drones, health, PvP) inside "Fire it" | Phase 4, each kept or moved by Luke | Four new kinds of code that the loop doesn't need |
| F4 hotbar with a model for every item | F4a (rifle + ammo) now, F4b later | Same hotbar, fewer models up front |
| XP → personal level, "just a number" | Shop Rank (U2), *proposal 4* | Gives the number a job |
| D6f print models, W4, restyles mixed into machine work | Phase 5 + Parking lot | Detail after function |
| Assembly Bench mockup before the spec | Parked | Plain view first |
| "Buy everything; crates never hold materials"; supply crates after launch with Merv's scanner | Wrecks + supply crates with chips, materials and parts at launch, X1–X4 in Phase 4 (Luke 2026-11-11) | Needs the map blockout and the chips to exist first, so it's built once |

## Risks
- **Custom-cut parts raise the part count** (a rifle becomes roughly 100–150 welded blocks, estimate): cap blocks per part in CC2 and measure held rifles on a full server in W3.
- **Scavenging can undercut the economy** if finds are too generous: found parts stay mostly low rarity and materials small (X1), tuned in X4.
- **F5 is the newest kind of code** (Tools, hit checks). Split 2026-11-16: F5a (firing, server checks) is built; the WF design session then added F5b (viewmodel, aiming), F5c (flying bullets), F5d (staged reload), F5e (handling).
- **Save data:** every new item, order and rank is a new saved field. Never rename; never reuse a retired id; migrate existing saves in the same chunk.
- **Slow first shot:** first-play bounce (under 60 s and 1–3 min) is one of Roblox's top ranking signals; the loaner rifle (O1–O3) puts a shot in the first 2 minutes.
- **Published-game settings:** the carved billet needs runtime mesh editing allowed — check before any public test.

Related: [[AI & Game Workspace/Game Design/Core Loop]] · [[Human Workspace/GRIDFALL Roadmap]] · [[AI & Game Workspace/Game Design/First Gun Spec]] · [[AI & Game Workspace/Game Design/Project Status]] · [[AI & Game Workspace/Game Design/Progression & Campaign]]
