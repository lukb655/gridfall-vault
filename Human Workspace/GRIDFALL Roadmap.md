---
title: GRIDFALL Roadmap
date: 2026-10-22
tags: [plan, roadmap]
aliases: [Luke's Roadmap, Human Roadmap, WEAPONSMITH]
---

# GRIDFALL Roadmap

Written by Claude on 2026-10-22 for Luke to read and edit. Plain language, whole game, start to launch and beyond. **Updated twice that night with Luke's answers.**

> [!warning] Build order changed 2026-11-11
> The goal, the Mk1 build and every answer on this page still stand. The **order of work** was re-done so the loop is playable before any detail: see the table just below and [[Human Workspace/Current State & Next Steps]]. The phase sections further down (Phase 1–7) describe the old order; read them for *what* each piece is, not *when*. Chunk list: [[AI & Game Workspace/Game Design/Roadmap]]. Loop: [[AI & Game Workspace/Game Design/Core Loop]].

> [!important] Approved 2026-10-22
> This is the plan. Claude Code works from the step-by-step chunk version, [[AI & Game Workspace/Game Design/Roadmap]], which was rebuilt to match this page. Change this page any time; ask Claude to sync the chunk list after.

> [!summary] The idea in one line
> The launch game, **GRIDFALL: WEAPONSMITH**, **is** the tutorial and Act 1: make the best Mk1 rifle you can, shoot it, sell guns, upgrade. Publish that, then add raids, rooms and the rest.

## The player's goal at launch
Make a **Mk1 rifle with the highest stats possible**. Every stat comes from how well you machined its parts. The Mk1 is the only gun at launch.

The loop, which is also the tutorial and the Act 1 campaign:
**buy scrap → smelt it at the E-Forge → machine parts → print parts → assemble → shoot → sell → upgrade**

After that, the game throws players into battles, more components and more upgrades (after-launch updates).

## Where we are today
- **Built and playtested:** plots and the garage workshop, saves, inventory, Cells, Generators (power), E-Forge (scrap → billet), Bench Mill (billet → Mk1 Receiver), the Terminal (Mail + Market), blueprints as the build menu, Merv's tutorial, Act 1 story contracts, the A+ HUD.
- **Also built since (2026-11-08):** Drill Press, item stat cards, item types + chip slots, the Market rework, E-Forge Round Stock, the Lathe, the FDM Printer (waiting on your re-test), look-at prompts.
- **Next:** the Assembly Bench and the rifle, then pay-by-quality and work orders.
- Full detail: [[AI & Game Workspace/Game Design/Project Status]].

## The whole plan at a glance

**Order since 2026-11-11:**

| # | Phase | Size | Map work |
|---|---|---|---|
| 1 | Close the loop: Assembly Bench, Mk1 rifle, pay by quality, repeatable work orders | Medium (five machines are already built) | none |
| 2 | Fire it (minimum): shoot, proving yard, proof stamp, ammo, repair | Medium | one grey-box proving yard |
| 3 | Give Cells a job: Shop Rank, real chips, order tiers, economy tuning | Medium | none |
| 4 | Teach it + lay out the world: tutorial = Act 1, garage size, blockout, the extras you keep (drones, PvP, full hotbar) | Large | **grey-box layout** (spawn, plots, shooting areas) |
| 5 | Character and detail: sounds, A+ restyles, Blender machines, print models, map art | Large | **full art pass** |
| 6 | 🚩 **Publish gate: GRIDFALL: WEAPONSMITH** | Medium | final walk-through |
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
- The Terminal Market is sorted into categories, and every item type below is easy to tell apart.
- The CNC Mill is hidden from players.

**Machines and systems:**
- Already built: Generator, Bench Mill (receiver), Terminal.
- **E-Forge rework:** you smelt scrap into different raw materials. At launch: **billet** from the start, and **round stock** after the first upgrade chip. Wire and sheet come later with more chips (for electrical parts, bullets, other gun parts).
- **Upgrade chips:** machine upgrades are floppy-disk-style chips with a rarity. The first one is **Uncommon** and unlocks round stock at the E-Forge. Chips are **never used up**: each machine gets its own small inventory where you put chips in and take them out.
- New machines: **Drill Press** (pin holes), **Lathe** (barrel from round stock), **FDM Printer** (magazine, stock, grip from **Nylon Filament** bought in the Market), **Assembly Bench** (puts the parts together).
- **Item types** that look different from each other: machine blueprints, part drawings, print files, upgrade chips (see "Telling item types apart" below).
- **Terminal Market categories** (see "Terminal layout proposal" below).
- Item stat cards (part quality → rarity → gun stats).
- Unlock chain: each machine's blueprint is a contract reward (see "Act 1 unlock order" below).
- **CNC Mill hidden** until automation arrives.

**Size:** Large. Four new machines, the E-Forge rework, upgrade chips and the Market categories. The Drill Press and Lathe reuse the mill's way of working, and the Printer reuses the timed-machine way the E-Forge already works; the Assembly Bench is new but simple with big parts only.

## Phase 2 — Map blockout + smaller garage
**Delivers:**
- A rough, grey-box layout of the world: central spawn, the ring of plots, the open areas where players will shoot, and the paths between them.
- **A smaller garage:** same length as now, aiming for one door wide.
- **Machine limits set by shop size:** the garage has exactly enough room for one of each machine the launch loop needs. **If one door wide is too narrow, the width grows** until they fit.

**Done means:**
- You can walk spawn → your plot → the shooting areas, and distances and sizes feel right. Nothing is pretty yet.
- One of each launch machine fits in the new garage (Generator, E-Forge, Bench Mill, Drill Press, Lathe, FDM Printer, Assembly Bench, Terminal), and old saves still load with their machines moved inside.

**Machines and systems:** plots, spawn, garage size and placement (all existing, changed).

**Size:** Small.

## Phase 3 — Fire it
**Delivers:** equip the rifle you built and shoot it **anywhere, as long as you have ammo**. The map has things to shoot at: bottles, signs, targets, drones and more. Hits build your score, the score gives XP, and XP raises your personal level. Guns wear out, and ammo costs Cells.

**Done means:**
- You can equip, aim, fire and reload your own rifle anywhere in the map.
- Shootable props react when hit (bottles break, signs and targets register hits).
- **Score:** every hit on a target scores, with a **multiplier for consecutive hits and for criticals**. A better-built gun scores better.
- **Criticals** come from hitting **weak points** (on targets and drones). The rifle's rarity sets how accurate its rounds are, especially under sustained fire. A Common rifle can still land criticals; it's just harder.
- **XP and personal level:** score turns into XP, which raises your level. In the first loop the level is **just a number**.
- **Drones:** they buzz around the map. When you get close they **scan you first**. If a gun is in your **hotbar**, you count as armed and they attack. Put the gun away in your inventory and they leave you alone.
- **Dying:** you respawn at your garage with all your stuff. Weapons don't take damage from dying (they only wear when you fire them). There's no armor in the first loop; when armor arrives, it takes damage when you die.
- **Other players:** bullets pass through other players. **PvP only happens when both players turn it on** in Settings, and a PvP marker with their level shows above their head. A **combat timer** stops you switching PvP off right after you deal or take damage.
- **Hotbar:** 4 slots that can hold anything. Every item you can hold needs its own model.
- Guns wear down through clear stages (like new → worn → failing) and can be repaired by swapping the worn part at the Assembly Bench.
- Ammo is bought in the Market with Cells and runs out.
- Shooting feels fun, and build quality clearly matters.

**Machines and systems:** the rifle as something you hold, a **4-slot hotbar** that holds anything (new: the game has no item bar today), held-item models for everything you can carry, shootable props with weak points, drones (scan, then attack), player health and respawn at the garage, score with multipliers, XP and personal level, the PvP setting and above-head marker, durability, ammo in the Market, repair at the Assembly Bench.

**Size:** Large. Shooting, drones that fight back and player health are all new kinds of system; this needs its own design session first and will likely be split in two.

> [!warning] PvP is a direction change
> The game direction and Claude's rules currently say **No PvP**. Opt-in PvP (both players must turn it on) changes that. When this roadmap is approved, the Game Direction page, the Decisions Log and Claude's rules need updating to "PvP only when both players opt in".

## Phase 4 — Core loop polish (the tutorial is Act 1)
**Delivers:** the loop feels finished and self-explaining, and it *is* the tutorial and the Act 1 campaign.
- **Tutorial = Act 1:** Merv and the story contracts walk a new player through the whole loop, ending with their best Mk1 rifle.
- **Terminal contracts to sell guns:** buyers ask for guns, sometimes with a quality bar.
- **Economy tuning:** scrap, Nylon Filament and ammo costs, sell prices and upgrade chip value balanced so progress feels steady.
- **Sounds** for every machine, the gun, drones and the shootable props.
- **UI moved to the A+ Stencil Plate style** everywhere (start screen, player menu, the Terminal's new categories, and the corner sprites).

**Done means:** someone who's never seen the game can finish Act 1, sell a gun and use their first upgrade chip without you explaining anything, and nothing looks or sounds like a placeholder.

**Machines and systems:** Merv, Act 1 story contracts, Terminal Mail and Market, every machine (sounds), the HUD and menus.

**Size:** Medium.

## Phase 5 — Map art pass
**Delivers:** the grey-box from Phase 2 turned into finished Kessler Valley art: spawn with Merv, the plot ring, the shooting areas and their props, all in the one consistent style.

**Done means:** the map looks finished, runs smoothly with full servers, and every area a player can reach is dressed.

**Machines and systems:** map, lighting, props. No new gameplay.

**Size:** Medium.

## Phase 6 — 🚩 PUBLISH GATE: GRIDFALL: WEAPONSMITH
**Delivers:** a public game with this complete loop and nothing else added:
**buy scrap → smelt → machine → print → assemble → shoot → sell → upgrade**

**Done means (checklist):**
- [ ] The whole loop works on a fresh save, start to finish, as the tutorial and Act 1.
- [ ] Two or three new players finished it without help.
- [ ] Saves are safe (leave, rejoin, server hop).
- [ ] Runs well with many machines placed and drones flying.
- [ ] Published-game settings checked (the mill's carved billet needs a setting turned on, or it breaks live).
- [ ] Roblox's maturity questionnaire filled in (guns mean a Moderate label is expected; answer the PvP questions to match the setting).
- [ ] Experience page: GRIDFALL: WEAPONSMITH name, icon, thumbnails, description.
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
- **Merv's bigger role:** Merv's Sensor Housing (introduced after the first loop, once the player is hooked), his scanner, supply crates, upgrades, weapon modules, faction re-flash.
- **Forklift and logistics:** repair the broken forklift using the machines you know, then crates, the truck and batch contracts.
- **More E-Forge materials:** wire and sheet through more upgrade chips, used for electrical components, bullets and new gun parts.
- **More print files** for the FDM Printer.
- **Mill drawings for magazines, stocks and grips** (metal versions of the printed parts).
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
No true internals. The gun is 6 big parts plus a sealed module, and each part's quality feeds the gun's stats.

| Part | Made on | From |
|---|---|---|
| Receiver | Bench Mill | billet |
| Pin holes (in the receiver) | Drill Press | the milled receiver |
| Barrel | Lathe | round stock (needs the first upgrade chip) |
| Magazine | FDM Printer | Nylon Filament |
| Grip | FDM Printer | Nylon Filament |
| Stock | FDM Printer | Nylon Filament |
| Fire-control module | Bought sealed in the Market (most likely never made in-game) | — |

Then everything goes together on the Assembly Bench. Which part drives which stat (for example barrel → accuracy) gets decided in the Phase 3 design session.

## Act 1 unlock order (proposal)
Built from your answers; the exact contract names and rewards get settled in the Act 1 design session.
1. Mill the Mk1 Receiver (already in the game) → reward: Drill Press blueprint.
2. **Deliver drilled receivers** → reward: an **Uncommon upgrade chip** that unlocks **round stock** at the E-Forge.
3. **Round stock contract:** smelt and deliver round stock → reward: Lathe blueprint.
4. Barrel contract → reward: FDM Printer blueprint.
5. Printed parts contract (magazine, grip, stock) → reward: Assembly Bench blueprint.
6. Build your first Mk1 rifle → Act 1 finale, then shoot it and start selling guns.

## Telling item types apart (names approved 2026-10-22)
"Blueprint" currently means two different things. The split, each with its own icon and colour band so players can tell them apart at a glance:

| Item type | What it does | Icon idea |
|---|---|---|
| **Machine Blueprint** | Places a machine in your shop | rolled blue sheet |
| **Part Drawing** | Lets a machine make a part (mill, drill, lathe templates) | folded technical drawing |
| **Print File** | Lets the FDM Printer make a part | memory card |
| **Upgrade Chip** | Upgrades a machine while it sits in that machine's inventory; can be taken out and moved; has a rarity | floppy disk |

## Terminal layout (direction approved 2026-10-22)
**The problem:** the Market is one long list today. Raw materials, machine blueprints, part drawings, print files, upgrade chips, weapon parts, ammo and anything added later would turn it into a mess.

**The idea:** every item already has a type, so the Market sorts itself by type. A new type later (wire, armor, explosives) simply becomes a new category. No redesign needed.

**Layout:**
- A **category list down the left side** of the Market: Raw Materials · Weapon Parts · Ammo · Machine Blueprints · Part Drawings · Print Files · Upgrade Chips. A side list works better than tabs across the top: it has room for more categories later, and it's easy to move through on a controller.
- **An item list with icons** on the right (one row per item), showing the type icon, name, rarity colour, price, and a 🔒 with "Unlocks from: <contract>" when you can't buy it yet.
- **A details panel** when you select an item: what it does, which machine uses it, and its stat card for parts. **Raw materials and components get a slowly spinning 3D view** of the item. Print files, blueprints, drawings and chips just show their icon.
- **Buy and Sell at the top,** using the same categories, so selling a gun or a stack of drilled receivers works the same way as buying.
- **A "For my machines" filter:** only shows things your placed machines can use, so new players aren't overwhelmed.

The Terminal stays three apps: **Mail** (contracts), **Market** (buy and sell, sorted as above), and later **Library** (your owned drawings, print files and installed chips) once there are enough of them to need it.

When: the sorting and categories go in Phase 1, because the new item types arrive then. The A+ styling of it happens in Phase 4.

---

## What this replaces in the old Roadmap
Old page: [[AI & Game Workspace/Game Design/Roadmap]]. Anything marked **outdated** here should be changed there once you approve this draft.

| Old Roadmap item | Under this draft |
|---|---|
| D1 Drill Press | **Kept** → Phase 1 |
| D2 Lathe | **Kept** → Phase 1 (now turns round stock from the upgraded E-Forge) |
| D3 FDM Printer with Polymer | **Kept** → Phase 1, now prints the magazine, grip and stock from **Nylon Filament** |
| D3 Battery | **Moved** → after launch, unless you decide it's needed |
| D3 Merv's Sensor Housing | **Moved** → after launch, once the player is hooked |
| D4 Assembly Bench with hand tools, fasteners, Hardware Kit | **Outdated** → simplified to big parts (proposal) |
| Item stat cards + rarity points | **Kept** → Phase 1, now required |
| Machine placement limits "by level" | **Outdated** → limits come from garage size (Phase 2) |
| Character level + machine cap (old Phase I) | **Changed** → a personal level from shooting XP arrives in Phase 3; it doesn't limit machines |
| E-Forge: scrap → billet only | **Outdated** → reworked into billet, round stock, later wire and sheet |
| Contract rewards as blueprints only | **Changed** → rewards can also be upgrade chips |
| Market as one list | **Outdated** → sorted by category (Phase 1) |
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
| Current garage size | **Outdated** → same length, one door wide if everything fits (Phase 2) |
| Decision 2026-10-20: phase order D → E → F → G → H | **Superseded** once approved |
| Decision 2026-10-20: simple test lane with the weapon line | **Superseded** once approved |
| Game direction: **No PvP** | **Changing** → PvP only when both players opt in |

## Answered (2026-10-22)
- Release name: **GRIDFALL: WEAPONSMITH**.
- Shooting: anywhere with ammo; props and drones in the map; a firing range room comes with the rooms expansion.
- Drones: buzz around, scan you when you get close, attack only if you're armed.
- Other players: bullets pass through them, unless PvP is turned on in Settings.
- Score: hits on targets, with multipliers for consecutive hits and criticals. Score gives XP, which raises a personal level used for only a few things.
- Magazine, grip, stock: printed on the FDM Printer from Nylon Filament (bought in the Market). Mill drawings for them later.
- Barrel material: **round stock**, unlocked by an Uncommon upgrade chip earned by delivering drilled receivers, followed by a round stock contract.
- Upgrades: floppy-disk-style chips with rarity.
- Guns at launch: the Mk1 rifle only. Goal: the best stats you can machine.
- Fire-control module: bought sealed in the Market, most likely never made in-game.
- CNC Mill: hidden until automation.
- Placement limits: set by garage size, with room for one of each needed machine; if it doesn't fit, the width gives.
- Battery: after launch unless you decide otherwise.
- Merv's Sensor Housing: after the first loop, once the player is hooked.
- Story at launch: Act 1 only; the loop is the tutorial.
- Robux shop: later.
- After launch: raids first, then rooms, then decide.
- PvP: both players must turn it on; a marker with their level shows above their head.
- Dying: respawn at your garage with your stuff; weapons don't take damage (they only wear from firing).
- Armed: a gun in your hotbar makes drones attack; put it in your inventory and they leave you alone.
- Criticals: from weak points. Rarity sets round accuracy, especially under sustained fire; a Common rifle can still crit.
- Personal level: just a number in the first loop.
- Upgrade chips: never used up; each machine has an inventory to put them in and take them out.
- Item type names: Machine Blueprint, Part Drawing, Print File, Upgrade Chip.
- Terminal: category list + item list with icons; spinning 3D view in the details for raw materials and components, not for prints.

- Armor: none in the first loop; the "armor takes damage when you die" rule starts when armor arrives.
- PvP switching: a combat timer stops you turning PvP off right after dealing or taking damage.
- Hotbar: 4 slots, holds anything; every holdable item needs its own model.

## Open questions for Luke
None right now. New ones get added here as the design sessions raise them.

Related: [[Human Workspace/Current State & Next Steps]] · [[AI & Game Workspace/Game Design/Project Status]] · [[AI & Game Workspace/Game Design/First Gun Spec]]
