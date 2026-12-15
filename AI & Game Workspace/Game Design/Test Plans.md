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

## F8a + F8b — Rifle Rounds and repair by robot (2026-12-15) — 10 minutes
Setup: as F7, a Mk1 rifle in the hotbar. For F8b also an Assembly Bench placed and the Dev kit **+1 of each rifle part**.
- [ ] Terminal › Market › **Ammo**: **Rifle Rounds**, a box of 20 for 20 Cells. Buy 2 → the backpack shows 40 Rifle Rounds in one slot; the Sell side doesn't list them.
- [ ] Draw the rifle, empty the magazine, press **R** → it reloads and the plate shows **20 / 20** (magazine / carried). Empty it and reload again → **20 / 0**. Empty it once more and press R → nothing reloads (note **No rounds**).
- [ ] Reload a half-empty magazine with 5 rounds carried → the magazine gains 5, carried shows 0.
- [ ] Drag Rifle Rounds into a hotbar slot → it takes the slot and shows the count; holding it does nothing (fine for now).
- [ ] Dev panel **+100 Rifle Rounds** → +100 in the backpack.
- [ ] Put the rifle away. Stand at your bench, Dev panel **Bench robot: swap the worst part of a rifle** → Output: `robot repair <slot> (<word>): <part> swapped - rifle X -> Y, assembly N`. The backpack now holds the **old** part (its stat card shows its history) and the spare is gone.
- [ ] Open the rifle's stat card → the last row is **REPAIR**. If it had a PROOF row before, the Mail work-order pay no longer shows the proof bonus.
- [ ] Draw the rifle and run the robot again → it refuses with **No rifle in your backpack (put it away first)**.
- [ ] Output: no red lines from AssemblyService, DevTools or WeaponService.
- Not built yet: the bench's REPAIR view (F8c). Receiver swaps can only be tried with the robot once the receiver is the worst part (the offline test covers it).

## F7 — Proof run (2026-12-15) — 10 minutes
Setup: as F5a — a Mk1 rifle in the hotbar, drawn, magazine full (press **R** if not). Walk to the proving yard in the map centre. Have a work order for a Mk1 Rifle open in Mail if you can (Dev panel: reset orders until one asks for a rifle).
- [ ] Walk up to the small post by the orange line → a prompt **"Proof run · Proof Stand"** shows (hold **E**, controller **Y**).
- [ ] Fire 2 rounds, then hold the prompt → a plate at the top says **PROOF RUN · LOAD A FULL MAGAZINE FIRST** and goes after ~3 s. Press R, hold the prompt again → the plate reads **PROOF RUN · ROUNDS 0 / 20 · 0 PTS · 60 s** and counts down.
- [ ] Fire the magazine at the plate → ROUNDS goes up per shot and PTS by 1 / 2 / 3 for outer / inner / orange centre; misses add a round but no points. After the last round → **PROOF nn / 100 · BUILD x + AIM y · STAMPED**, gone after ~6 s.
- [ ] Open the backpack → the rifle's stat card has a new last row **PROOF** with the same score.
- [ ] Proof it again (R, prompt, fire) → the card still has **one** PROOF row, with the new score.
- [ ] Start a run, then walk forward past the orange line (or back off the end of the lane floor) → **NO STAMP · YOU LEFT THE FIRING LINE**. Start one and put the rifle away → **NO STAMP · YOU PUT THE RIFLE AWAY**. The card keeps the old PROOF score.
- [ ] Start a run and fire only a few rounds → at 0 s it stamps anyway (unfired rounds count as misses).
- [ ] Mail: the rifle work order's pay shows more than its listed Cells (about +25 % for a score of 100, on top of any rarity bonus); deliver → that amount is paid. The story contract "Hold the Line" pays its listed amount.
- [ ] Output: no red lines from ProofRun, ProofRunController or WeaponService.
- Not testable yet: a repair after the stamp removes the bonus (repair is F8; the offline tests cover it).

## Y1 — Proving yard (2026-11-16) — 5 minutes
Setup: as F5a, rifle drawn and loaded. Walk from your garage to the middle of the map.
- [ ] In the map centre there is a long grey lane: an **orange line** on the floor at one end with a small post beside it, a big round **three-ring plate** in front of a tall wall at the other end. Nothing floats or is sunk into the ground.
- [ ] Stand on the orange line and shoot the plate → the ring you hit **flashes white**; the orange centre shows the critical hit mark.
- [ ] Shoot a **bottle's body** (table on the left) → it tips over backwards and stands back up after about 3 seconds. Shoot its **orange neck** → the bottle vanishes and is back after about 5 seconds.
- [ ] Shoot a **hanging sign's plate** (right side) → it swings and settles. Shoot the **orange bolt** at its top → the plate drops to the floor and is hung again after about 5 seconds.
- [ ] Shoot a **pop-up target's board** → it falls back and pops up after about 2.5 seconds. Shoot its **orange bull** → it flashes, falls and stays down about 5 seconds.
- [ ] A second player (or a 2-player Studio test) sees the same props move.
- Not built yet: the post at the orange line does nothing (the proof run is F7).

## F5e — Sprint, crouch, lean, inspect (2026-11-16) — 10 minutes
Setup: as F5a, rifle drawn and loaded. All of this only works while a rifle is out.
- [ ] Hold **Shift** and walk (controller: click the left stick, touch SPRINT) → you move clearly faster and the rifle **drops low**. The trigger and aim do nothing. Let go → about a quarter of a second later the rifle is back up and fires.
- [ ] Sprint, then hold aim → the sprint stops and the sights come up. Controller: the stick-click sprint ends by itself when you stop moving.
- [ ] Start a reload, then sprint during MAG IN → the reload stops (note **MAG OUT - RELOAD**); R while sprinting does nothing; stop and press R → it carries on.
- [ ] Press **C** (controller: click the right stick, touch CROUCH) → the view drops, you walk slowly. Fire AUTO standing, then crouched → the climb is noticeably smaller crouched. Aim crouched → the drift is smaller. C again → stand.
- [ ] **Lean (changed later the same day, Siege style).** Not aiming: Q / E and LB / RB do **not** lean (LB / RB still switch hotbar slots, E still opens machines).
- [ ] Hold aim, press **RB** (keyboard **E**) → the view slides and tilts right and **stays** there. Press RB again → upright. Press **LB** (Q) → left; then RB → straight over to the right. The hotbar does not switch while you are aiming.
- [ ] Lean right while aiming, then **let go of aim** → the hip view is **still leaned right**, and LB / RB now switch hotbar slots again. Aim again → still leaned; press RB → upright.
- [ ] Stand behind a corner, aim, lean out and fire → the mark lands where the dot is. With a wall tight on your right, lean right → the view does **not** go through the wall.
- [ ] Lean, then sprint → you stand upright. Lean, put the rifle away, draw it → upright.
- [ ] Hold **T** (controller: View button) → the rifle moves to the middle and turns slowly side to side; the trigger does nothing; let go → back to the hip.
- [ ] Put the rifle away while crouched or sprinting → normal height and normal walking speed. Shift, C, Q, T do nothing with empty hands.
- [ ] Sprint straight into the Bench Mill and open it → you stand still in the machine view; leave it → normal walking speed (not stuck fast or slow).
- [ ] Output: no red lines from WeaponController or WeaponService.

## F5d — Staged reload (2026-11-16) — 5 minutes
Setup: as F5a, rifle drawn. Watch the note on the plate above the hotbar.
- [ ] Fire the magazine empty → press **R** once → the note steps through **MAG OUT → MAG IN → BOLT** by itself (about 3 s in all on a Common rifle), then the plate reads 20 and you can fire.
- [ ] Fire 5 rounds → **R** → only **MAG OUT → MAG IN**, no BOLT, and it is clearly quicker. The plate reads 20.
- [ ] Empty the rifle → **R** → as soon as the note says **MAG IN**, put the rifle away (**1**) → draw it again → the note says **MAG OUT - RELOAD** and the trigger does nothing → **R** → it carries on from MAG IN, then BOLT. It does not start again from MAG OUT.
- [ ] Fire 5 → **R** → put the rifle away during MAG IN → draw → **MAG OUT - RELOAD**; pull the trigger: **one** shot fires (the chambered round), then nothing → **R** → MAG IN, then **BOLT** (the chamber is empty now).
- [ ] Start a reload and open the backpack → close it → the note shows where it stopped (MAG OUT - RELOAD or BOLT - RELOAD), not a finished reload → **R** finishes it.
- [ ] **R** on a full magazine → nothing happens.
- [ ] Empty → **R** → during BOLT, leave the game and rejoin → the rifle is not stuck: draw it and reload normally.
- [ ] Output: no red lines from WeaponService or WeaponController.
- Not testable yet: clearing a jam (needs a Damaged rifle); covered by the offline tests.

## F5c — Bullets fly (2026-11-16) — 5 minutes
Setup: as F5a. A long open stretch helps (the street outside the plot).
- [ ] Fire at a near wall → a short **pale streak** leaves the rifle (not a yellow line across the whole gap) and a white mark appears where it lands. Up close it looks instant.
- [ ] Fire at something far away (100+ studs) → you can **see the streak travel** and the mark appears a moment after the shot.
- [ ] Aim at a far wall, hold the dot on one spot and fire single shots (SEMI) → the marks land **a little below** the dot; the farther the wall, the lower. At bench distance there is no visible drop.
- [ ] Fire into the open sky → streaks fly off and vanish after about a second; no marks, no errors.
- [ ] Fire AUTO for a full magazine → every round still counts down, the game does not stutter.
- [ ] Stand with your muzzle almost touching a wall and fire → the mark is on that wall, not behind it.
- [ ] Second player (if you have time): they see your streaks fly and the same marks.
- [ ] Output: no red lines from WeaponService or WeaponController.

## F5b — First person, aiming, recoil (2026-11-16) — 10 minutes
Setup: as F5a (a rifle on the hotbar, reloaded). The F5a list below still applies, except its hits are now seen in first person.
- [ ] Draw the rifle (**1**) → the camera goes **first person** and a blocky copy of your rifle rises into view at the lower right over about half a second. You do not see a second rifle floating where your hand is.
- [ ] Put it away → the camera comes back out to third person behind your character (not stuck inside the head), and you can zoom as before.
- [ ] Hold **right mouse** (controller **LT**, touch AIM) → the rifle slides to the middle under the dot and the view zooms in a little; release → back to the hip. A Common rifle takes about a third of a second.
- [ ] Fire from the hip at a wall, then aimed at the same spot → the aimed group is **much tighter**. Tap aim and fire in the same instant → that first shot is still wide (the sights were not up yet).
- [ ] Each shot **kicks the view up** (and a little sideways) and the rifle jumps back; hold AUTO → the view climbs and you have to pull down. Stop firing → it settles about half way back, not all the way.
- [ ] Hold aim and keep still → the dot **drifts slowly** in a small circle. No drift from the hip.
- [ ] Reload → the rifle **dips** while RELOADING and comes back up; holding aim during a reload does not bring the sights up.
- [ ] With the rifle out, open the backpack → normal camera and a free mouse cursor; close it → first person again. Walk into the Bench Mill → the rifle is put away and the machine view looks as it always did (zoom not changed).
- [ ] Second player (if you have time): they see your character holding the rifle normally, and nothing floating at your camera.
- [ ] Output: no red lines from WeaponController or WeaponService.
- Tell Claude how it feels: rifle too close / far / low, kick too strong, sway too fast. Those are single numbers in `WeaponConfig`.

## F5a — The rifle fires (2026-11-16) — 10 minutes
Setup: a save with a rifle on the hotbar (Dev → **+1 of each rifle part** → **Bench robot: perfect snaps + Finish** → backpack → To hotbar). Stand somewhere with walls or machines to shoot at.
- [ ] Draw the rifle (**1**) → a small **dot** in the middle of the screen and a plate above the hotbar: **0 / --   AUTO   ■ PRISTINE**, with the note **EMPTY - RELOAD**. Click: nothing fires.
- [ ] Press **R** (controller **X**, touch RELOAD) → the note says **RELOADING** for about 2–3 s, then the plate reads **20 / --**. (Rounds are free until F8.)
- [ ] Hold **left mouse** (controller **RT**, touch FIRE) at a wall → a fast run of thin yellow streaks from the rifle to the wall, a small white mark at each hit, and the count runs down 20 → 0 in about 2 s. At 0 it stops by itself.
- [ ] The hits land in a loose patch around the dot (hip fire is wide), and the patch gets wider during a long burst.
- [ ] Reload → press **V** (controller **B**, touch MODE or tap the word) → the plate says **SEMI**. Hold the trigger: **one** shot. Click as fast as you can: it never fires faster than about 6 a second.
- [ ] Fire the first shot the instant after drawing the rifle: nothing for about half a second (the draw time), then it fires.
- [ ] Fire 5, reload → back to 20 (the 15 left are kept, not thrown away). Reload on a full magazine: nothing happens.
- [ ] Start a reload and put the rifle away (**1**) before it ends → draw again: the count is what it was before the reload.
- [ ] Fire some rounds → the top bar says **Not saved** (rounds and wear are part of the save; the Stat card does not show wear yet).
- [ ] Save, leave, rejoin, draw the rifle → the same rounds are in the magazine and the mode is back to AUTO.
- [ ] Open the backpack or the Bench Mill with the rifle out → the dot and plate hide and clicks do not fire. Clicking a HUD button never fires a shot.
- [ ] Shoot at another player (Test → 2 players, if you have time): the streak goes **through** them to the wall behind, and they see your streaks.
- [ ] Stand with a wall between the camera and your character and shoot: the shot leaves from your character, not from the camera.
- [ ] **Hotbar (added later the same day):** controller **RB** goes to the next filled box, **LB** to the one before; from empty hands LB draws the last filled box. Neither does anything while a menu is open.
- [ ] Open the backpack → the four boxes **stay on screen** over it with the line "HOTBAR - CLICK A SLOT TO TAKE IT OFF" → click a filled box → it empties, the item is still in the backpack, and its button reads **To hotbar** again. Check the boxes do not cover anything you need in the backpack.
- [ ] Output: no red lines from WeaponService or WeaponController.
- Not testable yet: jams and BROKEN need a rifle at 60+ wear (about 27 magazines on a Common); the rules are covered by the offline tests. Aiming is F5b.

## Next to be written (with their code)
- F6 / F8 write the next ones (F6 needs M3; F8 is ready). **Gate 1** is still open (Luke: testers' words into the Session Log).

## Passed (checklists in git history)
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
