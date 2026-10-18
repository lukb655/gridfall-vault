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

## Why this order works
ELI5: wave defense needs everything — guns that fire, enemies that move and take damage, health, ammo, rounds. A test range is the same guns shooting at targets that don't fight back. Build the big one and the small one is mostly free.

## Wave defense (proposal)
- **Where:** a separate arena reached from the plot (a "Defense Range" door or the Terminal). Players can't damage anyone's workshop.
- **Enemies:** rogue grid drones and scavenger bots — machines, not people. Fits the Brownout setting, keeps it non-gory and 16+ friendly. They break into parts and sparks.
- **Format:** waves get harder; every few waves a short break to reload and swap gear. Solo first, co-op with friends later.
- **Loadout:** pick from guns in your inventory (and later armor, explosives). Stats come from parts + rarity. Basic ammo is free at first; crafted ammo is better and later required for hard waves.
- **Rewards:** Cells, rare materials or blueprints by wave reached; an end-of-run card showing how each gun performed (damage dealt, accuracy) so players see what their build quality did.
- **Tech:** server-authoritative hits (client shows the shot, server checks line of sight + fire rate + ammo). Enemies use Roblox pathfinding, a small number of NPC types with data-driven stats, capped counts for console performance.

## Test range (proposal)
- In or next to the workshop: lanes with static and moving targets, a stats readout per shot group (damage, fire rate, spread, handling), and a comparison with the previous gun.
- Shares the shooting, ammo and hit code with wave defense.
- Later, a **display room** item can link a mounted gun to "test it" on the range.

## Prerequisites
1. Assembly Bench and a first complete fictional gun (Mk1 sidearm) — you need something to shoot.
2. A weapon framework: equip, fire, reload, recoil, hit check, stats from the item's parts.

## Open questions
- Arena on the same map, or a separate place players teleport to?
- Solo only at launch, or co-op from day one?
- Do guns wear out (durability) or are they permanent?

Related: [[AI & Game Workspace/Game Design/Products Catalog]] · [[AI & Game Workspace/Game Design/Game Direction]] · [[AI & Game Workspace/Game Design/Roadmap]]
