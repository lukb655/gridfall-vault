# Direction v2 — Hands-on Manufacturing

Written 2026-10-17 (Claude), from Luke's direction change the same night. Analysed against game `main` = `2737b73` and the vault. **Locked** items are Luke's words; everything marked *proposal* waits for his answer. Logged in [[AI & Game Workspace/Game Design/Decisions Log]].

> [!abstract] The pitch
> **Make it. Machine it. Assemble it.** The player personally runs the machines and puts the product together. Skill decides quality. The workshop, power, economy and contracts exist to support that, not to compete with it.

## Why the change
Luke, 2026-10-17: after playing and reviewing other games, GRIDFALL as built is "manufacturing + PvP" that already exists many times over. Placing a machine, loading it and waiting on a timer is the part every tycoon has. Running the machine yourself is the part almost nobody on Roblox has.

## The blended model (locked 2026-10-17)
It mirrors a real shop:
- **Manual machines are hands-on.** The player drives the cutter (stick / keys / touch). This is where skill shows. Early game.
- **CNC is setup and programming.** Pick the program, set up the stock, run and monitor the cycle. Realistic, and it's the **automation upgrade**: by the time hand-cutting gets old, the player has earned the machine that does it for them.
- **Assembly is hands-on all game.** The signature mechanic: move parts into place on the bench, align them, drive the fasteners.
- **Skill → quality → rarity.** How well a part is made decides its rarity. This plugs straight into the existing per-component rarity.

ELI5: you learn to carve the part by hand first. Once you're good at it, you buy a robot that carves it the way you taught it, so you can spend your time on the fun, harder parts.

## Keep / cut / change

### Keep (works, and still fits)
| System | Why it stays |
|---|---|
| Build / placement / plots / save (session lock, migrations) | The foundation. Nothing changes. |
| Inventory: individual items, 24 slots, stacking, rarity | Rarity becomes the quality grade of hand-made parts. |
| Electricity: Generator, gas refuel, power budget | Locked by Luke. Machines draw power while cutting. Battery stays planned (now charged from bought power sources, no Lithium gathering). |
| Blueprints (one per machine), Move vs Destroy | Fits: you buy the machine, then learn to run it. |
| Rugged Terminal: Mail (contracts) + Market | Locked by Luke. Market becomes **the** source of materials. |
| Contracts + tracker + contract unlocks (`unlockedBy`) | Locked by Luke. `minRarity` already exists → "deliver an Uncommon-or-better receiver" is a skill check for free. |
| CNC Mill placeable, CNC screen, deck/job code (`MachineJobs`) | Becomes the **automation** tier. The deck-of-3 auto-run is exactly "load a program and let it run". Not thrown away, moved later in the game. |
| Field Unit UI kit (`Theme.luau`), side bar, Dev panel, offline tests | Unchanged. |

### Cut (Luke, 2026-10-17: all materials are bought)
| System | Files | Note |
|---|---|---|
| Multitool + Scrap Piles + salvage yard | `SalvageService`, `SalvageRules`, `Data/SalvageSources`, `SalvageController` | Removed. Old `salvageReadyAt` save field is ignored, never trusted. |
| Hotbar | `Hotbar.local.luau` | Its only tool was the Multitool. Hand tools can bring it back later. |
| Scrap Metal, Refined Metal | ids `SalvagedMetal`, `RefinedMetal` | Retired (ids never reused). Players holding them get their Market sell value in Cells on join. |
| E-Forge (refining scrap) | placeable id `Furnace`, recipe `RefineScrap` | With bought stock, "scrap → refined" is a waiting step with no decisions. Removed from the build menu; placed ones refunded. *Proposal:* the id may come back later as a heat-treat / finishing oven. |
| Recipe `MillMetal` (Refined → Billet) | `Recipes.luau` | Billet (`MachinedMetal`) is bought instead. |
| Planned gathering: Alumiscrap family, Lithium Scrap | vault only | Become Market purchases (Aluminum stock, Lithium cells) if and when needed. |
| PvP as a focus | vault only | Dropped from the plan. Showing off / test-firing builds may come later, never the core. |

### Change
- **Material chain:** Market → stock (`MachinedMetal`, shown as "Metal Billet") → **machine it** → part → **assemble** → deliver.
- **Build costs:** machines cost their blueprint only (bought with Cells). Scrap costs go away with Scrap.
- **Starter grant:** *proposal* — 1 Generator Blueprint + 1 Manual Mill Blueprint + enough Cells for a few billets.
- **Intro contracts:** rewritten around making parts (e.g. "First Cut": any Mk1 Receiver → "Clean Work": Uncommon+ → unlocks Assembly Bench).
- **Center of the map:** was the salvage yard. *Proposal:* keep it open for now (spawn, later a supplier depot or showroom).

## Machine roster and order (proposal)
| # | Machine | Style | Makes |
|---|---|---|---|
| 1 | **Manual Mill** | hands-on: drive the cutter over the stock | receivers, flat parts |
| 2 | **Assembly Bench** | hands-on: place parts, drive fasteners | finished fictional firearms |
| 3 | **Manual Lathe** | hands-on: push the tool into spinning stock | barrels, pins, round parts |
| 4 | **CNC Mill** (exists) | setup + run, deck automation | repeat mill parts |
| 5 | **FDM Printer** (placeholder exists) | settings + watch layers | polymer grips, small parts |
| 6 | **Injection Molder** | mold + settings, batches | mass polymer parts |

*Proposal:* a CNC program for a part unlocks after you've hand-made that part, and the CNC's output quality is capped at your best manual result. Your skill is what you're automating.

Assembly needs parts the lathe doesn't make yet, so the first assembly uses the hand-milled receiver plus bought parts (a "hardware kit": pins, springs, fasteners). All parts stay fictional and abstract (GSD 6.6) — snap points and game rules, never real dimensions or build steps.

## How hands-on machining works in Roblox (technical plan)
**The workpiece is a grid.** The stock is a 2D grid of cells (e.g. 32 × 20), each with a depth (0 = untouched, up to 3 = deepest). The target part is the same kind of grid: where to cut and how deep. ELI5: a block of clay on graph paper; each square remembers how far you've dug.

**The server owns the cut** (server authority, like everything else):
1. Player starts an operation at the machine → server takes 1 billet, creates the grid, remembers the target.
2. The client sends the cutter path a few times a second: short segments "moved from here to here at this depth, spindle on".
3. The server checks each segment (owns the session, machine powered, cutter can't move faster than the feed allows, no teleporting) and applies it to its own grid.
4. The client draws its own copy instantly so it feels smooth; the server's copy is the one that counts.
5. Player presses Finish → server scores its grid → creates the part with a rarity.

ELI5: you steer, the server watches over your shoulder and keeps the real score. A hacked client can't send "I made a perfect part"; it can only send moves, and moves that are too fast are thrown out.

**Score → rarity** (four factors from ChatGPT's proposal, simplified into game numbers):
- Accuracy — share of target cells at the right depth.
- Overcuts — cells cut where they shouldn't be, or too deep. Too many = scrap.
- Finish — moving too fast while cutting leaves a rough surface.
- Time — a bonus for a clean, quick job, never a penalty that makes it stressful.

Bands (TBD): Common / Uncommon / Rare / Epic / Legendary. Scrapped part = billet lost. Billets cost Cells, so a mistake stings a little.

**Drawing it:** start with a top-down view of the grid (depth shaded darker), cheap on console. A 3D close-up of the block can come later. **Controls, gamepad first:** left stick = move the table (like the handwheels), RT hold = spindle / cut, LB / RB = depth step, B = exit. Keyboard: WASD, Space, Q / E. Touch: on-screen stick + buttons.

**Power:** the Manual Mill draws power only while the spindle runs. Keeps the Generator relevant.

**Code layout** (fits the repo's pattern of pure rules + a service wrapper):
- `Shared/Data/Workpieces.luau` — target grids per part (data only).
- `Server/MachiningRules.luau` — pure: create grid, apply a segment, validate speed, score, pick rarity. Offline-tested.
- `Server/MachiningService.luau` — remotes, sessions, power, inventory.
- `Client/ManualMillController.local.luau` — the machine view and controls.
The three frameworks ChatGPT named (machine interaction, manufacturing process, assembly) fall out of this: `MachiningRules` is the process core, the controller is the interaction layer, and assembly gets its own pair (`AssemblyRules` + controller) later.

## Where to start — task order
Each is about one chat. Same git workflow as before (feature branch, Luke playtests and merges).

1. **Design: Manual Mill spec + screen mockup** (no code). Lock grid size, controls, scoring bands, the Mk1 Receiver target shape (abstract), and the screen layout in the Field Unit look (Claude Design). *Answers the open questions below.*
2. **Code: "Buy, don't gather" cleanup** (`feature/buy-materials`). Remove salvage, Multitool, Hotbar, E-Forge from the build menu; retire Scrap + Refined with Cells refunds; Market sells Metal Billet; Generator costs only its blueprint; temporary intro (CNC still makes receivers) so the game stays playable between tasks. Small and safe — **the first Lua to write.**
3. **Code: `MachiningRules` + offline tests.** Pure logic only: grid, segments, speed check, scoring, rarity. No visuals yet, so it can be tested fully offline.
4. **Code: Manual Mill playable slice.** Placeable + blueprint, `MachiningService`, the controller, new intro contracts. **Playtest gate:** is it fun on the 10th receiver? Does skill visibly change the rarity? If not, fix the feel before anything else.
5. **Design + code: Assembly Bench** (receiver + bought hardware kit → first fictional firearm).
6. **Code: CNC rework** — programs unlocked by hand-made parts, existing deck automation.
7. Then Lathe, Printer, Molder, more products — each is new data + a variant of the same frameworks.

Battery, leveling and facility tiers stay on the roadmap, after step 4 proves the core.

## Open questions for Luke (answer in task 1)
1. Starter grant: Generator + Manual Mill blueprints + some Cells for billets — OK? How many billets' worth?
2. Scrapped part: billet lost entirely, or partly refunded?
3. One pass or depth layers? Proposal: 3 depth levels, so a receiver needs a shallow face, a pocket and a deep slot.
4. Should rarity be capped by machine tier (a basic Manual Mill can reach Rare, an upgraded one Epic+)? Gives machine upgrades a purpose.
5. E-Forge: retire for good, or keep the id for a later heat-treat oven?
6. Centre of the map without the salvage yard: leave open for now?

## Risks
- **Scope:** six machine types is six mini-systems. Build one, prove it, then reuse.
- **Repetition:** CNC automation and contracts that ask for quality, not quantity, are the answer.
- **Console feel:** test the mill with a controller from the first build.
- **Network:** sending moves a few times a second is fine; sending every frame isn't. Batch segments.
- **Saves:** retiring items and a placeable needs migrations; never reuse retired ids.
