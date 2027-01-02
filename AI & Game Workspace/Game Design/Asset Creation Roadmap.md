---
title: Asset Creation Roadmap
date: 2026-12-30
tags: [plan, assets]
---

# Asset Creation Roadmap

Every sound, animation and model still to make. Sits under [[AI & Game Workspace/Game Design/Roadmap]].

> [!important] The rule (Luke 2026-12-30)
> A chunk does **not** make the finished look or sound if the game plays without it. It builds a plain stand-in and **adds a line here**. A model the player plays through is still built plain with its chunk (the shape that works, not the final look).

**Who makes what**
- **Luke generates:** sounds (ElevenLabs) and the models in §3.
- **Claude scripts in Blender:** scopes, sights and machines (Luke likes these).
- **Code (Claude):** animations, and every part the player cuts (receiver, stock, grip, barrel). Never generate those.

**Order:** do a group when its feature is in the game. Start with §1 A, B and C.

## 1. Sounds (ElevenLabs, Luke)

Save to `assets/sounds/recordings/`; Claude trims them, Luke uploads, Claude pastes the ids.

**A. Rifle: shots and reload**
- [ ] Rifle shot, not suppressed
- [x] Rifle shot, suppressed (in the game)
- [x] Magazine out · magazine in (your recording, in the game 2026-12-30)
- [ ] Magazine tap
- [x] Bolt back · bolt release (in the game 2026-12-30)
- [x] Dry click · shell casing (in the game 2026-12-30)
- [ ] Jam (cut and waiting: `assets/sounds/UPLOAD/gun_jam.ogg` needs uploading; the game keeps the old jam until then)
- [ ] Magazine rattle (inspect; the old scripted one plays)

**B. Boxes and deliveries**
- [x] Box fold · box flap · box flattening slap (your box landing recording), in the game 2026-12-30
- [ ] Box landing thud (when a delivery lands)
- [ ] Delivery drone: hover, drop

**C. Terminal** (today it is one built-in ping at different pitches)
- [ ] Boot up · log out
- [ ] Move · select · back
- [ ] Refused · buy · sell / get paid
- [ ] New job or message

**D. Raiders** (no voice today, only the shot; no gore)
- [ ] Spotted you · calling to each other · idle mutter
- [ ] Hurt grunt · goes down
- [ ] Footsteps · their reload
- [ ] Their own gunshot
- [ ] Thief: pounding on your door, grabbing loot
- [ ] Raid drone: hum, warning beep, blows up

**E. Later guns** (with each gun)
- [ ] Pistol shot, reload (suppressed shot saved already)
- [ ] Scatter gun shot, suppressed, shell load, pump
- [ ] Long-range rifle shot, suppressed, bolt cycle
- [x] SMG suppressed shot saved (no SMG planned)

**F. Later, lower priority**
- [ ] Torch cutting, wreck falling apart (borrow mill and box sounds today)
- [ ] Truck engine, doors, things landing in the bed
- [ ] Lathe, assembly bench and cleaning sounds
- [ ] Footsteps, getting hurt, going down

## 2. Guns and animations (code, Claude)

| Gun | State | Animations it needs |
|---|---|---|
| Mk1 rifle | Built | Reload, jam clear, inspect done. Left: draw / put away, idle |
| Light receiver (T-10) | Built | Uses the Mk1's |
| Pistol | Before launch | Draw, fire, reload, slide, jam, inspect |
| Scatter gun | Before launch | Draw, fire, pump, load shells, inspect |
| Long-range rifle | Before launch | Draw, fire, bolt cycle, reload, inspect |

Other animations:
- [ ] Raiders: aim, reload, hurt, fall (legs and flinch done)
- [ ] Hand pulling with the magnet
- [ ] Crouch lowers your character
- [x] Box folding (needs only new sounds, §1 B)

## 3. Models Luke generates

One object per file, no background. Game size and simple shapes matter more than detail. Claude cleans and imports them.

**A. Muzzle and under-barrel** (items exist, grey boxes today)
- [ ] Compensator · Flash hider
- [ ] Vertical grip · Angled grip · Stubby grip
- [ ] Laser sight · Flashlight · Bipod

**B. Raiders**
- [ ] Raider body (separate head, torso, arms, legs so code can move them)
- [ ] Raider rifle, vest, helmet
- [ ] Raid drone · thief

**C. Places** (when the Roadmap reaches them)
- [ ] Wrecks: cars, rail car, machines, barns
- [ ] Camp props: tents, barricades, crates, the old machine shop
- [ ] Starter truck (VEH7) · forklift · bigger trucks
- [ ] Storage: second crate, wall shelf, gun rack, parts bin
- [ ] Kessler Supply: counter, racks, prize terminal
- [ ] Valley dressing: trees, fences, poles, mailboxes, lamps, signs, scarecrows

## 4. Claude's Blender list
- [ ] 2x and 4x scopes remodelled (hollow tube, wide bore, thin walls, so you can see through)
- [x] Red dot, holo sight, suppressor
- [x] Bench mill, lathe, Merv
- [ ] Drill press, printer (parked), assembly bench
- [ ] New gun bodies that are not player-cut (pistol slide, pump), designed with each gun

## Added by chunks
New stand-ins go here: `- [ ] (chunk id) what · sound, model or animation`.
- [ ] (MILLFEEL) Upload the wood and polymer mill cutting loops in assets/sounds/UPLOAD and send Claude the ids · sound (stand-in: the metal loop played lower)
- [ ] (FIX3) Worn vest, sleeves, gloves and wrist watch models (plain blocks welded on the avatar by CharacterDress).
- [x] (SMG1) Wasp Mini unsuppressed and suppressed shot sounds · sound (uploaded by Luke 2026-12-30; not heard in the game yet)
- [ ] (SMG1) A real short SMG model · model (stand-in: shortened rifle parts)
- [x] (DWG1) Stinger logo image to upload, white on clear · art (stand-in: drawn in code) *uploaded by Luke 2026-12-30.*
- [ ] (HILL1) Upload the six lidar map pictures in assets/map · art (stand-in: the old pictures)
- [ ] (MAPED1) Real tree, pine, bush, rock, crate and shed models for the map (ServerStorage > MapLibrary; forest trees and boulders need the builder to use them too) · art (stand-in: block pieces)
- [ ] (GUIDE2) Guide chime for the next-step prompt · sound (stand-in: MillReveal clip at 1.2 speed)
- [ ] (ICON1) Final art for the stand-in 2D icons drawn from shapes in `Shared/IconLook`: materials and salvage, ammo / box / magazines, tools, upgrade chip, the 10 machine blueprints, 5 print files, attachments, 4 unused old parts · art (stand-in: drawn in code)
- [ ] (ICON1) Item icon art on the cream ICON1 tiles: most items need fine detail and rework (Luke, seen 2026-12-31) · art (stand-in: cream tiles drawn in code)
- [ ] (INV1) Vest picture on the health / vest card · art (stand-in: flat shapes in the tier colour)
