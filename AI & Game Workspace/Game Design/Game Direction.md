---
title: Game Direction
date: 2026-10-20
tags: [design, direction]
aliases: [Direction v3, Direction v2 - Hands-on Manufacturing, Direction v2]
---

# Game Direction

**The one page that says what Apocalypse Machinist is** (called GRIDFALL until 2026-12-23; its money, Cells, is now written **CELL$**)**.** Direction v3 (2026-10-18), brought up to date with the 2026-12 rework on 2026-12-22. It replaces "Direction v2 — Hands-on Manufacturing" (2026-10-17) and the imported Game Systems Design Document v0.4; everything still true from both is folded in here. Lines marked *proposal* wait for Luke; everything else is his call. Every decision is also in [[AI & Game Workspace/Game Design/Decisions Log]].

> [!abstract] The pitch
> **Make it. Machine it. Assemble it. Fire it.** You run every machine yourself — no "load it and wait" timers — and build fictional firearms, ammo, armor, accessories and explosives in a workshop that grows room by room. Then you use what you built: fill work orders with it, or take it out and shoot. (Drones and zones are planned; the wave-defense arena is after launch.) How well you machined and assembled it decides how good it is.

ELI5: most Roblox factory games are "click a machine, wait, collect". In Apocalypse Machinist you are the machinist. You steer the cutter, you put the gun together on the bench, and then you get to go shoot it.

> [!important] Being tried (Luke 2026-12-28)
> **The CNC is parked (Luke 2026-12-28), and he isn't sure it comes back.** First test of a new direction: explore, fight, bring home a drawing, make something new. [[AI & Game Workspace/Game Design/Exploration & Combat Prototype]] §15. This page changes only after he has played it.

**The goal (Luke 2026-12-27): make the rifle that sells for the most, copy it on the CNC, and build a huge shop with the money.** You gather your own metal. Story is optional. The loop: [[AI & Game Workspace/Game Design/Core Loop]] §0; the whole launch game: [[AI & Game Workspace/Game Design/Launch Plan]]. Where an older line below disagrees, those two win.

**The player picks what to do (Luke 2026-12-25).** Many things to do, like GTA: about half making, half using what you made, with some base building. Machining is how you customize a gun and make it yours, never a chore to repeat. Fighting and progression are must-haves. Launch needs good quality and enough content to entertain a random player.

**Five things to do at launch (Luke 2026-12-25):** build and customize guns · jobs and faction story · drive and explore · home raids · the factory red area and its boss. Every one uses something you made and pays you something for your next build. *Changed 2026-12-27: gathering, copying and base building come before launch too, and jobs and story are optional.*

## Setting and tone
- **The Brownout (2079):** a solar storm and an AI-run continental grid failure shut the power down for good.
- **Kessler Valley, a few years later** (Luke 2026-12-31; was ~20, and never an exact number in the game)**:** an Appalachian steel-and-rail corridor of factories, rail yards and substations. **A mix of worn and nearly new, not all derelict** (Luke 2026-12-31): [[AI & Game Workspace/Game Design/Story & Lore]]. You rebuild a workshop there.
- **Power is scarce.** **Cells** (stored energy) are the currency.
- **Tone:** practical, weathered, industrial, occasionally dry or funny. Semi-realistic, **never gory or perfectly realistic**. A Moderate (16+) Roblox maturity label is fine.
- **Story arrives through** emails at the Terminal, **Merv**, raids and environment details — no cutscenes. Campaign: relight the Kessler Substation, then shut down MERIDIAN ([[AI & Game Workspace/Game Design/Progression & Campaign]]).
- **Merv** (2026-10-19): MERIDIAN's very first drone, reclaimed by the **Wire Jockeys** — your starting faction. He guides you, finds supply crates with his scanner, fights beside you with weapon upgrades, and is re-flashed when you change faction.
- **Look:** stylized industrial near-future, grounded and weathered; one house style for models, map and UI; palette Steel Town; UI style **clean dark + safety orange** ([[AI & Game Workspace/Game Design/UI & Screens]]).

## Pillars
1. **Hands-on machines.** Every machine is a 3D, player-operated view (RoPair-style workbench feel): you cut, drill, turn, paint and assemble yourself. This is the main difference from other games.
2. **Skill → quality → rarity.** A part's rarity comes from how accurately it was made; a finished product's from its parts (assembly has no score since 2026-12-15). **Machine tier decides which items a machine can make**, not the rarity cap.
3. **A workshop that grows.** Start in a garage; add **premade rooms** (storage, display, power, assembly, paint…) and move crates around with a **forklift**.
4. **Use what you make.** Shoot what you built **anywhere you have ammo** — props and drones in the map, later raids, a firing range room and **PvE wave defense**. **PvP only when both players opt in** (2026-10-22).
5. **Power matters.** Generators, gas, a supply-vs-demand budget; later batteries and fuel-free sources.

## What players make → [[AI & Game Workspace/Game Design/Products Catalog]]
Fictional **firearms and weapons**, **ammunition**, **armor**, **accessories**, **explosives** and more. All of it is game-defined and abstract: parts snap together and have game stats, never real-world dimensions, recipes or build steps.

## The core loop
*What works today. The new loop (gather → original → copies → sell → grow) is in [[AI & Game Workspace/Game Design/Core Loop]] §0 and gets built from Roadmap Step 1.*
1. **Buy** blanks ready to cut at the Terminal (gathering takes this over).
2. **Machine** parts by hand: the Bench Mill cuts the receiver, stock and grip, the Lathe turns the barrel.
3. **Assemble** them on the Assembly Bench.
4. **Finish** them (paint, powder coat, engrave) for value and looks.
5. **Use or earn:** deliver work orders (Terminal → Chatter), sell at Pawn, or shoot it.
6. **Upgrade:** spend Cells on what lets you build a better gun, then go again.

**Direction from 2026-12-23 (Luke):** "use" grows into home raids (the first one in the tutorial since 2026-12-27), red death areas with the best loot (go down there and you drop everything you carry), and special found parts that can't be copied. Bots you build and arm come after launch (2026-12-25). Not built; details in [[AI & Game Workspace/Game Design/Core Loop]] §3b.

**Every new idea is tested against this: does it help the player make, use, earn or upgrade?** Working today: 1–4, selling and shooting for no reward. Work orders open right after the first gun (LP1, built 2026-12-22).

**Starting a new save:** the garage already has the Mill, Lathe, Bench and Terminal. You pick your garage from the air (Luke 2026-12-27) and start in it. Merv leads: supply crate (free grip and stock) → mill the receiver → turn the barrel → buy a magazine → assemble → shoot. Work orders open after that. E-Forge, Generator, Drill Press, Printer, CNC and chips are parked and come back as shop upgrades.

## The blended machine model (locked 2026-10-17)
- **Manual machines are hands-on:** you drive the cutter, following a drawing template. Early game, where skill shows.
- **CNC is setup + run:** pick the program, set up stock, run and watch. It's the **automation upgrade** — by the time hand-cutting gets old you've earned the machine that does it for you. **Since 2026-12-27 (Luke): it copies a gun you made by hand, a copy sells for about half, and your first one comes after about an hour.** **Since 2026-12-28 (Luke): it has one job, copying one part you cut (receiver, barrel, stock or grip). Assembling, painting and crating are other machines, or your own hands.**
- **Assembly stays hands-on all game:** move parts into place, rotate, snap, drive fasteners.
- **3D views, simple controls:** limited camera angles, hard to get lost; right stick = rotation; LB / RB kept free.

### Machine roster (order locked 2026-10-17)
Machines share four engines so the list stays buildable:

| Engine | What it does | Machines |
|---|---|---|
| **Cut** | remove material from a grid of depths | Bench Mill, Drill Press, Lathe, Band Saw; the CNC is this engine running itself |
| **Bench** | drag, rotate, snap, fasten | Assembly Bench + hand tools (screwdriver, hammer + punch, file) |
| **Surface** | work on a part's skin | Media Blaster, Finish Booth (paint → powder coat), Laser Engraver, maybe Welding Table |
| **Process** | settings + timing | E-Forge (refine, heat treat, powder-coat cure), FDM Printer → Injection Molder, Metal Printer, Recycler |

Build order (updated 2026-10-19, locked — full table in [[AI & Game Workspace/Game Design/Progression & Campaign]] §3): **E-Forge + Bench Mill** (starter) → **Drill Press → Lathe → FDM Printer** (+ Battery) **→ Assembly Bench + hand tools** — the first-gun chain, each machine making a sellable part of the **Mk1 rifle** (2026-10-20) → faction machines **Wiring Bench, Round Press, Finish Booth** (launch = these 9) → updates: CNC rework, Band Saw, Laser Engraver, Media Blaster, Injection Molder, Recycler, Metal Printer, Charge Bench.

Bench Mill detail: [[AI & Game Workspace/Game Design/Bench Mill Spec]].

### How hands-on machining works (technical summary)
The workpiece is a **grid of cells**; each cell stores a depth (one pass now, data allows 3). A **drawing template** marks which cells to clear. The client sends short cutter moves a few times a second; the **server** checks each (powered, owns the session, not too fast, no teleporting), applies it to its own grid and does the scoring. Accuracy, overcuts, finish and time → a quality score → rarity, or a **Scrapped Part**. Code: `Shared/Data/{Templates,MachiningTools,MachiningConfig}`, `Shared/MachiningRules` (pure, offline-tested), `Server/MachiningService` + `Client/BenchMillController`. The Drill Press and Lathe reuse the same engine ([[AI & Game Workspace/Game Design/First Gun Spec]]).

ELI5: you steer, the server watches over your shoulder and keeps the real score. A hacked client can only send moves, and moves that are too fast get thrown out.

## The workshop → [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]]
- Plots sit **spread out across a large map**, Oaklands-style, with a central spawn (2026-12-20; was a ring). Each plot has a **garage workshop** (built). The base plot can be **a lot smaller**.
- **Premade room expansions** attach at **attachment points the player picks**, Fallout Shelter style: specialized rooms (storage, display, power, assembly, paint…) and **simple empty rooms** to design yourself. **Machines can go anywhere.** **Hallways** add more attachment points so the workshop can grow past the plot square. Rooms are all one size (some special rooms bigger); hallways are room-sized too.
- **Crates** carry goods; a **forklift** moves them; **shipping trucks** take deliveries out. Every plot has **one forklift**, in its own room slot — it **starts broken in the corner**. Fixing it comes **after the first gun** (Act 2): E-Forge + Bench Mill (cylinder head) → Drill Press (holes in the head) → Lathe (axle shaft) → glowing snap-into-place assembly, using machines the player already knows. Upgrades later use the same snap.
- Bigger authored facilities and **voluntary rebirth** stay the long-term progression (a larger building, more power, more machine classes — never silently delete paid or valuable items).

## Combat (PvE first) → [[AI & Game Workspace/Game Design/Wave Defense & Test Range]]
- **PvP only when both players opt in** in Settings (marker with level above the head, combat timer) — never a focus (2026-10-22; was No PvP).
- **Launch:** shoot anywhere with ammo at bottles, signs, targets and drones that scan you and attack only if you're armed; score → XP → personal level (2026-10-22). Home **raids** start after the first finished faction job (2026-12-23; was after launch). After launch: a **firing range room**, then **wave defense** in an arena players **teleport** to.
- **Ammo is buyable with Cells** from the first gun; ammo crafting follows soon after.
- **Multiplayer co-op** wave defense.
- You bring guns, ammo and armor you built; their stats come from their parts and rarity. **Guns wear out:** Pristine → Worn → Damaged → Broken.

## Economy and progression
- **Wrecks and supply crates** around the map hold chips, small amounts of materials, and parts (2026-11-11) — the lucky extra; the Market stays the dependable source. Loop: [[AI & Game Workspace/Game Design/Core Loop]].
- **Terminal Market** sells all materials (gathering was removed 2026-10-17 and **comes back**, Luke 2026-12-27: you cut up wrecks with a torch) and machine blueprints; one blueprint places one machine. **Blueprints are the build menu** (2026-10-22): Inventory → pick a blueprint → Place. **Reorganize Shop** (in the shop menu, Layout tab, since 2026-12-31) moves machines for free or removes them, and removing gives the blueprint back.
- **Terminal Mail** brings contracts as emails from survivors. Contracts unlock recipes and materials and can demand a minimum rarity ("deliver an Uncommon-or-better receiver").
- **Sell** works anywhere in the Market; contracts pay better.
- Later: character levels with a per-level machine limit, unlock tables, rebirth tiers, a Robux shop (a tab in the settings menu).

## Power
Facility-level supply vs demand. **Generators** run on gas and must be refuelled by hand (a deliberate small chore that pushes upgrades). Machines draw power while running/cutting. Later: **Battery** (charges only from spare grid power), then fuel-free **reactor, solar, wind**, then panels/breakers. **Electricity lives on the HUD**: a supply-vs-demand bar in the top-center multi-bar — see [[AI & Game Workspace/Game Design/UI & Screens]].

## Screens → [[AI & Game Workspace/Game Design/UI & Screens]]
Loading screen → **main opening screen** → **save-slot menu** (3 slots; load / delete / save on command, Lumber Tycoon style; safety autosave every 5 min and on machine placement; Shop tab) → Merv's tutorial → game. HUD: **Inventory + Build** on the left with button-icon control tips; a **top-center multi-bar** with a compact power gauge, Cells and the settings gear; **one tracked contract** in the top-right corner (can be hidden in Settings). Machines are 3D views; the Terminal keeps its current look for now.

## Safe abstraction (non-negotiable)
Every product is fictional and game-defined. Parts have snap points and abstract stats (handling, stability, reliability, damage, capacity, protection…). Never encode real dimensions, tolerances, formulas, compositions, assembly or operating instructions — this applies doubly to ammunition and explosives.

## Risks
- **Scope.** This is a big game. One engine at a time; prove it's fun, then reuse it. See [[AI & Game Workspace/Game Design/Roadmap]].
- **Combat before assembly is impossible:** you need a finished gun before there's anything to shoot. The Assembly Bench comes before wave defense.
- **Console feel:** test every machine with a controller from the first build.
- **Network:** batch moves a few times a second, never every frame.
- **Saves:** 3 save slots change persistence; migrate existing players' single save into slot 1, never reuse retired ids.

Related: [[AI & Game Workspace/Game Design/Decisions Log]] · [[AI & Game Workspace/Game Design/Roadmap]] · [[AI & Game Workspace/Game Design/Bench Mill Spec]] · [[AI & Game Workspace/Game Design/Project Status]]
