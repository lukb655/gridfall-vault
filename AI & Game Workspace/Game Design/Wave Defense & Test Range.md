---
title: Wave Defense & Test Range
date: 2026-10-18
tags: [design, combat, pve]
aliases: [Wave defense, Test range, PvE]
---

# Wave Defense & Test Range

Players want to shoot what they build. Luke, 2026-10-18: **no PvP**. Build a **wave-defense mini game first** (the hard part), then work backwards to a simpler **test range** that reuses its code. Everything below the "Locked" list is a *proposal*.

## Locked (Luke)
- PvE only; no PvP.
- Wave defense first, test range second.
- Players use the guns (and later ammo, armor, explosives) they manufactured.
- **Wave defense is a "teleport"** to a different area of the game, or to a **separate server / place** if needed (2026-10-18).
- **Multiplayer:** players can run wave defense together (co-op) (2026-10-18).
- **Guns wear out** with 4 simple durability states: **Pristine → Worn → Damaged → Broken**, each with its own colour (2026-10-18).
- **Ammo can be bought with Cells** at first so players can test right away, or they can wait and make their own; ammo crafting comes soon after the first gun (2026-10-18).

## Why this order works
ELI5: wave defense needs everything — guns that fire, enemies that move and take damage, health, ammo, rounds. A test range is the same guns shooting at targets that don't fight back. Build the big one and the small one is mostly free.

## Wave defense (proposal)
- **Where (locked):** players teleport to an arena — first a walled-off area of the same map (simplest; inventory and saves just work); move it to a **separate place** with `TeleportService` if performance or enemy counts need it. Either way nobody's workshop can be damaged. ELI5: like stepping through a door to the shooting arena; if the arena gets too busy for one server, it becomes its own server you're sent to.
- **Enemies:** MERIDIAN's grid drones and scavenger bots — machines, not people (the same drones raid plots). Fits the Brownout setting, keeps it non-gory and 16+ friendly. They break into parts and sparks.
- **Format:** waves get harder; every few waves a short break to reload and swap gear. **Multiplayer co-op** (locked): *proposal* — party of up to 4 from the same server joins the arena together, enemy count and health scale with party size, solo still allowed.
- **Merv comes along** (locked 2026-10-19: his upgrades include weapons). *Proposal:* he supports (stun zap, light gun, shield pulse); your guns do the main damage. Knocked down, never destroyed.
- **Loadout:** pick from guns in your inventory (and later armor, explosives). Stats come from parts + rarity. Ammo: **buy it with Cells** from the start, or make your own once the ammo line exists (soon after the first gun); *proposal:* crafted ammo is better.
- **Rewards:** Cells, rare materials or blueprints by wave reached; an end-of-run card showing how each gun performed (damage dealt, accuracy) so players see what their build quality did.
- **Tech:** server-authoritative hits (client shows the shot, server checks line of sight + fire rate + ammo). Enemies use Roblox pathfinding, a small number of NPC types with data-driven stats, capped counts for console performance.

## Durability (locked: 4 states)
| State | Colour (*proposal*) | Effect (*proposal*) |
|---|---|---|
| **Pristine** | green | full stats |
| **Worn** | yellow | small accuracy / reliability drop |
| **Damaged** | orange | bigger drop, occasional jam |
| **Broken** | red | can't fire until repaired |

- *Proposal:* guns wear by shots fired and waves played; higher rarity wears slower.
- *Proposal:* repair on your own machines/bench (replace or re-machine a worn part) — repairs feed back into the manufacturing loop. The display shows state as colour **plus** the word, never colour alone.
- ELI5: like tools in real life — use them hard and they wear; a quick fix at the bench brings them back.

## Test range (proposal)
- In or next to the workshop: lanes with static and moving targets, a stats readout per shot group (damage, fire rate, spread, handling), and a comparison with the previous gun.
- Shares the shooting, ammo and hit code with wave defense.
- Later, a **display room** item can link a mounted gun to "test it" on the range.

## Prerequisites
1. Assembly Bench and a first complete fictional gun (**Mk1 rifle**, end of Act 1) — you need something to shoot.

> [!note] Order changed (Luke, 2026-10-20)
> A **simple test lane** now comes first, with the weapon line (Roadmap Phase E), so players can shoot their first rifle right away; wave defense follows in Phase G and the full range grows from the lane.
2. A weapon framework: equip, fire, reload, recoil, hit check, stats from the item's parts.

## Open questions
- Party size, and whether strangers can matchmake or only friends/same server?
- What exactly repairs each durability step (parts, Cells, time)?

Related: [[AI & Game Workspace/Game Design/Products Catalog]] · [[AI & Game Workspace/Game Design/Game Direction]] · [[AI & Game Workspace/Game Design/Roadmap]]
