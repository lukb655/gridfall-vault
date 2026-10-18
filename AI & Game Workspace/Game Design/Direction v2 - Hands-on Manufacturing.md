# Direction v2 — Hands-on Manufacturing

Written 2026-10-17 (Claude), from Luke's direction change the same night. Analysed against game `main` = `2737b73` and the vault. Updated the same night with Luke's answers (see **Luke's answers** below). **Locked** items are Luke's words; anything marked *proposal* waits for his answer. Logged in [[AI & Game Workspace/Game Design/Decisions Log]].

> [!abstract] The pitch
> **Make it. Machine it. Assemble it.** The player personally runs the machines and puts the product together. Skill decides quality. The workshop, power, economy and contracts exist to support that, not to compete with it.

## Why the change
Luke, 2026-10-17: after playing and reviewing other games, GRIDFALL as built is "manufacturing + PvP" that already exists many times over. Placing a machine, loading it and waiting on a timer is the part every tycoon has. Running the machine yourself is the part almost nobody on Roblox has.

## The blended model (locked 2026-10-17)
It mirrors a real shop:
- **Manual machines are hands-on.** The player drives the cutter (stick / keys / touch), following a drawing template's outline. This is where skill shows. Early game.
- **CNC is setup and programming.** Pick the program, set up the stock, run and monitor the cycle. Realistic, and it's the **automation upgrade**: by the time hand-cutting gets old, the player has earned the machine that does it for them.
- **Assembly is hands-on all game.** The signature mechanic: move parts into place on the bench, align them, drive the fasteners.
- **Skill → quality → rarity**, like blade-smith games: a part's rarity comes from how accurately it was cut, and a finished firearm's from its parts and how well it was assembled. **Machine tier decides which components a machine can make**, not the rarity cap (Luke).

ELI5: you learn to carve the part by hand first. Once you're good at it, you buy a robot that carves it the way you taught it, so you can spend your time on the fun, harder parts.

## Luke's answers (locked 2026-10-17)
1. **Starter grant:** **1000 Cells** plus Generator, Manual Mill and E-Forge blueprints (the Rugged Terminal stays free, 1 per plot). Prices get tuned around the 1000.
2. **Scrapped parts:** a **Recycler** machine comes later to return wasted material. Until then a scrapped part is an item the player can trash or store for later.
3. **Depth:** **one pass for now**, but the code supports up to **3 depth levels**. Parts are cut by following **drawing templates** (an outline on the stock); different templates make different shapes. Slots and holes come later for complexity.
4. **Machine tier:** gates **which components** can be made on a machine (only some on manual machines). Rarity comes from accuracy and build quality.
5. **E-Forge stays.** Raw materials are cheaper to buy; refining them yourself gives better margins. The E-Forge also becomes a **heat-treat oven** for components, with a tabbed screen like the CNC's.
6. **Map centre:** left open for now; a new map comes later. **Each plot gets a small placeholder garage-style workshop building** with large open doors and windows.

## Keep / cut / change

### Keep
| System | Why it stays |
|---|---|
| Build / placement / plots / save (session lock, migrations) | The foundation. |
| Inventory: individual items, 24 slots, stacking, rarity | Rarity becomes the quality grade of made parts. |
| Electricity: Generator, gas refuel, power budget | Locked. Machines draw power while running / cutting. Battery stays planned (no Lithium gathering). |
| Blueprints (one per machine), Move vs Destroy | You buy the machine, then learn to run it. |
| Rugged Terminal: Mail (contracts) + Market | Locked. Market becomes **the** source of materials. |
| Contracts + tracker + unlocks (`unlockedBy`) | Locked. `minRarity` already exists → "deliver an Uncommon-or-better receiver" is a skill check for free. |
| **E-Forge** (`Furnace`), Scrap Metal | Kept (answer 5): the cheap-raw-material route for better margins. Scrap Metal becomes a **bought** material; the E-Forge turns it **straight into billets**. |
| CNC Mill placeable, CNC screen, deck/job code (`MachineJobs`) | Becomes the **automation** tier; the deck-of-3 auto-run is "load a program and let it run". |
| Field Unit UI kit (`Theme.luau`), side bar, Dev panel, offline tests | Unchanged. |

### Cut (Luke: all materials are bought)
| System | Files | Note |
|---|---|---|
| Multitool + Scrap Piles + salvage yard | `SalvageService`, `SalvageRules`, `Data/SalvageSources`, `SalvageController` | Removed. Old `salvageReadyAt` save field ignored, never trusted. |
| Hotbar | `Hotbar.local.luau` | Its only tool was the Multitool. Hand tools can bring it back later. |
| Planned gathering: Alumiscrap family, Lithium Scrap | vault only | Become Market purchases if and when needed. |
| PvP as a focus | vault only | Dropped. Showing off / test-firing builds may come later, never the core. |

### Change
- **Material routes** (both start at the Market; cheaper = more work, better margin) — locked 2026-10-17:
  - Buy **Scrap Metal** (cheap) → **E-Forge** → Metal Billet → machine it.
  - Buy **Metal Billet** (more expensive) → machine it.
  - The hands-on mill only ever cuts parts. The CNC's `MillMetal` recipe (Refined → Billet) goes; its id is never reused.
- **Refined Metal is removed for now, id kept** (Luke): `RefinedMetal` stays in the item catalog so it can come back, but nothing sells or makes it. *Proposal:* players who still hold some can sell it at the Market so it isn't stuck. `RefineScrap` (Scrap → Refined) is replaced by an E-Forge recipe Scrap → Billet.
- **Build costs:** machines cost their blueprint only (bought with Cells). Scrap build costs go.
- **Starter grant:** 1000 Cells + Generator, Manual Mill and E-Forge blueprints, plus the free Terminal (answer 1). Existing players who already got the old grant: *proposal* top them up to the same once.
- **Scrapped part:** one shared item, **Scrapped Part**, for every failed part (locked). *Proposal:* Material, Common, stacks 4, sells for a little; the future Recycler turns it back into Scrap Metal.
- **Intro contracts:** rewritten around making parts (e.g. "First Cut": any Mk1 Receiver → "Clean Work": Uncommon+ → unlocks the Assembly Bench).
- **Plots:** each gets a greybox garage workshop (answer 6). Built by script (`PlotService`) so it lives in git — parts placed by hand only live in the Studio place file.

## Machine roster and order (locked 2026-10-17, Luke)
Every machine is a **3D close-up** of the real machine (RoPair-style workbench feel), with limited camera angles and very simple controls — never a flat Terminal-style screen. Machines share **three engines** so the list stays buildable:

- **Cut engine** (remove material from a grid of depths): Bench Mill, Drill Press, Lathe (grid wrapped around spinning bar), Band Saw; the CNC is this engine running itself.
- **Bench engine** (drag, rotate, snap, fasten): Assembly Bench + hand tools (screwdriver, hammer + punch for pins, file for deburring) — bench actions, not separate machines.
- **Surface engine** (work on a part's skin): deburr / sand, Media Blaster, Finish Booth (paint → powder coat), Laser Engraver; maybe a Welding Table.
- **Process machines** (settings + timing): E-Forge (heat treat, powder-coat cure), printers, Injection Molder, Recycler.

| When | Machine | Engine | Makes / does |
|---|---|---|---|
| Now | **Bench Mill** (saved id `ManualMill`) | Cut | receivers, flat parts — spec: [[AI & Game Workspace/Game Design/Bench Mill Spec]] |
| Now | **Assembly Bench + hand tools** | Bench | first complete fictional firearm (receiver + bought hardware kit) |
| Next | Drill Press | Cut | holes, pin seats; introduces depth |
| Next | **Finish Booth** | Surface | spray paint first, then powder coat (cure in the E-Forge), patterns later — one booth, not two machines |
| Next | Lathe | Cut | barrels, pins, round parts |
| Later | Band Saw | Cut | cut cheap bar stock into billets (more work, better margin) |
| Later | Media Blaster | Surface | prep before coating; better prep = better finish grade |
| Later | Laser Engraver | Surface | names / logos on parts |
| Later | FDM Printer → Injection Molder | Process | polymer grips and small parts, then mass production |
| Late | Metal Printer (powder bed) | Process | parts nobody can machine by hand |
| Late | CNC, Recycler | Cut / Process | automation; scrapped parts back to material |
| Maybe | Welding Table | Surface | mounts, stands, shop upgrades |

Build order: Bench Mill → Assembly Bench + hand tools → Drill Press → Finish Booth → Lathe → the rest. One saw only; paint and powder coat share one booth.

*Proposal:* a CNC program for a part unlocks after you've hand-made that part, and the CNC's best output is tied to your best manual result. Your skill is what you're automating.

The first assembly uses the hand-milled receiver plus a bought **hardware kit** (pins, springs, fasteners), since the lathe comes later. All parts stay fictional and abstract (GSD 6.6) — snap points and game rules, never real dimensions or build steps.

## How hands-on machining works in Roblox (technical plan)
**The workpiece is a grid.** The stock is a 2D grid of cells (e.g. 32 × 20). Each cell stores a depth: 0 = untouched; one pass for now means 0 or 1, and the data allows up to 3. A **drawing template** is the same kind of grid: which cells to cut and how deep, drawn on the stock as the outline to follow. ELI5: a block of clay on graph paper with the shape drawn on it; each square remembers whether you've dug it out.

**The server owns the cut** (server authority, like everything else):
1. Player starts an operation at the machine → server takes 1 billet, creates the grid, remembers the template.
2. The client sends the cutter path a few times a second: short segments "moved from here to here, spindle on".
3. The server checks each segment (owns the session, machine powered, cutter can't move faster than the feed allows, no teleporting) and applies it to its own grid.
4. The client draws its own copy instantly so it feels smooth; the server's copy is the one that counts.
5. Player presses Finish → server scores its grid → creates the part with a rarity, or a Scrapped Part.

ELI5: you steer, the server watches over your shoulder and keeps the real score. A hacked client can't send "I made a perfect part"; it can only send moves, and moves that are too fast are thrown out.

**Score → rarity** (simplified game numbers):
- Accuracy — share of template cells cut.
- Overcuts — cells cut outside the outline. Too many = scrapped.
- Finish — moving too fast while cutting leaves a rough surface.
- Time — a bonus for a clean, quick job, never a stressful penalty.

Bands (TBD): Common / Uncommon / Rare / Epic / Legendary.

**Drawing it:** ~~a top-down 2D view~~ — superseded 2026-10-17: a **3D close-up** of the billet in the vise (EditableMesh), see [[AI & Game Workspace/Game Design/Bench Mill Spec]]. **Controls, gamepad first:** left stick = move the table (like the handwheels), RT hold = spindle / cut, B = exit; LB / RB = depth step once depth exists. Keyboard: WASD, Space, Q / E. Touch: on-screen stick + buttons.

**Power:** the Manual Mill draws power only while the spindle runs.

**Code layout** (the repo's pattern of pure rules + a service wrapper):
- `Shared/Data/Templates.luau` — drawing templates per part (data only).
- `Server/MachiningRules.luau` — pure: create grid, apply a segment, validate speed, score, pick rarity. Offline-tested.
- `Server/MachiningService.luau` — remotes, sessions, power, inventory.
- `Client/ManualMillController.local.luau` — the machine view and controls.
Assembly later gets its own pair (`AssemblyRules` + controller).

## Where to start — task order
Each is about one chat. Same git workflow (feature branch, Luke playtests and merges).

1. ~~**Design: Manual Mill spec + screen mockup**~~ — **done 2026-10-17:** [[AI & Game Workspace/Game Design/Bench Mill Spec]] (3D view, controls, scoring, Mk1 template, Blender list; mockups on the Claude Design canvas).
2. **Code: "Buy, don't gather" cleanup** (`feature/buy-materials`). Remove salvage, Multitool, Hotbar; Market sells Scrap and Billet; E-Forge recipe Scrap → Billet (replaces Refine Scrap, removes CNC billet milling); Refined Metal out of the game, id kept; machines cost only blueprints; new starter grant (1000 Cells + 3 blueprints); temporary intro so the game stays playable. Small and safe — **the first Lua to write.**
3. **Code: plot garage** (`feature/plot-garage`). Greybox workshop per plot from `PlotService`: walls, big open doors, windows, roof. Build placement stays inside it.
4. **Code: `MachiningRules` + offline tests.** Pure logic: grid, segments, speed check, scoring, rarity, scrapped result.
5. **Code: Manual Mill playable slice.** Placeable + blueprint, `MachiningService`, controller, new intro contracts. **Playtest gate:** fun on the 10th receiver? Does skill visibly change the rarity?
6. **Design + code: Assembly Bench** (receiver + bought hardware kit → first fictional firearm).
7. **Code: E-Forge screen** — Materials + Heat Treat tabs, like the CNC screen.
8. **Code: CNC rework** — programs unlocked by hand-made parts.
9. Then Recycler, Lathe, Printer, Molder, more products — new data + variants of the same frameworks.

Battery, leveling and facility tiers stay on the roadmap, after step 5 proves the core.

## Still open
Nothing blocking. Numbers (prices, times, kW, score bands) stay TBD until playtests. Follow-ups confirmed by Luke 2026-10-17: starter = Generator + Manual Mill + E-Forge blueprints + Terminal; E-Forge makes billets from scrap; Refined Metal removed for now (id kept); one shared Scrapped Part item.

## Risks
- **Scope:** eight machine types is eight mini-systems. Build one, prove it, then reuse.
- **Repetition:** CNC automation and contracts that ask for quality, not quantity, are the answer.
- **Console feel:** test the mill with a controller from the first build.
- **Network:** send moves a few times a second in batches, never every frame.
- **Saves:** changing the starter grant and costs needs migrations; never reuse retired ids.
- **Garage vs build area:** walls must not block placement or the camera; check plot sizes when building it.
