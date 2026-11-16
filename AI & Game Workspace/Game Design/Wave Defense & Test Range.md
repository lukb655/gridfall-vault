---
title: Wave Defense & Test Range
date: 2026-10-18
tags: [design, combat, pve]
aliases: [Wave defense, Test range, PvE]
---

# Wave Defense & Test Range

> [!important] Rewritten 2026-11-15 (chunk F1) — read this first
> **§ Weapon spec** below is the current design for holding and firing the Mk1 rifle (Roadmap Phase 2). Lines marked **locked** are Luke's answers; every number is *TBD, tuned at Gate 2*. Wave defense further down is still a later-phase proposal. Combat rules: [[AI & Game Workspace/Game Design/Decisions Log]] → Combat.

## Locked (Luke)
- PvE first; PvP only when both players opt in (2026-10-22). Until then bullets pass through other players.
- Shoot anywhere you have ammo; raids, then a firing range room, then wave defense (2026-10-22).
- Players use the guns (and later ammo, armor, explosives) they manufactured.
- **Guns wear out** with 4 durability states: **Pristine → Worn → Damaged → Broken**, colour **plus** the word (2026-10-18). Wear comes **only from firing**.
- **Ammo is bought with Cells** first; ammo crafting comes later (2026-10-18).
- Wave defense is a **teleport**, co-op allowed (2026-10-18).
- **F1, 2026-11-15:** third person while walking, **first person when aiming** · the Mk1 has **AUTO and SEMI with a switch** · **barrel, receiver and fire-control module wear; grip, stock and magazine never wear** (wood / plastic) · the **magazine sets magazine size** (a stat and a look, by Print File) · proof score = **70 % build, 30 % aim**.

# Weapon spec (F1)

ELI5: the rifle you built is a list of six numbers. This section says what each number does when you pull the trigger, so a careful build feels steadier, tighter and longer-lived than a sloppy one.

## 1. Holding and controls
Controller first; every binding below is a *proposal* until F4a / F5 check it against the HUD's existing buttons.

| Action | Gamepad | Keyboard / mouse | Touch |
|---|---|---|---|
| Pick a hotbar slot (equip / put away) | **RB** or **D-pad Down** = next filled slot, then empty hands · **LB** = the one before (added 2026-11-16) (built F4a: Up / Left / Right are the backpack, menu and power) | 1–4 | tap the slot |
| Aim (hold) | LT | right mouse | AIM button (hold) |
| Fire | RT | left mouse | FIRE button |
| Reload · clear a jam | X | R | RELOAD button |
| Switch AUTO / SEMI | **B** (built F5a: free while walking; D-pad Up is the backpack) | V | MODE button, or tap the mode word |

- **Equip:** the rifle is a Roblox Tool built from `PartModel.build(entry)` (F4a). Drawing it takes the equip time from Handling (§3); you cannot fire until it ends.
- **Camera (locked):** third person over the shoulder while walking. **Hold aim → first person** down the rifle after the aim-in time; release → back to third person. The same held model is what you see in first person; no separate "viewmodel" art until Phase 5. A plain dot crosshair, nothing styled.
- **Hip fire** (not aiming) is allowed: spread × 2.5, no sway.
- **Fire modes (locked):** **AUTO** — hold to fire at 600 rounds / min. **SEMI** — one round per pull, at most 360 / min. The HUD shows the word. The mode is not saved; a rifle is drawn in AUTO.
- **HUD while a rifle is held (HudKit, no styling):** rounds in magazine / rounds carried · AUTO or SEMI · durability word + colour · JAMMED when jammed.

## 2. Base Mk1 numbers (*TBD*)
- Hitscan (the shot lands at once), range 300 studs, no bullet drop.
- Magazine size comes from the magazine part: **Mk1 Magazine = 20 rounds**. Other Print Files give other sizes (CC1 lists them, e.g. a 30-round one that reloads slower).
- Damage 20 a hit, critical × 2. Nothing has health until drones exist, so Phase 2 only uses "hit" and "critical".

## 3. What each stat does when you shoot
Stats are the six 0–100 numbers from `AssemblyRules.rifleStats` (K1 table, [[AI & Game Workspace/Game Design/First Gun Spec]]). Each value below slides in a straight line from the **stat 0** end to the **stat 100** end. The per-rarity bases stay **Common 40 · Uncommon 55 · Rare 70 · Epic 85 · Legendary 100** (locked F1).

| Stat (part) | What you feel | At 0 | At 100 |
|---|---|---|---|
| **Accuracy** (barrel) | Spread: half-angle of the cone the first shot lands in, aimed | 2.0° | 0.2° |
| **Spread growth** (barrel finish) | Extra spread added by each shot in a burst | +0.30° | +0.05° |
| **Recoil** (stock) | How far each shot kicks the camera up (sideways: random, up to 40 % of that) | 1.6° | 0.4° |
| **Handling** (grip) | Aim-in time · sway circle while aimed · equip time | 0.45 s · 0.6° · 0.9 s | 0.15 s · 0.1° · 0.4 s |
| **Reload** (magazine quality) | Reload time | 3.2 s | 1.6 s |
| **Reliability** (drilled receiver) | Wear speed multiplier · jam chance per shot when Damaged | × 1.5 · 4 % | × 0.5 · 1 % |

- **Burst spread:** grown spread is capped at +3.0° and shrinks back at 6° / s once you stop firing for 0.15 s. So SEMI at a calm pace stays tight and AUTO shows the barrel's finish — that is the reason for the switch.
- **Recoil and sway move the camera** (the player fights them); **spread is rolled by the server** per shot. Half the kick settles back by itself.
- **Weight** ([[AI & Game Workspace/Game Design/Custom-Cut Parts]] §4): up to ± 10 on Recoil and Handling at the heavy and light ends. `WeaponRules` takes a weight input now and treats "no weight" as neutral, so Phase 2b adds no rework.
- **Magazine:** its quality drives reload time (K1, unchanged); its Print File drives size and look (Luke 2026-11-15). It never wears.

## 4. Durability and wear (locked: 4 states, wear only from firing)
- **Three parts wear: barrel, drilled receiver, fire-control module** (Luke 2026-11-15). Grip, stock and magazine stay at wear 0 for ever.
- Each shot fired adds wear × the Reliability multiplier (§3). *TBD per shot:* **barrel 0.10 · module 0.06 · receiver 0.03**. A Common rifle's barrel is Worn after about 11 magazines and Broken after about 41; a Legendary one lasts over twice as long.
- Nothing else adds wear: not reloading, not dying, not time.
- Rifle durability = the **worst** of the three wears:

| State | Wear | Colour | Effect |
|---|---|---|---|
| **Pristine** | under 25 | green | full stats |
| **Worn** | 25–59 | yellow | Accuracy and Spread growth count 10 % lower |
| **Damaged** | 60–89 | orange | they count 25 % lower, and the rifle can **jam** |
| **Broken** | 90 + | red | cannot fire until repaired |

- **Jam:** the trigger does nothing and the HUD says JAMMED. Press reload to clear it (1 s); that round is lost.
- **Repair** = swap the worn part at the Assembly Bench ([[AI & Game Workspace/Game Design/First Gun Spec]] § Repair). Because the receiver now wears, **the receiver can be swapped too** (the other five parts stay on the cradle and keep their fits). A worn module is replaced with a new bought one, so the module is a steady Cells cost.

## 5. Ammo
- **Until F8, reloading is free** (built F5a): `WeaponConfig.ammoItem` is empty, the HUD shows `--` for rounds carried. F8 sets the item id and reloads start taking rounds.
- One item, **Rifle Rounds** (saved id set in F8), a stack, flagged `holdable`. Market: a box of 20 for 20 Cells (*TBD*).
- Reload fills the magazine from the stack; rounds already in the magazine are kept. The rifle entry saves `ammo` (rounds in the magazine; missing = 0, so no migration).
- The server owns both counts. Crafted ammo is a later chunk.

## 6. The proof run
- **Where:** the proof plate at the end of the proving yard lane (Y1), 60 studs from the firing line. The plate has three rings: **centre** (its weak point), **inner**, **outer**.
- **Start:** use the plate's stand with a full magazine and a rifle that is not Broken. The server counts that magazine's shots. It ends when the magazine is empty, after 60 s, or if you leave the lane or put the rifle away (then no stamp, the rounds are spent).
- **Score 0–100 = build (0–70) + aim (0–30)** (locked 70 / 30):
  - **Build** = 70 × the weighted average of the stats ÷ 100: Accuracy × 3, Spread growth × 2, Reliability × 2, Recoil × 1, Handling × 1, Reload × 1. Uses the stats as they are now, wear penalty included.
  - **Aim** = 30 × points ÷ most possible points. Centre 3, inner 2, outer 1, miss 0; most possible = 3 × magazine size, so a bigger magazine is no advantage.
- **Stamp:** an `ItemHistory` step on the rifle, `{ machine = "ProofPlate", kind = "proof", score }`, shown as a PROOF row on the stat card.
- **Proof again** any time for the price of a magazine; the newest stamp is the one that counts. The pay bonus counts only if PROOF comes **after** the last REPAIR row (confirmed).
- **Pay bonus (F7, *TBD*):** rifle work orders pay × (1 + 0.25 × score ÷ 100).

## 7. Criticals and weak points
- A prop can carry a **weak point** (a marked part: the bottle's neck, the sign's bolt, the plate's centre). A hit there is a **critical**: a bigger reaction now, × 2 damage and score later.
- Any rifle can crit; a tighter rifle simply lands there more often.
- The hit score with streak multipliers (Decisions Log → Combat) is **not built in Phase 2**; only hit / critical and the proof points are.

## 8. Server checks (F5)
*Built F5a (`Server/WeaponService`).* A **jam** is rolled before the shot leaves: a jammed pull fires nothing and adds no wear; clearing it takes the round. The streak and hit mark are drawn when the server answers (so they always match where the bullet really went); the shooter's rounds count comes from the server too. A part with the attribute `WeakPoint = true` is a critical. F5a shots are all from the hip; F5b tells the server when you aim.

The client draws the shot at once; the server decides it. For each fire request it checks: the player holds that rifle and owns it · it is not Broken, jammed, reloading or still being drawn · a round is in the magazine · the time since the last shot fits the mode's rate (small allowance for lag) · the start point is within 8 studs of the character's head · the direction is a real unit vector. It then rolls the spread itself, ray-casts for line of sight, takes the round, adds wear, rolls a jam, and tells clients what was hit. Players are skipped by the ray (PvP is a later chunk). Reload, mode switch and proof start are checked the same way (ownership, state, cooldown).

## 9. What F3 needs from this page
`WeaponRules` (pure, tested): stats + wear + weight → spread, growth, recoil, sway, aim-in, equip and reload times · spread after N shots and recovery · fire interval per mode · wear per shot and the durability state · jam roll · magazine size from the magazine item · proof build score, aim score and total. All numbers in one `WeaponConfig` data table.

---

# Realistic gunplay (*proposal*, Luke 2026-11-16 — parked until its S chunk)
Luke wants the shooting to feel like Phantom Forces and realistic weapon sims, not an arcade prototype. Possible in Roblox; it is detail work on top of F5a / F5b, in this order:
1. **S chunk (Luke present):** bullets with travel time and drop or keep hitscan · reload stages and what interrupts them · what the inspect / attachment menu shows · which parts move.
2. **Working models (Blender):** each Mk1 part as its own mesh with pivots (bolt, magazine, charging handle, trigger), plus first-person arms. The code-built blocks cannot be animated convincingly.
3. **Viewmodel rig:** the rifle + arms drawn in front of the camera, driven by springs (sway, bob, recoil) — the standard way these games do it.
4. **Animations:** draw, fire cycle (bolt, casing), staged reload (magazine out → in → bolt; each stage is a server step, so swapping away mid-reload keeps the stage reached), jam clear, inspect.
5. **Bullets and impacts:** a fast faint tracer, impact dust / marks by material, muzzle flash, sounds (L5).
The server checks from F5a stay as they are; with travelling bullets the server would simulate the flight in place of one ray.

# Later phases

## Wave defense (proposal)
- **Where (locked):** players teleport to an arena — first a walled-off area of the same map (simplest; inventory and saves just work); move it to a **separate place** with `TeleportService` if performance or enemy counts need it. Either way nobody's workshop can be damaged. ELI5: like stepping through a door to the shooting arena; if the arena gets too busy for one server, it becomes its own server you're sent to.
- **Enemies:** MERIDIAN's grid drones and scavenger bots — machines, not people (the same drones raid plots). Fits the Brownout setting, keeps it non-gory and 16+ friendly. They break into parts and sparks.
- **Format:** waves get harder; every few waves a short break to reload and swap gear. **Multiplayer co-op** (locked): *proposal* — party of up to 4 from the same server joins the arena together, enemy count and health scale with party size, solo still allowed.
- **Merv comes along** (locked 2026-10-19: his upgrades include weapons). *Proposal:* he supports (stun zap, light gun, shield pulse); your guns do the main damage. Knocked down, never destroyed.
- **Loadout:** pick from guns in your inventory (and later armor, explosives). Stats come from parts + rarity. Ammo: **buy it with Cells** from the start, or make your own once the ammo line exists (soon after the first gun); *proposal:* crafted ammo is better.
- **Rewards:** Cells, rare materials or blueprints by wave reached; an end-of-run card showing how each gun performed (damage dealt, accuracy) so players see what their build quality did.
- **Tech:** server-authoritative hits (client shows the shot, server checks line of sight + fire rate + ammo). Enemies use Roblox pathfinding, a small number of NPC types with data-driven stats, capped counts for console performance.

## Test range (proposal)
- In or next to the workshop: lanes with static and moving targets, a stats readout per shot group, and a comparison with the previous gun. Shares the shooting, ammo and hit code above.
- Later, a **display room** item can link a mounted gun to "test it" on the range.

## Open questions
- Party size for wave defense, and whether strangers can matchmake or only friends / same server?
- Does a worn module change anything besides durability (for example the fire rate)? Not in Phase 2.

Related: [[AI & Game Workspace/Game Design/Products Catalog]] · [[AI & Game Workspace/Game Design/Game Direction]] · [[AI & Game Workspace/Game Design/Roadmap]]
