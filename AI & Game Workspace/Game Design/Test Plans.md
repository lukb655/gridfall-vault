# Test Plans

Manual Roblox Studio playtests for Luke. Each line: **do** → **expect**. Tick when it passes; note anything odd underneath, then record the result in [[AI & Game Workspace/Game Design/Project Status]]. Newest first.

---

## Phase 1 — Task 6 full-loop playtest (2026-10-16) — **not yet run**

Code: `main` (`2737b73`). Setup: `cd C:\Dev\gridfall` → `git switch main` → `git pull`; Play. Two parts: **A** Luke solo "pretend you're new" run, **B** cold playtest by someone new (script below; results go here when the feedback comes in).

**Fresh save first** (the ~6 min goal only means something from zero). In **Edit mode, not Play** (with *Enable Studio Access to API Services* on), paste in the Command Bar: `game:GetService("DataStoreService"):GetDataStore("GridfallPlayer_v1"):RemoveAsync("u_" .. <your UserId>)`. This permanently erases your test save. ELI5: you're throwing away your character's backpack and plot so the game treats you like a stranger.

### A1. First session, timed (start a stopwatch at spawn; no Dev panel)
- [ ] Backpack holds exactly 1 E-Forge Blueprint + 1 Generator Blueprint. Cells = **100** (design pack proposed 0 — see "Decide" below). Terminal is on the plot; Mail badge 1; tracker shows "Lights On · Refined Metal 0 / 4".
- [ ] Equip Multitool (1 / D-pad Left), salvage piles → Scrap Metal. Time to 12 scrap: ____ (piles refill 20 s each per player).
- [ ] Build E-Forge (6 Scrap) + Generator (6 Scrap); both blueprints used up. A second E-Forge is refused (no blueprint) with a clear reason.
- [ ] Refuel the Generator (hold RT / mouse): bar, glug + start sounds. Load 4 Scrap into the E-Forge, hold-to-start, collect 4 Refined Metal (20 s each). Tracker ticks up by itself and turns ✓.
- [ ] Terminal → Mail → Deliver "Lights On": 4 Refined gone, +200 Cells, "Bar Stock" arrives. **Clock time at delivery: ____ (target ≤ 6 min).**
- [ ] Write down every moment you had to *think* about what to do next (that's what a new player will stall on).

### A2. Second machine + power
- [ ] Market → buy CNC Blueprint (200): exactly 1 in the backpack, Cells drop once. Double-click / hold A doesn't buy two.
- [ ] Build CNC (blueprint + 6 Refined Metal). CNC screen: Mill Billet unlocked; Mk1 Receiver shows locked with a lock icon.
- [ ] Run E-Forge and CNC at the same time on one Generator → second one refuses with a clear power reason. Running them one after the other works.
- [ ] Buy a Generator Blueprint (100), build it → both machines run together.
- [ ] Mill 2 Metal Billet (Rare), deliver "Bar Stock" → +150, "First Mk1" arrives, Mk1 Receiver unlocks on the CNC Parts tab.
- [ ] Mill 2 more billet, make 1 Mk1 Receiver (deck slot shows ×2), deliver "First Mk1" → +300. Tracker empties cleanly; Mail doesn't show a 4th contract or an error.
- [ ] Total time for all 3 contracts: ____

### A3. Try to break it
- [ ] Deliver with 3 of 4 → refused, nothing taken, reason shown. Spam Deliver/Buy → paid / charged once.
- [ ] Use the Terminal from far away (walk off mid-screen) → refused.
- [ ] Fill all 24 slots, then: collect from a machine (takes only what fits), buy a blueprint (refused, Cells not taken), salvage (refused).
- [ ] Sell: Scrap 1, Refined 4, Billet 10, Mk1 40 Cells; lowest rarity first; blueprints can't be sold.
- [ ] Move the CNC with a job running → same job, keeps going. Destroy it → 6 Refined back, **no** blueprint; placing again refused. Confirm prompt warns the blueprint is lost.
- [ ] Let a Generator run dry mid-job → machine stops/waits; refuel → resumes.

### A4. Save survival
- [ ] Leave mid-job, rejoin after the job time → finished output waiting.
- [ ] Stop Play right after a delivery and right after a purchase → rejoin: no double pay, nothing lost, contracts/Cells/blueprints/machines all match.

### A5. Controller + polish pass
- [ ] Whole loop with only a controller (side bar, build, Terminal Mail/Market, CNC tabs, B to back out). Any dead end where you need the mouse = bug.
- [ ] Output window: no red errors during the whole run (ignore the known `swoosh.wav` warning).

### Decide after A
- Starting Cells: keep 100 (a new player can buy a Generator Blueprint before contract 1) or 0 (contract 1 is the first money)?
- Any number that felt slow/grindy (salvage refill, 6 scrap costs, 20/30/45 s jobs, rewards).

### B. Cold playtest script (someone who's never seen it)
**Before:** fresh save for them (or their own account in a published private test place). Say only: "It's a factory game. Play however you want — I won't help. Think out loud." Start a timer. Sit behind them; don't touch anything.
**Watch and note (don't answer questions; reply "what would you try?"):**
- [ ] Time to first scrap: ____ · first machine placed: ____ · first Refined Metal: ____ · C1 delivered: ____ (or where they gave up)
- [ ] Did they find the Multitool on their own? The Terminal? Mail?
- [ ] Did they understand blueprints are used up / the power limit / that the generator needs gas?
- [ ] Where did they stop, frown, or say "huh?" (write the exact moment + what was on screen)
- [ ] Anything they tried that the game didn't allow (those are feature ideas or confusing UI)
- [ ] Did they try to keep going after C1, or stop?
**After (ask, then just listen):** What was the game about? What was the most confusing part? When were you bored? What did you want to do next? Would you play again tomorrow — why / why not? One thing to change?
**Rule for reading results:** one person confused = note it; two people stuck at the same spot = fix it.

---

## Phase 1 UI — Tasks 4 + 5 + 5b together (2026-10-15) — **passed** (Luke, 2026-10-15: "all good and works")

Follow-ups from the run (fixed, on `main` `8394283`): CNC tab outline stayed white after switching tabs; Dev panel gained "Reset ALL contracts".

Branch `feature/phase1-ui` (`2123fc4`): Terminal remotes, Mail + Market apps, contract tracker, Shop placeholder, CNC screen, contract unlocks. Setup: `cd C:\Dev\gridfall` → `git fetch` → `git switch feature/phase1-ui`; Play. **Broken?** `git switch main`. Dev panel now scrolls; use it for kits (Scrap / Refined / Cells / blueprints) and "Mark next contract done".

**Contract tracker (side bar)**
- [ ] A card on the right shows **CONTRACTS (1)**: Lights On · 200 Cells, "• Refined Metal 0 / 4". Gather / refine → the count goes up by itself; at 4 it turns ✓ and says "Ready - deliver at your Terminal".
- [ ] **C** (keyboard) / **D-pad Down** hides and shows it. It hides while the inventory, a machine screen or build mode is open.
- [ ] **Shop** button (H / D-pad Right) → "Robux items are coming soon" for a moment.

**Mail**
- [ ] Log in: Mail icon badge shows **1**; in-world screen says "1 CONTRACT WAITING".
- [ ] Mail: "Lights On" on the left; the letter, BRING Refined Metal x / 4 and PAYS 200 CELLS on the right. Not enough → button says NOT READY YET; pressing it → red reason, nothing taken.
- [ ] With 4 Refined Metal → DELIVER → "+200 Cells" message, Cells in the status bar go up, 4 Refined gone; the list now shows "Bar Stock". Double-click → paid once.
- [ ] Controller: D-pad up/down the list, right to DELIVER, A presses, B back.

**Market**
- [ ] BUY tab: CNC Blueprint 200, Generator 100, E-Forge 100 — greyed when you can't afford. BUY with enough Cells → blueprint in backpack, Cells drop. Too few → red "Not enough Cells".
- [ ] SELL tab: only what you carry (Scrap, Refined, Machined, Mk1) with price each. SELL 1 / SELL ALL work; blueprints never appear.
- [ ] LB / RB switch tabs on controller.

**CNC screen + unlocks**
- [ ] Use the CNC → full olive screen (not the small E-Forge panel). Tabs MATERIALS / PARTS (click or LB/RB).
- [ ] Before "Lights On" is done: **Machined Metal** card is dark with a lock and 'Locked - finish the "Lights On" contract'; LOAD refuses with the same text. **Machined Aluminum** shows "COMING SOON".
- [ ] After delivering Lights On (or Dev → Mark next contract done): Machined Metal unlocks; load/start/collect work as before.
- [ ] PARTS: **Mk1 Receiver** locked until "Bar Stock" is done; Frame Housing, Grip Assembly, Sighting Module show COMING SOON.
- [ ] Load a Mk1 deck → each slot shows **×2**. Finished slots show the receiver with ✓.
- [ ] E-Forge still opens its small panel.

**Full loop (the Phase 1 goal)**
- [ ] Scrap → E-Forge → 4 Refined → Mail: Lights On (+200) → Market: CNC Blueprint → place CNC (+6 Refined) → mill 2 Machined → Mail: Bar Stock (+150) → mill a Mk1 → Mail: First Mk1 (+300).
- [ ] Rejoin at any point → Cells, contracts done, unlocks and blueprints are kept.

---

## CNC Mill — Phase 1 Task 3 (2026-10-15) — **run by Luke** (2026-10-15): loads take 2 Machined Metal per Mk1 as designed; deck slot shows no "×2" (Task 5b). Also on the branch: Generator look, Refined Metal icon, destroy sound.

Branch `feature/cnc-mill` (`eb17372`, built on top of `main` with Task 2). Setup (PowerShell): `cd C:\Dev\gridfall` → `git fetch` → `git switch feature/cnc-mill`; press Play. **Broken?** `git switch main`.

**Dev panel (Studio only)**
- [ ] A **Dev** button sits at the bottom of the side bar. Click it → a list of kits. Each click adds what it says (status line turns green). Use it for: Starter kit, +1 CNC Blueprint, +8 Refined Metal, +4 Machined Metal, +200 Cells.
- [ ] **I** opens/closes the inventory on keyboard now (D-pad Up still works).

**Placing the CNC**
- [ ] Build bar has a new tile **Kestrel VM-1 CNC** ("BP + 6 Refined Metal"). Without a CNC Blueprint → red, "Needs 1 CNC Blueprint (you have 0)".
- [ ] Dev → +1 CNC Blueprint, +8 Refined Metal → place it: blueprint + 6 Refined gone. It has a window, spindle, pendant with a status lamp, chip tray, blue coolant tank on the side; front faces the way you rotated it.
- [ ] Move works on it; destroy (twice) gives 6 Refined Metal back, no blueprint.

**Milling**
- [ ] Walk up → "Use" prompt → panel titled "Kestrel VM-1 CNC". LB/RB (or ◀ ▶) switches between **Mill Metal** and **Mill Mk1 Receiver**.
- [ ] Mill Metal line reads "Refined Metal → Machined Metal · 30 s each · enough for N". Load 3, hold Start (needs a Generator with gas) → work light behind the window glows, lamp orange → after 30 s each, Collect gives **Machined Metal (Rare)**.
- [ ] Switch to Mill Mk1 Receiver: "2 × Machined Metal → Mk1 Receiver · 45 s each · enough for N". With 3 Machined Metal, Load once works (2 used), a second Load says "No Machined Metal" and leaves the odd one in the backpack.
- [ ] Start → 45 s → Collect → **1 Mk1 Receiver (Common)**.
- [ ] Unload a loaded (not started) deck → every piece comes back.

**Power budget**
- [ ] One Generator with gas, E-Forge running → starting the CNC is refused with a power reason. Let the E-Forge finish (or place a second Generator with gas) → the CNC starts.

**Persistence**
- [ ] Start a CNC deck, leave, rejoin after it should be done → state Complete, Collect works once.

---

## Blueprints + Move — Phase 1 Task 2 (2026-10-15) — **passed** (Luke, 2026-10-15: "all good"; L2 move works)

Notes from the run: **I** didn't open the inventory (fixed in Task 3); the command-bar `starter` line was hard to use (Task 3 adds a Studio-only Dev panel); Clients-and-Servers testing is too heavy for Luke's laptop — revisit later.

Branch `feature/blueprints` (`bc11b8a`) in the game repo. Setup (PowerShell): `cd C:\Dev\gridfall` → `git fetch` → `git switch feature/blueprints`. Script Sync loads it; press Play. **If anything breaks:** `git switch main` puts the old scripts back. Command bar lines run in **Server** view (Test tab).

**New player start**
- [ ] Test → Clients and Servers, 1 player (Studio test players get a fresh save) → backpack has exactly **1 E-Forge Blueprint + 1 Generator Blueprint**, nothing else. Each blueprint takes its own slot.
- [ ] Your own save (already got the old grant) gets nothing new. To give yourself the new grant: `game.ServerStorage.GridfallDev:Invoke("starter")`.

**Build bar + placing**
- [ ] E-Forge and Generator tiles show **"BP + 6 Scrap Metal"**, red while you can't afford it. Info line spells it out ("1 E-Forge Blueprint + 6 Scrap Metal").
- [ ] With no E-Forge Blueprint (`Invoke("take", "EForgeBlueprint", 5)`) → ghost red, "Needs 1 E-Forge Blueprint (you have 0)"; placing refused.
- [ ] Blueprint but only 5 Scrap → refused "Needs 6 Scrap Metal (you have 5)"; the blueprint is still in the backpack.
- [ ] Blueprint + 6 Scrap → placed, toast "Placed E-Forge (-1 E-Forge Blueprint + 6 Scrap Metal)"; blueprint and Scrap gone.
- [ ] A second E-Forge without another blueprint → refused.
- [ ] Terminal, Workbench, Bin, Shelf, Printer still free.

**Destroy**
- [ ] Aim at the E-Forge, X (B on controller) once → red toast "Press X again to destroy - blueprint is lost, you get 6 Scrap Metal back"; nothing destroyed.
- [ ] Wait 4 s, X → the warning again (the confirm expired).
- [ ] X twice quickly → "Destroyed E-Forge (+6 Scrap Metal) - blueprint used up"; Scrap back, **no** blueprint back.
- [ ] A machine placed before today (paid 4 Refined Metal) → destroy gives **4 Refined Metal** back.
- [ ] Workbench / Terminal destroy with one press, like before.

**Move**
- [ ] Aim at a machine, **F** (L2, touch "Move") → orange outline on it, the ghost becomes that machine, info line "Moving E-Forge (free)". Rotation starts at its current rotation.
- [ ] Drop it one cell over (overlapping its old spot) → "Moved E-Forge"; nothing paid.
- [ ] R rotates while moving; dropping onto another object or off the plot → red, refused.
- [ ] Cancel with F, with X / B (never destroys), and by switching item with Q / E.
- [ ] Load the E-Forge deck, start it, move it mid-job → still running, finishes, Collect works.
- [ ] Generator with gas: move it → gauge and kW keep going; machines stay powered.
- [ ] Terminal: Move works; its "Log in" prompt works at the new spot.
- [ ] Leave + rejoin → moved positions and your blueprint count are saved.

**Controls**
- [ ] Controller: L2 move, R2 drop, B cancel / destroy (twice), hints at the bottom match.
- [ ] Touch: Move and Destroy buttons don't overlap the others.

---

## Rugged Terminal v1, Field Unit look, machine detail parts (2026-10-14) — not yet run

Written 2026-10-15 by Claude from the code on `main` `6717523` (no checklist existed). Setup: pull `main` locally so Script Sync matches `6717523`, then Play.

**Placing**
- [ ] Build bar: **Rugged Terminal** is the first tile, shows "max 1", costs nothing. Place it anywhere on your plot.
- [ ] Try to place a second one → refused ("Object limit reached"). Remove (pick up) the first → it's still in the build bar; place it somewhere else.
- [ ] Another player's terminal shows no "Log in" prompt for you.

**Logging in**
- [ ] Walk up → "Log in" prompt. Use it: camera glides onto the monitor, character can't walk or jump, boot text types out with a ping, then the desktop (olive "Field Unit" frame, app dock on the left, orange accents).
- [ ] Status bar: "GRIDFALL OS · OPERATOR: <your name>", your Cells, power source **battery** with no fuelled Generator; refuel a Generator, log in again → **grid** + kW.
- [ ] **Mail**: unread badge; opens the welcome note; badge clears. **Market**: says offline.
- [ ] Leave: LOG OUT button, **Backspace** (keyboard), **B** (controller) → camera and controls come back normally. From an app, B / Backspace goes back to the desktop first.
- [ ] Also logs you out: opening build mode, respawning (reset character), the terminal being picked up.

**Controller / touch**
- [ ] Controller: move between apps with the D-pad/stick, A opens, B backs out. While logged in, D-pad and Y do **not** switch hotbar slots, open the inventory or enter build mode. Touch: tap works.

**Looks (Field Unit + detail parts + icons)**
- [ ] E-Forge has door, glowing viewport, control strip, status lamp that changes with Ready / Processing / Complete. FDM Printer shows its glass chamber, head, bed, spool.
- [ ] Inventory: Scrap Metal shows its picture icon; Refined Metal shows letters (its image id is still TBD).

**No regressions**
- [ ] Build, salvage, E-Forge, generator refuel still work. Output: no red errors from GRIDFALL scripts (old "PlayerModule" freeze must not return).

---

## 24-slot backpack, E-Forge, build costs, gas generator (2026-10-14) — not yet run

Setup: originally loaded into Studio by Claude at `b94bb92`; run it on current `main` (`6717523`), which includes this code. Just press Play. Handy command-bar lines (Test → Server view): `game.ServerStorage.GridfallDev:Invoke("give", "RefinedMetal", 8)` / `("give", "SalvagedMetal", 20)`.

**Iron Ore gone / E-Forge**
- [ ] Any Iron Ore you had is gone from the inventory after joining (Output shows "Removed N retired item(s)"). If an Iron Ore deck was loaded, it's cleaned too.
- [ ] The Forge is called **E-Forge** everywhere (label above it, prompt, panel title, build menu). Its panel has only one type (no ◀ ▶).

**24 slots, stacks of 4**
- [ ] Inventory title reads "**N / 24 slots**". 5 Scrap Metal show as **x4** + **x1** (two slots); Refined Metal also stacks to 4.
- [ ] Fill all 24 slots (e.g. `give SalvagedMetal 96`): title turns red; the Scrap Pile says "Inventory full"; nothing is lost.
- [ ] With one slot holding x3 scrap and the rest full, salvaging 1 more still works (fills that stack to x4).
- [ ] Inventory full + E-Forge holding 3 finished Refined Metal: Collect takes only what fits; the rest stay in the E-Forge until you make room.

**Build costs**
- [ ] Build menu tiles show "**4 Refined Metal**" under E-Forge and Generator ("Free" on the others), red when you can't afford it; the info line shows the cost too.
- [ ] With fewer than 4 Refined Metal: ghost is red, "Needs 4 Refined Metal (you have N)"; placing is refused.
- [ ] With 4+: placing works, toast "Placed E-Forge (-4 Refined Metal)", inventory drops by exactly 4.
- [ ] Removing it gives the 4 back ("Removed … (+4 Refined Metal)"). With a full backpack the removal is refused ("Make room …").
- [ ] Old E-Forge/Generator placed before today also give 4 back when removed.
- [ ] (Optional, fresh player/alt) New players get 8 Refined Metal + 5 Scrap Metal once.

**Gas generator**
- [ ] A newly placed Generator says "**Out of gas**" (label + yellow gauge above it); toast says to fill it. E-Forge shows "Generator is out of gas - go refuel it" and won't start.
- [ ] Walk next to it: prompt "**Hold click / Hold RT / Hold Refuel to refuel**". Hold: glugging sound, yellow bar fills over ~2.5 s with a countdown. Let go early → nothing happens.
- [ ] Hold to the end → engine-start sound, "Generator refueled", gauge full ("Gas 5:00"), label shows "15 kW"; the E-Forge can start now.
- [ ] Gauge counts down; at 0 the generator turns off ("Out of gas") and the E-Forge can't start a new deck.
- [ ] Starting a deck with less gas than the deck needs (e.g. 30 s left, 60 s deck) → "Not enough gas to finish - top up the Generator". A running deck never stops halfway.
- [ ] Topping up a half tank works; a full tank shows no prompt.
- [ ] Controller: hold **RT** works and the Multitool is put away. Build mode / open menus hide the refuel prompt.
- [ ] Stop Play and Play again: gas level is remembered (keeps counting down while you're away).

**No regressions**
- [ ] Multitool salvaging, E-Forge load/start/collect, build place/rotate/remove still work away from generators.
- [ ] Output window: no red errors from GRIDFALL scripts. Note if either new sound fails to load (falls back to a built-in sound).

---

## Forge v2, hotbar, grid inventory (2026-10-14) — not yet run

Setup: already loaded into Studio by Claude (all scripts identical to GitHub `main` `5f9c4a2`). Just press Play. You need a Generator and a Forge on your plot, and some Scrap Metal (Scrap Piles) — for Iron Ore: `game.ServerStorage.GridfallDev:Invoke("give", "IronOre", 3)` in the command bar (Test → Server view).

**Fixed rarity**
- [ ] Inventory shows every Scrap Metal and Iron Ore as **Common**, every Refined Metal as **Uncommon** — including ones that used to be Epic.
- [ ] Control Modules (components) keep their own rarity.

**Hotbar / Multitool**
- [ ] A bar at the bottom centre shows the Multitool (yellow "MT" tile). Roblox's own tool bar is gone.
- [ ] Key **1** / **D-pad ←** / tap → Multitool in hand (slot lights up, name shows above it); again → put away.
- [ ] Salvage still works with it (click / R2 / tap at a Scrap Pile).
- [ ] Build mode hides the hotbar and puts the tool away; leaving build mode brings the bar back.

**Inventory grid**
- [ ] Inventory (button / I / D-pad ↑) opens a centred box with 24 slots (6×4); identical items share one slot with "x10"-style counts; coloured tile + 3-letter code + rarity strip.
- [ ] Clicking a slot (or moving the controller cursor onto it) shows name, rarity and count on the right. **No #id anywhere.**
- [ ] **Destroy 1** → turns red "Confirm?" → press again within 3 s → one item gone. Waiting 3 s instead cancels it.
- [ ] **Destroy all N** works the same for the whole stack. Controller: **X** = destroy one (twice). B closes.

**Forge panel** (walk to the Forge, press its prompt)
- [ ] One type display: Scrap Metal icon → Refined Metal icon, "you have N". **◀ ▶ / LB RB** switch to Iron Ore → Refined Metal.
- [ ] **Load** (button / **X**) moves one item into the next of 3 deck slots; a 4th load is refused ("Deck is full"). Inventory count drops by one each time.
- [ ] With something loaded, the arrows are dimmed ("Unload to switch type"). **Unload** (button / **Y**) puts everything back.
- [ ] **Hold** the green Start button (mouse) or **hold RT**: a small bar fills over ~1 s with a quiet charging sound; letting go early cancels and nothing starts. Holding to the end starts it.
- [ ] Without a Generator: Start refused with "No power".
- [ ] Units finish one after another (20 s each): the current slot's bar fills, a ✓ appears when done, the button turns into **Collect N**. Collecting early takes only finished ones while the rest keep going.
- [ ] Refined Metal arrives as **Uncommon**. No #id shown anywhere in the panel.
- [ ] Load 3, start, stop Play mid-run, Play again → the deck is still running (or finished while you were away); collect gives exactly what was loaded.
- [ ] Opening the Forge puts the Multitool away; B / ✕ / walking away closes the panel.

**No regressions**
- [ ] Build mode (button / B / Y) place, rotate, remove still work.
- [ ] Output window: no red errors from GRIDFALL scripts.

---

## Multitool, Scrap Piles, plot ring (2026-10-13) — passed (Luke: "it works")

Setup: already loaded into Studio by Claude (scripts verified identical to GitHub `main` `2c7487e`). Just press Play. Expected values (TBD): 1 Scrap Metal per collect, 20 s refill per pile, 8 piles.

**World layout**
- [ ] Six plots sit in a ring around the center spawn, well apart; the middle is open ground with 8 **Scrap Piles** around the spawn.
- [ ] You spawn on the edge of **your** plot that faces the center, looking into the plot; the plot sign floats over that edge.
- [ ] Build mode still works normally on your plot (grid, place, rotate, remove).
- [ ] Old Ore Cart is gone.

**Multitool**
- [ ] Side bar has a third button, **Multitool** (badge **1** on keyboard, **D-pad ←** on controller). Roblox's tool hotbar is not shown.
- [ ] Button / 1 / D-pad ← equips the yellow bar; again puts it away; button lights up while held.
- [ ] Respawn (reset character) → you still have exactly one Multitool.
- [ ] Open build mode while holding it → it's put away. Equip it while in build mode → build mode closes.

**Collecting**
- [ ] Walk to a pile without the tool → its label says "Equip Multitool".
- [ ] Equip, stand at the pile, click (R2 / tap) → toast **"+1 Scrap Metal"**; Inventory shows exactly **one** new Scrap Metal · Common row with its own #id.
- [ ] That pile's loose scrap disappears and its label counts down "Refills in 20s … 1s"; other piles still say Ready.
- [ ] Use the tool away from any pile → red toast "Nothing to salvage here - find a Scrap Pile"; nothing added.

**Rapid / repeated use**
- [ ] On a refilling pile → red toast "Scrap Pile is picked clean - refills in Ns"; nothing added.
- [ ] Spam-click a Ready pile → exactly **one** Scrap Metal per refill.
- [ ] Run between two Ready piles collecting from each → one from each (separate timers).

**Inventory full** (command bar, Test → Server view)
- [ ] `game.ServerStorage.GridfallDev:Invoke("show")` → note item count N; `Invoke("give", "IronOre", 5000 - N)`; `Invoke("resetsalvage")`.
- [ ] Collect → red toast **"Inventory full"**; pile still says Ready (timer not started).
- [ ] `Invoke("take", "IronOre", 10)` → collect works.

**Leave / rejoin**
- [ ] Collect, stop Play within ~5 s, Play again → the Scrap Metal is still there and that pile still shows its remaining refill time.

**Forge (now Scrap Metal)**
- [ ] Forge panel recipe reads "Refine Scrap: 1 Scrap Metal → 1 Refined Metal (20 s)" and lists your Scrap Metal to pick from.
- [ ] Start → Collect → one Refined Metal with the picked scrap's rarity.
- [ ] Your existing Iron Ore stays in the inventory (no longer a Forge input).

**No regressions**
- [ ] Side bar Build / Inventory and their shortcuts still work.
- [ ] Output window: no red errors from GRIDFALL scripts.

---

## Side bar shortcuts + controller (2026-10-13) — not yet run

Setup: Studio → Play, controller plugged in, plus keyboard and mouse.

**Badges follow the device you're using**
- [ ] Mouse / key → Build shows **B**, Inventory shows **I**.
- [ ] Touch any controller button or stick → badges switch to **Y** and **D-pad ↑**.
- [ ] Device emulator on a phone (Test → Device) → no badges.

**Controller**
- [ ] **Y** → build mode opens, Build button lights up, hint line ends "Y exit".
- [ ] In build mode: R2 place, X rotate, L1/R1 change item, B remove still work.
- [ ] **Y** again → build mode closes.
- [ ] **D-pad ↑** → inventory opens; again → closes; button lights up while open.
- [ ] At the Forge, prompt (X) → panel opens with the cursor on Start.
- [ ] D-pad ↑/↓ moves through the ore list and does **not** toggle the inventory. A picks a row.
- [ ] B closes the Forge panel.
- [ ] Select/View → cursor can reach the side bar; A activates a button.

**Keyboard**
- [ ] **B** toggles build mode ("B exit"); **I** toggles inventory.
- [ ] Typing "b" / "i" in chat opens nothing.

**Mouse / touch**
- [ ] Clicking Build / Inventory still works; clicking Build in build mode doesn't place anything.

---

## Forge ore picker (2026-10-13) — passed (Claude, mouse)

Setup: Forge + Generator placed. Command bar (Test → Server view):
`game.ServerStorage.GridfallDev:Invoke("giver", "IronOre", 1, "Epic")`

- [x] Forge lists one row per Iron Ore, rarity colours, most common highlighted.
- [x] Pick Epic → "Selected: Epic Iron Ore".
- [x] Start → Processing, "In the forge: Iron Ore (Epic)"; Commons still in list and inventory.
- [x] After 20 s → Collect → **Refined Metal · Epic**.
- [ ] With no ore → "You have no Iron Ore", Start refused.

---

## Items, power, Forge basics (2026-10-13) — passed (Claude; Luke reported working)

- [x] No Generator → **No Power**, Start refused.
- [x] Place Generator → **Ready**.
- [x] Start → one ore removed, power 10 / 15 kW.
- [x] Removing Forge or Generator while running → refused.
- [x] Stop mid-job, Play again → job kept (Complete if 20 s passed); one Collect gives one Refined Metal; second Collect → "Nothing to collect".
- [x] No red errors from GRIDFALL scripts (Roblox CoreGui/TopBar timeouts can be ignored).
