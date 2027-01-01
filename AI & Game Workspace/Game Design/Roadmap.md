---
title: Roadmap
date: 2026-11-11
updated: 2026-12-30
tags: [plan, roadmap]
aliases: [Long-Term Roadmap, Task order]
---

# Roadmap

**A plan, not an order.** One chunk = one Claude Code session. `tools/sync.sh` prints the first unticked box under the phase marked "now". Boxes starting **Luke:** are his. Finished chunks, with what was built: [[AI & Game Workspace/Game Design/Roadmap Archive]].

**How this page stays true (Luke 2026-12-22)**
1. **Five open boxes at most, all in "now".** Everything under *Up next* is a plain line with no tick box: **no box = not built yet.** When a box is ticked, the next line moves up into "now" and gets its box.
2. **Loop test.** A chunk gets into "now" only if it helps the player **make, use, earn or upgrade**, or fixes something blocking that.
3. **Check before building.** Is it already built? Was it reversed in the Decisions Log? Does it still fit? If not, say so first.
4. **Clean up on reversal.** When Luke changes his mind, fix every open box and page it touches in the same session.
5. **Move finished chunks out.** When "now" has more than about five ticked boxes, move them to the Archive word for word.
6. **Freeze list.** Don't reopen what's on it (below) unless a tester trips over it or Luke says "do it now".

**Sounds, animations and models still to make:** [[AI & Game Workspace/Game Design/Asset Creation Roadmap]]. A chunk uses a plain stand-in and adds a line there (Luke 2026-12-30).

**The whole launch game on one page:** [[AI & Game Workspace/Game Design/Launch Plan]] (rewritten 2026-12-27 for the new loop).

**New direction being tried (Luke 2026-12-28):** explore, fight, find something new to make. [[AI & Game Workspace/Game Design/Exploration & Combat Prototype]]. Step 1 below is its first test. The older direction isn't deleted; Luke decides after he has played it.

## Where we are (2026-12-28)
**Built:** the making half (Mill, Lathe, Bench, attachments, cleaning, edges), the shop with drone deliveries, Shop Rank (U2, offline-tested), the first jobs, the tutorial's first half, the block valley with a real map, a truck you call from the Terminal, player health, one drone, and one raider who shoots back in a plain grey yard.
**Built 2026-12-27, waiting for Luke to play it:** three raider camps with loot, and the first raid on your garage (drone, thief, first vest). The game is private while we build (Luke 2026-12-25), so **Luke's own playtests decide**, not player numbers.

## Step 1 — The first expedition (Luke 2026-12-28)
Goal: one trip that gives you something new to **make**: find a lost drawing in a raider camp, bring it home, cut the gun it unlocks. Design: [[AI & Game Workspace/Game Design/Exploration & Combat Prototype]] §15.

**Passes if** Luke goes to the Mill by himself when he gets home, and wants another drawing. If not, fix this before anything bigger.

- [x] **EX1** R+C *done 2026-12-28 (offline-tested, 918 tests; not seen in Studio yet; checklist in Test Plans).* — **the light receiver:** a new drawing (T-10) that aims faster and kicks more, locked on the Mill until you own it, saved, with a Dev panel button to unlock it so Luke can compare two rifles. *Needs: nothing.*
- [x] **EX2** V *done 2026-12-29 (offline-tested, 935 tests; not seen in Studio yet; checklist in Test Plans).* — **the old machine shop at camp 3,** in plain blocks: a welded door with two bars you cut with the torch, a dead mill, the drawing on the wall. You carry it; go down and it is back at the camp. *Needs: EX1.*
- [x] **EX3** V *done 2026-12-29 (offline-tested, 935 tests; Luke played it: works; then changed so it pins anywhere on your walls, not seen in Studio yet; checklist in Test Plans).* — **bringing it home:** pin the drawing anywhere on your garage walls, the receiver opens and is marked NEW; Merv tells you about the shop and it is on the map. *Needs: EX2.*
- [x] **Luke:** do the whole trip from a normal save. Did you go to the Mill by yourself when you got home? Would you go out for another drawing? *Played (Luke 2026-12-30): he'd do the trip again, the camps are fun, shooting feels really good. He only partly went to the Mill by himself and would not have known about the drawing: Step 1c. Edge Tool not found; Slot Cutter direction not settled.*

*After that:* decide with Luke what stays, changes or goes ([[AI & Game Workspace/Game Design/Exploration & Combat Prototype]] §12), then the order of everything below.

## Machine screens (Luke 2026-12-28)
The order is in [[AI & Game Workspace/Game Design/UI & Screens]] §8.

- [x] **MS1** V — **the Mill's and Lathe's own screens can be read while cutting:** the part, how far along, one warning. A real panel fixed to the machine on a short arm, set where the operating camera sees it; no readouts across the top. *Offline-tested 2026-12-28.*
- [x] **MS2** V — **the job sheet, cutting and result layouts on the machine screens** (Luke approved the mock-up, then "build it"): the camera moves up to the screen to set up a job, one job sheet replaces Format > Part > Material, a warning takes over the middle of the cutting screen, a depth line has its own strip, and both screens cover the same pixels. *Offline-tested 2026-12-28. Luke tried the part menus in Studio 2026-12-29: they work.*
- [x] **MS3** R — **drawing, operation and tool are three separate things:** a drawing says the shape and how deep, `Data/Operations` says how a machine makes it, `Data/MachiningTools` says the cutter. No operation line on the job sheet until a job has two ways to be made. *Offline-tested 2026-12-28.*
- [x] **MS4** R+V *done 2026-12-29 (offline-tested, 943 tests; not seen in Studio yet; checklist in Test Plans).* — **the Depth Stop:** a tool you buy once and fit at the Mill; a receiver then shows a dashed pocket outline you can cut for a lighter gun, or ignore. One tool slot, a small tag on the job sheet, no second screen. Price and bonus numbers are tuned after playing. [[AI & Game Workspace/Game Design/UI & Screens]] §8. Playtest follow-up (Luke 2026-12-29): the recess is built into the reveal and on the gun, the stop is bought in the shop and mounted on the Mill; built, offline-tested 944 tests, not seen in Studio yet.
- [x] **MS5** S *done 2026-12-29.* — **depth and freeform cutting, designed:** [[AI & Game Workspace/Game Design/Bench Mill Spec]] §8. *Needs: nothing.*
- [x] **MS6** R+C *done 2026-12-29 (Offline-tested 2026-12-29).* — **depth rules:** the FULL / 1/3 / 2/3 setting, working parts marked on each receiver drawing, shaving, metal left giving weight and reliability, the time lock, saved shapes with two depths, tests. [[AI & Game Workspace/Game Design/Bench Mill Spec]] §8. *Needs: MS5.*
- [x] **MS7** V *done 2026-12-29 (Offline-tested 2026-12-29; 954 tests; not seen in Studio).* — **depth you can see and use:** the depth control on all three inputs, shaved cuts shown while milling, in the reveal and on the gun, weight and reliability read out. *Needs: MS6.*
- [x] **MS8** V *done 2026-12-29 (Offline-tested 2026-12-29; 959 tests; not seen in Studio).* — **slot cutter, replaces depth shaving (Luke's pick after playing MS7):** the Depth Stop is shown as the Slot Cutter on T-05 receivers; SLOT on/off mid-cut; 3-cell round-ended slots through the body, rim and working parts kept; weight and reliability from the slots cut. Width and rim are placeholders. [[AI & Game Workspace/Game Design/Bench Mill Spec]] §8. *Needs: MS7.*

## Up next
**On hold until Step 1 is played (Luke 2026-12-28).** Anything that needs TY6, TY7, TY8, TY11 or TY31 waits for Luke's answer on the CNC (*Parked by Luke*, below); that is most of Step 5.

Plain lines, no boxes yet. *The order is Claude's proposal,* made because Luke asked for "a good order to be built" with everything before launch.

### Step 1c — Tell the player what to do (Luke's playtest 2026-12-30) ← **next**
Goal: a new player always knows the next thing, then is left to explore. **Passes if** someone who didn't build the game finds the first drawing without being told. *Order and split are Claude's proposal.*
- [x] **GUIDE1** V *done 2026-12-30 (Offline-tested; not seen in Studio).* — **messages you can't miss:** Merv's line at the bottom bigger and easier to read; raid alerts and other top-of-screen notices bigger. *Needs: nothing.*
- [x] **SMG1** R+V *done 2026-12-30 (offline-tested, 969 tests; not seen in Studio).* — the light receiver is now the print for a small SMG, the Stinger Wasp Mini; the Mk1 rifle is renamed Stinger Wasp (players only; saved ids unchanged). Same magazine, rounds and attachments.
- [x] **DWG1** V *done 2026-12-30 (offline-tested, 970 tests; not seen in Studio yet).* — the pinned drawing shows the company logo and name, the gun name and the outline you cut.
- [x] **DWG2** V *done 2026-12-30 (offline-tested; not seen in Studio).* — italic gun name, no drawing number, real Stinger logo on the print; a Stinger Wasp Rifle trial print in the Storage Crate to practise pinning; the power popup is off (kW bar stays).
- [x] **GUIDE2** R+V *done 2026-12-30 (Offline-tested, 975 tests; not seen in Studio).* — **the next thing, on screen:** one short prompt with an arrow or waypoint, with a good sound: get the truck, drive to the old machine shop, bring the drawing home, go to the Mill. It must be clear the first drawing exists. *Needs: GUIDE1.*
- [x] **GUIDE3** V *done 2026-12-31 (Offline-tested, 978 tests; not seen in Studio).* — **arrows for the early steps:** getting the magazine and the other spots Luke found hard to follow; the Edge Tool gets a prompt when it comes on sale (Luke could not find it). *Needs: GUIDE2.*
- [x] **SHOPUI1** V *done 2026-12-30 (offline-tested, 974 tests; not seen in Studio).* — **D-pad Down opens the shop menu** (Luke 2026-12-30): blueprint inventory (stored prints), shop organisation tooltip, shop expansion and other shop information; same on keyboard and touch. D-pad Down today also does inspect, AUTO/SEMI and put-drawing-away: settle that with Luke first. Expansion may start as information only. The trial print now stands above the crate and has a fetch-and-pin prompt. *Needs: nothing.* *Later the same day (Luke): the print lies flat on the parts, under the lid, in the supply crate outside too.*
- [x] **ICON1** S+M *done 2026-12-31 (Offline-tested, 982 tests; not seen in Studio).* — **icon design** (Luke 2026-12-30): one look for item and UI icons. *Needs: nothing.* **Designed 2026-12-31** (Decisions Log): cream plate, real item inside, gun name on the icon, company on the stat card.
- [x] **INV1** S, then V *done 2026-12-31 (Offline-tested, 985 tests; not seen in Studio).* — **inventory UI rework** (Luke 2026-12-30). *Needs: ICON1.* Luke 2026-12-31: the cream Stencil Plate tiles replace the grey tiles and UI.
- [x] **SHOPUI2** V *done 2026-12-31 (Offline-tested, 986 tests; not seen in Studio).* — **shop menu redesign** (Luke 2026-12-31): cream Stencil Plate, tabs in this order: Shop Rank (opens first), Blueprints, Layout (Reorganize Shop + expansion). *Needs: INV1.*
- [x] **TERM1** V *done 2026-12-31 (Offline-tested, 988 tests; not seen in Studio; left/top border spill not confirmed fixed).* — **a calmer, tidy Terminal:** far fewer beeps (opening, backing out, moving); borders stay inside the screen (they spill over the left and top) and are even. *Needs: nothing.*
- [x] **TERM2** V *done 2026-12-31 (Offline-tested, 990 tests; not seen in Studio).* — **one category per page:** each tab's category fills the screen; moving down a row goes to the next category and names it. *Needs: TERM1.*
- [x] **TERM3** V *done 2026-12-31 (Offline-tested, 990 tests; not seen in Studio).* — **a Terminal guide a new player can follow:** GUIDE / Y on the Terminal is now a do-it-yourself walk-through worded per device; the magazine guide explains tabs, categories and log out. *Needs: TERM2.*

### Fixes from the same playtest
- [x] **FIX1** M *done 2026-12-31 (Blender renders checked; needs re-import, not seen in Studio).* — **the bench cabinet doors** (bottom left) float; seat them in the cabinet. The rest of the bench is good.
- [x] **FIX2** V *done 2026-12-31 (Offline-tested, 990 tests; not seen in Studio).* — **the player icon on the map** looks bad; keep its size and the map's zoom.
- [x] **FIX3** M+V *done 2027-01-01 (Offline-tested, 991 tests; not seen in Studio).* — **hands and arms:** less long and stringy, grey or similar instead of today's texture, and they cross over less on inspect.
- [ ] **PERF1** P — **runs well at any graphics level:** lags on Luke's PC with automatic graphics off. Measure first, then cut. Luke also tries it on Xbox. *2027-01-01: first half built (Offline-tested, 993 tests; not seen in Studio): SETTINGS > SPEED TEST. Next: Luke runs it on PC (automatic graphics off) and Xbox and sends the result panel; then cut.* *Xbox Series S: 60 FPS at maxed graphics (2027-01-01), no cuts needed there. The PC runs on integrated graphics (17 FPS in Studio, level 8). Open: Luke decides whether to close or tune for weak PCs.*
- [ ] **HILL1** V *2027-01-01: smooth Terrain land with rolling start and climbable mountains, and lidar map pictures (offline-tested; not seen in Studio).* — **hills and mountains** (Luke). Next: Luke builds and walks it and uploads the six map pictures; then garages at different heights and distances (2 close, 2 middle, 2 far; numbers TBD) with a way to pick one. *Needs: nothing.*
- [ ] **LOOK1** V+P — **lighting and the shop:** the realistic lighting is too much and looks odd in places; more light and decoration inside the shop. Stand-ins first. *2027-01-01: first pass on sky and night built (darker day, thicker haze, brighter night; offline-tested, not seen in Studio). Shop light and decoration still open.*

### Step 1b — Make shooting feel good (Luke 2026-12-30)
Goal: every shot gets an answer from the target and the view. **Passes if** Luke wants to shoot a camp again just because it feels good. From Luke's three TikTok clips (two of the Roblox game Breakout, one of Apocalypse Rising 2): copy what makes them feel good, not their art. It also serves Step 1's trip, so it comes before new places. *The order is Claude's proposal.*
- [x] **FT7** V *done 2026-12-30.* — **hits you can feel:** damage numbers, a raider flinches, a cloth and dust puff (no gore), falls the way your shot pushed, bullet holes that stay a while. *Needs: nothing.* *Offline-tested 2026-12-30.*
- [x] **FT8** V *done 2026-12-30.* — **a scope you look through:** the real 3D scope comes to your eye and lags and kicks with the gun, the dot stays where the shot goes. *Needs: nothing.* *Offline-tested 2026-12-30.*
- [x] **FT9** V+P *done 2026-12-30.* — **a livelier view:** a slightly wider view, a little wider again sprinting, a roll when strafing, a dip on landing, and a setting to turn it down. *Needs: nothing.* *Offline-tested 2026-12-30.*
- [x] **FT10** V+P *done 2026-12-30.* — **a punchier shot:** muzzle smoke, a longer flash, bigger casings. The sound half (new metal crack + echo) is built (2026-12-30). *Needs: nothing.* *Offline-tested 2026-12-30.*
- [x] **FT11** M+V *done 2026-12-30.* — **hands that reload:** the magazine comes out, the hand brings a new one, the bolt is pulled. The biggest job, so last. Inspect now rolls the rifle to show both sides and pulls the magazine to look at the rounds; reload sounds redone (mag out / in, bolt, bolt back, cloth, rattle; upload still to do). *Needs: FT7-FT10 liked.* *Offline-tested 2026-12-30.*

### Step 2 — Metals and places
Goal: a reason to go further out. **Passes if** Luke plans a trip for one certain metal.
*Luke 2026-12-30:* **aluminium first,** easy to find at the rail depot and harbor (bottom left of the map), so players meet the vehicle supplier and the depot early. Then composite or titanium; where those go is open. Build aluminium alone before the next one.
- **TY9** R+C — **three metals to start, more later** (*proposal:* six at launch)**:** each worth twice the last and harder to cut, on the wreck and on the mill. Names with Luke. First save an item's metal (the backpack clean-up drops it today), or originals lose their metal on load. *Needs: Step 1 passed.*
- **TY30** C+R — **more receiver shapes:** there is really only one today (T-01 and T-05 both make the Mk1 receiver), and a new style is what a dropped price asks for. *Proposal:* four new ones first. *Needs: TY2.*
- **TY10** R+V — **better torches:** faster, and strong enough for the next metal. *Needs: TY9.*
- **TY11** R+V — **the E-Forge in bulk:** tip in scrap, walk away, bars for the CNC come out. Never needed for a handmade gun. *Needs: TY6.*
- **TY12** M+V — **more kinds of wreck:** machines, factory halls and barns, also for wood and polymer. Then the Terminal's Materials tab goes (asked Luke 2026-12-27 if this is the section he wants gone now). Big wrecks need the bigger torch from TY10. *Needs: TY3 is fun (yes, 2026-12-27).*
- **TY13** V — **where the wrecks stand:** easy ones close by, rare metal far away and near camps; on the map. *Needs: TY9, TY12.*

### Step 3 — Kessler Supply
Goal: one big place to spend money and sell crates. Design: [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]] § Kessler Supply.
- **R41a** V — **plain blocks at real size:** the bigger yard, the shop, the dock and the lanes; the name on the map. Luke walks and drives it. *Needs: Luke OKs floor plan draft 2.*
- **R41b** R+C — **the rules:** what it sells (torches, machines, storage, rooms), what it buys, saved purchases. *Changed 2026-12-27: no packs or bundles of metal for sale (proposal).*
- **R41c** V — **buying and selling there:** racks, counter and dock; what you buy rides home on the truck. *Needs: R41a, R41b, TY7.*
- **FS1** S — **decide with Luke:** the first storage pieces, prices, and how much storage a garage may have. *Needs: nothing.*
- **FS2** R+C — **more than one storage box:** today a plot can have one crate and its box id is fixed; give each piece its own saved box, sizes and a limit per garage. Storage pieces stop being backpack items. *Needs: FS1.*
- **FS3** V — **storage at Kessler Supply:** buy a piece, drive it home, place it in build mode. *Needs: FS2, R41c.*
- **FS4** M — **the first models**, *proposal:* second crate, wall shelf, gun rack, parts bin. *Needs: FS1.*
- **SUP1** M+V — **the prize terminal inside Kessler Supply** (Luke 2026-12-27): the Lucky Wheel moves off the yard into a retro terminal with a screen, played like your own Terminal. Design: [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]] § The prize terminal. *Needs: R41c.*

### Step 4 — Your base
Goal: a base that shows your hours: larger, taller, in your own style. Design: [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]] § Your base.
- **TY14** S — **decide with Luke:** room sizes, how high, styles and colours, how big a base may get. *Needs: nothing.*
- **TY15** V — **two plain rooms that join:** put them together and the wall between them opens, the roof and trim join up. The test for the whole idea. *Needs: TY14.*
- **TY16** R+V — **buy and place rooms:** pick a socket, see a ghost, confirm; hallways; saved. *Needs: TY15.*
- **TY17** R+V — **upstairs:** a second floor and stairs. *Needs: TY16.*
- **TY18** M+V — **styles and colours:** two finished styles first. *Needs: TY16.*
- **TY19** R+V — **more CNCs and forges:** as many as your rooms hold. The Mill and Lathe stay one each (Luke 2026-12-24). *Needs: TY16.*
- **TY20** R+V — **the display wall:** hang your guns, visitors see the price, the metal and who made it. *Needs: TY5.*

### Step 5 — The assembly line and logistics
Goal: a line that builds whole guns, and trucks to keep it fed. **Passes if** Luke stands and watches his line run, then changes it to sell something else.
- **TY32** R+V — **tubes:** drag a clear tube overhead from one machine's OUT container to another's IN container; material and parts travel through it. *Needs: TY31.*
- **TY38** R+V — **the gun belt:** one short, straight belt that carries whole guns from the assembler to the machines behind it. *Needs: TY31.*
- **TY36** R+V — **the paint booth:** one paint you own, on every gun that passes. *Needs: TY38.*
- **TY37** R+V — **the crating machine:** packs 10 guns in a crate by itself. *Needs: TY7, TY38.*
- *TY33 (own machines for barrel, stock and grip) is gone: the one CNC does them all (Luke 2026-12-28).*
- **TY34** R+V+C — **machines that fit:** optic, muzzle and underbarrel, fed from crates. *Needs: TY38.*
- **TY35** R+C+V — **supplies:** crates of attachments wholesale at the Black Market, or found in camps and on the map. *Needs: TY34.*
- **TY21** M+V — **the forklift:** fix it with parts you make, then drive it and lift. *Needs: TY7. Shorter repair than the 2026-10-22 plan, which used the parked Drill Press (proposal).*
- **TY22** R+V — **pallets of 20:** too heavy to carry, forklift only. *Needs: TY21.*
- **VEH5** V+C — **the vehicle supplier sells bigger trucks:** you drive there to buy one; from then on the Terminal can call it. *Needs: VEH4a.*
- **VEH7** M+V — **the redesigned starter truck,** a retro-futuristic farm pickup in separate parts; replaces the plain grey model. Brief: [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]] § Starter truck redesign. *Needs: Luke approves the look.*
- **TY23** R+C — **big orders:** a buyer wants 20 of one kind of gun and pays more. Copies are welcome here; the small jobs refuse them. *Needs: TY7.*

### Step 6 — Show off and friends
Goal: other players see what you made. **Passes if** Luke wants to show someone a gun.
- **TY24** V — **the maker's card:** look at a gun and see who made it, the metal, and how well every part was cut. *Needs: TY20.*
- **TY25** R+V — **"Try my gun":** a friend shoots it, it stays yours. [[AI & Game Workspace/Game Design/Core Loop]] §3d. *Needs: nothing.*
- **TY26** R+V — **the server board:** the priciest guns sold on this server; *proposal:* the top three stand in Kessler Supply's showroom. *Needs: TY7, R41c.*
- **TY27** R+V — **crews of up to 4.** Core Loop §3d. *Needs: TY25.*
- **TY28** R+V — **the Daily Cut** (*proposal*)**:** everyone gets the same drawing, the board shows the best cut. *Needs: TY26.*

### Step 7 — More to make
Goal: always another gun worth inventing. Not split into chunks yet, except the slider.
- **LP2g** R, then V — **barrel length slider** (designed 2026-12-23, DS2): pick a length between a shortest and a longest **before** cutting the Round Stock. Longer = more accurate, more range, heavier; shorter = the opposite. Range needs damage that drops with distance, so the R half builds that, with damage set per round size and the new gap numbers; the V half is the slider, the longer or shorter bar and the barrel on the gun. Two sessions. Old barrels = the middle length. It becomes the rank 3 unlock once Shop Rank exists; until then everyone past the tutorial has it (*proposal*). Spec: [[AI & Game Workspace/Game Design/Wave Defense & Test Range]] §3b. *Needs: LP2e.*
- **Still more receiver shapes · long-range rifle with Heavy rounds · pistol · scatter gun · upgrade chips · armor cut on the Mill, vests and healing items · each camp's own loot list** (DS5, CO1), then the shop shrinks to a few Common basics · **the Shop Rank ladder again,** so it fits the new loop · **one pass over all prices** (DS6).

### Step 8 — Raids and the factory boss
- **TY29** S — **home raids, decide with Luke:** he plays a raid with crates of copies in the garage, then says keep, optional or gone. *Needs: Step 1. Until then nobody extends or removes them.*
- **The factory:** the open yard, then the factory with its boss, that you can raid again on a timer (DS14). Special parts from there make guns worth more. More raider camps, drone zones, armored enemies.

### Step 9 — The story, as a side thing
Nothing here may ever be needed for making, selling or building (Luke 2026-12-27).
- **FP2** R+V — **the pick:** the factions message you after the first raid (Luke 2026-12-27; may move, because the story is optional now), logos side by side, one line and the two attachments under each; saved; one press on every device. *Needs: Luke uploads the three logos from `art/factions` to Roblox and sends the ids.*
- **FP3** V — **the package:** the drone brings your faction's two attachments in a box with its logo; the second work order stops paying attachments. *Needs: FP2, DL2b.* No truck in it (Luke 2026-12-27).
- **VEH6** M+V, later — **faction vehicle styles:** no longer part of the pick (Luke 2026-12-27); how you get them is open. *Needs: VEH7, FP3.*
- **The 15 missions** (DS7), Merv in your faction's colours.

### Step 10 — Teach it, make it beautiful, launch
**Rules for this phase**
1. **A small place finished beats a big place started.** Plain blocks → Luke walks it → one finished corner → cover the rest. How: [[AI & Game Workspace/AI Research & Training/Map Building & Art Workflow (2026-12)]].
2. **Finish one thing completely** before the next: no placeholder left beside finished work.
3. **Fix bugs people can see first.** A flipped gun or a stuck prompt reads as slop faster than a plain wall.
4. **Luke looks at every chunk in Studio** before the next one starts, and records a 15-second clip of it.

- **TUT8** R+V — **the first hour, new order:** gun 1 from the crate, sell it, truck and torch, first wreck, gun 2 as your first original, first copies. Order: [[AI & Game Workspace/Game Design/Core Loop]] §0. Where the first raid and the faction pick go is decided after TY29. Skipping still gives the storage crate and the truck (Luke 2026-12-27). *Needs: Steps 1 and 2.*
- **TUT4** R+V — **help only when you need it:** Mill and Lathe start with only PROGRESS, the other numbers show up when they first matter; the reading steps in all guides go, a stuck player gets an outline after about 10 s and one line after about 20 s; the full guide stays in the pause menu. *Needs: TUT2.*
- **TUT5** V+C — **a reward every step and a strong ending:** small reward and praise per step, a big moment for gun 1, shoot the street, the first buyer, then gun 2 from scratch (what follows the sale: TUT8). *Needs: TUT2, ART3c.*
- **ART3b** M+V — **one finished corner of the valley:** one garage, about 300 studs of its road and the view from it, taken all the way: ground, trees, fences, wrecks, power poles, mailboxes, lamps, signs, scarecrows, bottles and cans, far ridges. Premade models first, recoloured to our palette ([[AI & Game Workspace/AI Research & Training/Map Building & Art Workflow (2026-12)]] § 5; Luke OKs each download), Blender for the rest. If it outgrows one session: ground and trees first, props second. *Needs: Luke's MAP11 checklist (layout approved 2026-12-26). Luke's photos help.*
- **ART3c** V+R — **shoot the street:** signs and mailboxes clang and swing, wrecks spark, windows break, a hubcap falls off, a tyre goes flat, lamps pop, bottles shatter, scarecrows burst; everything resets. Scarecrows and bottles pay a few CELL$, capped. The proving yard leaves the map centre, the tutorial's last step becomes shooting those (or the air), and the drone gets a new spot. *Needs: ART3b.*
- **ART4** V — **machines that feel good:** chips and sparks that fly and settle, the mill head never see-through in an ugly way, the lathe's dark background lit, one matching set of sounds. *Needs: ART1 seen in Studio.*
- **ART5** V — **clean screens:** real pictures instead of RED / HOL / 2X tiles, two fonts instead of about six, shop-paper details (work orders, machine plates). *Needs: Luke picks from two looks.*
- **MAP7** V — **far hills that always show:** *mostly covered by MAP11: the whole block valley always stays loaded.* Left: measure memory and frame rate on a phone, and only make a simpler far version if it needs one. *Before launch testing on phones.*
- **PF8** V, later — **item models as icons** in the backpack and crate, and a **stat card for every item**. *Needs PF6.*
- **Launch:** saves safe, Roblox questionnaire, experience page, a Robux shop with looks and comfort only.

## Built, waiting for Luke to play
*Older phases. The open boxes are playtests, not builds.*

### From the old Step 1 (gathering and the truck)
- [x] **TY3b** R+V *built 2026-12-27 (offline-tested, not seen in Studio yet; checklist in Test Plans).* — **small scrap for new players:** barrels, road signs, sheet metal, girders and old axles at random spots by the roads, 2 to 6 metal each, new ones keep turning up. The rail car now needs a bigger torch (for the automation step, Luke 2026-12-27). The torch cuts with one press. *Luke: is it the right amount?*
- [x] **TY4** R+V *built 2026-12-27, rebuilt 2026-12-28 after Luke tried it (offline-tested, 896 tests; the new version not seen in Studio yet; checklist in Test Plans).* — **the truck carries things:** a plain truck bed you throw big things into and drive off; they lie where they land, no spaces, no limits, never lost. A bench for three in front, a seat on each wheel well. *Needs: nothing.* Long wreck pieces (up to 6.5 studs, 5 metal) are the first load; what is in the truck is saved with you, not with the truck. Until TY10 the only wreck long enough is the rail car, so in normal play the bed stays empty for now.

### Phase FIGHT — Make one fight fun: **passed 2026-12-27** (Luke 2026-12-25)
Goal: one small, plain, grey fight you want to play again. Feel: **Phantom Forces and Rivals** (Luke). Design: [[AI & Game Workspace/Game Design/Wave Defense & Test Range]] § The first fight.

**Passes if** Luke wants to go again, and a great rifle clearly feels better than a bad one.

**Done:** FT1 the fight's rules · FT2 player health · FT3 one raider · crosshair and hit marker · VEH1-VEH3 the truck and calling it · MAP4-MAP11 the block valley and its map · TUT6 straight into your garage.

- [x] **FT4** V *done 2026-12-26 (offline-tested; not seen in Studio yet).* — **one grey yard** (no armor or vests yet, *proposal:* they come right after it passes) with a few walls, about the size of a raider camp. *Needs: FT3.* Built: 90 x 90 studs of plain grey walls round the tents of the raider camp nearest garage 6 (about 960 studs by road; the other garages 2,100-3,200). On the map as "Grey yard"; Dev panel "Take me to the yard". **Luke played it with one raider (2026-12-26): not fun, too easy, and he was stupid around walls.** Rebuilt the same day: 3 waves of 3, 4 and 5 raiders, all at once, who use the low walls, come round the side and shoot on the run; a wave counter on screen. Luke played it 2026-12-27 and won after the raiders were made easier.
- [x] **Luke:** upload `gun_hit_marker.wav` from `assets/sounds` and send Claude the id (done 2026-12-26, the id is in `Data/Sounds`; not heard in the game yet).
- [x] **Luke:** *done 2026-12-27: first too hard to win but really fun, then made easier and won; a Legendary is clearly easier and attachments make a difference.* Play the yard again, now with 3 waves, with a bad rifle and a great one. Want to go again? Could you feel the difference? *Drive there in the truck you call from the Terminal, so you check VEH3 and the new crosshair on the same trip* ([[AI & Game Workspace/Game Design/Test Plans]]).
- [x] **VEH4a** R+V+C *done 2026-12-26 (Luke played the first version: it all works; the new pages are offline-tested, not seen in Studio yet).* — **paint and two upgrades in the Terminal:** pick your truck from a grid with empty cells, see it in 3D, call it and paint it there; upgrades are sold in the Printshop (Luke 2026-12-26). Tyres 600 CELL$ (slides less), engine 1,500 (60 to 72 studs a second, 36 MPH shown). Grey is free; black, white and tan 50 each; dark red, dark blue and dark green 100 each; a colour is bought once and works on every truck you own. *Needs: VEH3.*
- [x] **VEH4b** R+V+C *done 2026-12-26; Luke played it 2026-12-27: it works. The print is newer: offline-tested, not seen in Studio yet.* — **the upgrade you make yourself** (Luke 2026-12-26): turn a drive shaft on the Lathe (drawing T-09, under Truck) and fit it on your truck's page in the Vehicles app; 30 MPH in about 1.4 s instead of 2.1. The part is made, never sold; **its print is bought once at the Printshop, under Vehicles, for 400 CELL$** (Luke 2026-12-27). *Needs: VEH4a.*
- [x] **Luke:** connect Script Sync first, THEN build the block valley in your copy of the place and walk it (steps: [[AI & Game Workspace/Game Design/Test Plans]] § MAP11). *Nothing gets art before this is ticked.* **Layout approved by Luke 2026-12-26;** this box stays open until he reports the MAP11 checklist (errors, loading time, holes). *Played (Luke 2026-12-30); findings not reported yet.*

### Phase CAMP — The first raider camp (Luke picked it over looks, 2026-12-27)
Goal: go out with your gun, win something you can use on your next gun. Design: [[AI & Game Workspace/Game Design/Wave Defense & Test Range]] § Raid difficulty.

**Passes if** Luke puts something he found on a gun and wants to go back for more.

- [x] **FT5** R+V *done 2026-12-27 (offline-tested, 791 tests; not seen in Studio yet).* — **the loot crate:** clear the last wave and a crate opens with an attachment, rolled per player by the server, saved, and fitted at the Bench like a bought one. It fills again after a while, never by leaving and coming back. Works for any raider place and takes the danger as a setting; tried out in the grey yard. *Needs: FT4.*
- [x] **FT6** R+V+C *done 2026-12-27 (offline-tested, 797 tests; not seen in Studio yet).* — **camps with danger:** the three close camps get walls and raiders. Each camp rolls LOW, MEDIUM or HIGH at random and rolls again when it fills up (Luke 2026-12-27: random, not from the players or Shop Rank), with an indicator bubble over the camp like the ones on the shop machines, showing the danger and the loot rarity, and the danger on the map. Harder numbers and more, better loot for each step. The grey yard leaves the main game and stays a Dev panel test place. *Needs: FT5.*
- [x] **U2** R+C+V *done 2026-12-27 (offline-tested, 825 tests; not seen in Studio yet).* — **Shop Rank** (Luke pulled it forward, "build shop rank"): 20 ranks saved per slot; points from delivered jobs, cleared camps and your first Rare or better builds; rank locks on attachments; better-paying jobs at ranks 6, 10 and 16; six new paints (2 at rank 2, 2 at 17, 2 at 19); a RANK tile on the top bar, a RANK page in the player menu and a rank-up banner. Things on the ladder that aren't built say COMING LATER. Numbers and the ladder: [[AI & Game Workspace/Game Design/Core Loop]] §4f.
- [x] **TUT7** R+V *done 2026-12-27 (offline-tested; not seen in Studio yet).* — **choose your garage from the air, like Oaklands** (Luke): after picking a save the camera flies between the six garages; claim a free one. Replaces the garage you were given (TUT6). [[AI & Game Workspace/Game Design/UI & Screens]] § 2b.
- [x] **MENU1** R+V *done 2026-12-27 (offline-tested; not seen in Studio yet).* — **back to the main opening screen from Settings** (Luke): saves, gives up your garage, and PLAY starts again from the save list. [[AI & Game Workspace/Game Design/UI & Screens]] § 3.
- [x] **Raiders drop rounds** R+V *done 2026-12-27 (offline-tested, 830 tests; not seen in Studio yet).* — a raider you put down drops an ammo can with 1 to 20 rounds; walk over it to pick it up (Luke).
- [x] **DS8, first raid** S *done 2026-12-27.* — **the first raid on your garage** is designed with Luke, without Rubies (parked). [[AI & Game Workspace/Game Design/Progression & Campaign]] §6b.
- [x] **RAID1** R+V *done 2026-12-27 (offline-tested; not seen in Studio yet).* — **the fight at your garage:** 2 raiders, then 3, come to your garage and fight you from outside, at the easy numbers; go down and it starts over. Started from the Dev panel for now. Reuses the camps' raiders and waves. *Needs: nothing.*
- [x] **Luke:** play the three camps ([[AI & Game Workspace/Game Design/Test Plans]] § FT6, the new crate and the faster bullets above it). Did you put something you found on a gun, and do you want to go back for more? Is HIGH the fun kind of hard? *Played (Luke 2026-12-30); findings not reported yet.*
- [x] **RAID2** R+V *done 2026-12-27 (offline-tested; not seen in Studio yet).* — **the drone in wave 1:** it flies to your garage and trips the circuit breaker unless you shoot it down; you put the cables back in the power box on the roof (Luke 2026-12-27). Since his playtest that day you drag real cables into their sockets, no menu. *Needs: RAID1.*
- [x] **RAID3** R+V *done 2026-12-27 (offline-tested; not seen in Studio yet).* — **the thief:** forces the door in about 10 seconds, takes the best loose thing, runs off glowing; if he gets away it lies at a marked spot down the road. *Since playtest 2 (2026-12-27):* he shoots at you, and with nothing to take he shoots the place up; broken machines need a new fuse by hand. *Needs: RAID1.*
- [x] **RAID4** R+V+C *done 2026-12-27 (offline-tested; not seen in Studio yet).* — **the vest and the real start:** a raider drops your first vest (and the hotbar slots that go with it); the raid starts by itself once per save, with Merv's 60 second warning. *Needs: RAID1; the place in the tutorial comes with TUT8.*
- [x] **Luke:** play the first raid ([[AI & Game Workspace/Game Design/Test Plans]] § First raid, start to finish). Did you want to defend it with your own gun? Too hard, too easy, or do you want another one? *Played (Luke 2026-12-30); findings not reported yet.*
- **Later in this phase, no chunks yet:** each camp's own loot list (DS5), then the shop shrinks to a few Common basics · healing items (Luke still has to say how they work and where they come from) · armor cut on the Mill (it needs a vest to wear it, and the vest comes from the first raid on your base, Phase H; the raid is RAID1-RAID4 above).

## Parked by Luke
- **The CNC, and selling copies in bulk** (Luke 2026-12-28: "park cnc for now im not sure if well bring it back later"). The copy rules (TY5, TY5b) stay in the code, switched off for players; don't build on them or remove them. *Claude's reading:* these need the CNC, so they are parked with it. Their old text:
  - **TY6** V — **the CNC is back:** the parked machine and its screen with a **Cut** button; your original goes inside, behind a window (the window is a *proposal*). It runs by itself from its feed container and puts finished parts in its out container, both filled and emptied by hand. The backpack, the bench and job counts must show which parts are copies. *Needs: TY5b.*
  - **TY31** R+V — **the assembler** (*proposal: first, before paint*)**:** copied parts and magazines in, whole guns out. Filled by hand at first. *Was the paint booth, which moved to Step 5 as TY36. Needs: TY6.*
  - **TY7** V — **sell in bulk:** pack 10 guns in a crate by hand, a plain dock at the metal supplier, one press sells the crate; the Terminal shows each model's price going up and down. *Needs: TY4, TY31.*
  - **TY8** C+P — **the money snowball:** prices so the CNC comes after about an hour and each thing you buy speeds up the next one. *Needs: TY3, TY7.*
- **Rubies and the safe** (Luke 2026-12-27: "park rubies for now"). Decisions so far are kept on [[AI & Game Workspace/Game Design/Core Loop]] §3c. Until he picks them up again nothing pays or costs a Ruby, and no chunk may need one.

## Small choices waiting for Luke
- **Kessler Supply:** is floor plan draft 2 right? Is it right that it sells no gun metal at all? [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]] § Kessler Supply.
- **Lathe difficulty (LP2e):** with the finer grid fewer sloppy barrels are ruined (47 %, was 64 %). Keep it, or set the overcut limit to 14 (now 16) to bring it back to about 62 %?
- **Drone parts (Z2a):** what is the first thing you build from a Motor, Camera or Microchip? They only pile up today, and bots come after launch.
- **Which Shop Rank opens the factory?** *Proposal: 7* (DS14).

## Design sessions with Luke
Each of these is designed on its own before it is built. One session each, answers go on the topic page, no code. A list, not boxes: one becomes an **S** box in "now" when its phase is next. *The order is Claude's proposal.* Done: DS1-DS4 and DS11-DS13 (in the Archive).

| # | Session | Decides | Before |
|---|---|---|---|
| DS5 | **Attachments** | More variety, real trade-offs, the exact list per place (most are found, not bought, Luke 2026-12-25), which are sold only at faction stores (with CO1) | Step 7 |
| CO1 | **Companies** *(with DS5)* | **made-up manufacturers** for attachments and parts, each with a name, logo, style, and its own pros and cons; HoloSight comes from a different company than the first attachments; items get more detailed over time. Open: Claude suggests companies only on things players **buy**, so parts they machine stay their own brand; Luke hasn't decided. *2026-12-30: his Stinger prints carry a company brand; four companies on [[AI & Game Workspace/Game Design/Companies]].* | Step 7 |
| DS6 | **Economy** | How many Rubies you find and what each big purchase costs in Rubies and CELL$ ([[AI & Game Workspace/Game Design/Core Loop]] §3c), prices, pay, loot value, repair and ammo cost; after DS2, DS4 and DS5, because it prices them | Step 7 |
| DS7 | **Storyline + factions** | The 15 launch missions in detail (five per faction, ending at the factory boss, [[AI & Game Workspace/Game Design/Progression & Campaign]] §1d), each faction's story, jobs and rewards, and its place on the map with small stores, and how **Merv connects you to them** (Luke 2026-12-24) | Step 9 |
| DS8 | **Later home raids** *(the first one is designed, 2026-12-27)* | What attacks (drones **and** human raiders, worse over time: Luke 2026-12-24), how it scales, how the thief gets to the safe and how many Rubies it can take, what you win or lose ([[AI & Game Workspace/Game Design/Progression & Campaign]] §6b) | Step 8 |
| DS14 | **Factory raid: mechanics + economy** *(Luke 2026-12-26)* | The open yard (drones, robots, a few common crates) and the factory behind a Shop Rank: which rank, and how it fits mission 5. Raids you can do over and over: the first win (story + best loot), the timer, what lockboxes, crates and chests hold and how they and the enemies come back, and what a repeat raid pays next to jobs and guns ([[AI & Game Workspace/Game Design/Wave Defense & Test Range]] § Red death areas); together with DS6 | Step 8 |
| DS9 | **Bots** | Building one **from a Printshop print** (Luke 2026-12-24), arming it, orders, limits, wear | After launch (Luke 2026-12-25) |
| DS10 | **Wiring + turrets** *(after launch, Luke 2026-12-25)* | Turrets built **from a Printshop print, like the drones**; cables and automation sold at Kessler Supply (*Claude's reading* of Luke 2026-12-27; was the hardware store app); how cables, sensors, switches and logic work, what order they are built in, and how the CNC runs by signal ([[AI & Game Workspace/Game Design/Core Loop]] §3c) | After launch |

## After launch
Bots, turrets, sensors and wiring (DS9, DS10) · opt-in PvP · the other red areas, the Summit and the closed places on the map · co-op arena · skill trees · mechs (*proposal*). The old phase table was replaced by Steps 1 to 10 on 2026-12-27.

## Freeze list
- **Parked systems (keep the code, don't extend or restyle):** Drill Press, FDM Printer, upgrade chips, roof solar fix, Generator. The CNC too (Luke 2026-12-28), and the E-Forge with it. Fix only a crash or a save problem. Each returns with the phase that needs it.
- **Settled until a playtest trips over it:** the opening order (your own garage → supplies → mill → lathe → magazine → bench → shoot), free grip and stock for gun 1, no loaner, the garage layout, the valley's layout (Luke 2026-12-26), the three bench stations, the supply and storage crates, machine bubbles and prompt tags, the Terminal desktop.

## Parking lot (detail waiting for Phase 5)
Add a line here instead of building early; Luke can pull any line forward with "do it now".

> [!note]- Open the parking lot (23 items)
> - 2027-01-01 (Luke) — **optional purchases that change the arms, gloves and watch** (cosmetic looks; CELL$ or Robux not decided).
> - Garage + Bench art pass (Luke 2026-12-19): cosy small starter-garage look (Luke likes the feel of Build an AI's starting garage — our own take, not a copy): pegboard with tools, brushes and cleaners, spray cans, shed details.
> - 2026-12-20 (Luke playtest 3) — a new **lathe cutter** model (LED truss bars → R31f, falling cut-off clunk → R24).
> - 2026-12-20 (Luke playtest) — Garage door works but leaves a large gap: model it properly in Blender (with R16f). Hands-on kit: an animated hand for the magnet pull.
> - **Colour script + living map** (Luke 2026-12-19; plan in [[AI & Game Workspace/AI Research & Training/Colour, Ambience & Living Map (2026-12)]]): (a) colour pass — quieter walls, orange only on usable things, warm light pool per station, rarity colours kept out of the map, per-zone ColorCorrection + hazy Atmosphere, power-back brightening at the solar fix; (b) `AmbientLife` client controller for tagged fans / flicker lights / dust shafts / spot sounds, only near the camera; (c) layered garage soundscape (bed + spot + random one-shots); (d) small reactions (lights on when you enter, machine spin-down on power loss, mill chips that fade, kickable cones, drone looks at you).
> - **Toon look pass** (Luke 2026-12-19, refs in [[AI & Game Workspace/References/Style Refs 2026-12-19]]): outlined glossy icons for CELL$ / kW / parts / attachments / passes; loading screen in the Mallard Creek layout (map backdrop, Apocalypse Machinist title, orange rule, tip line); yard dressing from the Cartoon Warehouse Pack (local only, license forbids sharing the files); outline variant to match.
> - 2026-12-21 (R44c) — storage blocks: label colours as Theme tokens; a 'release to store' aim tag; a controller glyph for Inventory Take out.
> - R31b follow-ups (2026-12-20): server time-left for WORKING (client already reads `BubbleTimeLeft`); PARTS READY doesn't check part compatibility.
> - R16e follow-ups (2026-12-19): catwalk support legs; a standalone power-box door prompt before the roof breaks; GarageRules.doorAction vs the PlotService door handler (keep one owner check).
> - Chip boxes shaped per machine (with W4) — the code-built ones are placeholders.
> - Real 3D models in the Market's spinning view (code-built stand-ins today; an attachment with an imported model already shows it: Red Dot Sight, 2x Scope and 4x Scope so far, 2026-12-22).
> - 2026-12-26 (Luke) — **more truck paint colours for Robux,** nothing built or shown yet.
> - Handguard part with rail types (Slim / Bottom / Side / Full) and side rail spots for side lights and canted optics (R3, parked 2026-12-18).
> - Custom-cut parts (CC4 leftovers): 3D preview of the cut shape on the stat card; orange band line on the mill reveal; part material following its Finish score; per-cell chatter marks.
> - R30 follow-ups (2026-12-20): smoothed client-side follow for the held part; lids that flip up (hinge-axis option, today Y only); a real click / snap sound.
> - D6f print shapes · Bench Mill FBX recolour · A+ restyles L7 / L8 · sprites L6.
> - Sell-side stat card in the Market.
> - 2026-12-19 — Attachments follow-ups (R17a): Shop Rank unlock enforcement (no Shop Rank code yet), special effects (laser hip-spread, flashlight, bipod crouch, suppressor quiet), Printer recipes for muzzles and grips.
> - Terminal pin (R14a follow-ups): use the tutorial step's needs too, and show the NEEDED card even when the item sits in Upgrades; card BUY should grey out when you can't afford it (server already refuses).
> - **Scope looks** (Luke 2026-12-30: the FT8 2x / 4x work but are "hilariously ugly") — remodel both in Blender. To stay see-through: hollow tube, open both ends, short with a wide bore and thin walls; the code then lines the new mesh up with the eye.
> - **Crouch pose** (Luke 2026-12-16; "save for later"): crouching **lowers the character model** (pose / hip height) instead of only dropping the camera. (Crouch on **B** is done.)
> - Build's phone buttons restyle (still Roblox's default buttons).
> - **Realistic gunplay art** (Luke 2026-11-16; rules locked in the WF session and built plain in F5b–F5e) — working Mk1 part models with pivots and first-person arms (Blender), animations for draw / fire / staged reload / jam clear / inspect, the weapon / attachment menu (casings, flash, impact marks and reload hands moved to Step 1b, FT7-FT11), sounds with L5. See [[AI & Game Workspace/Game Design/Wave Defense & Test Range]] § W5.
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
> 1. **Close the loop before widening it.** One good fight and one reason to build a better gun beat five more features.
> 2. **Function → loop → feel → look.** A system is built plain, proven by playing it, then dressed.
> 3. **Luke's own playtests answer the questions until launch** (Luke 2026-12-25; was real testers). Claude never answers them.
> 4. **Build-once items wait for what they depend on:** the final tutorial after the loop is final, map art after the layout is walked, Blender models after the behaviour is settled.
> 5. **Systems before content:** build an engine once; new products, orders and chips are data rows.
> 6. **Nothing from After launch becomes a dependency of Steps 1–10.**

> [!info]- Chunk ids
> **D** make a gun · **K** loop spec · **E** economy + orders · **F** fire it · **Y** proving yard · **U** upgrades + rank · **L** teach + polish · **M** map + garage · **W** world art · **P** publish · **O** first five minutes · **AN** analytics · **CC** custom-cut parts · **RW** 2026-12-15 rework · **R** 2026-12-18 rework · **X** scavenging · **Z** world + enemies (new 2026-12-21) · **LP** close the loop (new 2026-12-22) · **DS** design sessions with Luke, **H** home raids + bots (new 2026-12-23) · **PF** playtest fixes, **CO** companies (new 2026-12-23) · **ART** looks, **MAP** the valley, **TUT** tutorial, **DL** deliveries, **FP** faction pick, **FS** hardware store (new 2026-12-24) · **FT** the first fight (new 2026-12-25) · **VEH** vehicles (new 2026-12-26) · **TY** the tycoon loop (new 2026-12-27). Old ids are kept where the chunk survived; retired ids are never reused.

> [!warning]- Risks
> - **Custom-cut parts raise the part count** (a rifle becomes roughly 100–150 welded blocks, estimate): cap blocks per part in CC2 and measure held rifles on a full server in W3.
> - **Scavenging can undercut the economy** if finds are too generous: found parts stay mostly low rarity and materials small (X1), tuned in X4.
> - **Save data:** every new item, order and rank is a new saved field. Never rename; never reuse a retired id; migrate existing saves in the same chunk.
> - **Slow first shot:** first-play bounce (under 60 s and 1–3 min) is one of Roblox's top ranking signals; the loaner that covered this was removed 2026-12-21, so watch it when Luke plays a fresh save, before launch.
> - **Published-game settings:** the carved billet needs runtime mesh editing allowed — check before any public test.
> - **Enemies are the newest kind of code** (server AI): one raider first, then small groups; cap how many are out at once and measure a full server before launch.

Related: [[AI & Game Workspace/Game Design/Core Loop]] · [[Human Workspace/GRIDFALL Roadmap]] · [[AI & Game Workspace/Game Design/First Gun Spec]] · [[AI & Game Workspace/Game Design/Project Status]] · [[AI & Game Workspace/Game Design/Progression & Campaign]]
