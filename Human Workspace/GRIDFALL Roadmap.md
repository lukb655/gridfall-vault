---
title: GRIDFALL Roadmap
date: 2026-10-22
tags: [plan, roadmap]
aliases: [Luke's Roadmap, Human Roadmap]
---

# GRIDFALL Roadmap

Draft written by Claude on 2026-10-22 for Luke to read and edit. Plain language, whole game, start to launch and beyond. **Updated the same night with Luke's answers** (shoot anywhere, smaller garage, Printer now, E-Forge rework, CNC hidden, raids first after launch).

> [!important] Draft, not yet the working plan
> Claude Code still works from [[AI & Game Workspace/Game Design/Roadmap]] (the step-by-step chunk list). Once you're happy with this page, ask for the AI Roadmap to be rebuilt to match it.

> [!summary] The idea in one line
> The launch game **is** the tutorial and Act 1: make the best Mk1 rifle you can, shoot it, sell guns, upgrade. Publish that, then add raids, rooms and the rest.

## The player's goal at launch
Make a **Mk1 rifle with the highest stats possible**. Every stat comes from how well you machined its parts. The Mk1 is the only gun at launch.

The loop, which is also the tutorial and the Act 1 campaign:
**buy scrap → smelt it at the E-Forge → machine parts → print parts → assemble → shoot → sell → upgrade (the E-Forge first)**

After that, the game throws players into battles, more components and more upgrades (after-launch updates).

## Where we are today
- **Built and playtested:** plots and the garage workshop, saves, inventory, Cells, Generators (power), E-Forge (scrap → billet), Bench Mill (billet → Mk1 Receiver), the Terminal (Mail + Market), blueprints as the build menu, Merv's tutorial, Act 1 story contracts, the A+ HUD.
- **In progress:** the Drill Press. Its 3D view and its scoring rules are built; it still needs hooking up end to end and your playtest.
- Full detail: [[AI & Game Workspace/Game Design/Project Status]].

## The whole plan at a glance

| # | Phase | Size | Map work |
|---|---|---|---|
| 1 | Make a gun | Large | none |
| 2 | Map blockout + smaller garage | Small | **grey-box layout** (spawn, plots, shooting areas) |
| 3 | Fire it | Large | shootable props placed on the blockout |
| 4 | Core loop polish (tutorial = Act 1) | Medium | none |
| 5 | Map art pass | Medium | **full art pass** (spawn, plots, shooting areas, props) |
| 6 | 🚩 **Publish gate** | Medium | final walk-through |
| 7 | After launch: raids first, then rooms | Large (many updates) | firing range room, more areas |

**You can stop after Phase 6** and have a complete, playable game. Everything in Phase 7 is optional extra.

Phases 4 and 5 can overlap (polish and map art don't depend on each other).

---

## Phase 1 — Make a gun
**Delivers:** every machine needed to turn bought scrap into a finished Mk1 rifle, every step played by hand. Each part also sells on its own.

**Done means:**
- A new save can go from buying scrap to holding a finished Mk1 rifle without help from the Dev panel.
- Every part shows a stat card with its quality, and the rifle's stats come from its parts.
- You've playtested each new machine and it feels worth unlocking.
- The CNC Mill is hidden from players.

**Machines and systems:**
- Already built: Generator, Bench Mill (receiver), Terminal Market.
- **E-Forge rework:** you smelt scrap into different raw materials. At launch: **billet** from the start, and **bar stock** after one E-Forge upgrade. Wire and sheet come later with more upgrades (for electrical parts, bullets, other gun parts).
- New machines: **Drill Press** (pin holes), **Lathe** (barrel from bar stock), **FDM Printer** (magazine, stock, grip), **Assembly Bench** (puts the parts together).
- **Machine upgrades**, starting with the one E-Forge upgrade.
- Item stat cards (part quality → rarity → gun stats).
- Unlock chain: each machine's blueprint is a contract reward.
- **CNC Mill hidden** until automation arrives.

**Size:** Large. Four new machines plus the E-Forge rework. The Drill Press and Lathe reuse the mill's way of working, and the Printer reuses the timed-machine way the E-Forge already works; the Assembly Bench is new but simple with big parts only.

## Phase 2 — Map blockout + smaller garage
**Delivers:**
- A rough, grey-box layout of the world: central spawn, the ring of plots, the open areas where players will shoot, and the paths between them.
- **A smaller garage:** same length as now, but only one door wide.
- **Machine limits set by shop size:** the garage has exactly enough room for one of each machine the launch loop needs.

**Done means:**
- You can walk spawn → your plot → the shooting areas, and distances and sizes feel right. Nothing is pretty yet.
- One of each launch machine fits in the new garage (Generator, E-Forge, Bench Mill, Drill Press, Lathe, FDM Printer, Assembly Bench, Terminal), and old saves still load with their machines moved inside.

**Machines and systems:** plots, spawn, garage size and placement (all existing, changed).

**Size:** Small.

## Phase 3 — Fire it
**Delivers:** equip the rifle you built and shoot it **anywhere, as long as you have ammo**. The map has things to shoot at: bottles, signs, targets, random drones and more. You get a personal score. Guns wear out as you use them, and ammo costs Cells.

**Done means:**
- You can equip, aim, fire and reload your own rifle anywhere in the map.
- Shootable props react when hit (bottles break, signs and targets register hits).
- You get a personal score, and a better-built gun scores better.
- Guns wear down through clear stages (like new → worn → failing) and can be repaired by swapping the worn part at the Assembly Bench.
- Ammo is bought in the Market with Cells and runs out.
- Shooting feels fun, and build quality clearly matters.

**Machines and systems:** the rifle as something you hold, shootable props and random drones on the map, personal score, durability, ammo in the Market, repair at the Assembly Bench.

**Size:** Large. Shooting is a new kind of system for the game and needs its own design session first.

## Phase 4 — Core loop polish (the tutorial is Act 1)
**Delivers:** the loop feels finished and self-explaining, and it *is* the tutorial and the Act 1 campaign.
- **Tutorial = Act 1:** Merv and the story contracts walk a new player through the whole loop, ending with their best Mk1 rifle.
- **Terminal contracts to sell guns:** buyers ask for guns, sometimes with a quality bar.
- **Economy tuning:** scrap costs, sell prices, ammo cost and the E-Forge upgrade cost balanced so progress feels steady.
- **Sounds** for every machine, the gun and the shootable props.
- **UI moved to the A+ Stencil Plate style** everywhere (start screen, player menu, and the corner sprites).

**Done means:** someone who's never seen the game can finish Act 1, sell a gun and buy the E-Forge upgrade without you explaining anything, and nothing looks or sounds like a placeholder.

**Machines and systems:** Merv, Act 1 story contracts, Terminal Mail and Market, every machine (sounds), the HUD and menus.

**Size:** Medium.

## Phase 5 — Map art pass
**Delivers:** the grey-box from Phase 2 turned into finished Kessler Valley art: spawn with Merv, the plot ring, the shooting areas and their props, all in the one consistent style.

**Done means:** the map looks finished, runs smoothly with full servers, and every area a player can reach is dressed.

**Machines and systems:** map, lighting, props. No new gameplay.

**Size:** Medium.

## Phase 6 — 🚩 PUBLISH GATE
**Delivers:** a public game with this complete loop and nothing else added:
**buy scrap → smelt → machine → print → assemble → shoot → sell → upgrade**

**Done means (checklist):**
- [ ] The whole loop works on a fresh save, start to finish, as the tutorial and Act 1.
- [ ] Two or three new players finished it without help.
- [ ] Saves are safe (leave, rejoin, server hop).
- [ ] Runs well with many machines placed.
- [ ] Published-game settings checked (the mill's carved billet needs a setting turned on, or it breaks live).
- [ ] Roblox's maturity questionnaire filled in (guns mean a Moderate label is expected).
- [ ] Experience page: name, icon, thumbnails, description.
- [ ] Small private alpha (5–10 players), fixes, then publish.

**Machines and systems:** everything from Phases 1–5. Nothing new.

**Size:** Medium (not much new work, but testing and the alpha take calendar time).

## Phase 7 — After launch
Optional updates, each one shipped on its own.

**Order so far:**
1. **Raids** — first, so players face MERIDIAN's drones on their plot almost right after they learn to shoot.
2. **Rooms** — the workshop grows room by room, including a **firing range room**.
3. Then decide from there.

**Not ordered yet:**
- **Forklift and logistics:** repair the broken forklift using the machines you know, then crates, the truck and batch contracts.
- **Supply drops and Merv's bigger role:** his scanner, supply crates, upgrades, weapon modules, faction re-flash.
- **More E-Forge materials:** wire and sheet through more upgrades, used for electrical components, bullets and new gun parts.
- **Mill blueprints for magazines, stocks and grips** (metal versions of the printed parts).
- **More machines:** Battery (unless you decide it's needed sooner), Round Press (make ammo), Finish Booth (paint), Band Saw, and the rest.
- **Factions:** reputation and ranks with the three factions, faction contracts.
- **More guns:** new parts and variants beyond the Mk1.
- **Automation:** bring back the CNC Mill as the rework that replays your best hand-made part, plus Crew.
- **Story acts 2–4,** ending with Relight.
- **Co-op wave-defense arena.**
- **Robux shop.**

**Size:** Large, spread over many updates.

---

## Mk1 rifle build (proposal, not locked)
No true internals. The gun is 6 big parts, and each part's quality feeds the gun's stats.

| Part | Made on | From |
|---|---|---|
| Receiver | Bench Mill | billet |
| Pin holes (in the receiver) | Drill Press | the milled receiver |
| Barrel | Lathe | bar stock (needs the E-Forge upgrade) |
| Magazine | FDM Printer | printer material |
| Grip | FDM Printer | printer material |
| Stock | FDM Printer | printer material |
| Fire-control module | Sealed, bought in the Market | — |

Then everything goes together on the Assembly Bench. Which part drives which stat (for example barrel → accuracy) gets decided in the Phase 3 design session. Later, the mill gets blueprints for metal magazines, stocks and grips.

**Why this is simpler than the old plan:** the old Assembly Bench design had small parts, hand tools and fasteners. Big sealed parts make the bench quicker to build and easier for players to understand.

---

## What this replaces in the old Roadmap
Old page: [[AI & Game Workspace/Game Design/Roadmap]]. Anything marked **outdated** here should be changed there once you approve this draft.

| Old Roadmap item | Under this draft |
|---|---|
| D1 Drill Press | **Kept** → Phase 1 |
| D2 Lathe | **Kept** → Phase 1 (now turns bar stock from the upgraded E-Forge) |
| D3 FDM Printer | **Kept** → Phase 1, but it now prints the magazine, grip and stock |
| D3 Battery | **Moved** → after launch, unless you decide it's needed |
| D3 Merv's Sensor Housing | Open question (see below) |
| D4 Assembly Bench with hand tools, fasteners, Hardware Kit | **Outdated** → simplified to big parts (proposal) |
| Item stat cards + rarity points | **Kept** → Phase 1, now required |
| Machine placement limits "by level" | **Outdated** → limits come from garage size (Phase 2) |
| E-Forge: scrap → billet only | **Outdated** → reworked into billet, bar stock, later wire and sheet |
| CNC Mill "stays as is until Phase H" | **Changed** → hidden from players until automation |
| E1–E5 weapon line with a **test lane at your workshop** | **Replaced** → Phase 3: shoot anywhere with ammo, props and drones in the map |
| Full test range | **Replaced** → a firing range room in the rooms expansion |
| E6 more parts, second rifle variant | **Moved** → after launch (Mk1 only at launch) |
| E7 faction contracts, E8 Round Press, E9 Finish Booth | **Moved** → after launch |
| Track U (UI polish, any time) | **Replaced** → folded into Phase 4 |
| F Logistics (forklift), right after the weapon line | **Outdated** → after launch, after raids and rooms |
| G Hub map + scanner + crates + raids + arena | **Split:** map → Phases 2 and 5; raids → first after launch; scanner, crates, arena → after launch |
| H Automation, I Factions, J Rooms, K Act 4 + launch content | **Moved** → after launch (rooms second, after raids) |
| "Polish → alpha → launch" at the very end, after Act 4 | **Outdated** → launch is now Phase 6, right after Act 1 |
| Current garage size | **Outdated** → same length, one door wide (Phase 2) |
| Decision 2026-10-20: phase order D → E → F → G → H | **Superseded** once approved |
| Decision 2026-10-20: simple test lane with the weapon line | **Superseded** once approved |

## Answered (2026-10-22)
- Shooting: anywhere with ammo; props and drones in the map; a firing range room comes with the rooms expansion.
- Magazine, grip, stock: printed on the FDM Printer, which comes in Phase 1. Mill blueprints for them later.
- Barrel material: bar stock from the E-Forge, after one upgrade.
- Upgrade in the launch loop: the E-Forge upgrade (machine upgrades unlock new materials).
- Guns at launch: the Mk1 rifle only. Goal: the best stats you can machine.
- CNC Mill: hidden until automation.
- Placement limits: set by garage size, with room for one of each needed machine.
- Battery: after launch unless you decide otherwise.
- Story at launch: Act 1 only; the loop is the tutorial.
- Score: personal score.
- Robux shop: later.
- After launch: raids first, then rooms, then decide.

## Open questions for Luke
Not guessed.
1. **Release name:** the old name was the "Firing Range" release, but the range is now a room after launch. Keep the name, or pick a new one?
2. **Random drones at launch:** harmless targets only, or can they hurt you (a small taste of raids)?
3. **Other players:** with shooting allowed anywhere and no PvP, should bullets pass through other players and their plots and machines?
4. **Personal score:** what earns it — every hit on any prop, a set target course, or a best-gun test?
5. **E-Forge upgrade:** how is it unlocked — bought with Cells, a contract reward, or both? And where in Act 1 does it happen?
6. **Bar stock vs round stock:** you used both names. Same material, or two different ones?
7. **Printer material:** bought in the Market (the old plan had Polymer), or smelted?
8. **Merv's Sensor Housing:** the old plan had the Printer make a Merv part that sets up his scanner later. Keep it in Act 1, or move it to after launch?
9. **Garage fit:** if one door wide can't hold one of each machine, which gives — the width, or the machine list?
10. **Fire-control module:** still sealed and bought in the Market at launch?

Related: [[Human Workspace/Current State & Next Steps]] · [[AI & Game Workspace/Game Design/Project Status]] · [[AI & Game Workspace/Game Design/First Gun Spec]]
