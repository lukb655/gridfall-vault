---
title: Roadmap
date: 2026-11-11
updated: 2026-12-22
tags: [plan, roadmap]
aliases: [Long-Term Roadmap, Task order]
---

# Roadmap

**A plan, not an order.** One chunk = one Claude Code session. `tools/sync.sh` prints the first unticked box under the phase marked "now". Boxes starting **Luke:** are his. Finished chunks and the older detailed plan: [[AI & Game Workspace/Game Design/Roadmap Archive]].

**How this page stays true (Luke 2026-12-22)**
1. **Five open boxes at most, all in "now".** Later phases are goals, not chunks. They get chunks only when they become "now".
2. **Loop test.** A chunk gets into "now" only if it helps the player **make, use, earn or upgrade**, or fixes something blocking that.
3. **Check before building.** Is it already built? Was it reversed in the Decisions Log? Does it still fit? If not, say so first.
4. **Clean up on reversal.** When Luke changes his mind, fix every open box and page it touches in the same session.
5. **Freeze list.** Don't reopen what's on it (below) unless a tester trips over it or Luke says "do it now".

## Where we are (2026-12-22)
The making half is built: claim a plot, supply crate, Mill, Lathe, Bench, first gun, first-person shooting, attachments, cleaning, Terminal shops. **The loop is nearly closed:** work orders are back on (LP1); Luke's fresh-save playtest (2026-12-22) found gun 2 has no clear purpose or parts list: LP2b, LP2c and all of LP2d are built, but all contracts are retired, there is no Shop Rank, and the only thing to fight is one drone that doesn't shoot back (Z2a). Prove it with testers, then widen.

## Phase LP — Close the loop ← **now**
Goal: after the first gun, a player has a reason to build a second, better one.

- [x] **LP1** R+C *done 2026-12-22.* — **work orders open right after the first gun** (was: after faction quest 1). `Orders.off` alone is not enough: the rows in `Orders.luau` require retired contracts, so a new save would get none. Give the rows a gate a new save can pass (tutorial done), keep only rows makeable on the Mill, Lathe and Bench, keep saved ids, and check that Chatter shows, tracks and delivers them. Tests: a fresh save past the tutorial gets orders, every row is makeable, old saves keep theirs. *Needs: nothing.*
- [x] **Luke:** play a fresh save start to finish: gun 1, one work order delivered, gun 2. Write down only what blocked, confused or bored you. *Done 2026-12-22: built guns 1 and 2, didn't know what gun 2 was for; split into LP2a–g below.*
- [x] **LP2a** V *done 2026-12-22 (offline-tested, 495 tests).* — **broken in that playtest:** contract / tutorial card never showed; shop cards full size and overlapping; bench bubbles at different heights; a picked-up Terminal only moved when walking backwards; the tutorial never said to buy rounds (the magazine step now needs both).
- [x] **R33m2** V *done 2026-12-22 (offline-tested).* — **Terminal guide, a piece at a time:** the tutorial's magazine step walks you through buying a magazine and rounds, then a quick look at the other tabs and the Printshop; CHATT3R gets its own short guide the first time there are jobs (open, read, TRACK, DELIVER); a GUIDE button (Y) on the desktop replays what every app is for. Pawn comes with LP2b. Same session: the Terminal is never see-through, the Mill and Lathe guides play on every new save, tutorial card text wraps.
- [x] **LP2b** R+V *done 2026-12-22 (offline-tested, 503 tests).* — **built:** job 1 = the rifle for 1500 Cells (TBD), alone on the board; job 2 = one Mk1 Receiver for 160 Cells + Red Dot Sight + Compensator, from Sable Ortiz, on top of the normal jobs; both tracked by themselves, once per save; old saves past the tutorial get neither; short Pawn guide after the CHATT3R guide. **Original spec:** **the first job sells gun 1:** right after the tutorial, CHATT3R's first work order asks for the rifle you just made (declinable, tracked by itself). Deliver or decline → the sender teases a **much better reward** for the next one: order 2 pays in **attachments** (the reveal). Proposal: order 2 asks for one part, not a gun, so the attachments go on gun 2, which you keep. The pay must cover all of gun 2's materials. Replaces the faction package as the attachments reveal. When gun 1's job comes up, a short on-screen guide also shows the **Pawn** app as the other way to sell it, whether the player takes the job or declines (Luke 2026-12-22; `TerminalGuide`). Rules + tests first. *Needs: LP2a.*
- [x] **LP2c** V *done 2026-12-22 (offline-tested, 508 tests).* — **built:** after gun 1 the contract card lists gun 2's five parts under the tracked job, each with its source, ticked from the backpack, and gone for good after gun 2; on short screens (under 560 px) the card moves beside the minimap; an empty gun with no rounds says "Buy rounds at your Terminal"; finishing gun 2 shows one message (fit your attachments, or sell it at Pawn; without attachments it points at job 2 or the Black Market). Limit: saves older than the build counter never see the list or the gun 2 message. **Original spec:** **gun 2 without guessing:** after gun 1 the card lists gun 2's parts, each with where it comes from ("Stock: cut it on the Mill from Polymer or Hardwood, sold at the Terminal"), ticked as you get them. Firing with no rounds says "Buy rounds at your Terminal". Finishing gun 2 says what it's for (fit the attachments, or sell it). *Needs: LP2b.*
- [x] **LP2d** V *done 2026-12-22 (Luke played it in Studio: "works really well"; follow-up offline-tested, 521 tests).* — **Follow-up:** the empty bench crashed while drawing (its "where to get one" function had been removed), so no card and no highlight; fixed, with a big "No receiver in your backpack" card, "None owned" on slots, a bigger step line and a short bench guide (`BenchGuide`). **Built:** the Assemble station floats the gun in 3D (`PartModel.rifle`, same as the reveal) with a slot row, one open part list, hover beside the gun and the snap (timings in `AssemblyConfig.snapAnim`). CLEAR BENCH, REPAIR and LEAVE are small buttons on the right; the hotbar and job card hide while you're there. On a portrait phone the row stacks into two rows of three, and every target is 48 px or more. **TBD:** part sounds reuse existing clips (receiver MillOvercut, barrel GunCasing, grip/stock GunThump), framing, timings; in portrait the gun looks small. **Original spec:** **Assembly Bench, Assemble station:** the gun floats in 3D over the bench; a fixed slot row at the bottom of the screen opens the list of parts you own; pick one and it hovers beside the gun, press again and it darts in from the side and snaps on (click, sparks, short size pop, rumble). No chalk, outlines or cubes. Bench gun = the finish reveal's gun (one builder). Gamepad, keyboard/mouse and touch. The other stations keep their screens until LP2d2 / LP2d3. Spec: [[AI & Game Workspace/Game Design/First Gun Spec]] § Assembly Bench: the floating gun. *Needs: LP2a.*
- [x] **LP2d2a** V *done 2026-12-22 (offline-tested, 526 tests).* — **Attach & Paint station on the same screen as Assemble.** Built: the gun floats, bottom row Optic / Muzzle / Bottom / Paint, pick a card -> it hovers -> A snaps it on, B goes back; take off from the list; paint sweeps over the gun instead of snapping; several rifles -> pick one first; no FINISH, each fit counts at once. Shared code: a table per station in `AssembleView` (`STATIONS`). TBD: hover sides, wash time, the stand-in paint can, paint reuses a magazine sound. Known limit: if a fit is refused and the bench info can't load either, the screen keeps the old rifle until you leave (Luke accepted it 2026-12-22). *Needs: LP2d.*
- [x] **LP2d3** V *done 2026-12-22 (offline-tested, 528 tests).* — **Built:** `CleanView` + `CleanUi` on the shared screen; cleaning starts as soon as the rifle is chosen; the grip and sights come off with the receiver, muzzle and bottom attachments with the barrel; B mid-clean leaves the bench with wear unchanged; Repair marks the most worn part; all chalk code is gone. **TBD:** hand, rag and part placement, grime look, scrub sound (reuses a magazine clip). **Original spec:** **Repair and Clean on the same screen** (Luke 2026-12-22). Clean: parts come off the floating gun one at a time, your character holds each one and scrubs it with a hand and a rag that follows the mouse / finger / stick, grime comes off as you rub, then the parts snap back on. Repair: open a worn part's slot, pick a spare, it hovers and snaps on in its place. Same pull-off order and server timings; the last chalk board goes. Spec: [[AI & Game Workspace/Game Design/First Gun Spec]] § Assembly Bench: the floating gun. *Needs: LP2d2a.*
- [x] **LP2d2b** R+V *done 2026-12-22 (offline-tested, 535 tests).* — **Built:** slide mode (`OpticSlide`) opens after an optic snaps on, and from its list (Slide); Back / Forward / Set buttons, held keys or stick, or drag the sight; a tick per tooth; saved as `slide` on the fitted optic (whole teeth), cleared when it comes off; clamps on a shorter receiver. **TBD:** drag feel, tick sound, button fit on a phone. **Original spec:** **slide the optic along its rail** (Luke 2026-12-22): an optic moves forward or back tooth by tooth along the Picatinny rail (`PartFit.flatTop` = how far it can go), when it goes on and later while it's on. The whole rail shows while sliding, then it's trimmed to just past the sight (Luke 2026-12-22). The spot is saved with the fitted optic (optional field; missing = today's spot), checked by the server (whole tooth, the sight's mount stays on this receiver's rail) and shown on the bench, in hand and in first person. Looks only, no stats. Rules + tests first. Spec: [[AI & Game Workspace/Game Design/First Gun Spec]] § Assembly Bench: the floating gun. *Needs: LP2d2a.*
- [x] **Z2a** R+V *done 2026-12-22 (offline-tested, 569 tests).* — **Built:** `DroneRules`, `DroneConfig`, `DroneService`, `DroneView`; 120 health (6 body or 3 weak-point hits; red eye or orange battery), refills after 8 s, back after 90 s on the other side of the lane; everyone with 25 % of the damage gets their own walk-up drop for 60 s: 12 rounds + 1 Metal Billet or 1 Round Stock, and a Motor / Camera / Microchip 25 % of the time (stack 10, can't be sold or destroyed). Hidden and unhittable until the tutorial is done. About 200 Cells of goods per 10 minutes alone. **TBD:** every number, icons for the three parts, its flight space against the real map. **Next for Luke:** the first thing players build from drone parts. **Original spec:** **one scavenger drone near the proving yard** (grey box): it wanders, takes bullet damage, has a weak point, goes down, drops something small, comes back later. It doesn't shoot back, so no health system yet. No map or zones. **Drops (Luke 2026-12-22):** a few rounds plus one Billet or one Round Stock (amounts TBD). **Sometimes also one drone part: a Motor, a Camera or a Microchip** (chance TBD). Players collect them from the start; what they build comes later, so for now they are items to keep. Rules + tests first. *Needs: LP2b, LP2c, LP2d.*
- [ ] **Luke:** 🚩 **Loop gate** (replaces Gates 1 + 2) — two or three testers, nobody helping. Ask: "Do you want to build a better gun? Why?", "Could you feel the difference?", "Was shooting it worth the work?" Their words into [[Human Workspace/Session Log]].

**If the gate fails,** the next chunks fix the loop. Don't start Phase Z to cover for it.

## Part finishing (Luke 2026-12-22) — after LP2d
Goal: a part you made looks and feels like your own.

- [x] **LP2e** R+V *done 2026-12-22 (offline-tested, 560 tests).* — **Built:** T-04 and T-06 at 80 slices and 0.05-stud depth steps (was 40 and 0.1) on the same 4-stud bar; tool speed, width and job time are the same in studs; T-04 has smoother tapers; barrels saved with 40 slices draw exactly as before; a finished barrel shows at most 40 rings. Simulated scores: careful 100 → 99, average 95 → 94; sloppy players ruin fewer barrels (64 % → 47 %). **Luke to choose:** keep that, or set `overcutLimit` 14 (now 16) to bring it back to about 62 %. **Original spec:** **finer Lathe grid:** more, thinner slices and smaller depth steps on T-04 and T-06, with tool, scoring and finish tuned so a job takes about as long as now. Barrels already saved keep their shape. *Needs: LP2d.*
- [x] **LP2f** R+V *done 2026-12-22 (offline-tested, 546 tests).* — **Built:** `EdgeRules` + `EdgeConfig`; None / Chamfered / Rounded on the reveal card with a live preview, once per part, None preselected; `EdgeTool` in the Printshop for 500 Cells (TBD), shown after gun 2, can't be destroyed; before the tool, one hint line. Corners at joins 0.04 studs, free corners up to 0.08, barrel turn 0.06; at most 24 extra Parts per part. **Known:** clear on the stock and barrel, fair on the grip, faint on the receiver (its corners sit on joins or under the sight); shaping its long side edges would be a new chunk, if Luke wants it after seeing it. Item icons don't show edges. **Original spec:** **final appearance:** after a part's reveal, before it goes to your backpack, pick **None (blocky)**, **Chamfered** or **Rounded**, on the Mill **and** the Lathe. Saved on the part (optional `edges`), shown on the bench, in hand and on the gun; looks only. Replaces R26 (edges at the Bench). **Unlock (Luke 2026-12-22): after gun 2.** Until then parts stay blocky and the choice isn't shown; then an **edge tool** bought at the Terminal opens Chamfered and Rounded (price TBD). *Needs: LP2d.*
- [ ] **LP2g** S, then R+V — **barrel length:** choose how long the barrel is on the Lathe. Design with Luke first: how many lengths, what each trades (range and accuracy against weight and handling), Round Stock cost, and fit with muzzle attachments and the fixed part envelope (PartFit). *Needs: LP2e.*

## Playtest fixes (Luke 2026-12-23) — before new chunks

- [x] **PF1** R+V *done 2026-12-23 (offline-tested, 579 tests).* — **A works on the bench during the tutorial:** the bench guide only points now and never takes A, Enter or a click; guides play by themselves only on their own tutorial step (`GuideRules.PLAYS`), or when asked for (new GUIDE button on the bench, Y at the Terminal, the machines' pause menu); Merv's card can't hold A inside a machine.
- [x] **PF2** R+V *done 2026-12-23 (offline-tested, 594 tests).* — **Edges you can really see:** chamfered = a flat 45-degree band, rounded = a real curve with ball corners, on both faces and round the whole outline; the stair steps of a cut become slopes. Works the same in every material. A bumpy cut is tidied first (spikes and notches up to 4, then 6 cells; windows are never filled). Measuring still uses the blocky cut, so fit and optic slide don't change. A barrel keeps its shape, only its edges change, and the preview shows the bar as turned. Sizes and part limits in `EdgeConfig` (TBD). **Known:** a fully edged rifle is about 450-600 small Parts; watch it on phones and with many players.
- [x] **PF2b** V *done 2026-12-23 (offline-tested).* — **The starter stock and grip look ready-cut** (Luke): drawn from T-07 / T-08, chamfered, dark polymer, in the supply crate too. Looks only: nothing is saved, stats are the same.
- [x] **PF3** V *done 2026-12-23 (offline-tested, 580 tests).* — **Shooting feel:** shells are flown by our own code, so they always fall, bounce and lie flat; through the Red Dot the gun sways instead of the view, and the dot and the shots go where the gun points; the 2x has its own look (thin housing you see past, open red ring round a dot, two low marks), the 4x is unchanged; a fitted Suppressor has a quiet stand-in shot made from the clips we have (`WeaponConfig.feel.shotSounds`, TBD).
- [x] **PF4** C+V *done 2026-12-23 (offline-tested).* — **Red Dot and HoloSight are two different optics.** `HoloSight`: window sight, accuracy +5, handling -2, 100 Cells (all TBD; the Red Dot is +4 / -1 / 80). Every Red Dot already in a save is removed once (`SaveSchema.removeRedDots`, flag `redDotsRemoved`); later ones stay. Its aim point is worked out from the model script, not measured.
- [x] **PF5** R+V *done 2026-12-23 (offline-tested).* — **Drone loot drops as pieces on the ground:** one block per kind, burst out where it went down, labelled and tagged to the player who earned them (`OwnerUserId`; the server refuses anyone else). Grab, carry, stow or drop in your open crate like any block. 90 s on the ground, never while held, 20 s more after letting go, 12 per player (all TBD, `DroneConfig`). Not saved until stowed. Replaces the walk-up box (Z2a).
- [x] **PF6** R+V *done 2026-12-23 (offline-tested).* — **Backpack:** 36 slots on one screen (8 across; it scrolls only for an old save over 40), a rifle takes 2 (one rule with the crate, `CapacityRules.slotsFor`), no pages, A / Enter / a second click opens the stat card (at an open crate A still stores), and the backpack and crate say each item's rarity in words.
- [x] **PF7** V *done 2026-12-23 (offline-tested, 580 tests).* — **Every station bubble's icon is in the storage crate icon's style:** coloured shapes, thick dark outline, an orange accent, drawn in code (`HudIcons`), no downloads. The Workbench, E-Forge, Generator, Material Bin and Parts Shelf had only a letter; they have icons now.
- [x] **PF9** R+V *done 2026-12-23 (offline-tested, 595 tests, shapes checked in an outside preview).* — **Using Edge Tool:** the edge choice is its own step now, before the score card: a big prompt at the top with three large picture buttons (None / Chamfered / Rounded), the part shows the look below it, one button applies it (first version never came on screen, fixed the same day; if it ever fails the score card shows instead). **Rounded** reworked: wider curves, a truly round outline, clean window corners, no ears at the joints, a smoother barrel. **Chamfered** tuned: both sides of a corner lose the same, longer clean bevels on bumpy cuts, wider bands on average. **Known:** a very bumpy cut can keep a square lump; a bumpy receiver takes about twice as long to work out the first time (kept after that), watch for a hitch on phones. Sizes in `EdgeConfig` (TBD).
- [ ] **Luke:** in Studio, rename the holographic sight's model to `HoloSight` (ServerStorage > Models > Attachments) and keep the old Red Dot model as `RedDotSight`.
- [ ] **PF8** V, later — **item models as icons** in the backpack and crate, and a **stat card for every item**. *Needs PF6.*

## Companies (Luke 2026-12-23) — future, design with Luke first

- [ ] **CO1** S — **made-up manufacturers** for attachments and parts, each with a name, logo, style, and its own pros and cons; HoloSight comes from a different company than the first attachments; items get more detailed over time. Open: Claude suggests companies only on things players **buy**, so parts they machine stay their own brand; Luke hasn't decided.

## Storage crate: quick store + capacity (Luke 2026-12-22) — after the Loop gate
Goal: putting things away is quick, and you can see how full a crate is at a glance. Luke 2026-12-22: OK to build before the gate, after the drone (Z2a), if usage is left. Dragging blocks in and out (R44c) stays as it is.

- [x] **R44e** R *done 2026-12-22 (offline-tested, 578 tests).* — **Built:** `CapacityRules` (colour bands, "7 / 10") and whole-stack `storeStack` / `takeStack`. **Original spec:** **capacity rules**: slots used / total for a crate (a weapon counts 2), and a colour band: **green** under 3/4, **yellow** from 3/4, **red** when full. Quick store = the existing `StorageRules.store` / take with "no room" and "not in this crate" errors. Tests: empty, 3/4, full, a weapon that needs 2 slots with 1 left. *Needs: nothing.*
- [x] **R44f** V *done 2026-12-22 (offline-tested, 578 tests).* — **Built:** `CratePanel`; at your open crate A / click / tap stores or takes a whole stack; T or X puts an item in your hand; right-click, or press and hold on touch, shows details; the backpack is unchanged with no crate open. **Original spec:** **crate panel beside the Inventory**: standing at your open crate and opening the Inventory shows the crate's contents next to your backpack. One press / click / tap moves an item across (backpack → crate stores it, crate → backpack takes it out); the server checks ownership, distance, an open lid and room. Gamepad, keyboard/mouse and touch. The crate's capacity bar (R44e colours) is in the panel. *Needs: R44e.*
- [x] **R44g** V *done 2026-12-22 (offline-tested, 578 tests).* — **Built:** a bar plate over the crate front and the same bar on its bubble. **Known:** the white tag is part of the crate's Blender mesh, so the plate covers it; remove it from `tools/blender/garage_models.py` when the crate is next exported. **Original spec:** **capacity bar on the crate**: replaces the white tag on the crate front, filled and coloured by R44e; the crate's **indicator bubble comes back** with the same bar under its name. Updates live as things go in or out. *Needs: R44e.*

## Design sessions with Luke (2026-12-23)
Luke wants each of these designed on its own before it is built. One session each, answers go on the topic page, no code. A list, not boxes: one becomes an **S** box in "now" when its phase is next. *The order is Claude's proposal.*

| # | Session | Decides | Before |
|---|---|---|---|
| DS1 ✓ | **Core loop v2** *(done 2026-12-23)* | How raids, hard zones, your own bots and special parts fit together ([[AI & Game Workspace/Game Design/Core Loop]] §3b) | Phase Z |
| DS2 | **Weapon stats** | What each stat does in a real fight, how far apart a bad and a great gun feel (LP2g barrel length feeds this) | Phase Z |
| DS3 | **Red death areas + loot + special parts** | What guards them, how long you have to fetch dropped things, leaving or losing connection there, the first special abilities | Phase Z |
| DS4 | **Progression** | What each Shop Rank unlocks | Phase 3 |
| DS5 | **Attachments** | More variety, real trade-offs, how each is unlocked (with CO1) | Phase 3 |
| DS6 | **Economy** | Prices, pay, loot value, repair and ammo cost; after DS2, DS4 and DS5, because it prices them | Phase 3 |
| DS7 | **Storyline + factions** | Each faction's story, jobs and rewards | Phase S |
| DS8 | **Home raids** | What attacks, how it scales, what you win or lose ([[AI & Game Workspace/Game Design/Progression & Campaign]] §6b) | Phase H |
| DS9 | **Bots** | Building one, arming it, orders, limits, wear | Phase H |

## Later phases (goals only, in order)
| Phase | Goal | Gate question for testers |
|---|---|---|
| **Z World** | Grey-box map, metal supplier, drone zones (further out = harder and better loot), **a few red death areas with the special parts: go down there and you drop everything you carry** (Luke 2026-12-23), enemies that shoot back, health and respawn | "Did you want a better gun to go further out?" |
| **3 Give Cells a job** | Shop Rank, upgrade chips back, order tiers, Pawn pricing (spec: [[AI & Game Workspace/Game Design/Core Loop]] §4a2), economy tuning in one pass | "What were you saving up for?" |
| **S Story + screens** | Faction pick and packages, power beat, cleaning jobs, Bench and backpack screens, Terminal settings | "Did you know what to do next without asking?" |
| **H Home raids + your bots** (new; **before the private alpha**, Luke 2026-12-23) | Raids on your garage, starting after the first finished faction job and getting harder with Shop Rank and story; bots you build and arm with guns you made. *Proposal:* one drone type first, mechs in Phase 7 | "Did you build a gun for your bot? Why?" |
| **4 Teach it + play together** | Final tutorial and on-screen guides, Merv's lines, one play-with-friends feature, PvP decision | A new player finishes Act 1 alone |
| **5 Character and detail** | Models, sounds, cutting effects, inspect, walls and light, performance; the Parking lot | Nothing looks like a placeholder |
| **6 🚩 Publish** | GRIDFALL: WEAPONSMITH: saves safe, Roblox questionnaire, experience page, private alpha | Private alpha |
| **7 After launch** | Rooms, more guns, automation, co-op arena, a bigger bot army and mechs (*proposal*) | — |

## Freeze list
- **Parked systems (keep the code, don't extend or restyle):** Drill Press, FDM Printer, CNC, upgrade chips, roof solar fix, E-Forge, Generator. Fix only a crash or a save problem. Each returns with the phase that needs it.
- **Settled until testers complain:** the opening order (claim → supplies → mill → lathe → magazine → bench → shoot), free grip and stock for gun 1, no loaner, the garage layout, the three bench stations, the supply and storage crates, machine bubbles and prompt tags, the Terminal desktop.

## Parking lot (detail waiting for Phase 5)
Add a line here instead of building early; Luke can pull any line forward with "do it now".

> [!note]- Open the parking lot (28 items)
> - Garage + Bench art pass (Luke 2026-12-19): cosy small starter-garage look (Luke likes the feel of Build an AI's starting garage — our own take, not a copy): pegboard with tools, brushes and cleaners, spray cans, shed details.
> - 2026-12-20 (Luke playtest 3) — a new **lathe cutter** model (LED truss bars → R31f, falling cut-off clunk → R24).
> - 2026-12-20 (Luke playtest) — Garage door works but leaves a large gap: model it properly in Blender (with R16f). Stand-in supply crate sits half in front of the door and its code model is rough — leave it, the metal supplier (R40/R41) replaces it. Hands-on kit: an animated hand for the magnet pull.
> - **Colour script + living map** (Luke 2026-12-19; plan in [[AI & Game Workspace/AI Research & Training/Colour, Ambience & Living Map (2026-12)]]): (a) colour pass — quieter walls, orange only on usable things, warm light pool per station, rarity colours kept out of the map, per-zone ColorCorrection + hazy Atmosphere, power-back brightening at the solar fix; (b) `AmbientLife` client controller for tagged fans / flicker lights / dust shafts / spot sounds, only near the camera; (c) layered garage soundscape (bed + spot + random one-shots); (d) small reactions (lights on when you enter, machine spin-down on power loss, mill chips that fade, kickable cones, drone looks at you).
> - **Toon look pass** (Luke 2026-12-19, refs in [[AI & Game Workspace/References/Style Refs 2026-12-19]]): outlined glossy icons for Cells / kW / parts / attachments / passes; loading screen in the Mallard Creek layout (map backdrop, GRIDFALL title, orange rule, tip line); yard dressing from the Cartoon Warehouse Pack (local only, license forbids sharing the files); outline variant to match.
> - 2026-12-21 (R44c) — storage blocks: label colours as Theme tokens; a 'release to store' aim tag; a controller glyph for Inventory Take out.
> - 2026-12-21 (R33h) — side stations still use the 10.8-stud board, which overlaps the middle section; shrink it to the 5.7-stud station in R33i.
> - R31b follow-ups (2026-12-20): (icons done 2026-12-20 as Frame drawings: check Mill + Drill read well); server time-left for WORKING (client already reads `BubbleTimeLeft`); (bench + terminal states done 2026-12-20; PARTS READY doesn't check part compatibility); storage bubble: decided 2026-12-22, the crate gets one with a capacity bar (R44g).
> - Analytics funnel step 6 (FirstReceiverDrilled) only logs from the Drill Press, which is off the path since R8a — re-map in R16 with the AN2 funnel steps.
> - R16e follow-ups (2026-12-19): catwalk support legs; a standalone power-box door prompt before the roof breaks; GarageRules.doorAction vs the PlotService door handler (keep one owner check).
> - Chip boxes shaped per machine (with W4) — the code-built ones are placeholders.
> - Real 3D models in the Market's spinning view (code-built stand-ins today; an attachment with an imported model already shows it: Red Dot Sight, 2x Scope and 4x Scope so far, 2026-12-22).
> - Handguard part with rail types (Slim / Bottom / Side / Full) and side rail spots for side lights and canted optics (R3, parked 2026-12-18).
> - 2026-12-19 — Onboarding beat 1: 3 bottles right in front of spawn + loaner auto-equipped (R16a still uses the yard table bottles, loaner in slot 1).
> - 2026-12-19 — Beat 3/7 control-tip wording is placeholder (R16a).
> - Custom-cut parts (CC4 leftovers): 3D preview of the cut shape on the stat card; orange band line on the mill reveal; part material following its Finish score; per-cell chatter marks.
> - R30 follow-ups (2026-12-20): smoothed client-side follow for the held part; lids that flip up (hinge-axis option, today Y only); a real click / snap sound.
> - D6f print shapes · Bench Mill FBX recolour · A+ restyles L7 / L8 · sprites L6.
> - Assembly Bench mockup on Claude Design (D7a builds a plain view first).
> - Sell-side stat card in the Market.
> - 2026-12-19 — Attachments follow-ups (R17a): Shop Rank unlock enforcement (no Shop Rank code yet), special effects (laser hip-spread, flashlight, bipod crouch, suppressor quiet), Printer recipes for muzzles and grips.
> - Terminal pin (R14a follow-ups): use the tutorial step's needs too, and show the NEEDED card even when the item sits in Upgrades; card BUY should grey out when you can't afford it (server already refuses).
> - **Assembly Bench chalk board polish** (Luke 2026-12-16, after the RW2 playtest: "works, but very sloppy"): chalk look and font, card design, cursor, spacing. (The overlapping rifle drawing was fixed in RW2b.) Function is done; the look waits for Phase 5.
> - **Crouch rework** (Luke 2026-12-16, after the RW6 playtest; "save for later"): gamepad crouch on **B** instead of the right-stick click (B is the rifle's AUTO / SEMI switch today: that needs a new button), and crouching **lowers the character model** (pose / hip height) instead of only dropping the camera in third person.
> - **Assembly Bench ASSEMBLE / REPAIR card logos** matching the theme (Luke 2026-12-15; RW2 ships plain cards).
> - **Custom-styled proximity prompt plate** (Luke 2026-12-15; RW9 uses Roblox's default prompt).
> - Build's phone buttons restyle (still Roblox's default buttons).
> - 2026-12-21 (R22) — the Mill reveal draws its own preview at 0.05 studs/cell but isn't clipped to the part envelopes yet; envelope sizes are a tuning call.
> - **Realistic gunplay art** (Luke 2026-11-16; rules locked in the WF session and built plain in F5b–F5e) — working Mk1 part models with pivots and first-person arms (Blender), animations for draw / fire / staged reload / jam clear / inspect, casings, muzzle flash, impact dust and marks, the weapon / attachment menu, sounds with L5. See [[AI & Game Workspace/Game Design/Wave Defense & Test Range]] § W5.
> - **Mill screen reference session** (Luke 2026-12-19): the mill UI still doesn't look how he wants. Before any more mill restyling, sit with Luke and collect reference images / examples of the look he wants, write them into `UI & Screens.md`, then restyle from those. Also asked for (2026-12-19): **shinier buttons** (gloss / gradient look, not flat), and **icons on the picker cards** (Format / Part / Material show text only).
> - Printer UI (slicer panel) and the printer / print models look bad (Luke 2026-11-12) — restyle with D6f / the L chunks; works, so it waits.

## Reference

> [!info]- How a chunk works + the rules
> ## How a chunk works (the Bench Mill recipe)
> **spec → pure rules + offline tests → server → 3D view → playtest → tune.** Every new system follows the same steps.
>
> | Kind | What it is | Where | Model | Done when |
> |---|---|---|---|---|
> | **S** spec | Design answers written into one topic page | Claude app (chat), Luke present. Fable for a new system or a re-plan ([[AI & Game Workspace/AI Instructions/Fable Design Brief]]), Opus for one machine | — | Luke's answers are on the page; no code |
> | **R** rules | Pure Luau module + tests in `tests/logic.spec.luau` | Claude Code | Opus for a new engine, Sonnet for extending one | `bash tools/test.sh` passes |
> | **V** view / server | Remotes, service, 3D view, models built in code | Claude Code | Opus | Luke's test outline written |
> | **C** content | Rows in `Shared/Data` | Claude Code | Sonnet | tests pass |
> | **P** playtest + tune | Luke plays, reports numbers/feel; Claude edits config only | Luke, then Claude Code | Sonnet | Luke says it passes |
>
> Rules that keep it cheap and stop rebuilds:
> 1. **One chunk per session**, then `/clear`. If a chunk grows past one session, stop, split it here, and finish only the first half.
> 2. **Needs.** A chunk that says *Needs:* something unticked or unanswered is not ready: stop and tell Luke what's missing. (`sync.sh` skips **Luke:** boxes, so it can't check this for you.)
> 3. **Function before detail.** Until its phase comes up, nothing about models, icons, prompts, decals, glyphs, lights or restyles gets built. If Luke asks for one early, add it to the **Parking lot** below and say so in one line; build it only if he says "do it now". **Luke 2026-12-19:** models you *play through* (doors that open, panels, wires, fuses, ladders, bench sections) are built **with** their mechanic's chunk, not after; only pure looks (restyles, decals, icons, art passes) still wait for Phase 5.
> 4. **Proposals stay proposals.** A chunk builds what the spec says; anything new goes to the spec page as *proposal* for Luke, not into code.
> 5. **Never rewrite a working system** to make a new one fit. Extend it (a new `view =` type, a new recipe kind, a new item field).
> 6. **Specs before the code that reads them.** Stat tables, pay formulas and data shapes are locked in an S chunk before the R chunk that uses them.
> 7. **Work ends on `main`.** Cloud sessions sometimes start on a branch — push to `main` before ending (`git push origin HEAD:main`).

> [!info]- Ordering rules (why this order)
> 1. **Close the loop before widening it.** One rifle and one repeatable order beat five more features.
> 2. **Function → loop → feel → look.** A system is built plain, proven with testers, then dressed.
> 3. **Gates are answered by real testers**, in their words, not by Claude or by Luke alone.
> 4. **Build-once items wait for what they depend on:** the tutorial after the loop is final (L1 after Gate 3), the garage size after every launch machine exists (M2 after D7), map art after the blockout, Blender models after the machine's behaviour is settled.
> 5. **Systems before content:** build an engine once; new products, orders and chips are data rows.
> 6. **Nothing from Phase 7 becomes a dependency of Phases 1–6.**
> 7. **Something to shoot before the screens** (2026-12-21): one drone (Z2a), then the map, drones and loot (Phase Z), come before the UI rework (Phase S), because a gun with nothing to shoot breaks the loop; Phase Z is grey-box only so a later layout change costs little.

> [!info]- Chunk ids
> **D** make a gun · **K** loop spec · **E** economy + orders · **F** fire it · **Y** proving yard · **U** upgrades + rank · **L** teach + polish · **M** map + garage · **W** world art · **P** publish · **O** first five minutes · **AN** analytics · **CC** custom-cut parts · **RW** 2026-12-15 rework · **R** 2026-12-18 rework · **X** scavenging · **Z** world + enemies (new 2026-12-21) · **LP** close the loop (new 2026-12-22) · **DS** design sessions with Luke, **H** home raids + bots (new 2026-12-23). Old ids are kept where the chunk survived; retired ids are never reused.

> [!warning]- Risks
> - **Custom-cut parts raise the part count** (a rifle becomes roughly 100–150 welded blocks, estimate): cap blocks per part in CC2 and measure held rifles on a full server in W3.
> - **Scavenging can undercut the economy** if finds are too generous: found parts stay mostly low rarity and materials small (X1), tuned in X4.
> - **F5 is the newest kind of code** (Tools, hit checks). Split 2026-11-16: F5a (firing, server checks) is built; the WF design session then added F5b (viewmodel, aiming), F5c (flying bullets), F5d (staged reload), F5e (handling).
> - **Save data:** every new item, order and rank is a new saved field. Never rename; never reuse a retired id; migrate existing saves in the same chunk.
> - **Slow first shot:** first-play bounce (under 60 s and 1–3 min) is one of Roblox's top ranking signals; the loaner that covered this was removed 2026-12-21, so watch it at the Loop gate.
> - **Published-game settings:** the carved billet needs runtime mesh editing allowed — check before any public test.
> - **Enemies + health are a new kind of code** (server AI): one grey-box drone that doesn't shoot back first (Z2a), spawn caps per zone, measured in W3.
> - **First minute without the loaner:** the first shot now comes with gun 1 (~5 min); decide at the Loop gate whether something shootable sits near spawn.

Related: [[AI & Game Workspace/Game Design/Core Loop]] · [[Human Workspace/GRIDFALL Roadmap]] · [[AI & Game Workspace/Game Design/First Gun Spec]] · [[AI & Game Workspace/Game Design/Project Status]] · [[AI & Game Workspace/Game Design/Progression & Campaign]]
