---
title: Roadmap
date: 2026-10-21
tags: [plan, roadmap]
aliases: [Long-Term Roadmap, Task order]
---

# Roadmap

The whole plan on one page. **Rebuilt 2026-10-21** (audit): Phases D and E are broken into **chunks** — one chunk = one Claude session = one commit or a few. The next task is the first unticked `- [ ]` box under the phase marked ← **now** (`tools/sync.sh` prints it). Boxes starting with **Luke:** are yours (playtests, uploads, answers); Claude skips them. Design for Phase D: [[AI & Game Workspace/Game Design/First Gun Spec]].

## How a chunk works (the Bench Mill recipe)
The Bench Mill was cheap and worked first time because it went **spec → pure rules + offline tests → server → 3D view → playtest → tune**. Every machine from here follows the same five steps. What made sessions expensive was UI iteration, workflow switches and rewrites, so the rules below stop those.

| Kind | What it is | Where | Model | Done when |
|---|---|---|---|---|
| **S** spec | Design answers written into one topic page | This app (chat), Luke present | Opus | Luke's answers are on the page; no code |
| **R** rules | Pure Luau module + tests in `tests/logic.spec.luau` | Claude Code | Opus for a new engine, Sonnet for extending one | `bash tools/test.sh` passes |
| **V** view / server | Remotes, service, 3D view, models built in code | Claude Code | Opus | Luke's test outline written |
| **C** content | Rows in `Shared/Data` (items, drawings, contracts, prices, Merv lines) | Claude Code | Sonnet | tests pass |
| **P** playtest + tune | Luke plays, reports numbers/feel; Claude edits config only | Luke, then Claude Code | Sonnet | Luke says it passes |

Rules that keep it cheap:
1. **One chunk per session**, then `/clear`. If a chunk grows past one session, stop, split it in this Roadmap, and finish only the first half.
2. **No UI restyles inside machine chunks.** Machine views reuse `MillUiKit` / `HudKit` as they are. UI polish is its own chunk (track U) with a reference image, **max two revision rounds**, Luke sends one screenshot per round.
3. **Proposals stay proposals.** A chunk builds what the spec says; anything new goes to the spec page as *proposal* for Luke, not into code.
4. **Never rewrite a working system** to make a new one fit. Extend it (a new `view =` type, a new recipe kind, a new template field).
5. **Work ends on `main`.** Cloud sessions sometimes start on a branch — push to `main` before ending (`git push origin HEAD:main`). Two pieces of work were stranded on branches before this rule (fixed 2026-10-21).

## Done
- **Phase 1 loop** (Terminal, Mail + Market, contracts, CNC screen, blueprints) · Direction v2 tasks 1–4 (Bench Mill spec, buy-don't-gather, plot garage, `MachiningRules` + tests).
- **Phase A — Bench Mill playable** ✅ (gate 2026-10-18).
- **Phase B — Front door** ✅ (2026-10-20): loading + start screen, 3 save slots + autosave, Merv's tutorial, Act 1 story contracts (First Cut → Rotor Mount → Mk1 Receiver), player menu tabs, smaller plot.
- **Phase C — HUD + power** ✅ (2026-10-20): Steel Town palette, Inventory + Build side bar, top-centre multi-bar (compact power gauge, Cells, gear), one tracked contract (top-right, can be hidden in Settings), A+ "Stencil Plate" style. Luke's last HUD pass was restored to `main` on 2026-10-21.

## Phase D — Act 1 "First Gun" ← **now**
Goal: four new machines, each making a part that **sells on its own** and **goes into the Mk1 rifle**. Design, item ids and the contract chain: [[AI & Game Workspace/Game Design/First Gun Spec]].

### D1 Drill Press → Drilled Mk1 Receiver
- [x] **D1a** V — 3D view preview: code-built model, vise, spindle, quill feed, holes (client only, nothing scored). On `main` 2026-10-21.
- [ ] **Luke:** playtest D1a ([[AI & Game Workspace/Game Design/Test Plans]] → D1a) and answer the control questions there.
- [x] **D1b** R — hole engine in `MachiningRules`: a hole drawing (positions + target depth), drill a hole at a cell to a depth level, score position + depth, rarity = worse-of(receiver rarity, drill score). Template **T-03** (Mk1 Receiver holes) as data. Offline tests. Done in game `b27f0c4` (2026-10-21, spec in [[AI & Game Workspace/Game Design/Drill Press Spec]]; no rarity cap — item stat cards replace it).
- [ ] **D1c** V — server session for the Drill Press in `MachiningService` (input: one Mk1 Receiver; validate spindle on, feed speed, bounds, ownership), wire the D1a view to it, finish reveal → **Drilled Mk1 Receiver** (or Scrapped Part). *Server half done in `b27f0c4`; left: wire the D1a view to it + finish reveal.*
- [ ] **D1d** C — item, sell price, Market listing rules, contract **"Drilled Blanks"**, Drill Press blueprint as the reward of "Mk1 Receiver" (+ grant it to saves that already finished it), Merv lines. *Partly done in `b27f0c4` (blueprint attached to the Mk1 Receiver mail, claim once) — check what's left first.*
- [ ] **Luke:** D1 playtest + tune (feel, depth, scoring).

- [ ] **Item stat cards + rarity points** (Luke 2026-10-21; *proposal: right after D1, before the Assembly Bench needs part rarities*) — every component remembers each process (mill, drill, lathe…) with its score and the rarity points it added; viewable from the backpack like the mill's finish card. Replaces the drill's rarity cap.
- [ ] **Machine placement limits** (Luke 2026-10-21: by level "or something like it, maybe not XP") — design task; *proposal:* before Phase E so new machines can't be spammed. Today the only gate is the blueprint.

### D2 Lathe → Mk1 Barrel
- [ ] **D2a** S — Lathe spec section (camera, controls, the profile drawing, what "clean" means). Short, Luke present.
- [ ] **D2b** R — turn engine: the bar is a row of radius cells along its length; the drawing is a target profile; same accuracy / overcut / scrap rules as the mill. Template **T-04** (Mk1 Barrel). Tests.
- [ ] **D2c** V — code-built Lathe model + 3D view (spinning stock, carriage on two axes) + server session + finish reveal.
- [ ] **D2d** C — `Mk1Barrel`, Lathe blueprint (reward of "Drilled Blanks"), contract **"Barrel Run"**, prices, Merv lines.
- [ ] **Luke:** D2 playtest + tune.

### D3 FDM Printer + Battery → Mk1 Stock + Merv's Sensor Housing
- [ ] **D3a** S — Printer spec section: the short hands-on part (pick orientation + infill, then watch a timed print), what decides quality. Luke present.
- [ ] **D3b** R — print recipes on the existing process-machine code (`MachineJobs`): settings → time + quality → rarity. Tests.
- [ ] **D3c** V — Printer machine (reuses saved id `Printer`), its panel in the existing machine-panel style, print bed visual.
- [ ] **D3d** C — `Mk1Stock`, `MervSensorHousing` (Merv part; sets up his scanner in Phase G), Polymer in the Market, Printer blueprint (reward of "Barrel Run"), contracts **"Merv's Housing"** and **"Printed Furniture"**.
- [ ] **D3e** R+V — **Battery**: stores spare grid power, discharges when demand is over supply (`PowerService` + tests), placeable + blueprint, HUD gauge shows it. Taught by the printer's power draw.
- [ ] **Luke:** D3 playtest.

### D4 Assembly Bench → Mk1 rifle (ends Act 1)
- [ ] **D4a** S — Assembly Bench spec section (the biggest new interaction: drag, rotate, snap, fasten; hand tools; how quality is scored). Luke present; mock up on Claude Design first, export a PNG.
- [ ] **D4b** R — `AssemblyRules`: slots, order, snap tolerance, fastener timing → assembly quality; product rarity from parts + assembly. Tests.
- [ ] **D4c** V — bench view part 1: camera, pick up / drag / rotate, glowing snap.
- [ ] **D4d** V — bench view part 2: fasteners + hand tools, finish reveal, server session.
- [ ] **D4e** C — `HardwareKit` (Market), `Mk1Rifle` (product), Assembly Bench blueprint (reward of "Printed Furniture"), Act 1 finale contract **"Hold the Line"**, Merv's end-of-Act-1 lines.
- [ ] **Luke:** **Phase D gate** — does each machine feel worth unlocking on its own? Is the first rifle the "this is GRIDFALL" moment? Note anything that felt slow or confusing.

## Phase E — Act 2 opens: "First Iron" (the weapon line)
Goal: shoot what you built, and make guns worth making again. Design page to write in E1: [[AI & Game Workspace/Game Design/Wave Defense & Test Range]].
- [ ] **E1** S — weapon framework spec: equip, fire, reload, what stats come from which part, durability effects, test-lane layout. Safe-abstraction rules apply.
- [ ] **E2** R — `WeaponRules`: stats from parts + rarity, fire rate, magazine, ammo use, wear per shot, the 4 durability states. Tests.
- [ ] **E3** V — equip the Mk1 rifle as a Roblox Tool; client shows the shot, **server checks** it (rate, ammo, line of sight); hit effects on simple targets.
- [ ] **E4** V — **test lane** at the workshop: targets at set distances, a readout (hits, damage, spread), compare with your last gun.
- [ ] **E5** C — ammo item + Market price (Cells, locked); durability repair at the Assembly Bench (replace the worn part).
- [ ] **Luke:** **Phase E gate** — is shooting your own rifle fun and does build quality feel like it matters?
- [ ] **E6** C — more parts as data: a second receiver drawing, a Mk2 barrel, a printed stock variant → a second rifle variant ([[AI & Game Workspace/Game Design/Products Catalog]]).
- [ ] **E7** R+C — faction side contracts: a `faction` field on contracts, reputation per faction, rank 1 thresholds; all three factions start emailing.
- [ ] **E8** S then R/V/C — **Round Press** (23rd Regiment rank 1): ammo crafting. Same five steps as a machine.
- [ ] **E9** S then R/V/C — **Finish Booth** (Brownstone rank 1): paint, then powder coat. Same five steps.

## Track U — UI polish (any time between chunks, never inside one)
- [ ] **Luke:** upload the 3 UI sprites from `assets/ui/` (Asset Manager) and send the ids.
- [ ] **U1** paste the sprite ids into `Theme.SPRITES` (cut corners appear everywhere at once).
- [ ] **U2** main screen + player menu restyled to A+ (carried from Phase C). One reference PNG, two rounds max.
- [ ] **Luke:** re-export the Bench Mill FBX in Steel Town colours.

## Later phases (order kept from the 2026-10-20 re-plan; chunk them when they're next)
- **F — Logistics:** glowing snap system → forklift repair (E-Forge + Bench Mill head, Drill Press holes, Lathe axle) → driveable forklift, shipping crates, truck → batch contracts — [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]].
- **G — Hub map + threat:** Kessler hub map (substation, Rail Depot), central spawn with Merv, **Merv's scanner** (uses the Sensor Housing from D3), supply crates, plot raids (first one ends Act 2), Merv's first weapon module, co-op wave-defense arena — [[AI & Game Workspace/Game Design/Progression & Campaign]] §5b, §6b.
- **H — Automation:** CNC rework (runs programs recorded from your best hand-made part), Crew, Wiring Bench, Breaker Panel → Solar.
- **I — Act 3 factions:** reputation ranks 1–4, stay-or-switch, Merv re-flash, Merv upgrade tree, character level + machine cap, Trades skill trees.
- **J — Rooms:** premade rooms at attachment points, hallways, forklift upgrades, more truck bays.
- **K — Act 4 "Relight" + launch content:** Relight chain, Relight Night, MERIDIAN, New Grid rebirth, full test range, armor / accessories / explosives as their machines arrive, E-Forge heat-treat tab.
- **After launch:** Band Saw + armor · Laser Engraver + Maker's Mark · Media Blaster, Recycler, Injection Molder · Metal Printer + Charge Bench.
- **Polish → alpha → launch:** bug bash, performance with many placed objects, balance pass, experience page + **Maturity & Compliance questionnaire** (weapons → Moderate label expected), console settings, private alpha (5–10 players), soft launch, Robux shop.

## Ordering rules (why this order)
1. **Prove fun before breadth** — every machine gets its own playtest before the next starts.
2. **Every machine makes something you can sell right away**, and in Phase D every one of those things is part of the first gun.
3. **Systems before content:** build an engine once (Cut, Bench, Surface, Process); new products are data rows.
4. **Something to shoot before something to fight:** the test lane (E) before raids and the arena (G).
5. **Something to haul before the forklift** (F after E); **the map before the fights** (G needs the hub).
6. Optional modules (arena, range, market) never become dependencies of the core loop.

## Risks
- **Phase D is the biggest build so far** (four machines). Mitigation: the Drill Press and Lathe reuse the Cut engine; the Printer reuses process-machine code; only the Assembly Bench is truly new — it gets a spec chunk and two view chunks.
- **The Assembly Bench and weapons are new kinds of code** (drag/snap, Tools, hit checks). Expect D4c/D4d and E3 to need a second session; split rather than push.
- **Save data:** every new item and machine is a new saved id. Never rename; never reuse a retired id; grant missed rewards to existing saves in the same chunk.
- **Published-game settings:** the carved billet needs runtime mesh editing allowed (Game Settings › Security) — check before any public test.

Related: [[AI & Game Workspace/Game Design/First Gun Spec]] · [[AI & Game Workspace/Game Design/Project Status]] · [[AI & Game Workspace/Game Design/Progression & Campaign]] · [[Human Workspace/Current State & Next Steps]]
