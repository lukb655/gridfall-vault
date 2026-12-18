---
title: Rework Plan
date: 2026-12-18
tags: [plan, rework]
---
# Rework Plan — make it playable

Luke (2026-12-18): the game is "severely unplayable", too complex, old-looking, and the tutorial gets skipped. Goal: **super simple to play, lots of content, modern look and feel.** Keep machining (it's the fun part) and cut everything around it. One game, not two.

Research behind this: [[AI & Game Workspace/AI Research & Training/Rework Research — Gun Feel, Building, UI (2026-12)]]. Roadmap: Phase R.

## Chat 1 — the build path (locked, Luke 2026-12-18)
1. **Three stations to a first gun: Mill → Lathe → Bench.**
   - **Mill** cuts the receiver, stock and grip. **Drilling is part of the receiver drawing** (the mill's output is the finished, drilled receiver). The Drill Press leaves the first-gun path.
   - **Lathe** turns the barrel.
   - **Bench** assembles, fits attachments and paints.
   - **Raw blanks are bought ready to cut** (Metal Billet, Round Stock, Polymer / Hardwood). No smelting needed.
2. **Machines leaving the path become later shop upgrades:** Generator / power, E-Forge (cheaper blanks from scrap), FDM Printer (print your own magazines / attachments), upgrade chips (machine perks), Drill Press. Built code is kept and returns as shop expansion.
3. **Starter parts:** a new player gets a ready-made stock, grip and magazine. **The first own gun needs only a cut receiver + a turned barrel (~5 min).** Cutting your own stock and grip is the next goal.
4. **Pre-placed machines:** a new player's garage already has the Mill, Lathe and Bench. Buying and placing machines comes back with shop expansion.

**Follow-ups (Luke 2026-12-18):**
5. **The Terminal stays a station** you walk to for buying (Market, blanks, attachments). Its screens get reworked to be easier to use and find things (chat 4, UI).
6. **Power stays and is part of the opening:** the garage has **solar panels on the roof**, broken at the start. One of the first things a player does is **fix them** to get a little power for the machines.
   - Order: join → **fix the solar panels** → cut the receiver → turn the barrel → **first own gun fired** → **the power system breaks** → fix it again → cut your own stock and grip.
   - **Fixing is a short hands-on minigame** (20–40 s on the roof: swap a cracked panel, reconnect wires) with good sounds, the same feel as the cleaning idea. No purchase needed.
   - The Generator stays a later upgrade for more power.

## Chat 2 — gun feel (locked, Luke 2026-12-18)
1. **First person always**: walking, in the shop and in fights. Third person is gone for the local player; others still see your body and third-person gun. Machines keep their own close-up camera views.
2. **Realism "in between"**: **one-press animated reload** (replaces the staged mag out → in → bolt), **jams only on worn guns**, **keep Siege-style lean**, keep flying bullets with drop, AUTO / SEMI switch stays. Not a sim, better than plain Roblox.
3. **Arms**: fixed shop gloves, **sleeves tinted to the player's shirt colour**.
4. **Feel features (all four in):**
   - **Bob, sway and tilt**: bob when walking / running (stronger running, none standing), sway on turning, slight tilt on strafing. Springs, scaled by deltaTime.
   - **Punchy recoil + sounds**: camera kick plus a separate gun kick with recovery to centre (fixed base pattern + a little randomness), layered shot sounds, shell casings, a hit tick.
   - **Inspect + idle**: an inspect key turns the gun to show off your custom parts; small idle fidgets.
   - **Movement**: gun-down sprint, a short slide, crouch.
5. Tech direction (research §3): a viewmodel (arms + gun copy) under the camera, aim-down-sights as a fast lerp between idle and aim offsets (~0.15–0.25 s), wall-clip fix by sliding the viewmodel back, server keeps ammo, damage and fire rate. Gun stats (recoil, handling, sway, aim time, weight) keep driving the numbers.

## Chats still to run
3. Attachments — slot list, first 10–15 attachments, unlock rules.
4. UI look — keep or replace Stencil Plate; 3–5 reference screenshots.
5. Tutorial — Merv's first 2 minutes beat by beat (short lines, arrows, first fun < 1 min).
6. Cleaning / maintenance minigame — in or parked.
7. What waits for modeling.
