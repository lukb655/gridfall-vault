---
title: Test Plans
date: 2026-10-21
tags: [testing]
---


# Test Plans

Manual Roblox Studio playtests for Luke. Each line: **do** → **expect**. Tick what passes, write anything odd underneath, then tell Claude (it updates [[AI & Game Workspace/Game Design/Project Status]] and ticks the Roadmap). Newest first. Passed checklists fold to one line at the bottom.

## How to test
1. PowerShell: `cd C:\Dev\gridfall` → `git pull` (everything is on `main`).
2. Open Studio — Script Sync loads the new scripts (if it asks, choose **Keep Disk**) → **Play**.
3. Dev panel (Studio only) for Cells, blueprints, kits and contract resets.
4. Broken? Tell Claude what you saw; it rolls back with `git revert` if needed.

---

## MILLFEEL — Wood and polymer cutting, smoke (2027-01-01) — 8 minutes
- [ ] Mill a stock from a Hardwood Blank: brown block with grain lines, pale where cut, big tan shavings and sawdust, a low rasp.
- [ ] Mill a grip from a Polymer Block: dark speckled block, grey shavings, a higher shred sound; grip grain and speckle look right.
- [ ] Mill a receiver from metal: blue dye and silver chips as before.
- [ ] Hold full speed in the cut about 2 s: smoke, a glow and "Cutter's smoking"; ease off and it stops within 2 s.
- [ ] Rush on metal: orange sparks. Try gamepad and touch too. The part and its score are the same as before.

## MAP editor — Studio panel (2027-01-01) — 15 minutes

Setup: pull, copy `tools/map_editor/MapEditor.lua` into `%LOCALAPPDATA%\Roblox\Plugins`, restart Studio, open your **copy**, connect Script Sync. Plugins tab > Map editor.

- [ ] The panel opens; Garages shows six orange balls.
- [ ] Hill and Hollow change the ground where you click; Undo last takes it back.
- [ ] Place a Hidden crate and a Tree; Save; Claude can see them in `MapEdits.luau` on disk.
- [ ] Move a garage ball; Apply changes (quick); the garage and the end of its drive moved.
- [ ] Lift a garage ball; Apply changes; the garage, its drive and a claimed plot sit at the new height and play normally.
- [ ] Drag a dirt road; Apply changes; drive it.
- [ ] Drag Hill across the ground; Undo last takes the whole line back.
- [ ] Remove by clicking on a tree; Apply changes (quick); it stays gone.

## HILL1 — Terrain hills and lidar map (2027-01-01) — 15 minutes

Setup: pull, close and reopen your **copy** of the place, wait for Script Sync, run `require(game.ServerScriptService.Server.ValleyBuilder).build()` in the Command Bar (slower than before), wait for `[Valley] DONE ... land number 286297947`, save. Import `assets/map/map_1.png` to `map_6.png` and send Claude the six ids.

- [ ] The ground is smooth, the start rolls, and you can walk up a mountain.
- [ ] Drive to the metal supplier: no soil over a road, drive or garage floor.
- [ ] Rivers and lake have water; nothing floats or is buried.
- [ ] No grass inside a garage; no road hidden by soil.
- [ ] Ponds are small, shallow and hold their water.
- [ ] Speed test on the PC and Xbox.

## PERF1 — Speed test, measure half (2027-01-01) — 10 minutes
Setup: any spot in the world with the lights and shadows on; on PC set automatic graphics off; Xbox too. Have a phone or camera for the result panel.
- [ ] Output has **no errors** on Play.
- [ ] menu > SETTINGS > SPEED TEST > RUN, stand still → countdown, steps, then a result panel; the world looks as before.
- [ ] Run again, press Backspace / B mid-test → stops; shadows, lamps and map come back at once.
- [ ] Reset character mid-test → same (test stops, shadows, lamps and map come back).
- [ ] On PC (automatic graphics off) and Xbox, photograph the panel → all lines readable, no "?" for CPU/GPU.

---

## FIX3 — Hands and arms (2027-01-01) — 8 minutes
Setup: a garage and a rifle (Dev panel gives one); stand by an Assembly Bench with a part to clean.
- [ ] Output has **no errors** on Play.
- [ ] Hold the rifle, hip then aim → tan gloves, grey sleeves, thicker arms, no cut-off sleeve end.
- [ ] Hold T for 6.5 s → both sides of the rifle shown, arms never cross, magazine still comes out, the right wrist never looks broken and the left arm never cuts into the gun.
- [ ] Reload and sprint, and let go of T midway → no sleeve end or arm flip on screen.
- [ ] Clean a part at the Assembly Bench → grey sleeves, tan gloves, watch on the left arm only.
- [ ] Hold the rifle → tan gloves; a silver watch with a dark face and white hands on the left wrist only, no strap on the right.
- [ ] Empty hands, look down → your torso and legs; the same rounded arms that hold the gun (not blocks), watch on the left, following your walk, nothing flickering or floating.
- [ ] Wear the vest, look down, with and without the rifle → the vest shows with a pouch per slot; take it off on the health card → it goes.
- [ ] With the rifle out, look straight down → body and legs, no second pair of arms.
- [ ] Look level, then slowly down → no chest, neck or vest until you look nearly straight down; the slim vest never cuts into your arms; walk up to a wall and look down → you don't see through it.
- [ ] Use a machine and a menu, then come back → body and arms still look right; die and respawn → dressed again.

## FIX2 — New map marker (2026-12-31) — 10 minutes
Setup: a new save or Dev panel reset so you have a garage on the valley map; stand near the corner minimap, with the big map (N / D-pad Up) ready.
- [ ] Output has **no errors** on Play.
- [ ] *FIX2 (new map marker):* open the big map → smooth orange arrow, even rim, no gap inside the arrow head.
- [ ] Turn on the spot watching the corner map → heading obvious, edges stay clean.
- [ ] Walk over grass, road and roofs → marker stays readable.
- [ ] Open the big map facing east or south → the two sight lines turn with the arrow and fade outward.

---

## TERM3 — Terminal guide you can follow (2026-12-31) — 15 minutes
Setup: a new save (or Dev panel reset) so the guide plays; stand at the Terminal with a gamepad, a mouse and the phone emulator ready.
- [ ] Output has **no errors** on Play.
- [ ] Desktop: press Y or GUIDE on the Terminal and follow it → each step moves on once you do it; then 3 cards, the last ending at Log out.
- [ ] Repeat with controller, mouse/keyboard and phone emulator → wording and arrows match the device.
- [ ] New save, at the magazine step: order, check out and log out just by following it → works; watch a round or magazine in another category to finish the step.
- [ ] Press B or Close early mid-guide → it points you back to Black Market.

---

## Shop tips, material icons, pause menu (2026-12-31) — 5 minutes
- [ ] Output has **no errors** on Play.
- [ ] Terminal: materials show the same icon as your backpack, not a turning block.
- [ ] Shop menu > Layout: bullet list; buttons change between keyboard and controller; nothing overlaps or cuts off.
- [ ] RANK tile shows H / D-pad Down; pressing or tapping it (rifle away) opens the shop menu.
- [ ] Gear menu: Saves, Settings, Help, Lifetime stats; LB / RB and Q / E cycle all four.

---

## TERM2 — One category per page (2026-12-31) — 10 minutes
Setup: Dev panel → Terminal Blueprint in place; stand at the Terminal with enough Cells for an attachment; have a gamepad and a mouse ready; a new save (or the Dev panel reset) for the Ammo tutorial check.
- [ ] Output has **no errors** on Play.
- [ ] Terminal > Black Market > Attachments: D-pad or stick down past the last row, then up → next category named with "2 / 4", then back.
- [ ] Mouse wheel and tap NEXT / ▲ → same; an overflowing page scrolls before it turns.
- [ ] Last page, press down → BUY bar; LT/RT change quantity, A and X still work. On other pages A, LT/RT and X work without reaching the bar.
- [ ] New save on the Ammo tutorial → the arrow finds the card or NEXT.

---

## TERM1 — Calmer Terminal (2026-12-31) — 10 minutes
Setup: Dev panel → Terminal Blueprint in place; stand at the Terminal; have a gamepad and keyboard ready for the last two checks.
- [ ] Output has **no errors** on Play.
- [ ] Open the Terminal → one ping, screen viewed square on.
- [ ] Look at all four edges → even gap, nothing over the bezel at left or top (if it still spills, screenshot it: TerminalModel's Screen part may not match the visible glass).
- [ ] Move with mouse / D-pad, back out with B or Backspace → silent.
- [ ] Press any button (Buy, LT/RT, X included) → one beep.

---

## SHOPUI2 — Shop menu tabs (2026-12-31) — 10 minutes
Setup: Dev panel → blueprints in the backpack and a Storage Crate with a print in it; a rifle in hand for the first check, then put it away; use a phone-size screen for the last check.
- [ ] Output has **no errors** on Play.
- [ ] Rifle away, press H / D-pad Down → the shop menu opens on **Shop Rank**.
- [ ] LB / RB, Z / C and clicks on the tab names → switch between Shop Rank, Blueprints and Layout.
- [ ] Blueprints tab by your open crate → pick a print, Enter / A takes it out; away from the crate the button is greyed with no glyph.
- [ ] Layout tab → R / LT or its button starts Reorganize Shop.
- [ ] Phone emulator, landscape and portrait → nothing cut off, buttons easy to tap.

---

## INV1 — Inventory UI rework (2026-12-31) — 10 minutes
Setup: Dev panel → blueprints and a gun; keep parts and a blueprint in the backpack; craft or drop a Storage Crate in the garage; use a phone-size screen for the last steps.
- [ ] Output has **no errors** on Play.
- [ ] Open the backpack with a gun, parts and a blueprint → cream Stencil Plate window, tiles fill the slots, text readable, no grey boxes and **no Destroy button**.
- [ ] Pick a slot → orange edge on the picked slot; the gun stat card draws on top of the grid.
- [ ] Swap gamepad / keyboard / touch → button glyphs follow the control (none on touch); hotbar numbers show only with the backpack closed.
- [ ] Open the Storage Crate beside the backpack (also on a small phone screen) → same cream look; store and take out both work.
- [ ] Open the shop menu (D-pad Down / H / SHOP) → Reorganize Shop is there by button; LT and R start move mode; B leaves.
- [ ] Look at the hotbar, a Storage Crate and the shop menu → only finished rifles have a word (WASP / MINI); counts still show.
- [ ] Pick a rifle → name, rarity and 4 bars with no numbers fit above the buttons; open its stat card → cream, dark logo, grip and stock scores on a cut rifle, X and paging work.
- [ ] Each tile with an item → a rarity stripe on its edge, and the stripe colour matches the item's rarity.
- [ ] Open the backpack → the health / vest card is its own window to the right of the inventory, with a visible gap between them.
- [ ] Hold the rifle in slot 2, open the card and Take off the vest → hands free, hotbar shows 1 slot, rifle still in the backpack.
- [ ] Rejoin the server → the vest is still off, hotbar still 1 slot.
- [ ] Put the vest on → hotbar back to 2 slots.
- [ ] Phone: pick a slot → the card is hidden; tap **My vest** → the health / vest card comes back and names the vest.

---

## Magazines bought or found (2026-12-31)
- [ ] Black Market > Ammo + Mags: Magazine 120, Fast 180, Extended 220; buy a Fast one and get it in the box
- [ ] Black Market > Materials: no Nylon Filament
- [ ] Clear a raider camp a few times: a crate sometimes holds a magazine you can take

## ICON1 fixes (2026-12-31)
- [ ] No vest → the hotbar shows slot 1 only, also with empty slots.
- [ ] Game Settings > Security > Allow Mesh / Image APIs on, cut a part → white edge lines on the mill.
- [ ] Print a grip → its card shows material and printer score; a milled grip shows material, score, weight.
- [ ] Job sheet and Bench Mill, Drill Press, Lathe titles → names only, no T-numbers.

## ICON1 — Icons and gun cards (2026-12-31) — 10 minutes
Setup: a save with a receiver cut and gun 1 with a sight and paint fitted, a phone-size screen (or the emulator), Dev panel if needed.
- [ ] Output has **no errors** on Play.
- [ ] Open the backpack with a cut receiver and a rifle with a sight and paint → cream plates, italic WASP / MINI across the top; the rifle fills two slots and shows its attachments.
- [ ] Part card and gun card on a phone-size screen → Stinger band, whole card fits; no Edge Tool row unless the part is tooled.
- [ ] Rifle on the hotbar → drawn two squares wide, still one slot; number keys, D-pad and tap each pick the right slot.
- [ ] Open the Crate, E-Forge and CNC screens → pictures sit above their cards, no stutter.

## GUIDE3 — Arrows for the early steps (2026-12-31) — 8 minutes
Setup: a save at the magazine step (past the first drawing if needed), 500+ CELL$ and gun 1 in hand or in the Storage Crate, tips on, Dev panel if needed.
- [ ] Output has **no errors** on Play.
- [ ] At the magazine step, take the magazine into hand and drop it → Merv's arrow over it; gone once stowed.
- [ ] Sell gun 1 with 500+ CELL$ → card "NEW: EDGE TOOL", marker and trail to the Terminal, one ping.
- [ ] Buy the Edge Tool → card line, marker and trail all go.
- [ ] Decline the sale, or sell with under 500 → card line only, "Earn a bit more first".

## Guide, trail and markers fixes (2026-12-30) — 10 minutes
- [ ] New save: no drawing guide and no trial print prompt until you call your truck (Terminal > Vehicles); both work after.
- [ ] Waypoint on the map: orange dots run from you along the roads, on foot and driving; near a door they go through it.
- [ ] "Your Truck" arrow and map mark (gone while seated); large "Your Garage" arrow (gone while inside).
- [ ] Without the Mini drawing the old machine shop camp says LOW DANGER.
- [ ] Mill and Lathe job sheets say Wasp Receiver, Barrel, Stock and Grip; nothing says Custom.

## GUIDE2 — Next-step prompt (2026-12-30) — 10 minutes
Setup: a new save at the start of the tutorial, tips on, Dev panel if needed. Have the truck and the old machine shop within reach.
- [ ] Output has **no errors** on Play.
- [ ] Finish (or skip) the tutorial → "THE FIRST DRAWING" card, a ping, and a marker on the Terminal
- [ ] Call the truck, get in, drive → the line and marker follow to the old machine shop
- [ ] Cut the door bars, take the drawing → line says bring it home
- [ ] Pin it on a garage wall, then load it on the Mill → pin / Mill lines, then the normal job card returns
- [ ] Turn tips off → line, marker and ping stop

---

## SHOPUI1 — Shop menu (2026-12-30) — 8 minutes
Setup: a save past the tutorial with the Storage Crate placed and holding 10 or more things (Dev panel if needed), the Stinger Wasp Rifle trial print in the crate, and a 375px-wide window or phone for the last check.
- [ ] Output has **no errors** on Play.
- [ ] Open the supply crate outside (and later your placed Storage Crate) → the print lies flat on top of the parts, hidden under the shut lid; E / X Take it works, and the parts under it can still be taken.
- [ ] Take it → the card says pin it with your button; pin it on a wall → the pin prompt never comes back.
- [ ] Print in hand, press D-pad Down / H → it puts away; press again → the Shop menu opens; B / H / X closes it.
- [ ] Rifle out → D-pad Down still inspects and toggles AUTO / SEMI, and the menu stays shut.
- [ ] 375px phone, tap SHOP → blueprint names and status read in full.

---

## Trial print (DWG2, 2026-12-30) — 6 minutes
Setup: a save past the tutorial with the Storage Crate placed (Dev panel if needed), a garage wall to pin on, and a Stinger Wasp Rifle trial print in the Storage Crate.
- [ ] Output has **no errors** on Play.
- [ ] Open the Storage Crate → E / X Take it → the print is in your hand.
- [ ] Pin it on a wall → the gun name is italic, the Stinger logo shows, the outline shows, and there is no drawing number.
- [ ] Take it down, then press H / D-pad Down → it puts away and you get out.
- [ ] Rejoin and die → the print is still where you left it.
- [ ] Click the power gauge or press P → nothing opens; kW still reads.

## Printed drawing (DWG1, 2026-12-30) — 10 minutes
Setup: a save with the light receiver (Dev panel), the old machine shop drawing in hand (Dev panel), a garage wall to pin it on, and the Mill open on T-10.
- [ ] Output has **no errors** on Play.
- [ ] Old shop paper held about 5 studs away → logo, company name, gun name and outline are readable; nothing mirrored or overlapping.
- [ ] Hold it at your garage wall → the see-through copy shows the same face.
- [ ] Pin it on the wall → the outline matches the Mill's T-10 outline.
- [ ] Look at the wasp drawing → it reads as a wasp with its stinger out.

## Stinger Wasp Mini (SMG1, 2026-12-30) — 12 minutes
Setup: a save past the tutorial with the light receiver owned (Dev panel), a raider you can fight, Dev kit "Stinger Wasp Mini", a suppressor and a front grip in the stash, and the Assembly Bench.
- [ ] Output has **no errors** on Play.
- [ ] Dev kit "Stinger Wasp Mini", fire at a raider → faster fire than the rifle, 13 damage a hit, kick you can control.
- [ ] Aim, reload and inspect with the suppressor and front grip → short gun; nothing floating or gapped; hands sit on it.
- [ ] Build one on the Assembly Bench → parts don't jump; the name says Wasp Mini.
- [ ] Drawing picker and T-10 cards → longer names fit.
- [ ] Mk1 names now read Wasp (Stinger Wasp), on the rifle and in menus.

## Messages you can't miss (GUIDE1, 2026-12-30) — 10 minutes
Setup: a save past the tutorial, with and without a rifle in hand (Dev panel), a home raid you can trigger (Dev panel), a camp you can fight, and the phone emulator in portrait.
- [ ] Output has **no errors** on Play.
- [ ] Trigger a Merv line, with and without a rifle → bigger text on a dark backing that fades; clear of the hotbar and ammo.
- [ ] Merv line with a rifle while a hands-on toast shows → no overlap.
- [ ] Start a home raid → big orange-bordered card; long thief titles fit; the stolen note sits just under it.
- [ ] Fight a camp and open its crate → plain card; crate list below it, no overlap.
- [ ] Portrait phone emulator under 380px → raid card, note and crate list fit; nothing covers the thumbstick or jump.

## Reload hands and inspect (FT11, 2026-12-30) — 15 minutes
Setup: a save past the tutorial with a rifle and rounds, a 20, 30 and 40 magazine, a 2x Scope and a red dot (Dev panel), a plain wall in reach, and a jammed rifle for the jam clear (Dev panel). Sounds need the Studio upload step below first.
- [ ] Output has **no errors** on Play.
- [ ] Reload with an empty mag, then with a part-full one → hand swaps the magazine both times, pulls the charging handle only when empty, sounds in time.
- [ ] Hold T (D-pad Down) → both sides of the rifle shown, magazine raised with rounds matching the ammo count, seated again, grip hand stays on.
- [ ] Release T, then fire or reload mid-inspect → magazine goes back cleanly, no stray parts or camera clipping.
- [ ] Try the 20 / 30 / 40 magazines with a scope and a red dot, plus a jam clear → hand and rounds fit, handle racks.
- [ ] Luke uploads from assets/sounds: gun_mag_out, gun_mag_in, gun_bolt (re-upload), gun_bolt_back, gun_cloth, gun_mag_rattle (new) → ids pasted into Sounds.luau, each plays in Studio.

## Punchier shot (FT10, 2026-12-30) — 10 minutes
Setup: a save past the tutorial with a rifle and rounds, the 2x and 4x Scopes and a Suppressor and FlashHider (Dev panel), a plain wall and a Bench in reach. The last check needs a second player (Studio local server).
- [ ] Output has **no errors** on Play.
- [ ] Hold AUTO from the hip → thin smoke, a longer flash, bigger brass, no frame drop.
- [ ] Aim with irons or the dot, then a 2x/4x scope (also right after hip fire) → target stays clear, no smoke in the scope.
- [ ] Fit Suppressor, then FlashHider → less flash and smoke.
- [ ] 2-player: watch the other fire → smoke lingers briefly at their muzzle.

## Camera motion (FT9, 2026-12-30) — 10 minutes
Setup: a save past the tutorial with a rifle and rounds, a plain wall and a Machine, a Bench and the Terminal in reach. The last check uses a gamepad, a mouse and a phone emulator.
- [ ] Output has **no errors** on Play.
- [ ] Walk, sprint, strafe and jump, rifle away then out → wider view, wider still sprinting, leans toward the strafe, short dip on landing.
- [ ] Aim each sight while strafing and just after landing, then fire → shot hits where the dot is.
- [ ] Use a machine, bench and Terminal (also leaving while sprinting or aiming), then walk → their views look as before and yours returns to the same width.
- [ ] Settings > Camera motion 0% (gamepad, mouse, touch) → plain old view, no lean or dip.
- [ ] With the rifle out, check the wider view doesn't make it look too small.

## Scope you look through (FT8, 2026-12-30) — 10 minutes
Setup: a save past the tutorial with the 2x and 4x Scopes (Dev panel, +1 each) and a plain wall in reach. Also both rifles on the Assembly Bench. The last check uses a wide screen, a phone emulator, a gamepad, and your back to a wall.
- [ ] Output has **no errors** on Play.
- [ ] Fit 2x then 4x and aim → gun stays, thin eyepiece ring, clear glass with no receiver, barrel or mount in it.
- [ ] Turn and fire a burst → gun and scope shift slightly, reticle stays inside the glass, shots land on it.
- [ ] Both rifles on the bench and in hand → clean hollow scopes (no chunky or jagged tube), rail and mount sit right, sliding the optic works.
- [ ] Wide screen, phone, gamepad, backed against a wall → scope stays in view, nothing cuts through your view.

## Hit reactions (FT7, 2026-12-30) — 10 minutes
Setup: a save past the tutorial with gun 1 and rounds; a raider camp in reach, with a plain wall and a door nearby. The last check uses Studio's phone emulator.
- [ ] Output has **no errors** on Play.
- [ ] Shoot a raider's body, then its head → white 20 on the body, then an orange number on the head (red on the last hit), a jolt and a puff.
- [ ] Kill one from the side or behind → they fall away from you.
- [ ] Shoot a wall and a door, then open the door → holes fade after about 20 s; holes on the door vanish when it moves.
- [ ] Phone emulator, hold auto fire → numbers stay readable, no stutter.

## Slot cutter (MS8, 2026-12-29) — 10 minutes
Setup: a save past the tutorial's first job with the Depth Stop (now the Slot Cutter) bought (Black Market > Materials) and a Mill; T-05 drawing available. Fit the cutter on one Mill for the first checks; a second Mill with no cutter for the last one.
- [ ] Output has **no errors** on Play.
- [ ] T-05 with cutter fitted, SLOT ON (LB/RB, key 1, click or tap), plunge and drag flat, then upright → straight round-ended slot, drift and rim ignored.
- [ ] Box off a small patch of body → it falls out.
- [ ] Finish and pick an edge look → slots open from both sides, WEIGHT drops.
- [ ] Assemble the rifle → slots on the gun, attachments flush.
- [ ] An already-shaved part still shows in the backpack and on the gun.
- [ ] Other receivers cut as before.

## The Depth Stop (MS4, 2026-12-29) — 8 minutes
Setup: a save past the tutorial's first job, with 250 CELL$ or more (Dev panel gives Cells), and a Mill. Two Mills in the garage for the second-Mill check.
- [ ] Output has **no errors** on Play.
- [ ] Terminal > Black Market > Materials → buy the Depth Stop once, shows OWNED, CELL$ drops (earlier owners already OWNED)
- [ ] At the Mill press F / controller Y / tap at the cradle → the orange-collared rod appears, Y doesn't open the backpack; again takes it off
- [ ] Fitted, cut a Light or T-05 receiver pocket → recess shows in the reveal and on the gun; T-01 too in the reveal
- [ ] With a second Mill: no Fit offered while the first holds the stop; no prompt mid-job
- [ ] Ignore the pocket → same score and pay as before
- [ ] Walk up to the cradle: is its position and height right?

## Bringing it home (EX3, 2026-12-29) — 10 minutes
Setup: normal save, no Dev panel: tutorial done, a gun, a garage. To retest, the Dev button "Lose the Light Receiver drawing" resets it; Merv will not repeat his line.
- [ ] Output has **no errors** on Play.
- [ ] Tutorial done, a gun, a garage → Merv mentions the shop; the map shows "Old machine shop"; clicking it sets a waypoint.
- [ ] Before pinning, open the Mill → Light receiver is locked ("Find its lost drawing").
- [ ] Drive there, cut in, take the drawing, drive home → the card still shows.
- [ ] In your garage, look at a bare wall → a see-through drawing follows where you look; E / X / tap pins it there; the card and map marker are gone. It doesn't show on the floor, the roof, the garage door or behind a machine.
- [ ] Press E / X / tap on the hung drawing (Take it down) → it is in your hand; pin it somewhere else.
- [ ] Take it down, press H / D-pad down / touch DRAWING → it is put away; the Mill still offers the Light receiver. Press again → it is back in your hand.
- [ ] Try each garage wall, high and low → note any bare wall where the see-through drawing won't show.
- [ ] Open the Mill → Receiver tile is marked NEW; choosing it opens Light receiver, also marked NEW.
- [ ] Start a Light receiver → the mark is gone next time.
- [ ] Save and rejoin → drawing still on your wall, still unlocked, gone from the shop for you. (A test copy that saves nothing cannot check this.)
- [ ] Two players → one cuts the door, each takes their own copy.

## The old machine shop (EX2, 2026-12-29) — 8 minutes
Setup: Dev panel "Go: camp 3" is fine.
- [ ] Output has **no errors** on Play.
- [ ] Walk to the shed west of the north way in → closed rusty door, two steel bars, no way in.
- [ ] Look closely down both sides, the top and the bottom of the shed door → you can't see inside until it falls.
- [ ] Put the rifle away, point at the door, then a frame post → "Cut the bars", then "Too thick for this torch".
- [ ] Cut one bar → "Steel bar" tag, no metal, the door stays.
- [ ] Cut the other → the door tips inward with dust; you can walk over it.
- [ ] E / X / tap on the drawing → the paper vanishes, "Carrying a drawing" card appears, nothing new in the backpack.
- [ ] Go down → Merv says it is back at the shop, the card is gone, the drawing is back on the wall.
- [ ] Take it again and rejoin → not carrying; drawing on the wall.
- [ ] After the camp fills with you over 120 studs away → the door and bars are whole again.

## Operations split from drawings (MS3, 2026-12-28) — 3 minutes
Nothing should look or feel different.
- [ ] Mill: start the Mk1 Receiver and a Custom Receiver → both load, the cutter looks and cuts as before.
- [ ] Mill: Stock or Grip, and Lathe: a barrel → loads and cuts as before.

## Job sheet and screen layouts (MS2, 2026-12-28) — 8 minutes

- [ ] Operate the Mill → the view glides up to its screen: three tiles, Receiver, Stock, Grip. The Lathe: Barrels, Parts.
- [ ] Pick a tile → its job sheet: the part's shape, its name, what it uses, START JOB. BACK / B returns to the tiles.
- [ ] Under Receiver, A / D, D-pad or the arrows flip drawings. A locked one is greyed and the button says why.
- [ ] New save: overcut the first receiver past the limit → PART RUINED, "+1 Metal Billet - try again". After one good receiver, a ruined part gives a Scrapped Part.
- [ ] Both machines: Abandon before cutting → your metal is back. Cut a little, Abandon → Scrapped Part.
- [ ] Stock and Grip: W / S, D-pad up / down or tapping the material line swaps Polymer and Wood.
- [ ] START JOB → the view glides back to the metal and you can cut. X / B / Backspace closes and gives your view and walking back.
- [ ] Tap targets work: arrows, material line, START JOB, X. Check on a phone or the device emulator.
- [ ] No billet → NEED METAL BILLET. No fuel → NO POWER at the top.
- [ ] Cutting: TOO FAST takes over the middle and the percent moves to the top line; an overcut shows on the top line.
- [ ] Lathe: the same job sheet; its screen looks the same size as the Mill's and is clear of the chuck.

## Machine screens (MS1, 2026-12-28) — 5 minutes

- [ ] Walk up to the Mill → its glass screen is on a short arm beside the column, not out to the left.
- [ ] Operate → the screen shows the drawing and a percent, and never moves with your view. No tiles across the top.
- [ ] Cut fast → TOO FAST. Cut into the part → OVERCUTS 1 / n, then ONE SLIP LEFT near the limit.
- [ ] Cut at the far left and far right of the metal → the screen is still readable.
- [ ] Pause → Abandon → Abandon again → the Scrapped Part card comes up and you can leave.
- [ ] Finish a part → the screen says DONE, then the rarity when the card appears.
- [ ] The same on the Lathe: its screen is on a post behind the chuck, clear of it; percent and warnings only, no line readout.
- [ ] Walk round both machines without cutting → each screen sits square to the machine, leaning back a little; no arm or post poking through its face.

## The light receiver (EX1, 2026-12-28) — 5 minutes
Dev panel in Studio. Numbers are first guesses: say if the difference is too small or too big.
Setup: Studio → Script Sync connected (Shared too) → Play → Dev panel > Guns.
- [ ] Output has **no errors** on Play.
- [ ] Dev panel > Guns: take "Mk1 Rifle, Common" and "Mk1 Rifle, Common, light receiver", then "+100 Rifle Rounds". Aim and shoot both → the light one brings its sights up sooner, shoots a little faster and kicks clearly more.
- [ ] Run with the light rifle in hand, then with the normal one, then with none → you are a little faster with the light one only.
- [ ] The same with the two Legendary rifles → you still feel the difference.
- [ ] Look at the light rifle's card in the backpack → it says LIGHT RECEIVER; the normal one doesn't.
- [ ] "Lose the Light Receiver drawing", open the Mill, Rifle → the "Light receiver" card is grey and says "Find its lost drawing".
- [ ] "Own the Light Receiver drawing (T-10)", open the Mill again → the card opens, and "Receiver" still cuts your normal custom one.
- [ ] Cut a light receiver with a Metal Billet → it has a second window. Can you tell it from a normal one on the finished rifle?
- [ ] Leave and join again → you still own the drawing.

## The truck carries things (TY4, second try, 2026-12-28) — 10 minutes
*Luke tried the first version on 2026-12-28: no snapping, no limits, and pieces hung in the air when he drove off.*
Setup: Studio → Script Sync connected (Shared too) → Play → Dev panel > Go to.
- [ ] Output has **no errors** on Play.
- [ ] "Own the grey truck", then "Truck: put it in front of my garage" → a bench with three places in front, a wheel well with a seat on each side of the bed.
- [ ] "A long wreck piece in my hands", stand at the side or back of the bed, let go (E / X) → it falls in and lies where it lands. Do 4 or 5 → they pile up.
- [ ] Drive off right after letting go, brake hard, turn at full speed → everything stays in the truck, nothing hangs in the air behind you.
- [ ] Stop, take one out from the bottom of the pile → the others fall into place.
- [ ] Call the truck again from the Terminal → the load lies in the new one the same way.
- [ ] Drop 6 or more on the road and on your garage floor → never refused. E / X on one on your floor → the metal goes in your backpack.
- [ ] Cut a short piece off a wreck, drag it over the bed and let go → it rides along too.
- [ ] Two players: a friend at the front gets the bench, at the back a wheel well. Five fit.
- [ ] Watch for: a load that shakes or tips the truck, a piece that falls through the bed, sinks into another or exists twice.

## The fuse box, second try (RAID3, 2026-12-27) — 5 minutes
*The thief, the scrap and the backpack passed Luke's playtest 3. Only the box and the fuses changed.*
Setup: Studio → Script Sync connected (Shared too) → Play, Dev panel > Fight > "Break the machine near me".
- [ ] On the mill, lathe, drill press, printer, E-Forge and CNC → the box sits flat on the machine, no air behind it. A machine with no flat spot gets a box on a post with a pipe.
- [ ] The burnt fuse → black with a glowing middle and an orange outline, on a light panel. Easy to find?
- [ ] Grab it, ten times on different machines → out on the first grab every time, also when you let go fast; it drops to the floor.
- [ ] Then the new fuse gets a green outline. Drag it over → from about halfway it goes in by itself: click, sparks, machine works.
- [ ] New fuse in first → big bang, it goes back to its clip.
- [ ] The roof box's cables still drag and click in as before.
- [ ] Phone and controller too.

## Small scrap and the torch (TY3b, 2026-12-27) — 10 minutes
Setup: Studio → Script Sync connected (Shared too) → Play in the valley → Dev panel > Go to > "Go: next small scrap". Put the rifle away.
- [ ] Press it a few times → a barrel, road sign, sheet, girder or axle each time, on the ground, not in a road, a wall or water. The log says "[Wreck] 30 of 30 small finds placed" (or nearly).
- [ ] Point at a barrel → it gets an outline, a line shows the cut, a tag shows the metal on each side.
- [ ] Press once and let go → it cuts through by itself. **Ten cuts in a row, does every press work?**
- [ ] While one cut burns, press on another block → "Next", and it follows by itself.
- [ ] Stand too far away and press → "Get closer"; step closer within a second → it cuts.
- [ ] Walk off during a cut → it stops and says "Stay close while it cuts".
- [ ] Cut a road sign low on its pole → pole and sign fall. Hold RT to drag a piece, Y to stow → it's in the backpack.
- [ ] **Is 2 to 6 metal per find the right amount?** Do you find enough of them just driving around?
- [ ] "Go: rail car (torch)" → "Needs a bigger torch". Dev panel > "Rail car: whole again, this torch cuts it" → now you can cut it.
- [ ] With the rifle out, RT shoots and never cuts. Touch: a tap cuts.
- [ ] Two players: both see the cuts; you can't take a piece the other cut off.

## Your card in the backpack (2026-12-27) — 3 minutes
Setup: Studio → Script Sync connected (Shared too) → Play.
- [ ] Open the backpack → on the far right a card: YOU, health bar with the number, one line ("Fit and well"), a HELMET slot (empty) and a VEST slot.
- [ ] No vest → "None: 1 hotbar slot". With the vest → "BASIC VEST, 2 hotbar slots".
- [ ] Dev panel > Fight > "hit 25", then open it → the bar is down and says "Hurt", then "Getting better".
- [ ] Small phone screen → the card shows until you pick an item, then its details; tap an empty slot → the card again.
- [ ] Next to an open storage crate → the card hides, so both still fit.

## Backpack: 32 slots (2026-12-27) — 3 minutes
Setup: Studio → Script Sync connected (Shared too) → Play.
- [ ] Open the backpack → no materials column, just 4 rows of 8.
- [ ] Buy 3 billets → one slot, x3. Buy one more → a second slot.
- [ ] Your old save with more materials → nothing is lost, the backpack scrolls.
- [ ] With the storage crate open: both panels fit, stacks move both ways, the controller crosses between them.
- [ ] Spin the materials wheel → "A drone is bringing it to your garage", a box with 20 pieces arrives.

## First raid, start to finish (RAID1-RAID4, 2026-12-27) — 15 minutes
*Start here. The four lists below are for when something looks wrong.*
Setup: Studio → Script Sync connected (Shared too) → Play, Dev panel > Fight.
- [ ] Your old save: 2 hotbar slots instead of 4, everything still in the backpack.
- [ ] "Raid: forget raid + vest" → 1 slot. Put a second item on the hotbar → it swaps, nothing lost.
- [ ] Rifle in hand, a billet on the floor, door shut, "Raid: real start (60 s)" at your garage → Merv's line and RAID IN counting down.
- [ ] Open the Terminal or a machine → the number stands still, and goes on when you close it.
- [ ] Wave 1: 2 raiders and a drone. Let the drone finish → power off; fix the three wires in the roof box.
- [ ] Wave 2: 2 raiders and the thief at your door. Let him take something once, shoot him the next time.
- [ ] Go down once → it all starts over, your things are back, the power is on.
- [ ] Win → a glowing vest; walk over it → "BASIC VEST: 2 hotbar slots".
- [ ] Main screen and load again → vest still there, no second raid.
- [ ] Without the Dev panel, on a brand-new save: the tutorial works with 1 slot; gun 1 does not start the raid; gun 2 with rounds does.
- [ ] Phone and controller: the card, the wires and switching items with 1 and 2 slots.

## RAID3 — The thief (2026-12-27) — 12 minutes
Setup: Studio → Script Sync connected (Shared too) → Play, rifle and rounds, Dev panel > Fight.
- [ ] **First (he stood still in Luke's playtest):** "Raid: thief only" → he sets off within about 3 seconds. If he slides through something, the log has a line "[Raider] errand:" with the reason: tell Claude that line.
- [ ] A billet on the floor, a second rifle in the open crate, door shut, "Raid: thief only" → an orange THIEF bangs on the door with a bar on it, the card says THIEF AT YOUR DOOR, it opens after about 10 seconds.
- [ ] Shut the door before he is in → the bar starts from zero. Leave it open → he walks straight in.
- [ ] Let him in → after about 3 seconds he has the rifle, not the billet; he glows, runs, and doesn't shoot while he carries it.
- [ ] Shoot him while he carries → the rifle lies where he fell; Y stows it, with the same rarity, attachments and wear.
- [ ] Let him get away → "They dropped your ... down the road", a marker and a pin on the map and minimap; drive there and pick it up.
- [ ] Crate shut and floor empty → he leaves with nothing.
- [ ] A garage full of machines, and the truck parked at the door → he still finishes and never hangs the wave.
- [ ] "Raid: start", go down while he carries → the raid starts over and the thing is back where it was.
- [ ] While it lies on the road: main screen and load again → it is home, one copy only.
- [ ] Two players: the neighbour can shoot him but can't pick it up.

## RAID2 — The drone and the breaker (2026-12-27) — 8 minutes
Setup: Studio → Script Sync connected (Shared too) → Play on a brand-new save, rifle and rounds, Dev panel > Fight.
- [ ] "Raid: start" → 2 raiders and a drone; it hovers in front of the garage, on the power box's side, and you can see it from the yard.
- [ ] Leave it alone → the beam to the roof blinks and beeps faster for about 12 seconds, then the power is off, the box smokes and the card says BREAKER TRIPPED.
- [ ] Start again and shoot it (4 body hits, 2 on the eye or battery), from the yard and from the door → it falls and the power stays on.
- [ ] Climb to the box → "Open" (E / X): the door swings open, three loose cables hang under three coloured sockets. No menu.
- [ ] Hold RT / left click on a cable and drag it into the socket of its colour → a click and small sparks, it stays in.
- [ ] Drag one into the wrong socket → a bang, big sparks, and the cable is back where it hung.
- [ ] Let go halfway → it swings back. All three in → the door shuts and the power is back. PC, controller and phone.
- [ ] A print or machine job running when it trips → still finishes. A new one → "Breaker tripped: fix the box on the roof".
- [ ] A Bench Mill cut when it trips ("Raid: trip the breaker") → pauses, and goes on after the fix.
- [ ] Trip it, then go down, or switch save → the power is back.
- [ ] Win with it tripped → it stays off until you fix it.

## RAID1 — Raiders at your garage (2026-12-27) — 8 minutes
Setup: Studio → Script Sync connected (Shared too) → Play, rifle and rounds, Dev panel > Fight.
- [ ] "Raid: start" in your garage → the card says RAID ON YOUR GARAGE, wave 1 of 2, and 2 raiders come from in front of the door.
- [ ] Leave the door open → they shoot from outside and never walk in.
- [ ] Put both down → about 5 seconds later 3 more.
- [ ] Go down in wave 2 → they vanish, you wake at home, and about 8 seconds later it is wave 1 again.
- [ ] Drive more than 250 studs away → they leave. Come back → wave 1 again.
- [ ] Beat all five → RAID BEATEN for a few seconds.
- [ ] "Raid: stop", or back to the main screen in the middle → raiders and card gone.
- [ ] Try two other garages → raiders stand on open ground, no "[HomeRaid] no open ground" in Output.

## Raiders drop rounds (2026-12-27) — 3 minutes
Setup: Studio → Script Sync connected (Shared too) → Play, rifle and rounds, Dev panel > Fight.
- [ ] Put a raider down → an ammo can lies where he fell, with "N rounds" over it (1 to 20).
- [ ] Walk over it → "+N rounds" floats up, a click, and the spare rounds on the ammo counter go up by N, also with the rifle out.
- [ ] Shoot at a raider standing behind a can → bullets pass through it.
- [ ] Full backpack → the can stays and says why.
- [ ] Leave one lying → gone after 2 minutes.
- [ ] A whole camp → do the drops roughly pay back what you shoot? Too much or too little?

## MENU1 — Back to the main screen (2026-12-27) — 6 minutes
*Offline-tested only.*
- [ ] In game: menu → SETTINGS → last row MAIN SCREEN → the red box asks → confirm: fade, the main screen with the slow camera, nothing of the game on top.
- [ ] PLAY → same save → pick another garage: your CELL$, items, machines, things on the floor and rank are all as you left them.
- [ ] Do it twice in a row, and once with another save: no cards, rank news, gun or truck left over from the first one.
- [ ] After coming back you walk, sprint, aim and drive as fast as before.
- [ ] In the middle of a mill cut: it refuses and says why. The same while you are down.
- [ ] With a gun in hand, a block in hand, or sitting in the truck: it works and nothing is lost.
- [ ] Two players: your old garage turns OPEN for the other one.
- [ ] Controller, keyboard and phone can all reach the row, confirm and cancel. The main screen's own SETTINGS does not have the row.

## TUT7 — Choose your garage from the air (2026-12-27) — 6 minutes
*Offline-tested only.*
- [ ] PLAY → new save: the camera hangs over a garage near the metal supplier. No Merv, no path on the ground, no other screens.
- [ ] Left / right goes round all six and back to the first; press fast: it goes where you pressed last. Can you see enough of the garage and its road, or is it too high or too low?
- [ ] CLAIM → fade to black, you stand in that garage with your machines, the supply crate is outside, Merv sends you to it.
- [ ] A save you had played before: its machines, crates and things on the floor are all there after CLAIM.
- [ ] BACK → the save list; pick a save again → the garages come back.
- [ ] Controller (stick, D-pad, LB / RB, A, B), keyboard (A / D, Enter, Backspace), mouse, phone buttons.
- [ ] Two players: the other's garage is grey with their name, and CLAIM is off. Claim one while the other looks at it: it changes on their screen.
- [ ] Load another save in the middle of a game: no picker, same garage.

## U2 — Shop Rank (2026-12-27) — 10 minutes
*Offline-tested only. Use the Dev panel for the quick parts; the rank buttons are under Story.*
- [ ] Load a save: the bar at the top shows RANK, your number and a thin progress bar. Press it: the player menu opens on the RANK page, at your rank.
- [ ] On the RANK page, things that aren't in the game yet say COMING LATER, and no rank looks like it gave you one of them.
- [ ] Dev panel "Reset rank to 1", open the shop: the 4x Scope says "Unlocks at Shop Rank 3" and can't be added. "Next rank" twice, open the shop again: you can buy it.
- [ ] Deliver a job at the Terminal: nothing pops up while the Terminal is open. Close it: "+N RANK, Job delivered".
- [ ] Dev panel "Camp: clear waves" at a camp: 40, 70 or 120 points for LOW, MEDIUM or HIGH, and the message covers neither the wave counter nor the loot list.
- [ ] Dev panel "Next rank", close the panel: a "SHOP RANK" banner with what opened, or what comes next.
- [ ] From rank 6, new jobs ask for Uncommon or better and pay more. At least one easy job still turns up.
- [ ] Phone view, lying flat: the bar clears the minimap and the health card, and all six menu tabs and BACK are on the screen.

## VEH4b — the drive shaft you make (2026-12-26; print added 2026-12-27) — 15 minutes
Luke played it 2026-12-27: it works. The print steps are new.
Setup: Studio → Play on a **new save slot** (a truck that already has a drive shaft counts as having the print). Dev panel: Own the grey truck, and some CELL$. Two Round Stock (Black Market > Materials).
- [ ] Operate the Lathe > Truck → Drive shaft is locked: "Buy its print at the Printshop". The truck's page in the Vehicles app says the same.
- [ ] Printshop > VEHICLES → a third card, **Drive shaft print**, 400 CELL$, with a turning shaft on it. Buy it (mouse, controller, touch) → it says OWNED and the Lathe's drawing opens.
- [ ] Rejoin → the print is still owned.
- [ ] Output has **no errors** on Play.
- [ ] Operate the Lathe → the first choice shows Rifle, Handgun and Truck. The Mill shows no Truck.
- [ ] Truck > Drive shaft > Round Stock, turn it → the result is a stepped shaft called Drive Shaft, with no edge choice.
- [ ] Operate the Lathe again → Drive shaft is locked: "You already made one, fit it at the Terminal".
- [ ] Terminal > Vehicles > your truck → Drive shaft says NOT FITTED and a FIT DRIVE SHAFT button sits between CALL IT and PAINT. Reach it by mouse, controller and touch.
- [ ] Press it → the shaft leaves your backpack, the list says FITTED, the button is gone.
- [ ] Pull away from standstill, before and after → 30 MPH comes clearly sooner (about 1.4 s, was 2.1).
- [ ] Lathe again → "Your truck has one". Printshop > VEHICLES still says OWNED on the print.
- [ ] Rejoin → the shaft is still fitted.
- [ ] New save → Truck > Drive shaft says "Finish your first rifle first"; the tutorial's barrel step works as before.

---

## VEH4a — the Vehicles app, paint and upgrades (2026-12-26) — 15 minutes
Luke played the first version 2026-12-26: it all works. These checks are for the new pages.
Setup: Studio → Play, at your garage, with your truck owned.
- [ ] Output has **no errors** on Play.
- [ ] Terminal desktop → the Vehicles icon is a car seen head-on.
- [ ] Open Vehicles → your truck turns in 3D in the first cell, the other five say EMPTY.
- [ ] Open the truck → it turns in 3D in its own paint, and its upgrades say FITTED or NOT FITTED.
- [ ] Buy a colour → the 3D truck and the real one outside both change; charged once.
- [ ] CALL IT → the drone brings it, as before.
- [ ] Printshop > VEHICLES (LB / RB or a tap) → Tyres and Engine. Buy one → charged once, says FITTED here and on the truck's page.
- [ ] B or Backspace on the truck's page → back to the grid; again → closes. The BACK button does the same.
- [ ] Controller only → you can reach the truck, CALL IT, every colour and BACK.
- [ ] Phone emulator → everything can be read and tapped, and the paint side scrolls.

---

## VEH3 — call the truck from the Terminal (2026-12-26) — 15 minutes
Setup: Studio → Play, at your garage. If your save has no rifle yet: Dev panel > "Own the grey truck". A second player for check 5.
- [ ] Output has **no errors** on Play.
- [ ] Terminal > **Vehicles** (green icon, second row) → one card: Grey truck, "Not out", a big CALL IT button. On a new save without a rifle: "Finish your first rifle and a truck is yours."
- [ ] CALL IT, log out, walk outside → a big drone flies in with a grey truck on cables, lowers it onto the driveway, lets go and flies off; "Your truck is outside" shows. No blink or jump when it lets go.
- [ ] Get in and drive → same truck as before (30 MPH on the dial, wheels turn).
- [ ] Drive away, flip it or leave it far off, walk home, Vehicles → "Out in the valley, N studs away" and BRING IT HOME. Press it with a friend still in the truck → the friend is set down there, the truck goes, a fresh one drops at your garage.
- [ ] Press the button again while it is coming → it is greyed out; only ever one truck.
- [ ] Stand on the landing spot while it comes down → you end up beside the truck, not inside it.
- [ ] Gamepad: D-pad down from Black Market reaches Vehicles, up goes back, A calls, B closes. Touch: the icon and the button are easy to tap.
- [ ] Switch save slot or leave while the drone is in the air → drone and truck are gone. Rejoin → the truck is still yours, "Not out".
- [ ] Buy something at the Black Market → the parcel drone and its card look the same as before.

Watch for: the drone going through trees or the garage, its size next to the truck. Times and heights are guesses in `TruckConfig.drop`.

## VEH2 — the grey truck (2026-12-26) — 20 minutes
Setup: Studio → Play, Dev panel open, a second player (or a second Studio client) for check 8. Gamepad for check 6, phone emulator for check 7.
- [ ] Output has **no errors** on Play.
- [ ] Dev panel > "Truck: put it in front of my garage" → a grey pickup on your driveway, past where the boxes land, facing away from the garage. Try garages 2 and 3 too (their driveways bend) → same, on each driveway.
- [ ] Walk up, press E → you sit in the driver seat, the view ahead is clear, your hands are empty, and the same press doesn't throw you out.
- [ ] W/S, A/D or arrows, Space → the speedometer climbs to 30 MPH in about 2 seconds and drops when you brake; the truck brakes then reverses, steers the right way and stays easy to hold at top speed; the view turns with the truck; wheels roll and the front ones steer.
- [ ] Drive over a road edge and up a dirt hill, stop on the slope → no bouncing, flipping or sliding back.
- [ ] E → you stand beside the truck, it brakes and parks, and you don't get straight back in. Space never throws you out.
- [ ] Gamepad: X in, RT gas, LT brake/reverse, left stick steer, A handbrake, X out → same, and nothing else reacts.
- [ ] Touch: tap the tag, thumbstick up / down / sideways, tap "Get out" → drives and gets out; the button doesn't cover the hotbar or jump button.
- [ ] Second player → sees "Ride", never gets the driver seat, can get out while you drive.
- [ ] Dev panel "Knock me down" while driving → the truck rolls to a stop, you come back at home with working controls and prompts.
- [ ] Call the truck again while sitting in it, then from far away → everyone is set down beside the old spot, one truck stands at home. Switching save slot or leaving removes it.

Watch for: jitter for riders, the camera fighting the turn, the hood blocking the view. Speeds and springs are guesses in `TruckConfig`.

## FT2 — Player health (2026-12-25) — 12 minutes
Setup: Studio → Play, Dev panel open. Hold the rifle with a few rounds for check 2, and have a drone salvage piece and a crate block in your hands for check 4.
- [ ] Output has **no errors** on Play.
- [ ] Dev panel, "Hit me 25" twice → health card, soft red edge and an orange marker pointing at the hit; about 5 s later health starts to refill, then the card goes away.
- [ ] Hold the rifle, start a reload, "Knock me down" → "You're down" for 3 s, back at your garage at full health, gun and rounds still there.
- [ ] "Knock me down" inside the Mill, the Lathe, the Bench (also cleaning), the Terminal and build mode → each one closes, camera and controls work, the job is still there.
- [ ] Hold a drone salvage piece, then a crate block, "Knock me down" → each comes home, exactly one copy.
- [ ] Reset character, and jump off the edge of the map → same screen, back at the garage, nothing stuck.
- [ ] Studio's phone emulator (small phone) and a gamepad → the health card covers nothing (top bar, hotbar, Merv's line, fire buttons).

## Lucky Bullet, Lucky Wheel and camos (2026-12-27) — 8 minutes
Setup: Studio → Script Sync connected (Shared too) → Play, Dev panel > Fight.
- [ ] Output has **no errors** on Play.
- [ ] "Go: camp 1", "Camp: Legendary + bullet", "Camp: clear waves", open the crate → **one Legendary and one Epic** attachment, a glowing golden bullet between them, an ammo can and two different drone parts. Nothing overlaps.
- [ ] Y / F on the bullet → it is in the backpack; the card says to take it to the Lucky Wheel. No spin yet.
- [ ] Map → "Lucky Wheel" beside the metal supplier. "Go: Lucky Wheel" → it stands free, faces you, the words are readable, the sign is lit at night.
- [ ] X / E at it → camera on the wheel, four cards; moving along them repaints the wheel. Controller, mouse and phone.
- [ ] SPIN on each wheel ("+1 Lucky Bullet" for more) → it turns about 6 seconds and the slice at the orange pointer (right side) is what you get. One bullet less, prize in the backpack / CELL$ up.
- [ ] No bullet → SPIN is grey and it says where to find one. Full backpack → "Make room in your backpack first", bullet kept.
- [ ] B closes it; afterwards you walk, look and shoot as before.
- [ ] Camo wheel four times → four different camos. Bench > Attach & Paint > Paint → put one on; it shows in your hands too (Toxic's magazine glows).
- [ ] Two players: the other one sees it turn to the same slice, and can't spin until it stands still.

## Kick, flash, hit sound, reload on the run, crate supplies (2026-12-27) — 5 minutes
Setup: Studio → Script Sync connected (Shared too) → Play, Dev panel: a common and a legendary rifle, rounds.
- [ ] Fire from the hip → the rifle jumps back and up and twists, the view shakes a little, fire at the muzzle lights things up.
- [ ] Aim and fire, iron sights and a red dot → a smaller jump; the dot stays on the target and shots land on it.
- [ ] Hold the trigger → it keeps kicking and settles right after. The common rifle kicks harder than the legendary.
- [ ] Suppressor → hardly any flash. Scope → no fire in the scope picture.
- [ ] Shoot a wall → sparks and a puff. The ground → mostly dust. From far away you can still see it.
- [ ] Sprint, press R / X → the rifle comes half up and reloads while you run. Start reloading, then sprint → it goes on. Firing still waits until you stop.
- [ ] Hit a raider → two rising notes, clearly not the gun; head = higher; the last hit = four notes.
- [ ] A raider's shots → flash at his gun; his misses spark on walls; none in your face when he hits you.
- [ ] "Camp: make HIGH" ten times → the bubble never says Common or Uncommon, and about one in five says Legendary (gold); MEDIUM never Common or Legendary.
- [ ] Open a camp crate, by day and at night → the inside lights up and you can tell what every piece is; shut it → the light goes out.
- [ ] Camp crates → behind the attachments stand an ammo can and materials: rolled each time (billet, round stock, polymer, wood): Common 20-60 rounds + 0-1, Uncommon 40-80 + 0-2, Rare 60-140 + 1-3, Epic 100-220 + 2-4, Legendary 160-300 + two different drone parts (Motor, Camera, Microchip), no materials. "Camp: fill again" a few times → not the same set. Each goes into the backpack by hand.

## The camp's crate and rarity outlines (2026-12-27) — 5 minutes
Setup: Studio → Script Sync connected (Shared too) → Play, Dev panel. Replaces FT5's lid and "take" checks below.
- [ ] "Go: camp 1", "Camp: make HIGH" → by the tents stands a steel crate like the one at your garage: orange latches, trims glowing in the colour the bubble gives. Its lid can't be opened yet.
- [ ] Win (or "clear the waves"), rifle still out, look at the crate → "Put the rifle away first".
- [ ] Rifle away, E / X on the lid → latches pop, lid swings up, two real attachments lie inside. Nothing goes into the backpack by itself.
- [ ] Look at one → outline in its rarity's colour, its name and rarity on the tag.
- [ ] Y / F → in the backpack, and the card lists it. RT / left mouse → you carry it; let go → it falls and can be picked up again.
- [ ] Full backpack → it says so and the piece stays in the crate.
- [ ] "Camp: fill again" → lid shut, new trim colour.
- [ ] At home: look at a rifle and at parts in your Storage Crate, on the floor and in a delivery box → outline in their rarity's colour; things without a rarity get a white one.
- [ ] Two players: each sees only their own finds.

## Bullets — faster and true (2026-12-27) — 5 minutes
Setup: Studio → Script Sync connected (Shared too) → Play, rifle and rounds.
- [ ] Walk sideways and shoot a wall → each streak leaves the barrel and ends where you aim, none start off to the side.
- [ ] Aim at a walking raider's chest at about 40-60 studs → hits without aiming ahead of him.
- [ ] Hold the trigger for a whole magazine → 20 shots, 20 off the counter, no pause; the counter never jumps back up.
- [ ] Sprint, stop, shoot at once → the first shots count.
- [ ] Hip fire → as wide as before.
- [ ] A raider shoots at you → his bullets still look slow enough to dodge.

## FT6 — Three random camps (2026-12-27) — 10 minutes
Setup: Studio → Script Sync connected (Shared too) → Play, rifle and plenty of rounds, Dev panel. The valley does **not** need a rebuild. Camp 3 stands where the grey yard was, so FT5's checks work there with the camp buttons.
- [ ] Start → no `[Camps]` warnings in Output.
- [ ] Dev panel, Fight tab, "Go: camp 1", then 2 and 3 → grey walls round the tents, no wall through a tent, no tree inside.
- [ ] The bubble over the camp → "Raider camp", the danger, the loot rarity and how many. Readable from the road and on the phone emulator.
- [ ] Map → three camps with their danger word.
- [ ] "Camp: make HIGH" → a hit takes 20 (40 head), raiders take 4 body hits. LOW: 10 (15 head), 3 body hits.
- [ ] Win a HIGH camp → two different attachments from one crate.
- [ ] After a win → bubble and map say CLEARED with a clock. "Camp: fill again" → a new roll.
- [ ] Leave mid-fight and come back → same danger and loot as before.
- [ ] The machine bubbles in your garage look and vanish as before.

## FT5 — The loot crate (2026-12-27) — 5 minutes
Setup: Studio → Script Sync connected (Shared too) → Play, rifle and rounds, Dev panel.
- [ ] Fight tab, "Take me to the yard", beat the 3 waves (or "clear the waves") → the crate's lid opens, the counter points you to the crate and counts down to the raiders' return.
- [ ] Open the crate (E / X / tap) → the attachment's name and rarity show, and it's in your backpack. Open again → "already took yours".
- [ ] Fit it on a rifle at the Bench, like a bought one.
- [ ] Full backpack → a clear message, nothing lost; make room and open again → you get it.
- [ ] Fight tab, "Fill it again now" → the lid shuts and the waves start again.
- [ ] Then the real question: was it worth the fight?

## Dev panel — tabs, controller, two rifles (2026-12-26) — 3 minutes
Setup: Studio → Play, controller only.
- [ ] Press **View** → the panel opens on the Guns tab with the first button outlined in orange. LB / RB change tab, stick or D-pad picks, A uses it, B or View closes.
- [ ] Guns tab: "Mk1 Rifle, Common" then "Mk1 Rifle, Legendary" then "+100 Rifle Rounds" → two rifles in the hotbar. Stat cards: about 40 in every stat against 100. Shoot both: can you feel it?
- [ ] Fight tab, "Take me to the yard" → the panel closes by itself. View again → the highlight is still on that button.
- [ ] With the gun in hand and the panel open, D-pad Down moves the highlight and does not change AUTO / SEMI.
- [ ] Mouse (button or **K**) and the phone emulator → everything can be clicked, long names fit.

## FT4 — The grey yard with waves (2026-12-26) — 10 minutes
Setup: Studio → Play, rifle in hand with plenty of rounds (a full run is 12 raiders), Dev panel open.
*First try, one raider (Luke 2026-12-26): not fun, too easy, stupid around walls. Rebuilt with waves; check the new fight:*
- [ ] Start with the controller and **don't touch the mouse** → take the gun out: no ring in the middle, only the crosshair. Put it away and take it out again, open and close a menu: still none.
- [ ] Dev panel, "Take me to the yard" → **no errors** in Output; "WAVE 1 OF 3" under the top bar, 3 raiders.
- [ ] Down all three → "WAVE 1 OF 3 DOWN", about 5 seconds later 4 come, then 5, then "YARD CLEARED"; stay and it starts over after 15 seconds.
- [ ] Hide behind a wall and wait → they come and get you, some round the side. Nobody pushes against a wall or stands still for long.
- [ ] Watch one at a chest-high wall → he ducks out of sight, stands up, shoots over it, ducks again. Legs don't stick out or sink into the ground.
- [ ] Two or more never stand in the same spot; no jumping on walls.
- [ ] Stand in the open → at most two shoot at you at once. A hit takes 10 health, a headshot 15 (halved 2026-12-27: Luke could not win the waves). Fair, too easy or too hard?
- [ ] Go down in wave 2 → you wake up in your garage; go back after 10 seconds: wave 1 again.
- [ ] Dev panel, "Put a raider here", somewhere else → still works, one at a time.
- [ ] Phone emulator → the wave counter covers no buttons.
- [ ] Then the real question: one run with a bad rifle, one with a great one. Want to go again? Could you feel the difference?

## FT3 — One raider (2026-12-26) — 10 minutes
Setup: Studio → Play, rifle in hand with rounds, Dev panel open. Stand outside on flat, open ground.
- [ ] Dev panel, "Put a raider here" → one grey block man about 40 studs ahead, feet on the ground, **no errors** in Output.
*Luke's first fight (2026-12-26): he works and is scary, but too accurate and too fast. Tuned down; check the new feel:*
- [ ] Red health bar over his head → shrinks with each hit, hidden behind walls, gone when he falls.
- [ ] Stand still → a short pause, then slower bursts of 2-3 with a crack and streaks; you last about 4 s at 25 studs, about 7 s at 40. Still scary, no longer unfair?
- [ ] Shoot him: 3 body hits or 2 headshots → he falls over and fades, no blood.
- [ ] Shoot his arms, legs and boots, standing and while he walks → every hit shows the X, clicks and shortens his bar.
- [ ] From the hip: four lines round the dot; hold the trigger → they spread, let go → they close. Aim or sprint → they fade out. Bullets land inside them.
- [ ] Hit marker: white X = body, orange = head, bigger red = down; loud enough over the gun; nothing for a wall. Also through a scope, and on the drone (no red X there).
- [ ] Place him near walls or crates → he ducks behind, steps out to shoot, moves after you hit him; walls stop his bullets.
- [ ] Sprint or slide across him → he hits you clearly less.
- [ ] Press the button again → still only one raider.
- [ ] Watch his feet and walking: sinking, floating, sliding or stuck on a step → tell Claude where.

## MAP11 + TUT6 — The block valley and the new start (2026-12-26) — 20 minutes
Setup: pull, then **close Studio completely** and open your copy again. **Wait until Script Sync is connected** (if it asks about a conflict, keep the files on disk). Run `require(game.ServerScriptService.Server.ValleyBuilder).build()` in the Command Bar, wait for `[Valley] DONE ... land number 84439879`, turn **Workspace > StreamingEnabled ON**, save. A different number = old land: tell Claude.
- [ ] Output has **no errors**, on the build and on Play, and no "OUT OF DATE" line.
- [ ] Play → does it load clearly faster than before? Say roughly how many seconds.
- [ ] New save, garage claimed (TUT7) → you stand in it, door open, facing out; Merv sends you to the crate outside.
- [ ] A save that finished the tutorial, garage claimed → you stand in it with your machines standing there, no tutorial card.
- [ ] Player menu in game, load another slot → same garage, that slot's machines.
- [ ] Walk the fields → flat and easy; no holes, no flickering ground, nothing you fall through.
- [ ] Look round → big flat fields, stepped cliffs, simple trees. Too simple, too busy, or right?
- [ ] You still know the place: Summit, fire lookout, mine, town, factory, harbor, nuclear plant.
- [ ] Every garage: floor level with the ground, driveway reaches the road.
- [ ] Jump in the river → you swim, and you can get out on both sides.
- [ ] Summit road → walkable to the top (parts of it stand high above the ground, like a bridge).
- [ ] Two players → two different garages.
- [ ] N → the map shows the new picture; the six pieces join up with none swapped or blank.
Known: the fire lookout, the mine tower and the big ridge's top can't be reached on foot; the cliffs are walls.

## MAP10 — Square map and a bigger you (2026-12-26) — 5 minutes
Setup: the MAP11 build above (its land number counts now).
- [ ] N → a square map with the buttons and legend beside it. Zoom all the way out → you can still drag it left, right, up and down.
- [ ] Walk to a garage driveway → the marker stands on the same driveway on the big map and the minimap.
- [ ] Turn round → the nose and the light beam point the way you look, on both maps. Big enough?
- [ ] Controller: left stick reaches every corner at every zoom; Y picks legend rows, B comes back.
- [ ] Phone emulator, lying down and upright → the whole panel fits, the legend scrolls.

## MAP9 — The smaller valley, map draft 13 (2026-12-26) — 20 minutes
*The ground is built in blocks since MAP11: use that build and land number.*
Setup: pull, then **close Studio completely** and open your copy again. **Wait until Script Sync is connected** (if it asks about a conflict, keep the files on disk), or you build the old land again. The map pictures are already in. Run `require(game.ServerScriptService.Server.ValleyBuilder).build()` in the Command Bar, wait for `[Valley] DONE ... land number 804593509`, save. A different number = old land: tell Claude.
- [ ] Output has **no errors** on Play.
- [ ] Play → no errors and no "OUT OF DATE" line.
- [ ] Stand at the metal supplier and turn round → the landmarks still show, and it feels like one flat valley with mountains as walls.
- [ ] From the garages → can you see the factory? Does it make you want to go there?
- [ ] Drive the circle: supplier, town, rail depot, River road, factory, supplier → just under 5 minutes at 40, no dead end, never lost. Were you bored anywhere? Where?
- [ ] Two trucks side by side on a main road → plenty of room. Is the dirt road wide enough?
- [ ] Drive off the road across the fields → easy, no bumps that stop you.
- [ ] Harbor → piers and ships in the water, cranes and containers on the dock, nothing across the street.
- [ ] Summit road → drivable to the top, no hairpin you get stuck on.
- [ ] **Does it still feel too big?** Say what to move, or draw on *Kessler Valley layout draft 13*.

## MAP6 — The real map and the new start (2026-12-26) — 15 minutes
Setup: pull, then **close Studio completely** and open your copy again (once: the old builder is still in Studio's memory). Run `require(game.ServerScriptService.Server.ValleyBuilder).build()`, wait for `[Valley] DONE ... land number 804593509`, save. A different number = old land: tell Claude.
- [ ] Play → no red "THIS LAND IS OUT OF DATE" line and no errors in the Output.
- [ ] `StreamingEnabled` off, graphics on Manual and full → from the metal supplier you see the hills all round and the five landmarks. The Output's `[View]` line says what limits the view.
- [ ] Every garage stands on flat ground, with a light gravel driveway to the road and a numbered orange sign.
- [ ] N → drag, mouse wheel, + and -; the badges stay on their places.
- [ ] Click an open garage → waypoint, arrow in the world, Merv flies to that garage once it's marked.
- [ ] Click empty ground → waypoint there; click it again → gone.
- [ ] Legend rows hide and show their badges.
- [ ] Claim a garage → it becomes "Your garage" on the map.
- [ ] Controller: left stick, RT / LT, A, X, Y (legend), B. Phone emulator: drag, pinch, tap.
- [ ] The six picture pieces join up with none swapped, blank or missing: roads, driveways and the harbor on the picture match what you drive on; the minimap shows the same picture.

## MAP5 — The redrawn valley, map draft 12 (2026-12-26) — 25 minutes
Setup: pull, close and reopen your copy of the place, game stopped. Run `require(game.ServerScriptService.Server.ValleyBuilder).build()` in the Command Bar: an older copy keeps the old land until you do. Wait for `[Valley] DONE`, save. The MAP4 map checks below can be done on the same walk.
- [ ] Output has **no errors** on Play. Tell Claude the build seconds.
- [ ] You start in front of a garage on flat ground, not inside a barn or a house.
- [ ] Stand at the metal supplier and turn all the way round → you can see the Summit mast, fire lookout, mine headframe, striped stack, white steeple, and the canyon gap to the north.
- [ ] Drive from each garage to the supplier → short enough? Could you find the way back without the map?
- [ ] Follow the creek south through the rock → it looks like the water cut the gorge.
- [ ] Look at the roads → they stay low and never climb straight over a mountain.
- [ ] Drive onto the concrete dock → level, no step at the edge, nothing on the road. Look at the cranes and ships.
- [ ] Drive the truck road to Brownstone's rail depot → about a minute and a half, never too steep.
- [ ] Walk the beach from the river mouth east → wide sand, no trees or holes.
- [ ] **What should move?** Draw on *Kessler Valley layout draft 12* again if anything is off.

## MAP4 — The smaller valley and the map (2026-12-26) — 20 minutes
Setup: pull, close and reopen your copy of the place, game stopped. Run `require(game.ServerScriptService.Server.ValleyBuilder).build()` in the Command Bar again: an older copy stays at full size until you do. Wait for `[Valley] DONE`, save.
- [ ] Output has **no errors** on Play. Tell Claude the build seconds and the file size.
- [ ] At a garage → the minimap is close up with machine dots. Go about 200 studs away → it zooms out: roads, river, place names, no names on top of each other.
- [ ] Press N → the big map opens, the orange arrow is where you stand and points the way you look. N, Backspace and Close all shut it.
- [ ] Pick "Metal supplier" → a label with the distance leads you there; turn your back on it → an arrow at the screen's edge points the right way. Arrive → "You're there", and it's gone.
- [ ] Click a dot on the map picture → that place is marked. Click it again → cleared.
- [ ] Gamepad: D-pad Up opens it, stick or D-pad moves down the list, A picks, B closes.
- [ ] Phone emulator (small phone) → tap the minimap, scroll, tap a row; nothing covers the hotbar or fire buttons.
- [ ] Open the backpack, a machine or build mode, then press N → the map stays shut.
- [ ] The real place (no valley) → the minimap is as before and N does nothing.
- [ ] **The walk (speed: starter truck):** garage to supplier, supplier to town, supplier to factory. Does it still feel big? Is any trip boring? What should move?

## MAP3 — The greybox valley, draft 9 (2026-12-25) — 20 minutes
Setup: a copy of the place built before the three closer raider camps (2026-12-25, later the same day as MAP3) is out of date. Build it again in the copy (steps in § MAP2, "Build it"), game stopped, Output open.
- [ ] Output has **no errors** on Play.
- [ ] Pull, close and reopen your copy of the place, game stopped, run `require(game.ServerScriptService.Server.ValleyBuilder).build()` in the Command Bar (use `.build(nil, {here=true})` only if the copy is published on Roblox) → it says DONE with no "stopped" warning; save.
- [ ] Play, Go to "The Summit" → flat top, grey platform and tall mast, seen from far off; drive the Summit road.
- [ ] Go to the town → houses on both sides of the streets, none on a road or in the river.
- [ ] Go to "Rail depot" → five wagons on the track east of the depot (a little tilted, the track climbs there).
- [ ] Drive past the caves → each mouth reads as a cave in a hillside.

## MAP2 — The greybox valley (2026-12-24) — build once, then 20 minutes
> **Only in a copy of the place.** The builder refuses to run in the real one. Grey boxes are on purpose: judge the **land and the distances**, not the looks.

**Build it (once)**
1. PowerShell: `cd C:\Dev\gridfall` → `git pull`. Open the real place in Studio and let Script Sync load the new scripts.
2. **File → Download a Copy** → `C:\Dev\gridfall-test\valley-test.rbxl` (made 2026-12-24), then **File → Open from File** opens it in its own window. **Never publish it over the real game.**
3. Click **Workspace** in the Explorer. In Properties: `StreamingEnabled` **off** for the greybox walk (with it on, far hills never load and all you see is sky; Luke 2026-12-26).
4. Not in Play. Open the Command Bar (View → Command Bar) and run the quick look first:
   `require(game.ServerScriptService.Server.ValleyBuilder).build(3000)`
5. Looks right? Run the whole valley: `require(game.ServerScriptService.Server.ValleyBuilder).build()`. Leave Studio alone until Output says `[Valley] DONE`. Save the file.

**Check it (Play)**
- [ ] Output says `DONE`; note the seconds and the file size → tell Claude.
- [ ] Press Play → you stand on a dirt track looking at a garage, not falling. (A test copy never saves your progress; that warning is normal.)
- [ ] Claim the garage → machines, crate and door work as before, and the floor isn't sunk or floating.
- [ ] Look around from the garage → hills close by, no other garage, no town.
- [ ] Dev → **Speed: starter truck (40)**, follow the track to the metal supplier, then the road to the town → no trip feels empty or boring? Write down where it does.
- [ ] Dev → **Go to Big ridge top** → does the valley feel big, with separate pockets?
- [ ] While moving fast → does the ground appear in time, or do hills pop in? (The biggest unknown.)
- [ ] Dev → **Go to** the Factory, Nuclear plant and Datacenter → big enough?
- [ ] Walk to the map's edge → an invisible wall stops you, and hazy ridges stand behind it.
- [ ] On a phone (needs a **private** test place) → smooth? Far ridges visible?

## DL4 — Delivery models and the crush (2026-12-24) — 8 minutes
Setup: import `art/deliveries/Deliveries.fbx` as `ServerStorage > Models > Deliveries` (tools/blender/README.md). Also worth one look before importing: the crush works with plain boxes too.
- [ ] Output has no "[DeliveryMeshes]" warning.
- [ ] Order something → a white drone with two blue eyes and spinning blades lowers a taped box with a shipping label. The box does not jump or change when it lands.
- [ ] Read the box → "FROM: ..." sits left of the label, "THIS WAY UP" under the hand hole, nothing overlaps or flickers.
- [ ] All printed text still shows once the models are in: the box, RECYCLING on the bin, the number on the can.
- [ ] Carry it, drop it, open it → every wall and flap moves with the box, the tape goes, nothing is left behind.
- [ ] Flatten it (X / E) → hop, flaps slap down, sides, back and front fold in, a thump with dust and scraps, then a flat box. No blink at the end.
- [ ] Hold to flatten several → all fold together, no stutter.
- [ ] Carry a stack → see-through while held, normal again when dropped.
- [ ] The bin outside the door has a rim, ribs and three arrows, with RECYCLING above them; dropping a stack in still pays.
- [ ] The ammo can has a lid, latch and folded handle, the number reads from above; emptying it pops the whole can.

## DL5 — The ammo box (2026-12-24) — 8 minutes
Setup: a save with a rifle. Black Market → Ammo + Mags → Ammo Box, or the dev panel "+1 Ammo box".
- [x] Shop floor clear, ammo box and deliveries work (Luke, Studio, 2026-12-24).
- [ ] *Fix 2 (the ground was drawn 2 studs too high):* boxes land on flat ground about 5 studs from the door; no bank or step round the garage; the road and dirt driveways sit on top of the grass; no hole beside the pad. Output "[Street] ... beside the garages:" says about 0.00, not 2.00.
- [ ] Buy one → it comes in a delivery box. Backpack → Ammo Box → "Set down" (X / T / tap) → an olive can on your floor with a big 200 on it, readable from the front.
- [ ] Gun in hand, aim at the can, tap X / E → the magazine fills, the number drops by the same amount, no lean and no reload animation.
- [ ] Hands empty, tap → +20 rounds in the backpack. Hold → up to 100. Hold again → "You have 100 already".
- [ ] Full magazine, tap → "Magazine full" and the number stays.
- [ ] Carry the can with RT / left click, stow it with Y / F, put it in the Storage Crate and take it out → the number is still right.
- [ ] Set down a second can → fine. A third → "2 boxes out already" and it stays in your backpack.
- [ ] Rejoin → the cans and their numbers are the same. Empty one → it pops and is gone, also after a rejoin.

## DL3 — Flatten and recycle (2026-12-24) — 8 minutes
Setup: get two or three boxes (Black Market or the dev panel) and empty them.
- [ ] Walk out of the garage → a blue RECYCLING bin stands just right of the door, on the ground, not floating or half buried, and nothing covers it.
- [ ] Aim at one empty box, X / E / tap → it squashes flat with a thud. With two or more, the prompt also says "hold: all" → hold it and they all fold.
- [ ] X / E on a box with things still in it → "Not empty".
- [ ] Hold RT / left click on a flat box → the flat ones nearby come up as one low, see-through stack. Let go → it rests as a stack you can walk over.
- [ ] Carry it to the bin and let go over it, or press X / E there → the stack is gone, "+N CELL$", your money goes up by 1 a box, and the garage door doesn't move.
- [ ] Walk away from the bin → the garage door prompt works again.
- [ ] Die with a stack in hand → one flat stack at the door. Leave with one → no error when you rejoin, and it's gone.

## DL2b — Cart and checkout (2026-12-24) — 12 minutes
Setup: your normal save for the first part, a **new save** for the tutorial part. Try it on controller, keyboard and a phone screen.
- [ ] Black Market → pick something, A / Enter / tap ADD TO CART → the card says how many are in the cart, CHECKOUT shows the count and total, no CELL$ spent.
- [ ] LT / RT (Q / E) changes how many. Close the Terminal and open it again → the cart is still full.
- [ ] X / C / tap CHECKOUT → the cart opens. Change an amount, remove a line, B / Backspace → back at the shelves, cart as you left it.
- [ ] PAY, pressed twice fast → CELL$ drop once, "On the way: 1 box", then "At your door: 1 box"; one box lands with everything in it.
- [ ] Too few CELL$, or 5 boxes waiting → PAY is off and says why.
- [ ] Printshop → still one-press BUY, straight to the backpack. Pawn still sells.
- [ ] New save, magazine step → the guide points at each press; after PAY it only says to log out and open your box; the box lands in about 5 s and the marker is on it; take both → on to the Assembly Bench.
- [ ] New save, quit right after PAY, rejoin → the box is at the door and the card says to open it.
- [ ] Tap Y / F on a thing in the box → only that goes in your backpack. Hold it → everything does.

## DL2a — The drone and the box (2026-12-24) — 10 minutes
Setup: your normal save with a garage. Dev panel → the kit list, near the bottom.
- [ ] "Drop a test box" → after about 3 s a white drone with blue lights lowers a box beside the garage door, "Delivery at your door" shows, and the drone flies off without bumping you.
- [ ] Aim at the box, X / E / tap → the flaps open and four labelled blocks lie inside. The garage door doesn't move.
- [ ] Hold RT / left click on the box → carry it inside and let go → it settles flat, nothing flies out.
- [ ] Drag a block out and let go over the box → it goes back in. Tap Y / F on a block → it's in your backpack.
- [ ] Hold Y / F on the box (touch: Take all) → everything that fits moves over; the empty box stays.
- [ ] "Drop a full box", hold Y / F → the backpack fills, a message says how many stayed, and they're still in the box.
- [ ] Hold a block and leave the game, then rejoin → the box is at the door, open, with that item back in it once. Same after dying and after switching slots.
- [ ] Drop a block from a box over your Storage Crate → it's stored. Put a block down on the floor → it stays there.
- [ ] The supply crate, Storage Crate and machine parts still grab, open and stow as before.

## TUT3 — A failed first cut gets another billet (2026-12-24, changed 2026-12-28) — 8 minutes
Setup: a **new save** in the real place, supplies unpacked. Do the failing tests first: the retry only works before your first receiver.
- [ ] Open the Mill → the receiver's job sheet is already open; **one press on START JOB** begins (controller, keyboard, touch). BACK still lets you choose something else.
- [ ] Cut badly on purpose, far off the line → PART RUINED, "+1 Metal Billet - try again", no Scrapped Part.
- [ ] Hold Finish early → SCRAPPED, the billet is back.
- [ ] Abandon before cutting, or leave the game mid-cut and rejoin → the billet is back.
- [ ] Cut carefully → a receiver with its normal rarity.
- [ ] Second receiver → ruined or finished early gives a Scrapped Part.

## TUT2 — Merv's subtitles + the free crate (2026-12-24) — 10 minutes
Setup: a **new save** in the real place (not the valley copy). Merv's lines and the crate need a claimed garage.
- [ ] Play → one blue **MERV** line low on the screen that fades by itself. No card in the middle, and A, B, clicks and jumping work the whole time.
- [ ] The goal is still on the small HUD card.
- [ ] Unpack the last supply part → the crate outside goes, a **Storage Crate stands on the right wall as you walk in** (a little nearer the door than halfway), it opens, and Merv says "Crate's yours". No question, no build mode.
- [ ] Build mode → the crate can be moved. Leave and rejoin → still exactly one crate.
- [ ] At the Mill → no Merv line covers the cut.
- [ ] Pause menu during the tutorial → **SKIP TUTORIAL** next to Back on every tab (controller Y, keyboard X, tap) → red CONFIRM → contracts open, you get the crate, and Merv flies to the Terminal as he says his line. After that the button is gone.
- [ ] An old save that said No to the crate → it gets one, once.
- [ ] Phone (Studio's device emulator), with and without a rifle in hand → the line clears the hotbar, thumbstick and buttons.
- [ ] Is he still **helpful**, or too quiet now? Any line you'd change?

## ART3a — The first street, ground half (2026-12-24) — 12 minutes
> **Skip the look of it** (2026-12-24): MAP2 replaces this street. Only worth checking that the game starts and nobody falls through the ground.
Setup: Studio on a fresh save (or a new Dev reset), Play. Have a plot to claim and the Workspace attribute `HoldHour` ready to set.
- [ ] Output has **no errors** on Play.
- [ ] Join on a fresh save, press Play → you stand on the road looking down the street, a garage and a fenced field in view, hills at the road's end.
- [ ] Walk the road, all 6 dirt driveways and the proving yard → no grey grid anywhere, nothing trips you, no gaps at the road's bends, no grass through garage floors or the yard lane, no flickering surfaces.
- [ ] Claim a plot, then reset your character → you are back at your garage, and the supply crate sits on the ground.
- [ ] Walk to where the old grey floor ended → still ground, you can't fall through.
- [ ] Set the Workspace attribute `HoldHour` to 17.6 → the sun goes down ahead of you, along the road (if it sets behind you, tell Claude).
- [ ] Output → `[Street] 646 parts` with a build time, and no `[Street]` or `[Main]` warnings.
- [ ] On a phone → still smooth when you turn around on the road.

## ART2b — Modelled hands, walnut and diamond grip (2026-12-24) — 8 minutes
Setup: import `art/hands/Hands.fbx` (`tools/blender/README.md`); the picture ids are in. Have a hardwood and a polymer stock and grip, one chamfered and one plain.
- [ ] Play → Output has **no** `[ViewArms]` warning and no "Hands not found".
- [ ] Hold a rifle → leather gloves with dark knuckle plates, right hand on the grip, left under the barrel, sleeves in your shirt colour. Aim → no finger in the sight line.
- [ ] Hardwood stock and grip → bold walnut that runs on from block to block, along the stock and up the grip. **Look at the top edge of a plain stock:** the grain must run along it, not across.
- [ ] Polymer stock and grip (also the ready-made ones in the supply crate) → raised diamonds.
- [ ] Mill reveal, Assembly Bench zoom, supply crate → the grain is the same size on the part everywhere, and nothing is left floating when a part hides.
- [ ] Scope: aim all the way in → no grain or diamonds left hanging in the air.
- [ ] Paint a wooden gun → the grain is gone under the paint. Clean a worn gun → it goes from dull to fresh, both gloved hands look right.
- [ ] Watch for: grain that jumps at every block (the offsets in Shared > GunLook), black or white corner chips on a chamfered receiver (seen in Blender only so far).

## ART2 — The gun and the hands (2026-12-24) — 10 minutes
Setup: Studio, Play, with a rifle in hand (a painted one and a worn one for the Bench checks; a hardwood chamfered stock or grip from the Mill).
- [ ] Output has **no errors** on Play.
- [ ] Hold a rifle, from the hip, then aim with iron sights and with a red dot → right hand on the grip with a finger at the trigger, left hand under the barrel, clear of the magazine and the sight; no sleeve through the camera.
- [ ] Clean a worn gun at the Bench → dull before, shine back after; both gloved hands look right.
- [ ] Watch for: a hand floating off or sunk into the gun (numbers are in Shared > GunLook).

## ART1 — Sky, light, day and night (2026-12-24) — 10 minutes
Setup, once: Studio → Explorer → click **Lighting** → Properties → **LightingStyle = Realistic** and **PrioritizeLightingQuality = on**. (These replaced the old Technology = Future, which Studio no longer shows.) A script can't set this one. If there is an old Sky you don't like, delete it.
- [ ] Join → late afternoon: hazy warm sky, soft clouds, long shadows, not the plain blue default.
- [ ] Wait about 5 minutes (or add a number attribute **HoldHour** = 17.6 on Workspace) → orange sunset like your photo.
- [ ] HoldHour = 0 → blue night outside; you can still see where you're walking, on a phone too.
- [ ] HoldHour = 0, walk into a garage → it brightens softly over a second, no flash; the Mill and the Bench are as easy to read as by day.
- [ ] HoldHour = 12 → day; nothing looks washed out, the Mill's dye and steel look right.
- [ ] Remove HoldHour → the clock runs again. The Terminal's clock shows the same hour as the sky.
- [ ] Two players → the same time for both. Frame rate on a phone about the same as before.
- [ ] HoldHour = 0, door shut, walk round the outside → no patches of light on the pad. Door open → one soft glow just outside the doorway.
- [ ] HoldHour = 0, inside → still bright enough in every corner (the lamps reach less far but are stronger).
- [ ] Bench → three glowing strips under the shelf light the counter at all three stations; open Assembly → the gun is lit and no strip is in the way.

## Reveal, mill colours, plot signs (2026-12-24) — 6 minutes
- [ ] Bench → build a rifle with a **Chamfered or Rounded** receiver → FINISH → it rises **right side up**, magazine down, carrying on from how it floated, and spins level. Same with an uncut-edge (None) receiver.
- [ ] Same with a long grip or magazine → nothing goes through the counter.
- [ ] Reveal on the Bench, Mill and Lathe → a soft rarity-coloured light, **no flat glowing oval**.
- [ ] Mill with stock loaded → deep ink-blue top, steel-grey cuts, plate under it is steel, not yellow. White outline and red overcuts are still easy to see.
- [ ] Lathe with a bar loaded → the bar looks like steel, not brown and cream. Can you still see what you're cutting?
- [ ] Proving yard → no big "Open Plot" text in the distance; walk up to an empty plot → a small cream sign. The glowing path still leads you to one.

## New names: Apocalypse Machinist and CELL$ (2026-12-23) — 3 minutes
- [ ] Join → the loading screen and the main screen say **APOCALYPSE / MACHINIST** on two lines, nothing cut off or overlapping, also on a phone.
- [ ] Load an old save → your money, items and machines are all there.
- [ ] Top bar and player list → both say **CELL$** with the right number. Buy something → both numbers change. Switch save slot → the number follows.
- [ ] Terminal → the start-up text, the taskbar and the monitor seen from outside say **MACHINIST OS**; shop prices and jobs say CELL$.

## PF9 + PF10 — Using Edge Tool, smooth edges (2026-12-23) — 8 minutes
Setup: two rifles built and the Edge Tool owned.
- [x] Finish a part on the Mill → the part rises, then **Using Edge Tool** slides in at the top with three big buttons; the part is clear below it. No score card yet. (Luke 2026-12-23)
- [ ] Finish a receiver, stock and grip on the Mill → what rises is the real part straight away: grey steel (or the blank's polymer / wood), no jump in thickness from the block, the trigger on a receiver, no blue dye, no leftover bits. It doesn't start sunk into the chuck. NONE looks the same before and after trying the other looks, and matches the part in your hand.
- [ ] Left stick, LB / RB, D-pad, A / D, arrows, click and tap → the picked button gets the orange outline and the part changes live. One stick push = one step. Same on the Lathe.
- [ ] A / Enter or the orange button → the prompt goes and the score card comes. The part in the backpack has the look you picked.
- [ ] Pick NONE → same steps, the part stays square. Keep pressing A as the part finishes → the prompt doesn't vanish at once.
- [ ] Cut a receiver, stock and grip a bit rough on purpose → Rounded: soft curves all round and the little bumps gone, but every step or groove you cut on purpose is still there (back step, rail end, magwell, grip grooves).
- [ ] Chamfered → the same shape with one even flat edge all the way round.
- [ ] Turn a bumpy barrel → a few clean steps, not lots of thin rings.
- [ ] Fit them on a rifle with a scope → no gaps, the rail sits flat. The slimmer receiver, stock and grip look right together, also with the barrel, magazine and hands, and older guns too.
- [ ] A phone in landscape → the prompt fits and the part still shows. Any hitch when you switch looks?
- [ ] Without the Edge Tool, or on a scrapped part → no prompt, the card as before.

## R44e–g — Storage crate: quick store and capacity bar (2026-12-22) — 15 minutes
Setup: Studio, a save with a placed Storage Crate, several metal stacks, a rifle and a few parts. Gamepad, keyboard and mouse, and a phone emulator in portrait and landscape.
- [ ] Output has **no errors** on Play.
- [ ] At the crate, lid open, open the backpack → the crate panel sits beside it (above it on a tall screen).
- [ ] Press a metal stack → the whole stack moves, blocks appear in the crate; the panel, the crate front and the bubble show the same number.
- [ ] Store several quickly, then take them back → each moves once, the highlight stays near, nothing is lost or doubled.
- [ ] 8 / 10 → yellow; 10 / 10 → red. At 9 / 10 store a rifle → "Needs 2 free slots side by side".
- [ ] Store the rifle in your hands → "Put the rifle away first". Put it away and store it → it leaves the hotbar.
- [ ] Walk away, or shut the lid → the crate panel closes and says why; the backpack stays.
- [ ] Phone: tap stores; press and hold shows details and moves nothing on release; dragging does nothing. Hold an item, touch it with a second finger, lift both → nothing moves; the next tap works. Both panels fit, portrait and landscape.
- [ ] The plate sits neatly over the old white tag; the bubble's bar and number don't touch.
- [ ] No crate open → the backpack works exactly as before. Dragging blocks in and out still works.

## Z2a — Scavenger drone (2026-12-22) — 15 minutes
Setup: Studio, a save with the tutorial done, a rifle and 60+ rounds; a new save for the tutorial check; a 2-player test server for the last one.
- [ ] Output has **no errors** on Play.
- [ ] Stand at the firing line → a rusty drone with a red eye drifts smoothly beside the lane, never through walls or props.
- [ ] Shoot its body once → spark, white flash, flinch, hit tick, health bar. Wait 8 s → the bar goes (refilled).
- [ ] Shoot the eye or battery 3 times, or the body 6 → it sputters, falls, breaks into blocks that fade, and a Salvage box floats there.
- [ ] Walk to the box → "Salvaged: ...", and the backpack has the rounds, the material and any part (under Drone Parts).
- [ ] About 90 s later it is back on the other side of the lane.
- [ ] Full backpack → "Backpack full" and the box stays; free some slots, step away and back → collected. A box left 60 s, or a slot switch → gone.
- [ ] New save in the tutorial → no drone, tutorial shooting as before. Finish the tutorial → the drone shows and can be aimed at and hit.
- [ ] Two players → each sees only their own box. Is the drone worth shooting? Too easy to farm?

## LP2e — Finer Lathe grid (2026-12-22) — 10 minutes
Setup: Studio, a save with a custom barrel made before this change, and Round Stock for two barrels. Gamepad, keyboard and mouse, and a phone (or emulator) for smoothness.
- [ ] Output has **no errors** on Play.
- [ ] T-04: turn a barrel → smoother tapers, the gold line steps in small increments; it takes about as long as before.
- [ ] W / S, D-pad, stick, mouse and FINE → same on-screen speed and tool width as before; the overcut limit shows 16.
- [ ] Spindle off, push into the bar, back out, then spin → the tool stops at the metal, touching and not sunk in.
- [ ] Inspect the old custom barrel → unchanged. Turn a wiggly T-06 → it saves, attaches and takes an edge finish.
- [ ] On a phone the Lathe stays smooth. Does it feel too easy or too hard to ruin a barrel?

## LP2f — Part edges: chamfered or rounded (2026-12-22) — 10 minutes
Setup: Studio, a new save with 1 rifle built, then a save with 2 rifles built and 500+ Cells. Gamepad, keyboard and mouse, and a phone emulator.
- [ ] Output has **no errors** on Play.
- [ ] Gun 1 built but not sold → the Printshop has no Edge Tool.
- [ ] Sell gun 1 to the first buyer → the buyer mentions the Edge Tool and it is in the Printshop. Another save: decline the buyer, or sell gun 1 at Pawn → it is there too. (2026-12-24)
- [ ] Gun 1 sold, no tool, cut a part → one quiet line about the edge tool, no extra press. Printshop sells the Edge Tool for 500, then shows OWNED.
- [ ] With the tool, cut a stock and a grip → NONE is preselected and looks the same as before; D-pad, A / D, arrows or tap change the part live; Chamfered and Rounded are clearly different; corners point the right way, no gaps or spikes.
- [ ] The look stays after DONE, on the Bench, on the gun, in hand and after rejoining. Pick a look, then "cut another" straight away → the first part kept its look.
- [ ] Cut a receiver → only slight corner changes; the sight and rail sit as before. Is that enough, or should it stand out more?
- [ ] Turn a barrel → Chamfered is one hard step at the muzzle, Rounded a curve; it joins the receiver cleanly and a muzzle attachment sits flush.

## LP2d2b — Slide an optic along its rail (2026-12-22) — 5 minutes
Setup: Studio, a save with a long receiver, a short one and two optics. Gamepad, keyboard and mouse, and a phone emulator.
- [ ] Output has **no errors** on Play.
- [ ] Attach & Paint: snap an optic on → the full rail shows with Back a tooth, Forward a tooth and Set. Each press, or holding A / D or the D-pad, moves one tooth with a tick; it stops at the ends without one.
- [ ] Set → the rail trims to the sight and its teeth don't jump. Equip the rifle → same spot in hand, in first person and after rejoining.
- [ ] Optic slot → Slide → drag the sight with mouse or finger (the gun must not turn) → B / Backspace puts it back on the saved spot.
- [ ] Repair: swap to a short receiver → the sight stays on the gun; with no room, Slide says there is only one spot.

## LP2d3 — Cleaning and Repair on the same screen (2026-12-22) — 10 minutes
Setup: Studio, a save with one worn rifle and a spare part; a second save with two rifles. Gamepad, keyboard and mouse, and a phone emulator in portrait and landscape.
- [ ] Output has **no errors** on Play.
- [ ] Cleaning, one worn rifle: press four times → magazine, stock, barrel, receiver tug off and wait around the gun; "Too fast" never shows.
- [ ] Scrub with mouse, finger, left stick, or held A / RT / Enter → the left hand holds the part, the rag follows, patches fade, the % grows only while rubbing, then it sparkles and the next part comes up.
- [ ] Snap all four back → "Clean!" and a fresh gun. Do it again and press B halfway → you leave the bench and wear is unchanged.
- [ ] Assembly → Repair → rifle → a worn gun has a MOST WORN slot; pick a spare, A snaps it in; B on the slot row returns to Assembly.
- [ ] The loaner, or a rifle in your hands → the reason is shown. Phone portrait: hands, part and buttons all fit.

## LP2d2a — Attach & Paint on the same screen (2026-12-22) — 10 minutes
Setup: Studio, a save past the tutorial with gun 1 done and Optic, Muzzle, Bottom and Paint parts owned; a second save with two rifles for check 4 and one with no optic owned. Gamepad, keyboard and mouse, and a phone emulator at 390x844 and 844x390 with a touch device profile.
- [ ] Output has **no errors** on Play.
- [ ] Open Attach & Paint with one rifle → the gun floats over the right-hand end with Optic, Muzzle, Bottom, Paint below, no FINISH, no chalk.
- [ ] Optic, a card, press again → it waits above, then snaps on with its rail. Take it off → optic and rail both go. Muzzle waits to the right, Bottom below.
- [ ] Pick a paint, Paint it → the colour sweeps back to front, no click or sparks. Take it off → it sweeps back.
- [ ] Two rifles → rifle cards first; B on the slot row or Change rifle returns to them; B there leaves. Own nothing for a slot → None owned and a card saying to buy it at the Black Market.
- [ ] Phone portrait and landscape fit; counter props don't poke into the gun; Assembly, Repair and Clean behave as before.

## LP2d — Assembly Bench: the floating gun (2026-12-22) — 15 minutes
Setup: Studio, a save past the tutorial with gun 1 done and at least one receiver, barrel, stock, grip and magazine owned (a second save for the empty bench). Gamepad, keyboard and mouse, and a phone emulator at 390x844 and 844x390 with a touch device profile.
- [ ] Output has **no errors** on Play.
- [ ] Open the bench with **no receiver** → a big "No receiver in your backpack" card says where to get one, it is highlighted, and slots you have nothing for say "None owned". Up / down still reach the slots and LEAVE.
- [ ] The step line at the top is big, has an orange bar and pops a little when it changes; no text is cut off on a phone.
- [ ] New save, first time at the bench with a receiver → the guide points at the step line, the slots, a part, Snap on, then FINISH. With no receiver → only the step line and the empty card; the full guide plays when you come back with one.
- [ ] Open an empty bench → the receiver list is already open.
- [ ] Pick a receiver, press A → it hovers; press A again → it darts in from above with a click, sparks, a small pop and rumble (controller), then the barrel list opens.
- [ ] Hover a part, press B → cards return with the same card selected; B closes them; B again leaves the bench.
- [ ] All five on, FINISH (or hold X) → the reveal starts from the floating gun.
- [ ] Mouse and touch: drag turns the gun and it eases back; tapping the hovering part snaps it on.
- [ ] Emulate 390x844 and 844x390 → no buttons overlap, all easy to tap; judge whether the gun is too small in portrait.
- [ ] Listen to each part's snap sound (reused clips: receiver MillOvercut, barrel GunCasing, grip/stock GunThump) → say which feel wrong.
- [ ] Attach & Paint, Repair and Clean still open and work as before.

## LP2c — Gun 2 without guessing (2026-12-22) — 10 minutes
Setup: Studio, a **new save** for the first items (finish gun 1 and the tutorial); the same save for the rest. Phone emulator needs a touch device profile.
- [ ] Output has **no errors** on Play.
- [ ] New save, finish gun 1 and the tutorial → tracked job on top, "GUN 2 PARTS" under it: each missing part is an orange heading; no material for it in the backpack → a red line under it ("No Metal Billet: buy it at the Black Market, on your Terminal").
- [ ] Buy the material → its red line goes, the heading stays. Load it in the machine → no red line while cutting. One Polymer Block → only one of Grip / Stock loses its red line.
- [ ] Get a part → it moves to the ticked line. Hand over a receiver for job 2 → Receiver un-ticks. Selling or delivering gun 1 changes nothing. UNTRACK the job → the list stays.
- [ ] Empty gun, no rounds, fire or reload → "Buy rounds at your Terminal" above the ammo panel, at most every 4 seconds and not covering anything. Buy rounds while holding the rifle → the note is gone and reload works.
- [ ] Assemble gun 2 → one message saying fit attachments or sell it; the list never comes back; nothing on gun 3.
- [ ] Phone emulator → the card sits right of the minimap and covers no other HUD or touch buttons.

## Sights: clean models, aiming through them, scope view — 10 min
Setup: pull. In `ServerStorage > Models > Attachments` delete the old `RedDotSight`, `Scope2x` and `Scope4x`, then import all three `.fbx` files from `art/attachments` and name them the same. Dev tools: +1 of each attachment.
- [ ] 4x close up at the Assembly Bench, all sides → two solid slotted bolts on each mount (one a side), two small screws on each ring, nothing floating or see-through
- [ ] 2x close up → round smooth tube, even dials, no hole beside the left dial
- [ ] Rail → one tooth past both ends of every sight, no tooth through a clamp's side
- [ ] Red Dot, aim → its window sits mid-screen with a red dot in it, no white dot; shoot a bottle → hits where the dot is
- [ ] 2x / 4x, aim → the gun comes up, then a round scope view with fine cross lines and a red centre; 2x and 4x zoom; ammo plate and touch buttons still show on top
- [ ] Scope view: shoot a bottle → hits the red centre. Turning is slower the more it zooms (mouse, stick and touch)
- [ ] Let go of aim, sprint, reload, open the inventory, swap gun while scoped → scope view goes away, gun and arms are back
- [ ] Slide a Red Dot along its rail, then aim → still lined up mid-screen
- [ ] No optic → aiming is the same as before
- [ ] Phone size and wide window → the circle stays round, black fills the rest

## LP2b — First CHATT3R jobs + Pawn guide (2026-12-22) — 20 minutes
Setup: Studio, a **new save** for the first half; a second save (old, or one you decline on) for the rest. Try a controller, keyboard and touch for the guide prompts.
- [ ] Output has **no errors** on Play.
- [ ] New save, finish the tutorial → CHATT3R has only the rifle job, and the card under the map already tracks it; UNTRACK stays off.
- [ ] Deliver it (and on another save, decline it) → Sable's line at the bottom of CHATT3R teases the next job, not cut off; the receiver job is first, lists both attachments and is tracked; normal jobs under it.
- [ ] Deliver the receiver → Cells + Red Dot Sight + Compensator in the backpack.
- [ ] Finish the CHATT3R guide, go back to the desktop → Pawn guide plays once; nothing has to be sold.
- [ ] Old save past the tutorial → no opening jobs, no Pawn guide.
- [ ] Mill, Lathe, Terminal guide prompts → no SKIP button and no "skip" key hint, on gamepad, keyboard and touch; leaving halfway and coming back starts the guide over.

## R33m2 — Terminal guide + solid screen (2026-12-22) — 15 minutes
Setup: Studio, a **new save** on an account that has played before. Try a controller, mouse and a phone-sized window.
- [ ] Output has **no errors** on Play.
- [ ] Log in to the Terminal → the outside GRIDFALL OS text stays until the new screen covers it; you never see inside the model, also while it boots and when you log out.
- [ ] Tutorial step 4 on a controller → the card's text stays inside the card.
- [ ] New save, open the Mill → its guide plays by itself. The Lathe too.
- [ ] Magazine step, log in → the guide points at Black Market, then the magazine, BUY, the rounds, BUY.
- [ ] Wander off (another tab, another app) mid-guide → it points the way back.
- [ ] After both → other tabs, Close, Printshop, Log out. A / click only goes on; it never opens what's underneath.
- [ ] Log out halfway through buying, log in again → the guide carries on.
- [ ] Tutorial finished, log in → the CHATT3R guide: open, read, TRACK, DELIVER.
- [ ] Desktop > GUIDE (or Y) → a tour of all five apps. Skip works (View / G / SKIP).
- [ ] The orange outlines sit exactly on the buttons, in a tall window too.

---

## LP2a — Fixes from the fresh-save playtest (2026-12-22) — 10 minutes
Setup: Studio, a new save. Also try a controller and a phone-sized window for the shop and the move.
- [ ] Output has **no errors** on Play.
- [ ] New save → a card under the minimap shows TUTORIAL 1 / 9 and what to do.
- [ ] Magazine step → the card says BUY A MAGAZINE + ROUNDS; buying only the magazine doesn't finish it, buying Rifle Rounds too does.
- [ ] Tutorial done → the card says NO JOB TRACKED; TRACK an order → it shows there.
- [ ] Terminal > Black Market → 4 cards a row, gaps between them, nothing overlaps or leaves the window; hover and controller selection still work, and the list scrolls to the selected card.
- [ ] Stand in front of the bench, then step back and to each side → the three bubbles are the same size and sit in one line above the bench.
- [ ] Look up and down near a machine → its bubble stays in place.
- [ ] Reorganize → pick up the Terminal while looking straight at it → the ghost shows at once and follows your view without walking backwards.
- [ ] Aim past a wall → the ghost stops at the wall, never outside the plot.

---

## LP1 — Work orders open after gun 1, no drilled receiver (2026-12-22) — 15 minutes
Setup: Studio, a new save (fresh garage) and one old save that owns a drilled Mk1 Receiver; the Mill, Lathe, Bench and Terminal are pre-placed on a new save.
- [ ] Output has **no errors** on Play.
- [ ] New save, cut the T-01 receiver on the Mill → the item is "Mk1 Receiver", not "Drilled Mk1 Receiver".
- [ ] Fit it on the Bench → the rifle assembles.
- [ ] Finish the tutorial, open Terminal > CHATT3R → 3 work orders.
- [ ] TRACK one → the top-right card shows it.
- [ ] Hold the part and deliver → Cells paid and a new order appears.
- [ ] Rejoin → the same open orders.
- [ ] Terminal > Printshop → no T-03 Drilled Mk1 Receiver drawing.
- [ ] Old save: an owned drilled receiver still sells and still fits a rifle.
- [ ] Finish the tutorial with nothing tracked → the top-right card says "NO JOB TRACKED / Track a new job at your Terminal."
- [ ] TRACK an order → the card shows it. Deliver it → paid, and the card asks you to track again.
- [ ] Decline a tracked order → the same prompt.
- [ ] Remove the Lathe, then decline several orders → no new barrel or rifle jobs (orders already open stay).
Known: not played in Studio yet (494 tests pass offline).

---

## R37b — Terminal shops: Black Market, Printshop, Pawn stand-in (2026-12-22) — 20 minutes
Setup: Studio, a save that can log in to the Terminal, with enough Cells and backpack space to test buying and some items to sell; phone-sized window (Studio device emulator, portrait 390x844) for the touch part; a gamepad for the controller part; a save that has not bought a magazine yet for the tutorial part.
- [ ] Output has **no errors** on Play.
- [ ] Controller: open Black Market, hold RT / LT on a card → amount stops at what Cells and backpack allow; total shows on the button; A buys from the card.
- [ ] Controller: LB / RB tab order → Ammo + Mags, Attachments, Paints, Materials; B out → LT / RT work in the world again.
- [ ] Keyboard / mouse: Q / E change the amount; Enter buys / sells once per press; clicking a card only selects it, BUY / SELL trades.
- [ ] Keyboard / mouse: hold E, alt-tab away and back → counting has stopped; die while logged in (also while in Pawn) → logged out and Q / E free.
- [ ] Keyboard / mouse: Enter on the desktop, CHATT3R and Mail behaves as before.
- [ ] Touch (portrait phone 390x844): all four apps open; −/+ and BUY / SELL work; badges readable; Printshop lists blueprints and drawings.
- [ ] Tutorial: "Buy a magazine" says Black Market, the magazine is on the first tab, and the step completes on purchase.
- [ ] Known, please check: use the controller in a shop, switch to keyboard, press Enter → the first press may do nothing, the second should work.
Known: Pawn shows today's Sell prices only (real pricing is R37c); Materials tab is temporary until R41; first Enter after controller → keyboard may do nothing (unconfirmed by play).

---

## R37a2 — CHATT3R widget + Chatter app (2026-12-21) — 15 minutes
Setup: Studio, a save that can log in to the Terminal, with a contract ready to deliver and a work order available (Dev panel can reset contracts); phone-sized window (Studio device emulator, portrait 390x844) for the touch part; a gamepad for the controller part.
- [ ] Output has **no errors** on Play.
- [ ] Controller: log in → D-pad left from Mail → A → CHATT3R opens; X on a work order twice → it is declined and a new one arrives; DELIVER a ready one → paid.
- [ ] Controller: on DELIVER / DECLINE / TRACK, Up / Down do nothing → Left returns to the list; B → desktop; in Mail, LB / RB → swap tabs.
- [ ] Mouse: CHATT3R widget → shows a count, 2 news lines and a progress bar; TRACK a work order → top-right card says WORK ORDER; UNTRACK → card reverts; Market → no Orders tab.
- [ ] Touch (portrait phone 390x844): widget, Chatter rows, tabs and DELIVER / DECLINE / TRACK buttons are easy to tap → nothing clipped.
- [ ] Tutorial on a new save → runs to the end (Terminal Market magazine step still completes); Terminal hint → says "Chatter, mail, shopping"; widget lists work orders.
Known: the tracked job isn't saved (resets on rejoin); unread = jobs not opened this session; story contracts are hidden in data for now, so "STORY JOB PINNED" can't be tested yet; while the Act 1 chips letter is open, the top-right card and the widget bar can show different jobs.

---

## R37a1 — GRIDFALL OS desktop shell (2026-12-21) — 15 minutes
Setup: Studio, a save that can log in to the Terminal, with some Cells and a generator available for the power check; phone-sized window (Studio device emulator, portrait 390x844) for the touch part; a gamepad for the controller part.
- [ ] Output has **no errors** on Play.
- [ ] Controller: log in → cursor on Mail; D-pad to Market, A opens, LB/RB switch tabs, X declines on Orders; B returns to that icon, B again logs out.
- [ ] Keyboard/mouse: open Market → all 4 card columns fit; Close or Backspace returns; Backspace again logs out; a generator changes "Battery" to "Power N%".
- [ ] Touch (portrait phone 390x844): Close, Log out and all five Market tabs tap easily with nothing overlapping; Mail INBOX/OLD tabs tap easily and the letter still fits beside the list.
Known: in-app buttons (buy/sell, −/+, Deliver/Claim) still small on phones; portrait Market card row cramped — needs a phone layout later.

## R33m — On-screen guides, Bench Mill + Lathe (2026-12-21) — 12 minutes
Setup: Studio, a fresh save (or one that has never seen the guides) with the Bench Mill and Lathe placed and a billet in stock; a second save that has already seen the Mill guide; phone-sized window available (Studio device emulator is fine).
- [ ] Output has **no errors** on Play.
- [ ] Operate the Mill on a save that hasn't seen it → outline + arrow follow Format / Part / Material, then START, then Progress, Overcuts, Surface, Feed, On Pace, the machine's screen (DRO) and a good-cut tip; A / Enter / click moves on.
- [ ] Lathe → same steps, plus a "hold RT / E to spin" step that advances only once the bar spins.
- [ ] Skip the guide (View / G / tap SKIP), leave and Operate again, rejoin → guide stays gone; pause → GUIDE replays it (Drill Press pause has no GUIDE row).
- [ ] Phone-sized window + DRO step → prompt doesn't cover START or the stat tiles; highlight and arrow find the screen.
- [ ] Watch: a stray click on the machine during a "read" step also advances it → note it if it happens.
- [ ] Watch: if the old Merv tutorial is running at the Mill / Lathe, both show at once → note it if it happens.

---

## R33h — Bench = three stations (2026-12-21) — 10 minutes
Setup: Studio, a save with the Bench placed, two rifles' worth of parts (for the 2+ rifle clean check), one rifle to build, and a rifle with the bench empty for the REPAIR check.
- [ ] Output has **no errors** on Play.
- [ ] Stand at the left end → prompt "Clean"; middle → "Assemble"; right end → "Attach & Paint"; only the nearest shows.
- [ ] Clean with 2+ rifles → rifle list over the left section, B leaves; with 1 rifle → straight into cleaning.
- [ ] Assemble → build the rifle; REPAIR on the strip when the bench is empty; B from repair → back to Assemble, B again leaves.
- [ ] Camera: from the operator side, angled, with some pegboard visible; mouse/touch hover and selection on parts land correctly.
- [ ] STOP mid-clean leaves the bench; reopening Clean starts cleanly.

---

## R22 — part proportions (2026-12-21) — 15 minutes
Setup: Studio, a save with the Mill, Lathe and Bench placed; enough Metal Billet and Round Stock to cut several custom parts.
- [ ] Output has **no errors** on Play.
- [ ] Mill a custom receiver, stock and grip (one clean, one sloppy), lathe a barrel, build the rifle → all parts look in proportion to each other, whatever the cut quality.
- [ ] Bench trays, the assembled rifle on the bench and the held rifle show the same part sizes.
- [ ] Fit a red dot / scope on a custom receiver → sits on the top face, no gap or sink.
- [ ] Fit a vertical grip and a suppressor on a thin custom barrel → grip touches the barrel's underside, suppressor flush at the muzzle.
- [ ] Watch: cut grips and stocks are a little smaller than before (the whole cut must fit its box) → say if the envelope sizes feel off.

---

## R44d — blocks on the floor (2026-12-21) — 5 minutes
1. Inventory → pick an item → X (Take out) → walk into the shop → RT to let go on the floor → expect the block to rest on the floor and stay; "Left on the floor".
2. Let go over a bench top → expect it to sit on the top.
3. RT on the floor block → expect it back in your hand; let go over the open crate → stored.
4. Look at a floor block → Y → expect it in your backpack.
5. Let go outside your plot (out the door, off the slab) → expect it to go back to the backpack.
6. Leave a block on the floor → Save → rejoin → expect it in the same spot. Leave one, load another slot without saving → back → expect it as at the last save.

## R44c — storage crate by hand (2026-12-21) — 10 minutes
Setup: new save or an old save past supplies, with the Storage Crate placed (R44b), some items in the backpack and the crate.
- [ ] Output has **no errors** on Play.
- [ ] Place the Storage Crate (blueprint → Place), look at it, press X → latches pop, lid lifts, stored items show as coloured labelled blocks (weapons are long blocks, one per column).
- [ ] Inventory → pick an item → Take out → menu closes, a block is in your hand.
- [ ] Hold RT, aim into the open crate, let go → "Stored in the crate", it appears as a block.
- [ ] RT a block out, let go on the floor → "Put back in the crate".
- [ ] Y while looking at or holding a block → it is back in the backpack (check Inventory and hotbar).
- [ ] Fill the backpack and crate, then hold a block → "Backpack and crate full - make room, then drop or Y it"; the block stays in your hand.
- [ ] Remove the crate and place it again → its contents are still there.
- [ ] Watch: block length fits the crate depth; the supply crate by the door still looks and works the same.

---

## R44b — storage crate offer (2026-12-21) — 6 minutes
> **Skip this one (2026-12-24):** TUT2 replaced the question; the crate is given without asking.
Setup: new save (or an old save past supplies), claim a plot, then open the supply crate.
- [ ] Output has **no errors** on Play.
- [ ] New save, claim a plot, open the crate and stow every part → Merv asks "Keep the crate for storage?"; the crate by the door stays until you answer.
- [ ] Yes (A / Enter / tap) → crate vanishes, build mode opens with a steel box ghost; place it in the shop; rejoin → it is still there.
- [ ] No (B / Backspace / tap) → crate vanishes, no blueprint, never asked again.
- [ ] After either answer Merv goes on to the mill step.
- [ ] Yes with a full backpack → the card stays with "Backpack full - make room first".

---

## Loaner beat removed (2026-12-21) — 5 minutes
- [ ] New save → you spawn in the centre yard, no loaner on the ground, Merv's first step is CLAIM A PLOT and he flies to the nearest open one.
- [ ] Claim it → TAKE YOUR SUPPLIES ("Supplies are in the crate outside. Unpack it.").
- [ ] An old save that was on PICK UP THE LOANER or the bottles → loads on CLAIM A PLOT.
- [ ] Skip the tutorial on a new save → no Merv's Loaner appears in the backpack.

## Supply crate, played by hand (2026-12-21) — 8 minutes
First **save the place**: the generated crate lives in ServerStorage › Models › Garage › SupplyCrate.
- [ ] Fresh save → claim a plot → on TAKE YOUR SUPPLIES the steel crate (generated model) sits outside your door. Other players' crates stay invisible.
- [ ] Aim at the lid → tag "Supply crate · X Open" → press X: the two latches flip out, then the lid tilts up on its back edge.
- [ ] 10 blanks lie inside in two layers (grip, stock, 2 billets, 2 round stock, 2 polymer, 2 hardwood).
- [ ] RT on a blank → it comes to your hand like any hands-on part; you can walk around, RT again sets it down; RT picks it back up.
- [ ] Holding one with no socket nearby → tag "<name> · Y Stow in backpack" → Y (F on keyboard, tap it on touch) → it vanishes, "<name> stowed", it's in the backpack.
- [ ] Stow 4, leave the game, rejoin → open the crate → only the 6 missing pieces are inside (no doubles).
- [ ] Stow the last one → "Supplies in your backpack", the step moves to GO TO THE MILL, the crate hides.
- [ ] X again → lid closes, latches flip back after it shuts.
- [ ] With a rifle in hand, RT still fires and Y does nothing at the crate.
- [ ] *Playtest fixes 2026-12-21:* the crate stands ~10 studs out from the door with its latches facing the garage; grabbing never freezes you or pulls you to the part (walk and jump while holding); the lid lifts and closes on its back edge both ways; looking in shows a steel liner, wooden floor and slats, not a hollow shell.
- [ ] *Blocky crate (Blender) 2026-12-21:* import `art/garage/SupplyCrate.fbx` (Home › Import 3D, Scale Unit = Studs), rename the model `SupplyCrate`, replace the old one in ServerStorage › Models › Garage, delete the workspace copy, **save**. Play: a longer, square-edged grey steel crate with orange latches (no curves, no blue). X → latches flip out to the front, lid lifts on its back edge and stays hinged there; X again → it shuts flush. Blanks lie on the wooden battens inside, nothing pokes through the walls or lid. Output shows no "[GarageModels] SupplyCrate" warning.
- [ ] *Drag 2026-12-21:* **hold** RT (mouse button / touch-hold) on a blank → it's pulled to a few studs in front of where you look and trails your aim, no second copy following it. Let go → it drops and lands (in the crate on the battens, or on the ground), then stays put. Quick tap → picks up and drops at once. Holding it, Y still stows; X still plugs a fuse (power box).
- [ ] Close the lid with blanks inside → aiming at the crate shows only "Supply crate · X Open", no blank can be grabbed. Blanks you left on the ground outside stay grabbable.
- [ ] Crate sits on the ground on every plot (try 2–3 saves), not floating.
- [x] Empty-handed, look at a blank (lid open) and press Y / F → it's stowed without dragging it; the tag says "Hold to drag · Y stow".
- [ ] Drag a blank more than ~14 studs away (jump off something) → it drops by itself.

## R31e-2 — Garage Lathe as a Blender model (2026-12-21) — 10 minutes
Setup: Studio with the Lathe.fbx import done (below); a new save (or reset starter) so the Lathe sits in its starter spot; Studio → Play.
- [ ] Output has **no errors** on Play.
- [ ] Import art/machines/Lathe.fbx into ServerStorage > Models, named "Lathe" (keep the GF_Palette texture like the Mill) → the garage Lathe shows the Blender model on the same spot and footprint, steel / charcoal, orange only on the spindle switch and handwheels.
- [ ] Load a bar and run a cut → chuck spins, carriage and cross slide travel, tool tip lands on the bar.
- [ ] Look at the lathe from the front → the carriage crank sits fully above the bench top, and a short grip stub separates the chuck from the first slice so the tool stays clear of the jaws.
- [ ] Lathe controls (2026-12-21): hold RT / E / touch HOLD TO SPIN → bar spins, let go → it stops. Long tool bar, post clear of the bar. Push the tool in → a dot rides the vertical step at the tip height, the tick goes yellow → green on the line → red under it. Screen above the headstock shows FEED / OVERCUTS / SURFACE / PROGRESS / TO LINE; the top row has no SPINDLE or TO LINE; NO POWER still shows in the status line.
- [ ] If nothing moves: check the importer kept Lathe_ChuckGroup / Lathe_Carriage / Lathe_CrossSlide as Models (groups) → all three show as Models under Lathe in the Explorer.
- [ ] Delete Models > Lathe → the old code lathe returns.

---

## R31e-1 — Terminal desk + Bench Mill colours (2026-12-20) — 10 minutes
Setup: Studio with the re-imports done (see below); a new save (or reset starter) so the Terminal sits in its starter spot; Studio → Play.
- [ ] Output has **no errors** on Play.
- [ ] Re-import art/machines/BenchMill.fbx, Mk1Receiver.fbx, MetalBillet.fbx, ScrappedPart.fbx and the new GF_Palette.png the same way as before (replace ServerStorage > Models > BenchMill etc., same names) → the models load with no errors; they share the palette, whose blue swatch is now rust.
- [ ] Play → Terminal in the back-right corner fits one cell → small console with orange "GRIDFALL OS" text, green/amber lamps, no orange elsewhere.
- [ ] Press E at the Terminal → camera frames the smaller screen well; logged-in UI still green.
- [ ] Look at the Bench Mill → weathered steel, charcoal, rust trim; orange only on the head crank; red e-stop.

---

## R31d — Garage bench departments (2026-12-20) — 10 minutes
Setup: Studio with the Blender re-import done (see below); a new save (or reset starter) plus, if you have one, an old save with a bench already placed; Studio → Play.
- [ ] Output has **no errors** on Play.
- [ ] Re-import art/garage/BenchCounter.fbx per tools/blender/README.md, replacing ServerStorage > Models > Garage > BenchCounter → the new bench model loads with no errors.
- [ ] New save (or reset starter) → bench spans 6 cells (cells 2–7) on the back wall, a free cell before the Terminal.
- [ ] Open the bench → the gun is large, clear of the pegboard, only the Assembly station framed.
- [ ] Walk the counter → a 0.5 gap with a dark strip between stations; tools, brushes, towels flush on the pegboard; no orange on any paint item.
- [ ] Old save → bench moved/slid only if it no longer fit; nothing deleted.

---

## R31g — Garage starter layout (2026-12-20) — 10 minutes
Setup: a new save (or a fresh plot) plus, if you have one, an old save still on the previous starter layout; Studio → Play.
- [ ] Output has **no errors** on Play.
- [ ] New save or fresh plot → the Mill and Lathe stand on the left wall with a gap cell between them, the Bench is centred-left on the back wall, and the small Terminal desk is in the back-right corner.
- [ ] Look at the floor inside and the ground beside the garage → no orange crate marks inside and no faint side outlines outside.
- [ ] Terminal → Log in works, and the monitor and keyboard sit fully on the small desk.
- [ ] Reorganize Shop → every machine can still be moved, and the old crate-spot floor and side-bench floor can be built on.
- [ ] Load an old save that still has the previous layout → its machines move to the new spots; a save where you moved a machine stays as it was.

---

## R31c — Sectional garage door (2026-12-20) — 10 minutes
Setup: any save with the starter garage; Studio → Play; stand at the garage door.
- [ ] Output has **no errors** on Play.
- [ ] Pull, press Open door → the panels roll up the tracks and lie flat under the ceiling beside the opener rail and motor in about 2.2 s, with a hum that stops when they land.
- [ ] Close door → they come back down to exactly the shut position, with no leftover offset after several open / close cycles.
- [ ] Press again mid-move → the door reverses from where it is.
- [ ] Look at the closed door from outside and inside → no gap at the top or sides (edge to wall 0.1 stud or less).
- [ ] The jambs are dark and the motor light is green; the only orange on the door is the grip (the imported Shell.fbx jambs stay orange until Blender re-exports it).

---

## R31b — Machine indicator bubbles (2026-12-20) — 10 minutes
Setup: any save with a Drill Press, a Generator and at least one storage piece (Material Bin or Parts Shelf); Studio → Play.
- [ ] Output has **no errors** on Play.
- [ ] Walk up to the Drill Press from 24 studs → bubble fades in and grows as you approach; shows READY (green) or NO POWER (grey).
- [ ] Start a job → bubble shows WORKING (amber).
- [ ] Open the machine view → bubble hidden; leave → it returns.
- [ ] Generator → bubble sits above the tank, "60 KW" (green) or OUT OF GAS (orange).
- [ ] No old white text name tags left on any placeable.
- [ ] Controller and touch: the bubble reads the same, nothing to press on it.

---
- Terminal: bubble above the monitor, not in the screen; OPEN (green) or N NEW ORDERS (orange); deliver / decline changes it.
- Assembly Bench: NO PARTS (grey) → PARTS READY (orange) with a part per slot → ASSEMBLING → FINISH IT; back after Finish / Abandon.
- Each disc shows the process icon (Mill, Lathe, Wrench, Monitor, Drill, Nozzle); look close at each.

## R30 — Hands-on kit (2026-12-20) — 8 minutes
Setup: any save; Studio → Play → Dev panel open (Studio only).
- [ ] Output has **no errors** on Play.
- [ ] Put the rifle away (another hotbar slot) → Dev panel › "Hands-on kit test" → 2 orange fuses (A, B), a blue wire and a grey box with 2 sockets and a lid appear 8 studs ahead.
- [ ] Aim at fuse A → tag "Fuse A / Pick up" with the RT glyph (LMB on keyboard); RT / click → it floats in front of you.
- [ ] Holding fuse A → the sockets it fits glow orange; aim at socket 2, X / E → "Wrong part".
- [ ] Socket 1, X → fuse snaps in; fuse B into socket 2 → both in, only in order.
- [ ] Wire at a socket, X → nothing glows, "wrong part"; RT → it drops in front of you.
- [ ] Lid, X → swings open; X again → closes; from more than 12 studs → refused.
- [ ] Rifle in hand, click at a part → it fires, doesn't grab; X near the lid → reload works, the lid doesn't move.
- [ ] Inside the Drill Press / Lathe / Bench Mill view, E / X / R2 → nothing is grabbed or opened.

---

## R33b — Four cuts, buy the mag (2026-12-20) — 10 minutes
Setup: new save for the first checks; an old save that already has a stock, grip, magazine or rifle.
- [ ] Output has **no errors** on Play.
- [ ] New save → claim, take supplies → backpack has 2 Polymer and 2 Hardwood, no stock, grip or magazine.
- [ ] After the barrel → Merv says "Stock time" and flies to the mill → cut the stock from either blank; the step ticks when it's in your backpack.
- [ ] Grip step → cut the grip from either blank; ticks the same way.
- [ ] Stock and grip cards show "shape the band: more = heavier"; check the line doesn't wrap badly on a phone.
- [ ] "Mags aren't free" step → Merv flies to the Terminal → Market lists Magazine at 120 on Materials; buying it ticks the step.
- [ ] Bench step → assemble the rifle with your own stock and grip → shoot step.
- [ ] Old save that already has a stock / grip / mag / rifle → those steps tick off at once.

---

## R33a — Loaner taken, supply crate, solar first (2026-12-20) — 8 minutes
Setup: new save for the first checks; an old save on the mill step with charge; a finished-tutorial save; a second player in the same server.
- [ ] Output has **no errors** on Play.
- [ ] New save: shoot 3 bottles, claim a plot → the loaner leaves your backpack, hotbar and hand; Merv says the crate's outside.
- [ ] A crate appears beside your garage door; walk up, E / X "Take supplies" → 2 Metal Billets, 2 Round Stock, a Polymer Block and a Hardwood Blank land in the backpack; the crate vanishes and the lights die; Merv points at the power box.
- [ ] Fix the solar → Merv sends you to the mill; the receiver cut runs on solar; lathe, bench and shoot steps follow.
- [ ] Second player in the server → they don't see your crate or its prompt.
- [ ] Finished-tutorial save → no crate, the loaner is kept.
- [ ] Old save on the mill step with charge → Merv sends it to the power box first, then back to the mill.
- [ ] Crate doesn't clip the door or the ground (if it does: tell Claude, the offset is in SupplyCrate.buildPlot).

---

## R16e — Garage shell v2, code side (2026-12-19) — 10 minutes
Setup: an old save with machines + a fresh save; 2-player Studio test if possible.
- [ ] Output has **no errors** on Play.
- [ ] Join, pick a slot, walk to a shed → small gable-roofed shed, door closed, facing the yard; press E / X at the door → "Claim plot", the door rolls up, you're inside with the Bench counter, Mill, Lathe, Terminal along the back wall.
- [ ] Door prompt → "Close door" / "Open door" animates; a second player sees no prompt on your door; free plots show "Claim plot".
- [ ] Every plot's door faces the centre; on each, the Bench is on the wall opposite the door.
- [ ] Climb the side ladder → step onto the catwalk by the power box; walk the roof.
- [ ] After the cut step → the power box prompt appears, the box door swings open, and the solar minigame isn't interrupted by E / X.
- [ ] Build mode: the roof fades; the ghost lands exactly where the machine is placed on a side-facing plot too.
- [ ] Old save → its machines all appear inside the smaller floor, none missing, none overlapping.
- [ ] By eye: the gable triangles look right (if not, flip the zAxis sign in GarageParts.gable); the bench shows three marked sections.

---

## R18a — Gun cleaning (2026-12-19) — 10 minutes
Setup: a worn rifle in the backpack (not held).
- [ ] Output has **no errors** on Play.
- [ ] Open your Bench → home shows ASSEMBLE / REPAIR / CLEAN / ATTACHMENTS; CLEAN → pick the rifle → START CLEAN.
- [ ] Pull the glowing part 4 times (A / click / tap) → each lifts off with a sound, the next one glows.
- [ ] Hold A / RT / Enter or drag over the part → % bar fills in ~9 s per part, then the part looks fresh.
- [ ] Snap each back in the glowing order → "Clean! Wear restored", rifle shows Pristine, no jams when firing.
- [ ] Press a wrong part → warn toast; START twice or holding the rifle → refused.
- [ ] Touch: tap to pull/snap, drag to scrub works.
- [ ] By eye: pulled parts don't overlap on the bench; worn rifles look duller than clean ones.

---

## R17b — Attachments in the game (2026-12-19) — 10 minutes
Setup: Dev kit "+1 of each attachment"; a rifle in the backpack, put away.
- [ ] Output has **no errors** on Play.
- [ ] Operate the Assembly Bench → home shows ASSEMBLE / REPAIR / ATTACHMENTS; ATTACHMENTS → pick the rifle → it lies on the bench with Optic / Muzzle / Paint / Bottom boxes, all "empty".
- [ ] Open Optic, choose 2x Scope (LB/RB or stick) → the top line reads like "+7 ACCURACY · -3 HANDLING · +4 WEIGHT"; A fits it → grey cylinder on the receiver, box turns green with the name, "fitted" toast; reopening offers REMOVE and SWAP IN.
- [ ] Fit a muzzle, a grip or bipod, and a paint → grey shapes appear, the rifle tints in the paint colour.
- [ ] Hold the rifle → attachments + tint show in first person and to a second client.
- [ ] Try to fit / remove while holding the rifle → "Put the rifle away first".
- [ ] B backs out: slot → rifle → screen.
- [ ] Gamepad, keyboard/mouse and touch all work on the screen.
- [ ] Terminal Attachments tab → each card shows e.g. "OPTIC · +7 ACCURACY · -3 HANDLING" under the price.
- [ ] By eye: grey shapes sit in sensible spots; slot boxes don't crowd the magazine.

---

## R17a — Attachments data + rules (2026-12-19) — 10 minutes
Setup: a save with a rifle; Dev panel.
- [ ] Output has **no errors** on Play.
- [ ] Dev panel "+1 of each attachment", stand at your Bench with a rifle → "Bench: fit an attachment" prints the new stats in Output; run again → the first one swaps back to the backpack.
- [ ] "Bench: take an attachment off" → it returns to the backpack; with a full backpack → "Backpack full".
- [ ] Equip the rifle with Bipod or Scope4x → recoil / spread changes; the Loaner refuses ("keepsake").
- [ ] Terminal Market → Attachments tab lists all 16.
- [ ] Sell a rifle with an attachment → "Take the attachments off first"; with a second clean rifle, selling takes the clean one.

---

## R16b — Onboarding guidance (2026-12-19) — 10 minutes
Setup: a fresh save → Play.
- [ ] Output has **no errors** on Play.
- [ ] Each tutorial step → an orange arrow bounces over Merv and orange dots lead along the floor to him; they hide within about 10 studs of the target.
- [ ] Roof and solar steps → Merv flies to the blue hatch on your plot.
- [ ] The objective line (top-left) shows every step, including pickup, claim, roof and solar.
- [ ] After the tutorial, open the Terminal the first time → Merv's card: "Mail, orders, shopping. Dangerous combination." for about 5 s; a second open shows nothing.
- [ ] Make a Drill Press part → a one-time Merv tip.
- [ ] Settings → hints off → no hint cards.

---

## R16d — Spawn at the range + claim a plot (2026-12-19) — 15 minutes
Setup: a fresh save → Play; then a second player (Studio 2-player test) for the race and full checks if possible.
- [ ] Output has **no errors** on Play.
- [ ] Pick a new slot → you stand at the proving yard firing line, no garage built; empty plots show orange "Claim plot" signs.
- [ ] Pick up the loaner, shoot 3 bottles → Merv says "Pick a plot. Any empty one. It's yours." and hovers over the nearest empty plot's sign.
- [ ] Press E / X / tap on a sign → you teleport to your built garage with your machines; the sign reads "<name>'s Workshop", the prompt is gone; the tutorial moves to the Mill.
- [ ] Before claiming, try to place or use a machine → "Claim a plot first".
- [ ] Die / respawn after claiming → you respawn at your garage; before claiming → at the yard.
- [ ] Switch to another saved slot while owning a plot → it rebuilds on the same plot.
- [ ] Make a brand-new save while owning a plot → you start at the yard for the loaner + bottles, then the claim step ticks off at once.
- [ ] Leave and rejoin → your old plot's sign is back to "Claim plot"; you spawn at the yard.
- [ ] Check by eye: the yard spawn point and the claim signs don't block the garage approach.

---

## R16c — Onboarding fixes (2026-12-19) — 10 minutes
Setup: a fresh save → Play.
- [ ] Output has **no errors** on Play.
- [ ] Merv says "Loaner's on the ground. Grab it. Gently."; a grey gun with a Pick up prompt sits by the bottles table. → the prompt shows.
- [ ] Press E / X / tap → the loaner lands in slot 1 in your hands; the ground gun disappears for you (a second player still sees theirs). → yes.
- [ ] Scrap a receiver cut on purpose → you stay on the cut step; a good cut → "Aaand the lights died. Roof hatch. Go."
- [ ] Roof hatch after a good cut → the repair starts (no "The roof isn't broken yet").
- [ ] New save, skip the tutorial at the first step → you still get the loaner in slot 1.
- [ ] Old save that already has the loaner → no pickup step.

---

## R16a — Onboarding steps (2026-12-19) — 15 minutes
Setup: a fresh save → Play; then an old save that was mid-tutorial.
- [ ] Output has **no errors** on Play.
- [ ] Shoot 3 bottles → Merv says "Nice. Now build your own." at once (no typing) and his talk animation plays.
- [ ] Open the Mill → "Rifle. Receiver. Metal. Go."
- [ ] Load Receiver + Metal Billet and cut it → "Out of juice. Roof. Now."
- [ ] Use the roof hatch prompt and finish the solar fix → "Swap the cracked one." then "Barrel next. Lathe."
- [ ] Turn a barrel, then assemble at the Bench → "That's yours. Show me."
- [ ] Hit the steel plate → tutorial ends and contracts open.
- [ ] No step asks you to place a Generator, E-Forge or Terminal.
- [ ] Old save mid-tutorial → restarts at bottles, steps already done tick off, nothing is lost and no extra billets are added.

---

## R15b — Roof solar fix (2026-12-19) — 10 minutes
Setup: a fresh save → Play.
- [ ] Output has **no errors** on Play.
- [ ] Mill and collect the first Mk1 receiver → the middle roof panel turns dark red and the power plate reads NO POWER.
- [ ] Walk to the blue hatch by the back wall, press E / X / tap → panel opens with "1/2 Swap the panel".
- [ ] Hold E / X or the on-screen button 8 s (let go early → it resets).
- [ ] Pick each wire in the listed order and hold 2.5 s; a wrong wire shows "Wrong wire" and resets the pick.
- [ ] After the 4th wire → "Power is back", panel turns grey-blue, hatch prompt disappears, HUD shows "SOLAR KW", the Mill starts again.
- [ ] B / Escape / Cancel closes the panel at any step.
- [ ] Generator-only power still reads "KW FREE".
- [ ] Old save on solar → no hatch prompt.

---

## R15a — Leftover charge power (2026-12-19) — 10 minutes
Setup: a fresh save → Play (new save), then an old save (pre-R8b) for the old-save check. Command Bar in Studio for the fixSolar check.
- [ ] Output has **no errors** on Play.
- [ ] New save: run a Mill job with no Generator → it starts.
- [ ] Collect the first Mill receiver, then start any machine → refused: "Out of power - fix the roof solar".
- [ ] Old save → machines run as before (source "solar").
- [ ] Command Bar: call `PowerService.fixSolar` on the player's data → power returns (R15b adds the real trigger).

---

## R14b — Terminal Orders tab (2026-12-19) — 5 minutes
Setup: save with work orders open (or a fresh save) → Play, walk to the Terminal, open Market.
- [ ] Output has **no errors** on Play.
- [ ] Terminal > Market > ORDERS (RB) → open work orders show as cards with sender, count × item, quality bar (orange when set, "ANY QUALITY" otherwise), have / need and pay; with none: "No work orders right now".
- [ ] Select a card (click or D-pad) → DELIVER greyed with "Not ready: need N more" until you hold enough parts at or above the bar; once you do, DELIVER pays Cells, the card goes and a new order arrives.
- [ ] DECLINE (or X) → button reads "PRESS AGAIN TO DECLINE"; pressing again removes the order for free and a new one arrives. Changing card, changing tab or closing the Terminal resets it.
- [ ] Pad: A on the selected card delivers, B goes back.
- [ ] Mail still shows the same orders with its own DELIVER / DECLINE; using either place updates both.

---

## R14a — Terminal Market tabs + big cards (2026-12-19) — 10 minutes
Setup: save with an open contract that needs an item the Terminal Market sells (or a fresh save with one) → Play, walk to the Terminal.
- [ ] Output has **no errors** on Play.
- [ ] Open Terminal > Market → five tabs, Materials first; when an open contract needs something sold here, the first card has an orange "NEEDED FOR YOUR NEXT STEP" label.
- [ ] Cards show a spinning 3D preview, price and a "You hold" line.
- [ ] Attachments tab → empty-state text ("Attachments arrive soon"). (Orders tab: see R14b.)
- [ ] Upgrades tab → blueprints, chips, drawings, print files; locked ones greyed with "Unlocks from: …".
- [ ] Select a card, use − / + and press the action button → "BUY 3 FOR 30" / "SELL 2 FOR 24" works and Cells update.
- [ ] Controller: LB / RB switch tabs, D-pad / stick moves between cards and the bar, A acts, B goes back. Mouse / touch: first click selects, second acts.
- [ ] Small window: card text doesn't spill.

---

## R13 — Mill / Lathe picker (2026-12-19) — 10 minutes
Setup: fresh save, near the Mill → Play.
- [ ] Output has **no errors** on Play.
- [ ] Mill → Operate with nothing loaded → centred panel with a FORMAT › PART › MATERIAL bar; Rifle card open, Handgun greyed "Coming later".
- [ ] Rifle → Receiver → Metal Billet → START → T-01 loads and the cut view opens.
- [ ] B (or Back) steps back one step; B on FORMAT closes the picker.
- [ ] Stock / Grip cards greyed with a reason ("Locked: …" or "Need Polymer Block").
- [ ] Lathe → Operate → Rifle → Barrel → Round Stock → START → T-04 loads.
- [ ] Do it with a gamepad and with touch (Studio device emulator) → every step reachable.

---

## R12c — Minimap (2026-12-19) — 5 minutes
Setup: after `git pull`, open Studio (Script Sync loads the new HUD scripts) → Play, with a Studio-built Mill in the world.
- [ ] Output has **no errors** on Play.
- [ ] Spawn → dark rounded square at top-left above the objective pill, orange arrow in the middle.
- [ ] Walk near a machine → a white dot appears and moves as you move.
- [ ] Rotate the camera → dots rotate round you; arrow always points up.
- [ ] Walk far away → the dot sticks to the edge, dimmed.
- [ ] Open a menu → minimap hides; close it → minimap returns.
- [ ] Check the Studio-built Mill's model name starts with "Mill" (otherwise no dot); check the ▲ arrow doesn't show as a box.

---

## R12b — HUD standard (2026-12-19) — 10 minutes
Setup: after `git pull`, open Studio (Script Sync loads the new HUD scripts) → Play, with a rifle in the backpack and at least one contract tracked.
- [ ] Output has **no errors** on Play.
- [ ] Join and hold slot 1 → the slot gets an orange outline and the others stay dim.
- [ ] Hold a rifle → the ammo panel shows a big white count and an orange mode word; tap / click the mode word → the fire mode switches.
- [ ] Earn Cells → the number pops; the top bar has no cream plates or hazard stripes.
- [ ] Start the tutorial → a pill at top-left shows the step title; open a menu → it hides; close it → it returns.
- [ ] With no tutorial and a tracked contract → the pill shows "Title  have / need".

---

## R12a — UI theme kit (2026-12-19) — 2 minutes
Setup: after `git pull`, open Studio (Script Sync loads the new scripts) → Play. Nothing visible until R12b.
- [ ] Output has **no errors** on Play.
- [ ] After pulling, open Studio and press Play → expect no new errors in Output (UiKit loads only when something requires it).

---

## R11 — Movement and show-off (2026-12-18) — 15 minutes
Setup: Studio Play with a rifle in the backpack, a wall or open floor to sprint across, and a second player or a still camera view for the fidget check.
- [ ] Output has **no errors** on Play.
- [ ] Sprint with the rifle out → it swings down and across with a bob, and takes 0.25 s to raise after you stop.
- [ ] Sprint, then press C or click the right stick (or the CROUCH button on touch) → ~0.7 s slide burst, view drops low and rolls a little, rifle tilts, you end crouched.
- [ ] Press slide again right away → nothing (1.8 s cooldown).
- [ ] Slide without a rifle → drop and speed only.
- [ ] Try firing or aiming mid-slide → no firing or aiming until the slide ends.
- [ ] Hold T or View (Select) → rifle turns to show one side, flips to the other, holds; release → eases back smoothly.
- [ ] Sprint or reload, then hold T or View → inspect is blocked.
- [ ] Stand still with the rifle out for 8–12 s → a small nudge plays; any input cancels it.

## R10 — Gun feel (2026-12-18) — 15 minutes
Setup: Studio Play with a rifle in the backpack (one Pristine, one Worn or Damaged), a dummy or prop, and a wall nearby.
- [ ] Output has **no errors** on Play.
- [ ] Walk, sprint, stand still → bob subtle walking, bigger sprinting, none standing.
- [ ] Turn and strafe → gun lags on turns (sideways, not up/down) and rolls slightly on strafe.
- [ ] Fire a burst → camera climbs with a side wobble, gun kicks back and settles, crack + thump, a casing flies out.
- [ ] Press R (pad X) once with a part-empty mag → gun dips, mag + bolt sounds, mag is full; can't fire during it.
- [ ] Pristine rifle → never jams.
- [ ] Worn / Damaged rifle, keep firing → jams (clunk); R clears it with a short tug and loses a round.
- [ ] Shoot a dummy or prop → hit tick; a wall → none.
- [ ] Empty mag, pull trigger → dry click.

## R9 — First-person viewmodel (2026-12-18) — 10 minutes
Setup: Studio Play on a slot with a rifle in the backpack; a second player for the last check.
- [ ] Output has **no errors** on Play.
- [ ] Walk around with no gun → first-person view; menus give a free mouse; no shoulder cam.
- [ ] Draw the rifle → gun and gloves sit low right; sleeves match your torso colour.
- [ ] Hold aim → sights lerp up and FOV narrows; lean still works.
- [ ] Face a wall → gun slides back instead of clipping.
- [ ] Open each machine view (Mill, Lathe, Bench, Terminal) then close → machine camera works, then first person returns.
- [ ] Die / respawn and unequip → no leftover viewmodel.
- [ ] Second player → sees your third-person gun.

## R8b — Garage starts pre-placed (2026-12-18) — 5 minutes
Setup: Studio Play on a new slot, then rejoin the same slot, plus one old save.
- [ ] Output has **no errors** on Play.
- [ ] New slot, join → Mill, Lathe, Bench and Terminal already standing in a row at the back; backpack has no machine blueprints.
- [ ] A few seconds after joining a new slot → tip "Your machines are set up - move them any time: Inventory > Reorganize Shop" shows once (about 8 s); not on rejoin.
- [ ] Walk to the pre-placed Terminal → its prompt opens the Terminal.
- [ ] Rejoin the same slot → no duplicate machines.
- [ ] Load an old save → its machines and blueprints unchanged.
- [ ] Expected for now: Mill/Lathe show NO POWER on a new save (fixed by R15).

---

## CC6b — Blank picker (2026-12-18) — 10 minutes
Setup: Studio Play, Custom Work claimed, a Bench Mill and Assembly Bench placed.
- [ ] Output has **no errors** on Play.
- [ ] Own both blanks, open the Bench Mill picker on T-07, press W/S (or Up/Down, D-pad, or tap the blank line) → it flips Polymer / Hardwood, and loading uses that blank.
- [ ] Own one blank → no arrows; it loads that one.
- [ ] Cut and finish → the reveal weight matches the blank (plastic lighter, wood heavier).
- [ ] Dev kit "Bench Mill robot T-07 / T-08" → cuts the part.
- [ ] Repair robot with a Fast Magazine spare → swaps it; the empty slot reads "Magazine".

---

## CC6a — Custom stock and grip, blanks, magazines (2026-12-18) — 20 minutes
Setup: Studio Play on a save that has finished Hold the Line; a Bench Mill, FDM Printer, Assembly Bench placed.
- [ ] Output has **no errors** on Play.
- [ ] Open Mail → "Custom Work" arrives. Claim it → 1 Polymer Block + 1 Hardwood Blank; T-05–T-08 appear in the mill's drawing list.
- [ ] Bench Mill, load T-07 or T-08 → uses the blank you have (both → Polymer). Clean cut → a stock or grip with a weight stat and a plastic or wood look.
- [ ] Market → Materials lists Polymer Block (20) and Hardwood Blank (30).
- [ ] Deliver 2 Mk1 Magazines for "Bigger Mags" → both new Print Files arrive. Print a Fast or Extended magazine, fit it at the Assembly Bench → 30 or 40 rounds, faster or slower reload.
- [ ] "Light receiver" / "Heavy stock" orders show a Weight line in Mail and only accept a part of that class.

---

## CC5 — Custom barrel on the Lathe (2026-12-18) — 10 minutes
Setup: Studio Play, a Lathe placed, the other Mk1 parts and an Assembly Bench.
- [ ] Output has **no errors** on Play.
- [ ] Dev kit "+2 Round Stock", then "Lathe robot: clean turn T-06 Custom Barrel (unlocks it)" → the robot turns it and a Mk1 Barrel lands in the backpack.
- [ ] Open the T-06 job by hand → an orange outer line sits above the core line; slices 1–4 and 37–40 have both lines together.
- [ ] Turn slices 5–36 down to radius 6, Finish → no overcut. Cut any slice below 4 → OVER, counts as an overcut.
- [ ] Inspect the finished barrel and a rifle built with it → a stack of cylinders about as thick as the stock barrel; stat card weight 0–100. A stock T-04 barrel is still the plain cylinder.

---

## CC4 — Cut shapes shown (2026-12-18) — 15 minutes
Setup: Studio Play, a Bench Mill placed, Machined Metal in the pack, an Assembly Bench and the other Mk1 parts.
- [ ] Output has **no errors** on Play.
- [ ] Dev panel "Bench Mill robot: clean cut T-05 Custom Receiver (unlocks it)" → the billet shows a white core line and an orange outer line; the cutter feels like T-01's.
- [ ] Collect the part, open its stat card → "WEIGHT n · LIGHT / MEDIUM / HEAVY".
- [ ] Build a rifle with it at the Assembly Bench → the cut receiver shows in the tray and on the rifle, not squashed, with the trigger under it.
- [ ] Hold the rifle → the same shape in hand.
- [ ] A normal T-01 receiver still looks and scores exactly as before.

---

## AN2 — Analytics build (2026-12-18) — 15 minutes
Setup: a Studio Play session on a new save slot and an existing one, with the Output window open; then a live private-alpha server for the last check.
- [ ] Output has **no errors** on Play.
- [ ] Play and open a slot → no errors in Output; nothing logged in Studio.
- [ ] Fire the loaner, clear the yard, smelt, cut/drill/turn, print, build rifles, deliver an order, buy and sell at the Market → no errors from any of them.
- [ ] Server starts normally (`Main.legacy` requires `Analytics` without error).
- [ ] Live server (alpha) → events show in Creator Hub analytics after about a day.

---

## O3 — Merv's opening tutorial (2026-12-17) — 5 minutes
Setup: a new (or wiped) save slot, plus an existing save from before O3; a stopwatch for the first-shot check.
- [ ] Output has **no errors** on Play.
- [ ] New save, press Play, accept Merv's greeting → the loaner is in hotbar slot 1 and Merv says to press 1.
- [ ] GOT IT → Merv flies to the bottle table; shoot 3 different bottles → the step advances (each bottle ignores hits ~3 s after one).
- [ ] Shoot the big steel plate → "build one better" appears; its button leads to "LOOK AROUND" (the old first step).
- [ ] Open a built Mk1 rifle's stat card → "BEAT THIS: COMMON"; at Uncommon or better "✓ BEATEN" in the rarity colour; the loaner's card has none.
- [ ] Existing save → no opening, tutorial step unchanged.
- [ ] Time it: first loaner shot within 2 minutes of joining.

---

## O2 — Merv's loaner rifle (2026-12-17) — 4 minutes
Setup: a new (or wiped) save slot, plus an existing save from before O2; a Terminal and the Market in reach.
- [ ] Output has **no errors** on Play.
- [ ] New slot or wiped save, join → backpack holds "Merv's Loaner" (Common, Worn) + 40 Rifle Rounds.
- [ ] Rejoin the same slot → no second loaner.
- [ ] Existing save (from before O2) → no loaner and no Rifle Rounds given.
- [ ] Market → try to sell "Merv's Loaner" → refused.
- [ ] Deliver "Merv's Loaner" to an order → refused.

---

## RW9 — Prompts back, look-at removed (2026-12-17) — 6 minutes
Setup: your plot with a Bench Mill, Drill Press, Lathe, Printer, E-Forge, Generator and Terminal; a faulted Printer if you can cause one; a second player's plot if you can get one.
- [ ] Output has **no errors** on Play.
- [ ] Walk up to your Bench Mill, Drill Press, Lathe, Printer or E-Forge → name and status float above it.
- [ ] Walk up to a Bench Mill, Drill Press, Lathe or E-Forge → "Open" shows with E / X; E-Forge Open loads the panel.
- [ ] Walk up to a machine with a chip slot → "Chips" shows with F / Y.
- [ ] Generator → "Hold to Refuel" (E / X): hold fills the bar with the glug sound and it restarts with gas; let go early → nothing.
- [ ] Terminal → "Log in" opens it.
- [ ] Printer fault → "Fix fault" (R / pad A) shows only while faulted.
- [ ] Another player's plot → no prompts; no outlines or look-at plates anywhere.
- Known: Terminal shows name only (no status line); Generator prompt shows even with a full tank (server refuses).

## CC8 — Custom drawings from the start + honest reveal (2026-12-20) — 5 minutes
- [ ] New save → Bench Mill picker for the receiver → the Custom Receiver (T-05) is picked, not locked; Lathe barrel → Custom Barrel (T-06).
- [ ] Cut the receiver leaving lumps of the band and one nick into the core → Finish → the floating part keeps your lumps and the red nick (not a clean standard receiver).
- [ ] Same part on the Assembly Bench and in hand → the same shape.
- [ ] Custom Work email (after Hold the Line) → brings a plastic + wood blank; text no longer says it sends drawings.
- [ ] Output has no errors.

## R32 — Merv popup timing (2026-12-20) — 5 minutes
- [ ] Load a save that already has a plot → no card over the loading / start screen; the step card slides up a moment after you're standing in the world.
- [ ] New save → no "Go to the Mill" card before you claim a plot.
- [ ] Open the Mill with a card up → the card hides, A / Enter work in the mill picker; step out → the current card slides back.
- [ ] Terminal open → no card over it.
- [ ] Merv's chirp plays when the card appears, not while it's hidden.
- [ ] OK on a goal card → it slides away softly.
- [ ] Output has no errors.

## CC11 — Old emails retired, Merv not broken, no work orders yet (2026-12-20) — 3 minutes
- [ ] New save → Merv flies smoothly: no sputtering rotor, no wobble, no glitchy text.
- [ ] Finish the tutorial → Terminal: no emails, no work orders (expected until R39).
- [ ] Old save that had open work orders → they can still be delivered.
- [ ] Output has no errors.

## CC9 — Emails hidden, lathe open, wood stock + polymer grip (2026-12-20) — 5 minutes
- [ ] New save → Terminal Mail → no emails, no history; objective card shows tutorial steps only.
- [ ] Lathe picker → Custom Barrel / Mk1 Barrel open, no "Locked" card.
- [ ] Backpack on a new save → stock looks like wood, grip like dark gray plastic; plus one Polymer Block and one Hardwood Blank.
- [ ] Build the first rifle on the Bench with them → the stock and grip keep that look in hand.
- [ ] Second rifle: mill a Custom Stock and Custom Grip from the free blanks (pick either) → no purchase needed.
- [ ] Output has no errors.

## RW8 — Generator always on while it has gas (2026-12-16) — 5 minutes
Setup: a Generator with gas and one with none, a machine on the Generator's power (Printer or E-Forge), an old save with a stopped generator if you have one.
- [ ] Output has **no errors** on Play.
- [ ] Look at a generator → no Start/Stop prompt, only Refuel and the gas gauge.
- [ ] Generator panel → reads "NN kW" with gas and "NO GAS" when dry, never STOPPED.
- [ ] Refuel an empty generator → it runs straight away and a machine can start; "Refueled" toast still shows.
- [ ] HUD gas readout → shows gas time or EMPTY, never STOPPED.
- [ ] Rejoin with an old save that had a stopped generator → it runs with the same gas it was holding.

## RW4 — Proof run removed (2026-12-16) — 3 minutes
Setup: a finished Mk1 rifle (an old one with a proof stamp if you have it), a rifle work order in Mail.
- [ ] Output has **no errors** on Play (nothing asks for `ProofRun`).
- [ ] Proving yard: no post / prompt at the firing line; the round plate, bottles, signs and pop-ups still react to hits.
- [ ] Mail → a rifle work order's pay preview = listed pay x rarity only (a proof-stamped rifle pays the same as an unstamped one of the same rarity). Deliver → the Cells match the preview.
- [ ] An old stamped rifle's stat card shows no PROOF row; it still draws, fires and repairs.

## RW7 — Third-person firing (2026-12-16) — 5 minutes
Setup: a working rifle with rounds, the proving yard.
- [ ] Output has **no errors** on Play.
- [ ] Draw the rifle → you stay in **third person**, camera over the right shoulder, the dot in the middle; the mouse turns the camera without holding a button; your character turns to face where you look. Gamepad / touch: the camera turns as usual and the character follows.
- [ ] Hip fire at a bottle / the plate → bullets leave the rifle in your hand and land on the dot (close and far). Firing with a wall right in front of you still works.
- [ ] Hold aim → **first person** sights as before (zoom, sway, lean with Q / E or LB / RB). Let go → back over the shoulder at about the same distance.
- [ ] Hold T / View (inspect) → first person, rifle turning; let go → back to third person.
- [ ] Sprint with the rifle → no firing; it fires again a moment after you stop.
- [ ] Put the rifle away (hotbar) → normal camera, the mouse is free, the character turns with movement again. Open a menu / machine with the rifle out → normal cursor; close → shoulder again.
- [ ] Other player (2-player test) sees you hold the rifle and the bullets come from it.

## R33k — Glowing path to a free plot (2026-12-20) — 5 minutes
1. New save, skip the tutorial → after a few seconds orange dots lead from you to the nearest free garage door, ending in a marker.
2. Walk around → the path follows you; claim any plot (even another one) → the path vanishes.
3. Open the inventory or a machine → the path hides.
4. New save in the tutorial → no path before the claim step (Merv leads instead).
Watch for: the path flashing briefly at the start of a tutorial save, or showing on the start screen.

## Playtest fixes 3 (2026-12-20) — 8 minutes
1. Shed → bulbs glow and the room is brighter.
2. Custom receiver: cut so chunks fall off → the % counts the fallen chunks; a clean cut reaches ~100%.
3. Lathe → no "LATHE" word on the cabinet or model; the cutter reaches further (width 1.8) — does it feel right now?
4. Mill and drill press → no machine-name stencil.
5. Rifle with a custom receiver → the receiver is the normal size and the sight sits visibly on top.
6. Inventory stat card → no "Beat this" text.

## Chips hidden + touch FINISH (2026-12-20) — 5 minutes
1. Machine panel → no chip slot or Chips button; no chip boxes on the mill, lathe or drill press.
2. Pause menu → Resume / Abandon / Step away.
3. Terminal Upgrades tab → no chips listed.
4. Lathe → Round Stock works without a chip.
5. Touch (Studio device emulator) → mill and drill press show a FINISH button; hold ~1 s finishes the cut.

## UI fixes: bubbles, shop cards, CHATT3R, contract card, Terminal pick-up (2026-12-22) — 10 minutes
1. Place the Assembly Bench → the three bubbles (Cleaning, Assembly, Paint & Attachments) are at the same height, above the bench, none clipping.
2. Terminal → Black Market → Attachments → cards are smaller with wider gaps, nothing past the window edge; bars read OPTICS, MUZZLES, GRIPS, SIDE ATTACHMENTS, PAINT.
3. Same on gamepad → D-pad up/down moves between groups; down from the last row goes to the BUY bar.
4. Pawn → cards smaller and fit too.
5. Desktop → the CHATT3R widget outline and all its text are purple.
6. Out in the shop → the contract card sits under the minimap in the dark rounded style; no extra pill under the map.
7. Build → Reorganize Shop with the mouse → point at the Terminal's screen → it outlines; click → picks up; drop it elsewhere → it moves.

## Terminal on its screen + retro PC model (2026-12-22) — 10 minutes
Setup: import the retro computer FBX (Import 3D), name the Model `TerminalModel`, put it in ServerStorage › Models, add a thin Part named `Screen` on the glass with its Front face pointing out.
1. Place a Terminal → expect the retro PC standing on the floor about head high (no desk or drawer under it), screen toward you, "GRIDFALL OS" text on its glass. No warning in Output.
2. Log in (keyboard/mouse) → camera zooms until the screen fills the view; the desktop draws on the glass. Click icons, Close, Log out → all work.
3. Same on gamepad → D-pad moves the cursor between icons; A opens, B backs out.
4. Same on touch (Studio device emulator, phone) → taps land; Close / Log out are easy to hit.
5. Log out → the "GRIDFALL OS" outside text comes back.
6. Without the model in ServerStorage → the old grey console still appears and the UI draws on its screen.

## R33f + R33g — Playtest fixes 2, falling cut-offs (2026-12-20) — 10 minutes
1. Shed → lamps are brighter.
2. Mill and Lathe → no orange outer boundary line round the stock; metal chips still fly; readout boxes keep their outline.
3. Custom Receiver on the mill → feed readout shows ROUGH only when you really go fast; Finish score changes with how carefully you cut.
4. Cut a lump free from the core → it drops off and tumbles away with a clunk and chips, and it's gone from the stock.
5. Pause menu → Resume / Chips / Abandon / Step away (no Finish); hold X / F finishes the cut.
6. Assemble with your custom receiver → the finished-rifle display and the rifle in hand show its cut shape, not a brown cube.
7. Bench home → ASSEMBLE / CLEAN / ATTACHMENTS (no REPAIR); cleaning takes about 4.5 s per part.
8. Inventory → no empty box symbol on the close buttons; rifle card says "All parts put together".
Watch for: a falling chunk that's the wrong size or in the wrong spot; touch players can't finish a cut yet (fixed in the chip pass).

## R33c — Playtest fixes (2026-12-20) — 10 minutes
1. Own a plot, start a new save → the plot is released, you spawn at the yard; pick up the loaner, shoot the bottles → Merv sends you to claim a plot.
2. Claim a plot → Merv takes the loaner (gone from backpack and hand).
3. Take supplies at the crate → blanks + a Mk1 Grip + Mk1 Stock in the backpack; power stays on; Merv sends you straight to the mill (no roof step).
4. Mill the receiver → feed feels faster; no orange outline round the readout boxes; Merv's card shows above the mill screen.
5. Turn the barrel, buy a magazine, open the Bench → the plain Mk1 Receiver (also a custom-cut one) attaches; ASSEMBLE works.
6. Hands-on kit: pick up a small part → it eases into your hand; plug it in → it eases into the socket, no snapping.
Watch for: a part staying invisible after a drop (ghost didn't land), or the card now covering the inventory.

## Bench cabinet doors (FIX1, 2026-12-31) — 3 minutes

- [ ] Import art/garage/BenchCounter.fbx (tools/blender/README.md), replacing ServerStorage > Models > Garage > BenchCounter → Play: the bench loads with no errors.
- [ ] Look at the bottom-left cabinet from the front and the side → doors sit in the cabinet, handles touch the doors, no gap to see through.

## Next to be written (with their code)
- F6 writes the next one (needs M3). **Gate 1** is still open (Luke: testers' words into the Session Log).

## Passed (checklists in git history)
- PF1, PF2 + PF2b, PF3, PF4 + PF6, PF5, PF7 — Playtest fixes (2026-12-23) — passed 2026-12-23 (Luke; edge looks and the edge choice → Roadmap PF9)
- RW6 — sprint / crouch with nothing in hand (2026-12-16) — passed (crouch button + model crouch parked)
- RW2 / RW2b / RW2c / RW2d — Assembly Bench chalk board, five-part rifle, bench controls (2026-12-16) — passed
- F8c — Bench REPAIR view (2026-12-15) — replaced by RW2 before it was tested
- F8a + F8b — Rifle Rounds and repair by robot (2026-12-15) — passed 2026-12-15
- F7 — Proof run (2026-12-15) — passed 2026-12-15
- Y1 — Proving yard (2026-11-16) — passed 2026-12-15
- F5e — Sprint, crouch, lean, inspect (2026-11-16) — passed 2026-12-15
- F5d — Staged reload (2026-11-16) — passed 2026-12-15
- F5c — Bullets fly (2026-11-16) — passed 2026-12-15
- F5b — First person, aiming, recoil (2026-11-16) — passed 2026-12-15
- F5a — The rifle fires (2026-11-16) — passed 2026-12-15
- F4a — Hotbar and the held rifle (2026-11-16) — passed 2026-11-16
- E2 + E3 — Work orders in Mail (2026-11-13) — passed 2026-11-13
- D7d — Mk1 Rifle, Fire-Control Module and "Hold the Line" (2026-11-13) — passed 2026-11-13
- E1 — Quality pays + Market Sell by rarity, Mail-only items gone (2026-11-13) — passed 2026-11-13
- D7c-2 — Assembly Bench view (2026-11-12, fix pass 2026-11-13) — passed 2026-11-13
- D7c-1 — Assembly Bench machine + server (2026-11-12) — passed 2026-11-12
- D7b — Assembly rules safety check (2026-11-12) — passed 2026-11-12
- LA3b — Chips inside the hands-on views (2026-11-08) — passed 2026-11-12
- Chip box redesign (2026-11-08) — passed 2026-11-12
- LA2c — Generator Start / Stop (2026-11-08) — passed 2026-11-12
- LA2b — Look-at prompts on the E-Forge + Generator (2026-11-08) — passed 2026-11-12
- D5d — Barrel Run contract (2026-11-08) — passed 2026-11-12 (Drill Press + Lathe feel: no notes)
- D6e — Printer fix pass (2026-11-08) — passed 2026-11-12
- D6d — Print Files + Printed Furniture, full print loop (2026-11-08) — passed 2026-11-12
- D6c-2 — Printer slicer panel (2026-11-08) — passed 2026-11-12
- D6c-1 — FDM Printer machine (2026-11-08) — passed 2026-11-12 (look parked for Phase 5)
- LA3a — Look-at prompts on Bench Mill, Drill Press, Lathe, Terminal (2026-11-08) — passed 2026-11-08
- LA2a — Look-at prompts on the FDM Printer (2026-11-08) — passed 2026-11-08
- Machine tuning pass — shared top stat row + lathe feel (2026-11-08) — passed
- D5c-2 — Lathe view (2026-11-07) — passed 2026-11-08
- Backpack on the top bar (2026-11-07) — passed 2026-11-08
- D5c-1 — Lathe machine + server (2026-11-07) — passed 2026-11-08
- G1 + G2 + G3 — Controller glyphs, button kit, kit on every screen (2026-11-07) — passed 2026-11-08
- D2a — Item stat cards + drilling rarity limit (2026-11-03) — passed 2026-11-08
- D1g — Machines face you when placed (2026-11-03) — passed 2026-11-08
- D1f — Each save slot keeps its own Cells (2026-11-03) — passed 2026-11-08
- D4 — Upgrade Chips letter, Round Stock, E-Forge output picker + chip slot, Mail tabs, centred tutorial card (2026-11-07) — passed
- D3c + D3d — Machine chip slots, Terminal Market rework (2026-11-07) — passed
- D1c — Drill Press scored run (2026-11-03) — passed (bugs → Roadmap D1f, D1g, D3d, D4c)
- D1a — Drill Press 3D view (2026-11-03) — passed
- Blueprint build menu + Reorganize Shop (2026-11-03) — passed
- Audit restore check (2026-11-03) — passed
- Phase C — HUD layout + A+ restyle (2026-10-20) — passed overall (Luke)
- B5 — Smaller base plot (PR #18, 2026-10-20) — passed
- B4 — Player menu tabs (PR #17, 2026-10-20) — passed
- B3.2 — Act 1 story contracts (PR #16, 2026-10-20) — passed
- B3.1 — Merv runs the tutorial (PR #13, 2026-10-19) — passed
- B3 — Popup tutorial (2026-10-19) — passed overall
- B2 — Save slots (PR #11, 2026-10-19) — passed
- Phase A — Bench Mill (2026-10-18) — gate passed

Related: [[AI & Game Workspace/Game Design/Project Status]] · [[AI & Game Workspace/Rules & Standards/Development Quality Gates]]

## MAP editor: smooth, paint, road width
- [ ] Draw Smooth over a hill edge: the sharp edge rounds off.
- [ ] Draw Paint rock, grass, dirt: the ground changes material; roads and floors stay clear.
- [ ] Type 20, press Set road width, click a road, Apply changes (quick): the road is narrower.
- [ ] Press Save, build a fresh copy: all three are still there.

## MAP editor: a rebuild keeps everything you did
In your **copy** (save a backup file first), with Script Sync connected. Don't move anything with the editor balls before the first rebuild.
- [ ] Rebuild everything once: your rocks, buildings, garages, trees, roads and land look the same as before.
- [ ] Then move a rock, recolour a building, delete a tree, add a part of your own, sculpt a lump.
- [ ] Save, close, reopen, Rebuild everything: all five stay as you left them, with no second copy of the rock.
- [ ] Rebuild again without changing anything: the "kept ... things of yours" number is the same.
- [ ] Move a garage you never touched with its ball, Apply changes: it moves and leaves nothing behind.
