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
- Shoot anywhere you have ammo; home raids after the first finished faction job (2026-12-23), then a firing range room, then wave defense (2026-10-22).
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
- **Camera: replaced 2026-11-16 by § W3 (rifle drawn = first person with a viewmodel).** *Old rule:* third person over the shoulder while walking. **Hold aim → first person** down the rifle after the aim-in time; release → back to third person. The same held model is what you see in first person; no separate "viewmodel" art until Phase 5. A plain dot crosshair, nothing styled.
- **Hip fire** (not aiming) is allowed: spread × 9 (2026-12-27, was × 2.5: the hip is as wide as before, only aiming got tighter), no sway.
- **Fire modes (locked):** **AUTO** — hold to fire at 600 rounds / min. **SEMI** — one round per pull, at most 360 / min. The HUD shows the word. The mode is not saved; a rifle is drawn in AUTO.
- **HUD while a rifle is held (HudKit, no styling):** rounds in magazine / rounds carried · AUTO or SEMI · durability word + colour · JAMMED when jammed.

## 2. Base Mk1 numbers (*TBD*)
- **Replaced 2026-11-16 by § W1 (bullets fly).** *Old rule (gone since F5c):* hitscan (the shot lands at once), range 300 studs, no bullet drop.
- Magazine size comes from the magazine part: **Mk1 Magazine = 20 rounds**. Other Print Files give other sizes (CC1 lists them, e.g. a 30-round one that reloads slower).
- Damage 20 a hit, critical × 2 (the round size will set this, §3b). The scavenger drone (Z2a, 2026-12-22) is the first thing with health: 120; numbers in `DroneConfig`.

## 3. What each stat does when you shoot
Stats are the six 0–100 numbers from `AssemblyRules.rifleStats` (K1 table, [[AI & Game Workspace/Game Design/First Gun Spec]]). Each value below slides in a straight line from the **stat 0** end to the **stat 100** end. The per-rarity bases stay **Common 40 · Uncommon 55 · Rare 70 · Epic 85 · Legendary 100** (locked F1).

| Stat (part) | What you feel | At 0 | At 100 |
|---|---|---|---|
| **Accuracy** (barrel) | Spread: half-angle of the cone the first shot lands in, aimed (2026-12-27; was 2.0° / 0.2°) | 0.6° | 0.05° |
| **Spread growth** (barrel finish) | Extra spread added by each shot in a burst (2026-12-27; was +0.30° / +0.05°) | +0.08° | +0.015° |
| **Recoil** (stock) | How far each shot kicks the camera up (sideways: random, up to 40 % of that) | 1.6° | 0.4° |
| **Handling** (grip) | Aim-in time · sway circle while aimed · equip time | 0.45 s · 0.6° · 0.9 s | 0.15 s · 0.1° · 0.4 s |
| **Reload** (magazine quality) | Reload time | 3.2 s | 1.6 s |
| **Reliability** (drilled receiver) | Wear speed multiplier · jam chance per shot when Damaged | × 1.5 · 4 % | × 0.5 · 1 % |

- **Burst spread:** grown spread is capped at +0.8° and shrinks back at 1.6° / s (2026-12-27; was 3.0° and 6° / s) once you stop firing for 0.15 s. So SEMI at a calm pace stays tight and AUTO shows the barrel's finish — that is the reason for the switch.
- **Recoil and sway move the camera** (the player fights them); **spread is rolled by the server** per shot. Half the kick settles back by itself.
- **Weight** ([[AI & Game Workspace/Game Design/Custom-Cut Parts]] §4): up to ± 10 on Recoil and Handling at the heavy and light ends. `WeaponRules` takes a weight input now and treats "no weight" as neutral, so Phase 2b adds no rework.
- **Magazine:** its quality drives reload time (K1, unchanged); its Print File drives size and look (Luke 2026-11-15). It never wears.

## 3b. Weapon stats v2 (DS2, designed with Luke 2026-12-23) — not built yet
§3 is what the game does today. This is where it goes next.

**Locked by Luke**
- **The round sets the damage, not the gun.** Every gun firing the same round hits equally hard, Common or Legendary. A better gun wins by landing more hits, kicking less, handling and reloading faster and lasting longer. (Replaces the Power stat from earlier the same day.)
- **A great gun clears a fight about 2 times faster** than a bad one with the same player. A good shot with a basic gun can still win.
- **Damage drops with distance:** full up to a set distance, then slowly down to half.
- **Barrel length is a slider**, picked **before** you cut the Round Stock, with a shortest and a longest. Longer = more accurate, more range, more weight; shorter = the opposite. (LP2g)
- **Three made-up round sizes:** **Light, Standard, Heavy.** Heavy hits hardest but kicks more, holds fewer rounds and costs more CELL$; Light is the opposite.
- **The receiver you mill decides the gun's style and its round size.** A new receiver drawing = a new kind of gun.
- **New styles:** long-range rifle, scatter gun, pistol. **All three come before launch** (Luke 2026-12-25; was only the long-range rifle).
- **Armored enemies** take less from body hits and full damage on weak points. Any gun can win with good aim.
- **Every stat counts on a bot's gun** (table below).

**What each stat means for a bot** (*proposal* for the exact effects)

| Stat | On a bot |
|---|---|
| Accuracy, Reload, Reliability | The same as for you |
| Spread growth + Recoil | How wide its burst gets |
| Handling | How fast it turns to a new target and starts firing |

**Starting numbers** (*proposals, all TBD until played*)
- **The gap is a bit too big at range today.** A rough simulation (bursts, a drone-sized target, 30 to 100 studs) puts a full Legendary rifle at about 2 to 3.5 times a full Common one. Making the bad end a little better brings it to about 1.5 to 2.3 times, 1.9 on average:

| At stat 0 | Spread | Growth a shot | Recoil | Reload |
|---|---|---|---|---|
| Today | 2.0° | 0.30° | 1.6° | 3.2 s |
| New | 1.4° | 0.20° | 1.2° | 2.8 s |

  Stat 100 stays as it is. The simulation ignores movement, cover and weak points, so check it in play.
- **Distance:** full damage to 60 / 100 / 150 studs for the shortest / middle / longest barrel, half at twice that.
- **Slider:** today's barrel is the middle, so barrels already saved keep their stats. It snaps to the Lathe's slices. One Round Stock at any length; a longer one just takes longer to cut.
- **Damage a hit:** Light 15 · Standard 20 (the Mk1, as today) · Heavy 45, one shot at a time with a small magazine. Weak points still double it.
- **Armor** halves body hits.

**For the build**
- Damage moves from one number in `WeaponConfig` to a row per round size, so old rifles need no save change. Barrel length is a new optional field; missing = the middle.
- The barrel's fixed 2.4-stud space (`PartFit.ENVELOPE`) has to follow the length; muzzle attachments already sit at the barrel's end.
- Order: (1) damage per round size + the new gap + distance, (2) barrel slider, (3) armor with the first armored enemy, (4) Heavy rounds with the long-range rifle.

ELI5: the bullet decides how hard it hits, and the gun decides how often you land it. Long barrels reach far but are heavy, big rounds hit hard but run out fast, and tough robots have soft spots to aim at.

## 4. Durability and wear (locked: 4 states, wear only from firing)
- **Two parts wear: barrel and drilled receiver** (was three with the fire-control module, retired 2026-12-16; the receiver took its wear). Grip, stock and magazine stay at wear 0 for ever.
- Each shot fired adds wear × the Reliability multiplier (§3). *TBD per shot:* **barrel 0.10 · receiver 0.09** (was module 0.06 + receiver 0.03). A Common rifle's barrel is Worn after about 11 magazines and Broken after about 41; a Legendary one lasts over twice as long.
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
- **Built (F8a, 2026-12-15):** id `RifleRounds`; each round is one backpack entry (the inventory has no counted stacks), 100 to a slot; not sold back. The box of 20 for 20 Cells is still *TBD* (U5).

## 6. The proof run

> **The range moves (Luke 2026-12-24):** the proving yard leaves the map centre and becomes the shooting range at the 23rd Regiment's base (Phase Z). At home you test a gun on scarecrows, bottles or the air (Roadmap ART3c). The yard stays until then. The scavenger drone flies beside the yard's lane today, so it needs a new spot in the same chunk.

> **Removed (Luke 2026-12-15) — RW4.** No proof plate run, no proof stamp, no proof pay bonus. A rifle's stats are set by its machined parts the moment it is assembled. Saved PROOF history steps stay in the save but have no effect and are hidden on the stat card. The plate stays as a target.
> **Range rewards (Luke 2026-12-15): none for now.** The proving yard is only a place to test a rifle; its targets keep reacting to hits. Rewards may come back later.

- **Where:** the proof plate at the end of the proving yard lane (Y1), 60 studs from the firing line. The plate has three rings: **centre** (its weak point), **inner**, **outer**.
- **Start:** use the plate's stand with a full magazine and a rifle that is not Broken. The server counts that magazine's shots. It ends when the magazine is empty, after 60 s, or if you leave the lane or put the rifle away (then no stamp, the rounds are spent).
- **Score 0–100 = build (0–70) + aim (0–30)** (locked 70 / 30):
  - **Build** = 70 × the weighted average of the stats ÷ 100: Accuracy × 3, Spread growth × 2, Reliability × 2, Recoil × 1, Handling × 1, Reload × 1. Uses the stats as they are now, wear penalty included.
  - **Aim** = 30 × points ÷ most possible points. Centre 3, inner 2, outer 1, miss 0; most possible = 3 × magazine size, so a bigger magazine is no advantage.
- **Stamp:** an `ItemHistory` step on the rifle, `{ machine = "ProofPlate", kind = "proof", score }`, shown as a PROOF row on the stat card.
- **Proof again** any time for the price of a magazine; the newest stamp is the one that counts. The pay bonus counts only if PROOF comes **after** the last REPAIR row (confirmed).
- **Pay bonus (F7, *TBD*):** rifle work orders pay × (1 + 0.25 × score ÷ 100). Built 2026-12-15: work orders only (story contracts pay as listed), on top of the rarity multiplier.
- **Built (F7, 2026-12-15):** the stand's prompt is hold **E / controller Y** (X reloads, B switches mode). "On the lane" = the lane floor behind the firing line (a toe over it is fine). A run that times out still stamps; unfired rounds are misses. A proof straight after another proof **replaces** it, so re-proofing never pushes build steps out of the 12-step history.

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

# Weapon feel (design session, locked 2026-11-16, Luke)
Luke wants the shooting to feel like Phantom Forces and realistic weapon sims. These four answers **replace** the matching lines in §1, §2 and §5 above. Every number is a starting value (*TBD*). Everything is built plain first (blocks, no animation art); models, the rig's arms, animations, effects and sounds are Phase 5.

## W1. Bullets fly (replaces "hitscan", §2) — chunk F5c (built 2026-11-16)
- **Changed 2026-12-27 (Luke: "they need to travel faster and hit where you're aiming", like Phantom Forces).** The numbers and the "show" line below are the old ones, kept for raiders' bullets only:
  - Your bullet: **2500 studs / s**, falls at 100 studs / s², lives 0.5 s. 100 studs takes 0.04 s and drops 0.08 studs; 300 takes 0.12 s and drops 0.7. (Claude's numbers, *TBD*; Phantom Forces' own were not found.)
  - **Your screen draws your bullet the moment you pull the trigger**, from the barrel to the point you aim at. It used to wait for the server and start from where you had moved to. The server gives each shot's random spread a seed your screen shares, so both fly the same line; the server still decides every hit.
  - **Lag no longer eats shots:** the server holds the fire rate over the whole burst (0.12 s of slack) instead of refusing a shot that arrives a few milliseconds early.
  - Aimed, the gun swings less when you walk and turn. The Red Dot still rides on the gun.
  - Raiders' bullets keep 600 studs / s, so the camps are as hard as before from their side.
- A bullet leaves the muzzle at **600 studs / s** and falls at **30 studs / s²** (about 0.1 s and no visible drop at the 60-stud proof plate; 0.5 s and about 4 studs of drop at 300). It lives **1 s** (600 studs), then is gone.
- The **server flies every bullet** (a short ray each step along the arc) and decides the hit. It still rolls the spread itself. All F5a checks stay.
- The server tells every client the launch point and velocity at once; each client flies the same bullet for show (a small fast streak, not the yellow line), then the server's hit report places the mark.
- Bullets still pass through players until PvP (F10).

## W2. Staged reload (replaces "reload fills the magazine", §5) — chunk F5d (built 2026-11-16; sprint interrupts from F5e)
- Three stages, shares of the Reload stat's time: **magazine out 30 % → magazine in 45 % → bolt 25 %**.
- Each stage is a server step. **Put the rifle away or open a menu mid-reload and the stage reached is kept**; reload again and it carries on from there. **You can reload while sprinting** (Luke 2026-12-27; a sprint used to stop it). Kept per rifle while you are in the game; leaving the game puts the magazine back as it was.
- **A round still in the chamber skips the bolt stage** (reload before you run dry = 25 % faster). The magazine does not hold an extra round for it.
- Rounds move at "magazine in": the magazine is topped up from the stack, rounds already in it are kept (unchanged from §5). While the magazine is out the rifle can fire only the chambered round.
- A jam is cleared with the bolt stage alone (the 1 s clear is replaced by the bolt time).
- HUD: the note shows the stage (MAG OUT / MAG IN / BOLT).

## W3. First person with a viewmodel (replaces "Camera", §1) — chunk F5b
- **Changed 2026-12-18 (Luke, R2): first person always.** The rest of this line is the old rule: *Rifle drawn = third person over the right shoulder (RW7, 2026-12-16; was first person).* The character faces where the camera looks; hip fire goes from the muzzle to the point under the dot. **Aim or inspect = first person** with the viewmodel below; lean works only there. Empty hands = the normal third-person camera. Menus and machine views give the normal camera and cursor back.
- You see a **viewmodel**: a copy of your rifle (the same six parts) drawn in front of the camera, only on your screen. Other players see your character holding the rifle as before. Arms come in Phase 5.
- **Aim (hold LT / right mouse / AIM):** the rifle moves from the hip position to the sight line over the aim-in time, the view zooms a little, and the tight spread counts. A fitted optic is lined up with the middle of the screen: the Red Dot shows a red dot in its window, the 2x and 4x are looked through the real 3D scope on the gun, which comes to your eye and lags and kicks with the gun; the gun never disappears and there is no drawn scope view (2026-12-30). The server is told when you start aiming and only gives the tight spread once the aim-in time has passed.
- **Recoil** kicks the camera (and the viewmodel) per shot; half settles back. *Since 2026-12-27 (Luke) the rifle itself jumps back, up and sideways and the view shakes, less when aimed or with a better Recoil stat; the shot still goes where the sights point. Fire at the muzzle, sparks and dust on walls (`ShotFx`, `WeaponConfig.feel`).* **Sway** drifts the aim in a small circle while aimed. Drawing the rifle raises it into view over the equip time; reloading dips it.

## W4. Handling actions — chunk F5e (built 2026-11-16, plain; only while a rifle is out; bindings as built, remapped 2026-12-19: sprint Shift / left-stick click, crouch C / **B** (crouch while sprinting = slide), AUTO / SEMI V / **tap D-pad Down**, lean **hold LB / RB (Q / E) while aiming** — see the Lean row; inspect hold T / **hold D-pad Down**)
| Action | Effect (*TBD*) | Keyboard | Gamepad |
|---|---|---|---|
| **Sprint** | faster walk; the rifle lowers, **no firing or aiming** (reloading works); 0.25 s to raise it again | hold Shift | click left stick |
| **Crouch** | sway and recoil × 0.75; slower walk | C | B |
| **Lean** (Luke 2026-11-16, like Rainbow Six Siege) | view and rifle tilt and shift about 1.5 studs to that side. **Hold to lean, only while aiming (Luke 2026-12-19):** hold the side's button to lean; let it go, or stop aiming, and you stand upright. Sprinting or putting the rifle away stands you up. | Q / E while aiming (E is the machine prompt otherwise) | **LB / RB while aiming** (they switch hotbar slots otherwise) |
| **Inspect** | the rifle turns over in view so you can see the parts; later opens the weapon / attachment menu | hold T | hold D-pad Down (a tap switches AUTO / SEMI) |

## W5. Phase 5 (parked: Roadmap → Parking lot)
Working models (each Mk1 part its own mesh with pivots: bolt, magazine, charging handle, trigger; first-person arms — Blender), animations for every action above, casings, muzzle flash, impact dust and marks by material, sounds (L5), the weapon / attachment menu.

# The first fight (FT1, designed with Luke 2026-12-25) — health (FT2), one raider (FT3) and the grey yard (FT4) built

**Locked by Luke**
- **Feel:** Phantom Forces and Rivals.
- **You are tougher than a raider.** Raiders drop fast; you get time to react.
- **Armor helps you survive.** You make a piece once and keep it; it protects you for as long as you wear it.
- **Armor varies wildly:** how well you cut it, its rarity, its weight and its material all count.
- **Restoring armor** happens at the Bench with the cleaning feature.
- **Vests come in tiers** and do two things only: let you wear armor, and give you more hotbar slots. **No vest = 1 hotbar slot.**
- **Health comes back by itself, and healing items exist too.**

**Starting numbers** (Claude's, Luke picked this option; all TBD until played)

| | |
|---|---|
| Raider | 60 health: 3 body hits or 2 headshots with Standard rounds, under half a second if all land (was 100, then 80; Luke 2026-12-27) |
| You, no armor | Standing in the open with two of them shooting: about 4.6 seconds at 25 studs, 8 at 40 (easy raid, 2026-12-27) |
| Health coming back | Starts after about 5 seconds without being hit |
| Moving | Raiders miss more while you sprint or slide |
| Group | 3 waves of 3, 4 and 5 raiders, a whole wave at once (Luke 2026-12-26). Some hold you from further off, every second one comes round the side; only two shoot at you at the same moment (Claude's) |

*Built in FT2 (2026-12-25): your health, healing by itself, going down and coming home. If nothing else has room, what you held goes in the backpack even over its limit, so nothing is ever lost.*

*Built in FT3 (2026-12-26): one raider, only from the Dev panel. His rounds do half your damage (10, 15 on the head; Luke 2026-12-27: the waves could not be won at 20 and 40), and he fires in bursts and aims worse. Numbers: `RaiderConfig`. Luke's first fight: he works and is scary, but hit too much and too fast, so he now shoots slower and wider, and has a health bar over his head.*

*Built in FT4 (2026-12-26): the first grey yard, 90 x 90 studs of plain walls at the raider camp nearest garage 6, no armor. Luke's first try with one raider: not fun, too easy, stupid around walls. Rebuilt the same day with 3 waves and smarter raiders: 5 s between waves, all over again 15 s after the last. His aim and his health (80 then, 60 since 2026-12-27) stayed the same, because he was called too accurate before; more raiders and better moves make it harder. Numbers: `YardConfig`, `RaiderConfig`.*

*Raiders drop rounds (Luke 2026-12-27): 1 to 20, every number as likely, in an ammo can where he fell. Walk over it and they are in your backpack; the first player there gets them; it lies there 2 minutes. Numbers: `RaiderConfig.drop`.*

### Raid difficulty (Luke 2026-12-27)
Luke played two versions of the yard. The easy one is a good first raid that keeps players hooked; the hard one could not be won yet, but was **really fun as a reason to keep building better guns**. A Legendary rifle and attachments already make a clear difference. These are the two ends of the scale:

| | Easy end | Hard end (played 2026-12-26) |
|---|---|---|
| Raider's hit on you | 10, 15 on the head | **20, 40 on the head** |
| Raider's health | 60: 3 body hits or 2 headshots | **80: 4 body hits or 2 headshots** |
| Waves | 3, 4, 5 | 3, 4, 5 |
| Shooting at you at once | 2 | 2 |
| First shot after seeing you | 0.7 s | 0.7 s |
| Spread / burst / pause | 8 degrees / 2-3 shots / 0.9-1.4 s | the same |

The complete hard settings are in the game's git history at commit `24a84f7` (`RaiderConfig`, `YardConfig`).

**Locked by Luke (2026-12-27)**
- **Raids on your base** start at the easy end and climb with **Shop Rank** to the hard end.
- **Raider camps are random:** the danger (**LOW, MEDIUM or HIGH**), the loot and its rarity are rolled for the camp. **An indicator bubble floats over the camp, like the ones over the machines in the shop, and shows the danger and the loot rarity.** **Not based on the players or their Shop Rank** (Luke, later the same day; was: follows Shop Rank). Each step up in danger still means more and better loot.
- **The easy grey yard is not part of the main game.** It stays as the test place until the real camps are in.
- **Your first vest drops from a raider in the first raid on your base.** (Replaces the proposal "free after gun 1".)
- **Armor is a plate cut on the Mill,** no new machine. Hits wear it down, it never breaks for good, and cleaning it at the Bench restores it.
- **Clearing a camp unlocks a loot crate** with an attachment. Built first. It is the supply crate from home with trims in the loot's rarity colour; you lift the lid and take your own finds out by hand (Luke 2026-12-27). **Rounds and materials lie next to them, rolled for each player each time, not a fixed set; a rarer crate usually holds more, and polymer and wood are more likely in it, never certain** (Luke 2026-12-27; amounts in `CampConfig.supplies`, TBD).
- **The very first camp you clear always pays Rubies, at any danger; later camps drop them at random** (Luke 2026-12-27; not built, needs the safe and Rubies). No Lucky Bullet as a first reward, for a raid or a camp: it stays rare. Details: [[AI & Game Workspace/Game Design/Core Loop]] §3c.

*Proposals (Claude, not decided)*
- LOW = the easy end, HIGH = the hard end, MEDIUM halfway (15, 25 on the head, 70 health). *Built so in FT5 and FT6 (2026-12-27), numbers in `CampConfig`: three close camps, each level equally likely, 10 minutes to fill again.*
- A camp rolls a new danger each time it fills up again, never while someone is there. Everyone on the server sees the same word.
- The rarity is rolled together with the danger, so the bubble tells the truth: LOW one find, MEDIUM one, HIGH two. **Lowest loot per danger (Luke 2026-12-27): LOW Common or higher, MEDIUM Uncommon or higher, HIGH Rare or higher.** Chances (TBD): LOW 25 % Common, 65 % Uncommon, 10 % Rare; MEDIUM 60 % Uncommon, 35 % Rare, 5 % Epic; HIGH 40 % Rare, 40 % Epic, **20 % Legendary (Luke 2026-12-27; no other danger can drop it)**. **A Legendary crate has ONE Legendary attachment, the other is Epic (Luke 2026-12-27),** two different drone parts of the three instead of materials, and a very small chance (5 %, TBD) of a **Lucky Bullet**. **The bullet is an item: take it to the Lucky Wheel in the metal supplier's yard (own spot on the map) and pick one of four wheels:** Camos, Attachments (one, Epic or Legendary), Materials (20 of one, or 2 of every drone part) or CELL$ (500 to 5,000). 12 equal slices each, so the wheel shows the true odds; every slice wins; numbers TBD in `WheelConfig`. Camos: Arctic 5 of 12, Crimson 3, Toxic 3, Gold 1; ones you own are skipped until you have all four; looks only, Paint slot, never sold. **A spin is never sold, for Robux or CELL$, and it is a prize wheel, not a slot machine:** Roblox bans gambling and simulated gambling. Which attachment you get is rolled per player; a camp fills again after a while, so nobody farms the same one.
- *Built 2026-12-27 (RAID4):* a new player has **1 hotbar slot** until the first raid, then the basic vest's **2**. Before that everyone had 4.

*Crosshair and hit marker (Luke 2026-12-26, like Call of Duty or GTA): lines that show the real shot spread, gone while aiming; an X and rising notes when a shot lands (2026-12-27; the steel click was too like the gun) (white = hit, orange = weak point, red = down). On a controller, Roblox's own ring pointer is hidden while the gun is out (Luke 2026-12-26).*

*Proposals (Claude, not decided)*
- Guns feel like Phantom Forces, movement like Rivals. PvP stays opt-in.
- **Healing items work during a fight, the free healing only after it.** So an item buys you a second chance, and nobody has to carry one.
- The first grey yard (FT4) is tested without armor, then armor is added on top.
- Heavy metal soaks up more but slows you; light material is the opposite.
- **Vest tiers:** basic 2 slots (from the first base raid, Luke 2026-12-27), middle 3, top 4 (4 is today's hotbar). Better ones are Shop Rank unlocks.
- **Old saves** get the basic vest, and items in slots they lose stay in the backpack. *Built 2026-12-27; they get the first raid once as well.*

ELI5: your gun drops bad guys fast, you last a bit longer, and they win by ganging up on you, not by perfect aim.

# Red death areas and special parts (DS3, designed with Luke 2026-12-23) — not built yet

**Locked by Luke: the area**
- **Every monument gets a red area with a boss and survivors** (2026-12-24): factory first and easiest, datacenter among the hardest, power station hardest. [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]] § Map.
- **One great red area before the private alpha**: one place, one boss, all four abilities. More come later.
- **Entering:** a warning strip with signs and a pulsing red edge, where you can still turn back (the inside opens with Shop Rank, see the yard and the factory below); past it the red vignette stays on and the rules apply.
- **Guards:** tougher armored robots patrol it, and a **big boss robot** guards the best loot. The boss comes back after a while.
- **Rubies:** the boss **always drops one**; a few more are hidden around the area.

**Locked by Luke: the yard and the factory (2026-12-26)**
- **The outer yard is open to everyone.** Only drones and robots there, and maybe a few common crates.
- **The factory itself unlocks with Shop Rank.** That is where the boss, the best loot and the first big win are.
- *Proposals (Claude, for DS14):* it opens at rank 7, with the 3-slot vest · the locked gate shows the rank you need · the yard has normal rules, and the red rules (you drop everything) start at the factory's doors · faction mission 5 needs the same rank, so the story and the first win happen together.

**Locked by Luke: raid it again and again (2026-12-26)**
- **A red area can be raided over and over.** The factory is the easiest, so players do it first; you can see it from the garages, as something to aim for early.
- **The first time is special:** a big moment in the story, with the best loot value.
- **After that it still pays well.** A **timer** runs, then **everything comes back**: lockboxes, crates and chests with their loot, and the enemies.
- *Proposals (Claude, for DS14):* the first win is saved per player and never comes back, so a friend's win doesn't use up yours · loot is rolled per player, like crates ([[AI & Game Workspace/Game Design/Core Loop]] §4g) · the timer starts when the boss falls and shows on the map and at the gate · nothing refills while someone is inside or close by · survivors are only rescued the first time.
- **Open:** how long the timer is (the boss's 15 minutes below is only a guess), what the first win gives, how much less later wins pay, which rank opens the factory, and what happens if you have the rank but not mission 5 yet.

**Locked by Luke: going down**
- Everything you carry drops where you fell. You have **10 minutes and one try** to fetch it, with a timer and a map marker.
- **Only you** can pick your things up. Friends help by fighting beside you.
- **Leaving the game:** with no enemies on you, you keep everything. Within about 30 seconds of a fight it counts as going down, and the fetch timer is waiting when you rejoin. **A server shutdown never costs you anything.**

**Locked by Luke: special parts**
- **From the boss, with a sure thing:** a chance on each win, and always one after a few wins without luck. Every win gives other good loot too.
- **Always on, no new button**, so they work the same on gamepad, keyboard, touch and a bot's gun.
- **They wear out for good:** a worn-out special part is gone. It can't be repaired, restored or made again.
- **Extra copies** go in another gun, for you or a bot, or get sold.

| First ability | What it does |
|---|---|
| **Chain shock** | Every few hits, a spark jumps to a second robot close by |
| **Armor breaker** | Hits in the same spot slowly crack armor, so body shots work better |
| **Magnet mag** | A weak-point hit puts a round back in the magazine |
| **Overdrive** | The longer you hold the trigger, the faster it fires, and the faster the gun wears |

*Proposals (Claude, not decided, all numbers TBD)*
- **Special parts last about twice as long as a normal part** (around 2,000 shots against 1,000), show **shots left** on the stat card and warn you at a quarter left. Without that, players may save them and never use them.
- Always one special part by the **fourth** boss win without one. The boss returns after about 15 minutes.
- **Everyone who helped gets their own drop**, by the scavenger drone's rule (25 % of the damage).
- **CELL$ never drop**, because they are never lost anywhere else.
- Going down again on the way back: the first pile is gone, and what you carried on the second run becomes the new pile.
- Magnet mag sits on a receiver or barrel like the others, so "one special part per gun" stays simple.

**For the build:** the dropped pile is saved with its owner and an end time, so rejoining works. A special part needs a new optional ability field on the part, and the server decides every ability. Overdrive has to raise the server's fire-rate check too. A worn-out special part has to leave the gun and the save for good; today a broken part stays until you swap it.

ELI5: walk past the red line and the screen turns red. Beat the big robot for a Ruby and maybe a special part. If you fall, you have ten minutes to run back for your things.

# Later phases

## Wave defense (proposal)
- **Where (locked):** players teleport to an arena — first a walled-off area of the same map (simplest; inventory and saves just work); move it to a **separate place** with `TeleportService` if performance or enemy counts need it. Either way nobody's workshop can be damaged. ELI5: like stepping through a door to the shooting arena; if the arena gets too busy for one server, it becomes its own server you're sent to.
- **Enemies:** MERIDIAN's grid drones and scavenger bots — machines first; **human raiders too since 2026-12-24 (Luke)** (the same drones raid plots). Fits the Brownout setting, keeps it non-gory and 16+ friendly. They break into parts and sparks.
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
