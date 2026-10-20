---
title: Roadmap
date: 2026-10-18
tags: [plan, roadmap]
aliases: [Long-Term Roadmap, Task order]
---

# Roadmap

The whole plan on one page (the old Long-Term Roadmap and its 2026-10-13 dates are retired). Rewritten 2026-10-18 for [[AI & Game Workspace/Game Design/Game Direction]]. Phases C–J re-ordered 2026-10-19 to follow the four acts of [[AI & Game Workspace/Game Design/Progression & Campaign]]. Each task is about **one chat**; each gets its own feature branch; Luke playtests before it merges. No dates yet — they get re-estimated after the Bench Mill playtest.

## Ordering rules
1. **Prove the core is fun first** (the Bench Mill) before adding breadth.
2. **Front door before strangers:** a new player needs a start screen, saves and a tutorial before any outside playtest.
3. **Something to shoot before shooting:** the Assembly Bench and a finished gun come before wave defense.
3b. **The forklift teaches the machines:** its repair chain brings in the Drill Press and Lathe one at a time, before the Assembly Bench.
4. **Hard version first, then reuse:** wave defense, then the test range on the same code (Luke).
5. **Systems before content:** build an engine once; new products are rows of data.
6. **Playtest at the end of every phase.**
7. **The campaign sets the order:** Act 1 (tutorial + forklift) → Act 2 (printer, Assembly Bench, first gun, first raid) → Act 3 (factions) → Act 4 (Relight). Optional modules (arena, range, market) never become dependencies of the core loop.

## Done
- Phase 1 loop (Terminal, Mail + Market, contracts, CNC screen, blueprints) — on `main` 2026-10-15.
- Direction v2 task 1: Bench Mill spec — [[AI & Game Workspace/Game Design/Bench Mill Spec]].
- Task 2: buy, don't gather (PR #1) · Task 3: plot garage + Mail history (PR #2) · Task 4: `MachiningRules` + 115 offline tests (PR #3). All on `main` (`9909a48`).

## Phase A — Bench Mill playable ✅ (gate passed 2026-10-18)
- [x] **5a** Blender models (Bench Mill, Mk1 Receiver, Metal Billet, Scrapped Part) built and exported — branch `feature/bench-mill-models`
- [x] **5a, last step (Luke):** import the FBX files into Studio (Import 3D, scale = Stud) into a `Models` folder → Claude checks names, sizes, pivots
- [x] **Luke, once:** Game Settings › Security — allow scripts to build/reshape meshes at runtime (needed for the carved billet)
- [x] **5b** Server: `MachiningService` (remotes, sessions, power, inventory), Bench Mill placeable + blueprint
- [x] **5c** Client: 3D machine view, controls (gamepad / keyboard / touch), thin HUD, finish reveal, new intro contracts
- [x] **Playtest gate:** fun on the 10th receiver? Does skill visibly change rarity?

## Phase B — Front door ← **now**
Split into B1–B5 (2026-10-18). The campaign (Act 1, Merv) shapes B3 — [[AI & Game Workspace/Game Design/Progression & Campaign]].
- [x] **B1** Loading screen + main opening screen (PLAY / SETTINGS / UPDATES) — PR #10, merged 2026-10-19, Luke playtested
- [x] **B2** Save-slot / plot menu: **3 slots**, load / new / save / delete (big red CONFIRM for Delete only); safety autosave every 5 min, on placement and on leaving; old save migrated into slot 1 (old store kept as backup); Shop tab placeholder — PR #11, merged 2026-10-19, Luke playtested
- [x] **B3** Popup tutorial (11 steps, server-checked; Skip; contracts only after it) — PR #12, merged 2026-10-19, Luke playtested
- [x] **B3.1** **Merv takes over the tutorial** (locked 2026-10-19): speech panel instead of the card, Merv (Luke's Blender model) flies to each target instead of the arrow, lines in Merv's voice — PR #13, merged 2026-10-19, Luke playtested ("Merv functions well"). Merv model build script PR #14. *Proposal:* he arrives damaged; the hand-off goes to Act 1's first story contract
- [ ] **B3.2** Act 1 story contracts replace today's intro chain, one at a time: **First Cut** (deliver your first Mk1 Receiver) → **Rotor Mount** (Merv's repair part, new drawing T-02; delivering it fixes him) → **Mk1 Receiver** (2 for Sable). Merv announces each and points at the Terminal — built on `feat/act1-contracts` 2026-10-20, waiting for Luke's playtest ([[AI & Game Workspace/Game Design/Test Plans]])
- [ ] **B4** Player menu tabs SAVES · STATS · INFO · SETTINGS · SHOP; start screen SETTINGS works — built on `feat/menu-tabs` 2026-10-20, waiting for Luke's playtest. Settings: master volume, menu beeps, Merv's voice, machine-view look speed, control tips (one set per player). Not yet: UI scale, waves survived
- [ ] **B5** Smaller base plot: 16 × 16 cells (64 studs), ring radius 160, garage scaled; old saves' machines carried inside on load — built on `feat/smaller-plot` 2026-10-20, waiting for Luke's playtest. All three B-branches combined on `test/all-three` (172/172 tests)

## Phase C — HUD refresh + power
- [x] Palette **B "Steel Town"** applied to `Theme.luau`, hard-coded colours and the Blender palette — PR #15, merged 2026-10-19 (Bench Mill FBX keeps its old olive texture until re-exported)
- [ ] Side bar down to Inventory + Build with cartoony icons (Steel Town colours) and control tips on the left; remove the Contracts and Shop buttons (the Saves button moves to the gear)
- [ ] Controller button icons for control tips (auto-swap gamepad / keyboard / touch)
- [ ] Top-center multi-bar: Electricity (supply vs demand, cartoony, opens a detail panel) + settings gear
- [ ] One tracked contract, upper right (not the corner); pick it in Terminal Mail — story contracts always pinned

## Phase D — Forklift repair chain = rest of Act 1 ("Lights On")
The broken forklift teaches one machine per step — [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]]. Each step is an Act 1 story contract; Merv points the way.
- [ ] Forklift (broken) in its bay on every plot + glowing snap-into-place system (reused for upgrades)
- [ ] Step 1: cylinder head — E-Forge billet + Bench Mill
- [ ] Step 2: **Drill Press** (Cut engine, depth) — drill the head; its blueprint is the step's reward
- [ ] Step 3: **Lathe** (Cut engine wrapped round a spinning bar) — turn the axle shaft; blueprint = reward
- [ ] Step 4: snap everything in → driveable forklift (lift/lower, crates) → first crate to the first **shipping truck** (ends Act 1)

## Phase E — Act 2 ("First Iron"): FDM Printer + Battery → Assembly Bench → first gun
Order locked 2026-10-19 (printer before Assembly Bench).
- [ ] **FDM Printer** (Process engine) — print a grip; its power draw introduces the **Battery** (charges only from spare grid power)
- [ ] Design: Assembly Bench spec (drag, rotate, snap, fasten; hand tools)
- [ ] Hardware kit in the Market; **Mk1 sidearm** = receiver + Lathe barrel + printed grip + kit
- [ ] Playable Assembly Bench; product rarity from parts + assembly

## Phase F — Combat: plot raids first, then the co-op arena
Plot raids are locked (2026-10-19) — [[AI & Game Workspace/Game Design/Progression & Campaign]] §6b; arena — [[AI & Game Workspace/Game Design/Wave Defense & Test Range]].
- [ ] Weapon framework: equip, fire, reload, server hit check, stats from parts
- [ ] Ammo for sale in the Market (Cells)
- [ ] Gun durability: Pristine / Worn / Damaged / Broken + repair
- [ ] **Plot raids:** grid drones attack your plot (warning first, wait while in a machine view, power → machines → crates, knocked offline never deleted, neighbours can help, Peaceful toggle); **first raid is scripted and ends Act 2**
- [ ] Multiplayer co-op wave-defense arena (teleport; separate place if needed) reusing the raid drones; unlocks after the first raid
- [ ] Ammo crafting on the **Round Press** soon after (23rd Regiment rank 1)

## Phase G — Test range
- [ ] Target lanes + stat readouts on the shooting code

## Phase H — Act 3 ("Open Valley"): factions + progression systems
Replaces the old "Phase J — Progression".
- [ ] Factions (23rd Regiment, Brownstone Logistics, Wire Jockeys): faction contracts, reputation, 4 ranks each; the player picks who to back first
- [ ] Faction machines (launch set): **Wiring Bench** (Wire Jockeys 1), **Round Press** (23rd 1), **Finish Booth** (Brownstone 1)
- [ ] Character level + per-level machine cap (numbers TBD) + Trades skill trees (4 trees, maxable)
- [ ] Power track: Breaker Panel → Solar Array (Wire Jockeys)

## Phase I — Rooms + logistics
- [ ] Premade rooms at player-chosen attachment points (Fallout Shelter style): one standard size (special rooms bigger); specialized (storage, display, power, assembly, paint) + empty rooms; machines anywhere
- [ ] Room-sized hallways for more attachment points — [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]]
- [ ] Crates, forklift upgrades, shipping trucks for deliveries

## Phase J — Act 4 ("Relight") + launch content
- [ ] Relight chain (one masterwork per product family + grid parts), Relight Night finale, MERIDIAN, ending → **New Grid** rebirth (facility tier 2)
- [ ] Ammunition, armor, accessories, explosives as their machines arrive — [[AI & Game Workspace/Game Design/Products Catalog]]
- [ ] E-Forge heat-treat tab

## After launch — updates (Progression & Campaign §3)
1) CNC rework (programs from hand-made parts) + Crew · 2) Band Saw + armor · 3) Laser Engraver + Maker's Mark · 4) Media Blaster, Recycler, Injection Molder · 5) Metal Printer + Charge Bench with the next campaign chapter.

## Polish → alpha → launch
- [ ] Bug bash, performance with many placed objects, balance pass
- [ ] Experience setup: icon, thumbnails, description, **Maturity & Compliance questionnaire** (weapons + explosives content → Moderate label expected), console settings
- [ ] Private alpha (5–10 players), then soft launch; Robux shop / passes

## Risks
- **Breadth before fun** — hold the line on Phase A's playtest gate.
- **Act 4 needs machines that ship as updates** (Metal Printer, Charge Bench): at launch the Relight chain only asks for what the 9 launch machines make.
- Menus, art and combat are slower per item than systems.
- Save slots touch every player's data: back up and migrate carefully.

Related: [[AI & Game Workspace/Game Design/Game Direction]] · [[AI & Game Workspace/Game Design/Project Status]] · [[Human Workspace/Current State & Next Steps]]
