---
title: Roadmap
date: 2026-10-19
tags: [plan, roadmap]
aliases: [Long-Term Roadmap, Task order]
---

# Roadmap

The whole plan on one page (the old Long-Term Roadmap and its 2026-10-13 dates are retired). Rewritten 2026-10-18 for [[AI & Game Workspace/Game Design/Game Direction]]. Each task is about **one chat**; each gets its own feature branch; Luke playtests before it merges. No dates yet — they get re-estimated after the Bench Mill playtest.

## Ordering rules
1. **Prove the core is fun first** (the Bench Mill) before adding breadth.
2. **Front door before strangers:** a new player needs a start screen, saves and a tutorial before any outside playtest.
3. **Something to shoot before shooting:** the Assembly Bench and a finished gun come before wave defense.
3b. **The forklift teaches the machines:** its repair chain brings in the Drill Press and Lathe one at a time, before the Assembly Bench.
4. **Hard version first, then reuse:** wave defense, then the test range on the same code (Luke).
5. **Systems before content:** build an engine once; new products are rows of data.
6. **Playtest at the end of every phase.**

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
Split into B1–B5 (2026-10-18).
- [x] **B1** Loading screen + main opening screen (PLAY / SETTINGS / UPDATES) — PR #10, merged 2026-10-19, Luke playtested
- [ ] **B2** (next, 2026-10-19 evening) Save-slot / plot menu: **3 slots**, load / delete / save on command (Lumber Tycoon style); safety autosave every 5 min + on machine placement; migrate each player's current save into slot 1; Shop tab
- [ ] Popup tutorial (controls + basic idea); contracts unlock only after it's done
- [ ] Stats / information / settings tabs in the menu (later in this phase or after)
- [ ] Smaller base plot (resize the ring and garage before rooms exist)

## Phase C — HUD refresh + power
- Look follows [[AI & Game Workspace/Game Design/Art Direction & World]] (neo-brutalist layout, Field Unit colours until the final palette is approved).
- [ ] Side bar down to Inventory + Build with cartoony icons (same Field Unit colours) and control tips on the left; remove the Contracts and Shop buttons
- [ ] Controller button icons for control tips (auto-swap gamepad / keyboard / touch)
- [ ] Top-center multi-bar: Electricity (supply vs demand, cartoony, opens a detail panel) + settings gear
- [ ] One tracked contract, upper right (not the corner); pick it in Terminal Mail

## Phase D — Forklift repair chain (machine progression)
The broken forklift teaches one machine per step — [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]].
- [ ] Forklift (broken) in its bay on every plot + glowing snap-into-place system (reused for upgrades)
- [ ] Step 1: cylinder head — E-Forge billet + Bench Mill
- [ ] Step 2: **Drill Press** (Cut engine, depth) — drill the head
- [ ] Step 3: **Lathe** (Cut engine wrapped round a spinning bar) — turn the axle shaft
- [ ] Step 4: snap everything in → driveable forklift (lift/lower, crates)
- [ ] Then: printer and electrical-component machines

## Phase E — Assembly Bench + first gun
- [ ] Design: Assembly Bench spec (drag, rotate, snap, fasten; hand tools)
- [ ] Hardware kit in the Market; Mk1 sidearm = receiver + kit (barrel from the Lathe)
- [ ] Playable Assembly Bench; product rarity from parts + assembly

## Phase F — Wave defense (PvE)
- [ ] Weapon framework: equip, fire, reload, server hit check, stats from parts
- [ ] Ammo for sale in the Market (Cells)
- [ ] Gun durability: Pristine / Worn / Damaged / Broken + repair
- [ ] Multiplayer co-op wave defense arena (teleport to another area; separate place if needed), drone/bot enemies, waves, rewards, end-of-run card — [[AI & Game Workspace/Game Design/Wave Defense & Test Range]]
- [ ] Ammo crafting soon after

## Phase G — Test range
- [ ] Target lanes + stat readouts on the wave-defense shooting code

## Phase H — Rooms + logistics
- [ ] Premade rooms at player-chosen attachment points (Fallout Shelter style): one standard size (special rooms bigger); specialized (storage, display, power, assembly, paint) + empty rooms; machines anywhere
- [ ] Room-sized hallways for more attachment points — [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]]
- [ ] Crates, forklift upgrades, shipping trucks for deliveries

## Phase I — More products and machines
- [ ] Finish Booth (paint → powder coat)
- [ ] Ammunition, armor, accessories, explosives — [[AI & Game Workspace/Game Design/Products Catalog]]
- [ ] E-Forge heat-treat tab; CNC rework (programs from hand-made parts); Recycler; Band Saw, Media Blaster, Engraver, printers

## Phase J — Progression
Being redesigned: [[AI & Game Workspace/Game Design/Progression & Campaign]] (draft 2026-10-19).
- [ ] Character level + per-level machine limit + unlock table
- [ ] Battery (charges from spare grid power); later reactor / solar / wind; panels and breakers
- [ ] Facility tier 2 + voluntary rebirth

## Polish → alpha → launch
- [ ] Bug bash, performance with many placed objects, balance pass
- [ ] Experience setup: icon, thumbnails, description, **Maturity & Compliance questionnaire** (weapons + explosives content → Moderate label expected), console settings
- [ ] Private alpha (5–10 players), then soft launch; Robux shop / passes

## Risks
- **Breadth before fun** — hold the line on Phase A's playtest gate.
- Menus, art and combat are slower per item than systems.
- Save slots touch every player's data: back up and migrate carefully.

Related: [[AI & Game Workspace/Game Design/Game Direction]] · [[AI & Game Workspace/Game Design/Project Status]] · [[Human Workspace/Current State & Next Steps]]
