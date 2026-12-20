---
title: Decisions Log
date: 2026-10-20
tags: [decisions]
---

# Decisions Log

Every decision that is **current**, grouped by topic, with the date Luke made it. Cleaned up 2026-10-18: retired decisions are no longer mixed in; the short **Superseded** list at the bottom says what changed and why, and the full old wording is in git history. Proposals live on the topic pages, not here.

Checked in the 2026-10-21 audit. **Change rule:** when a decision changes, edit it here (and the topic page), and add one line to *Superseded*. Never silently drop a locked decision.

## Identity
- GRIDFALL is a Roblox **hands-on manufacturing** game: the player operates every machine and assembles the products; that is its identity (2026-10-17).
- Players make fictional **firearms/weapons, ammunition, armor, accessories, explosives and more** (2026-10-18).
- Everything is fictional and abstract: game stats and snap points, never real dimensions, recipes or build steps (since v0.1).
- Semi-realistic, never gory or perfectly realistic; a Moderate (16+) label is fine; Luke wants others to play it and may monetise it (2026-10-15).
- Keep working systems; no rewrite from scratch (since v0.1).
- **Setting:** Kessler Valley, an Appalachian steel-and-rail valley ~20 years after the **2079 Brownout** (solar storm + MERIDIAN's grid failure); survivors, shops working together (2026-10-19; the same-day retro-futurism pass was reverted).
- 2026-12-18 R1 (Luke): rework the game, don't split it. First-gun path = Mill → Lathe → Bench (drilling inside the receiver drawing; blanks bought ready). Generator / power, E-Forge, FDM Printer, chips and Drill Press leave the first-gun path and return as shop upgrades. New players get starter stock, grip and magazine and pre-placed Mill, Lathe and Bench, so the first own gun is a cut receiver + turned barrel (~5 min). [[AI & Game Workspace/Game Design/Rework Plan]].
- 2026-12-18 R1 follow-up (Luke): the Terminal stays a walk-up station for buying; its screens get easier (chat 4). Power stays: broken roof solar panels are fixed with a 20–40 s hands-on minigame at the start, then the power breaks after the first own gun is fired and must be fixed again before cutting your own stock and grip. Generator remains a later upgrade.

## Combat
- **PvP only when both players opt in** (2026-10-22; was No PvP): a Settings toggle; both must have it on; a PvP marker with their level shows above their head; a **combat timer** blocks switching it off right after dealing or taking damage. Otherwise bullets pass through other players.
- **Shoot anywhere you have ammo** (2026-10-22): the map has bottles, signs, targets, drones and more to shoot; a **firing range room** comes with the rooms expansion (replaces the test lane at the workshop).
- **Score** = hits on targets, with **multipliers for consecutive hits and criticals** (2026-10-22). It no longer feeds a personal level: progression is **Shop Rank** (2026-11-11, see Core loop).
- **Criticals** come from **weak points**; the rifle's **rarity sets round accuracy**, especially under sustained fire; a Common rifle can still crit (2026-10-22).
- **Drones** buzz around the map, **scan you when you get close**, and attack only if a gun is in your **hotbar** (2026-10-22).
- **Dying:** respawn at your garage with all your stuff; weapons don't take damage from dying (they wear only from firing); armor will take damage once armor exists — **no armor in the first loop** (2026-10-22).
- **Weapon spec (F1, 2026-11-15, Luke):** third person walking, **first person when aiming** · Mk1 fires **AUTO or SEMI with a switch** · **barrel, drilled receiver and fire-control module wear** (firing only); **grip, stock and magazine never wear**; the receiver can now be swapped in repair · the **magazine's Print File sets magazine size** and look, its quality still sets reload time · durability bands 25 / 60 / 90 and stat bases 40 / 55 / 70 / 85 / 100 locked · **proof score = 70 % build + 30 % aim**, newest stamp counts, bonus only if after the last repair. Numbers TBD at Gate 2. [[AI & Game Workspace/Game Design/Wave Defense & Test Range]]
- **Hotbar:** 4 slots, holds anything; every holdable item needs a model (2026-10-22).
- **Hotbar as built (F4a, 2026-11-16):** a slot **points at** a backpack item (nothing moves out of the backpack); only items flagged `holdable` for now; items go on from the backpack (**To hotbar**); keys 1–4, tap, and on a controller **D-pad Down cycles** (the other D-pad buttons are taken); the held rifle is a **server-built Tool** made from the same `PartModel` as the bench, so every player sees it; what is in your hand is not saved.
- **Weapon feel (WF session, 2026-11-16, Luke):** shooting should feel like Phantom Forces / weapon sims. **Bullets fly** (600 studs / s, slight drop; the server flies them) — replaces hitscan. **Reload is staged and resumable** (magazine out → in → bolt; a chambered round skips the bolt). **Rifle drawn = first person with a viewmodel** — replaces "third person, first person only when aiming" from F1. Handling: **inspect, sprint lowers the rifle, lean, crouch steadies**. Built plain in F5b–F5e; models, animations and effects stay in Phase 5.
- **Lean is Siege style (Luke, 2026-11-16):** LB / RB (Q / E) lean **only while aiming**; same button again = upright, other button = swap; the lean **stays when you lower the sights** until you aim and change it. Replaces hold-Q/E and D-pad lean from F5e. While not aiming LB / RB stay the hotbar switch.
- **Hotbar additions (Luke, 2026-11-16):** controller **RB = next, LB = previous** slot (D-pad Down still works); the hotbar **stays on screen in the backpack**, where a click / tap on a slot takes the item off. **Realistic gunplay** (viewmodel, animations, staged reload, real bullets, weapon menu) is wanted and parked: Roadmap Parking lot + proposal in Wave Defense & Test Range.
- **Firing as built (F5a, 2026-11-16):** F5 split in two — **F5a** fire / reload / mode / jam with every shot checked by the server, **F5b** aiming (first person, recoil, sway). AUTO / SEMI = **V / controller B**. **Reloading is free until F8** adds Rifle Rounds. A jam is rolled before the shot (nothing fires, no wear; clearing loses the round). Streaks and hit marks are drawn from the server's answer, not guessed by the client. Solid parts stop bullets; players and non-solid parts do not.
- 2026-12-18 R2 (Luke): **first person always** (replaces third-person walking and over-the-shoulder hip fire). Realism in between: one-press animated reload (replaces the staged reload), jams only on worn guns, Siege lean kept, flying bullets kept. Arms = fixed gloves with sleeves tinted to the shirt colour. Bob / sway / tilt, punchy recoil + sounds, inspect + idle animations, and sprint / slide / crouch are all in. [[AI & Game Workspace/Game Design/Rework Plan]].
- 2026-12-18 R3 (Luke): attachments = Optic, Muzzle, Magazine, Paint + rail spots. A bought **handguard** over the barrel sets the rail spots (Bottom / Left / Right): Slim none, Bottom rail, Side rails, Full rail. Grips and bipod fit Bottom only; lasers and lights any spot. Tiers with trade-offs; any attachment fits any gun that has the slot or spot; sources = Terminal (Shop Rank), Printer upgrade, raid drops / crates. [[AI & Game Workspace/Game Design/Rework Plan]].
- 2026-12-18 R3 change (Luke): **no handguard for now** — every gun gets one **Bottom** spot (grips, bipod, laser, flashlight). Side spots (side lights, canted optics) come later as upgrades or unlocks. Replaces the handguard rail-type idea from earlier the same day.
- 2026-12-18 R4 (Luke): UI look = **clean dark + safety-orange accent**, soft rounded corners, Montserrat, calm tweens and sounds (replaces A+ Stencil Plate). Mill / Lathe picker = Format → Part → Material on big centred cards with a step bar. Weapon classes are data (own parts, drawings and base stats per class); Rifle first, Handgun next. Terminal = tabs + big item cards with a pinned next-step card. HUD standard with a minimap. [[AI & Game Workspace/Game Design/Rework Plan]].
- 2026-12-18 R5 (Luke): new onboarding — spawn with the loaner, shoot 3 bottles → Mill receiver on leftover charge → charge dies → roof solar fix (one fix only; replaces fix-first and the second break) → Lathe barrel → Bench with starter stock / grip / mag → big reveal + first shots. Merv: ≤ 8 words, instant, one line at a time; his drone leads with an arrow over it and a glowing trail. [[AI & Game Workspace/Game Design/Rework Plan]].
- 2026-12-19 R16c (Luke): onboarding beat 1 changes — the loaner is dropped on the ground and picked up (not handed over at spawn); Merv's lines get more personality (still ≤ 8 words).
- 2026-12-19 R16d (Luke): players join at the proving yard and claim an empty plot from its sign (Lumber Tycoon style) instead of being auto-assigned one; new saves do the loaner + bottles at the yard first, then Merv sends them to pick a plot.
- 2026-12-19 (Luke): starter garage becomes a smaller, shorter shed with a gable roof, walls and one garage door you open / close; opening it the first time claims the plot (replaces the claim sign); it grows by Lumber Tycoon-style expansion slots; the Bench is a long counter on the back wall with three walk-up sections (tools + pegboard: assemble + attachments; brushes + cleaners: cleaning / repair; spray cans: paint). Supersedes the 2026-10-18 garage with two open roll-up doors.
- 2026-12-19 (Luke): gameplay is played **through the models** — open the panel door, drag wires into place, swap a fuse, wipe panels — with a shared hands-on kit (RT pick up, X attach). Models a mechanic is played through are built with that chunk (Roadmap rule 3 amended); the roof solar fix moves onto the roof by ladder (R15c replaces the R15b hatch minigame).
- 2026-12-19 R16b: AN2 onboarding funnel re-mapped to the new beats (loaner pickup, bottles, plot claim, receiver, solar, barrel, own rifle, tutorial done, order, above-Common rifle, second rifle); furnace, printer and drill-press steps dropped.
- 2026-12-18 R6 (Luke): **cleaning is in for launch**: a 30–60 s tactile minigame at the Bench (pull parts off, scrub to 100 %, snap back) restores wear (no jams) and shine on the model. Also **cleaning jobs** as work orders that pay Cells. Part swaps stay for customising. [[AI & Game Workspace/Game Design/Rework Plan]].
- 2026-12-18 R7 (Luke): rework is built code first with grey-box placeholders; Blender models come after, built by Claude through the Blender connection with Luke at the laptop. Order starts with the 3-station path (R8) and the first-person viewmodel (R9). Roadmap Phase R R8–R21.
- 2026-12-18 R8a: the Mill's T-01 drawing now outputs the Drilled Mk1 Receiver; Act 1 contracts (First Cut ×1, Mk1 ×2), the tutorial cut step and receiver orders ReceiverSingle / Batch / Clean take the drilled receiver (orders now pay 250 / 250 / 300, TBD). Round Stock bought at the Terminal for 40 Cells (TBD). New saves get one Common Mk1 stock, grip and magazine (saved flag starterPartsGranted; old saves untouched). Drill Press T-03 and plain Mk1 Receiver kept in code (T-05 custom receiver, CNC recipe).
- Wave defense is a **teleport** to a different area of the game, or a **separate server** if needed (2026-10-18).
- **Proof run as built (F7, 2026-12-15):** start = hold E / Y at the stand with a full magazine on the lane floor behind the line; a timed-out run still stamps (unfired = misses); a proof right after a proof replaces it (history stays short); the pay bonus is work orders only, multiplied on top of rarity.
- **F8 as built (2026-12-15):** F8 split into F8a ammo, F8b repair rules + server, F8c bench repair view. Rifle Rounds = one backpack entry per round, 100 a slot, not sold back. A repair is one atomic swap on the server (pull-off is drawn only); refused while the rifle is drawn.
- **Third-person firing built (RW7, 2026-12-16):** rifle out = third person, camera 1.75 studs over the right shoulder (at least 8 back), the character faces the camera, mouse locked to the dot; hip fire flies from the muzzle to the point under the dot; aim or inspect = first person with the viewmodel; lean only in first person. Replaces W3's "rifle drawn = first person". The server already checked the start point against the head (character), unchanged.
- **Rework (Luke, 2026-12-15):** **sprint and crouch work with nothing in hand** (same keys and numbers as with the rifle; RW6) · **the rifle fires in third person** — drawing it no longer forces first person; hip fire works over the shoulder, aiming still goes to first-person sights (*proposal*; RW7) · **proof run, proof stamp and proof pay bonus removed** — stats are set by the machined parts; the proving yard is a firing range for testing a rifle and **rewards nothing for now** (RW4).
- **Controller remap (Luke, 2026-12-19):** crouch (and slide) = **B** (was right-stick click); AUTO / SEMI = **tap D-pad Down** (was B); inspect = **hold D-pad Down** (was View, which did not work); the hotbar cycles with **RB / LB only** (D-pad Down removed). Shell casings make no sound (too distracting).
- **Hold-to-lean + cross-body carry (Luke, 2026-12-19):** lean = **hold** LB / RB (Q / E) while aiming; let go or stop aiming = upright (was a toggle that stayed after the sights). Sprint and reload now carry the rifle **across the front of the body** (muzzle to the left, tilted the other way), not out to the right.

## Build order (2026-11-11)
- **Re-ordered at Luke's request (Fable design pass): function → loop → feel → look.** 1 Close the loop (Assembly Bench, rifle, pay by quality, work orders) → 2 Fire it, minimum (proving yard, proof stamp) → 3 Give Cells a job (Shop Rank, chips, order tiers) → 4 Teach it + lay out the world → 5 Character and detail → 6 Publish → 7 After launch. [[AI & Game Workspace/Game Design/Roadmap]].
- **Detail waits for Phase 5.** Early requests for models, icons, prompts, decals or restyles go to the Roadmap's Parking lot unless Luke says "do it now".
- **A chunk with an unmet *Needs:* stops** and tells Luke.
- **The part → stat table is locked before `AssemblyRules`** (K1 before D7b; was F1). Repair-by-swap is designed with the Assembly Bench (D7a).
- **Drones + health, opt-in PvP and the every-item hotbar** stay locked for launch but are built in Phase 4, after the loop gates; Luke decides there whether each ships at launch or first update.

## Core loop (Luke, 2026-11-11) — [[AI & Game Workspace/Game Design/Core Loop]]
- **The loop:** take an order → buy stock → machine and print → assemble → proof-fire → deliver → upgrade → better orders.
- **Quality pays:** sell price and order pay scale with rarity (starting multipliers Common ×1, Uncommon ×1.25, Rare ×1.6, Epic ×2.2, Legendary ×3; TBD). Built in E1 (2026-11-13): only rolled rarities count — fixed-rarity materials sell at their listed price and never earn an order bonus; an order's listed pay is split evenly across its parts, each paid at its own rarity over the bar.
- **Repeatable work orders** with quality bars arrive in Mail next to the story contracts; up to 3 open; deliver or decline → a new one; no timers. Built in E2 (2026-11-13): the 3 slots include the open story contract (2 orders beside it, 3 after Act 1); a row unlocks with its story contract; pay is per item × count, above the Market's price; decline is free and the row just closed doesn't come straight back; an open order keeps its saved numbers when the data is retuned.
- **Part → stat:** barrel = accuracy and spread growth · drilled receiver = reliability · stock = stability · grip = handling · magazine = reload · assembly scales all and sets rarity with the parts.
- **Shop Rank** (1–10 at launch) from delivered work weighted by quality, plus proof stamps; unlocks order tiers, chips and drawings. Replaces the personal level from shooting XP.
- **Proof stamp:** one magazine at the proving yard's proof plate stamps a score on the rifle; proofed rifles pay a bonus on rifle orders.
- **Chips are sold in the Market by rank and found in the world**; some are found-only.
- **Scavenging:** wreckage and supply crates sit randomly around the map and hold **chips, materials and parts**. Buying stays the dependable source; finds are the extra. Built in Phase 4 (X1–X4), no scanner needed.

## Launch plan — GRIDFALL: WEAPONSMITH (2026-10-22)
Plain-language plan: [[Human Workspace/GRIDFALL Roadmap]]; working chunks: [[AI & Game Workspace/Game Design/Roadmap]].
- **Release name: GRIDFALL: WEAPONSMITH.** It ships after Phase 6 with only the core loop: buy scrap → smelt → machine → print → assemble → shoot → sell → upgrade. That loop **is the tutorial and Act 1**.
- **Phase order:** see **Build order (2026-11-11)** above (was 1 Make a gun → 2 Map blockout → 3 Fire it → 4 Loop polish → 5 Map art → 6 Publish). After launch: **raids first, then rooms**, then decide.
- **Player goal at launch:** the best-stat **Mk1 rifle** you can machine; Mk1 only.
- **Mk1 build:** big parts, no true internals — receiver (mill), pin holes (drill press), barrel (lathe, from Round Stock), magazine + grip + stock (FDM Printer, from **Nylon Filament** bought in the Market), sealed **fire-control module** bought in the Market (likely never made). Part quality feeds the rifle's stats.
- **Assembly Bench:** big parts, no hand tools or fasteners.
- **E-Forge rework:** smelt scrap into raw materials — Billet, **Round Stock**, later Wire and Sheet — unlocked by machine upgrades.
- **Upgrade chips:** floppy-disk chips with rarity; the first is **Uncommon** (Round Stock), earned by delivering drilled receivers, followed by a Round Stock contract. Chips are never used up; each machine has an inventory to put them in and take them out.
- **Item types:** Machine Blueprint, Part Drawing, Print File, Upgrade Chip.
- **D3a (Luke, 2026-11-03):** **one chip slot per machine**; a chip fits one machine type and counts once (no stacking); chips are put in / taken out **at the machine** (Chips option, swap returns the old one); chips can't be sold in Phase 1; item-type icons locked (rolled blue sheet, folded drawing, memory card, floppy disk); Market = Buy/Sell toggle + 3 columns (categories · item list · details), locked items stay listed with "Unlocks from". Detail: [[AI & Game Workspace/Game Design/First Gun Spec]], [[AI & Game Workspace/Game Design/UI & Screens]] §7.
- **Terminal Market:** category list + item list with icons; details with a spinning 3D view for raw materials and components (not prints).
- **FDM Printer** comes in Phase 1 with the other machines; mill Part Drawings for magazines, grips and stocks later.
- **Garage:** same length, one door wide; **placement limits come from shop size** (room for one of each launch machine); if it doesn't fit, the width gives.
- **CNC Mill hidden** until automation. **Battery** after launch unless Luke decides it's needed. **Merv's Sensor Housing** after the first loop. **Robux shop** later.
- **Robux shop rules (Luke, 2026-12-16):** players can **never buy Cells** with Robux. Robux **can** buy things that help a player make Cells or better weapons: premium ("fancy") blueprints, components, **manufacturing kits that come with parts**, **machine-time reducers**, **automation upgrades** and more. Cosmetics stay in the shop too. Open details: [[AI & Game Workspace/Game Design/Launch & Growth]] §5.
- **Ammo is buyable with Cells** at first; players can make their own soon after the first gun (2026-10-18).
- Wave defense is **multiplayer** (co-op) (2026-10-18).
- **Loaner rifle (2026-12-15):** new players get a beat-up loaner Mk1 from Merv early in the tutorial and shoot it at the proving yard before touching a machine; target first shot within 2 minutes. Details: [[AI & Game Workspace/Game Design/Launch & Growth]] § 3 (Roadmap O1–O3).
- **Loaner spec (O1, Luke 2026-12-17):** "beat this" = rarity (loaner is Common; your rifle beats it at Uncommon+); proving-yard steps = 3 bottles + steel plate, no proof run; the loaner is kept as a keepsake (never taken back, still no sell / deliver / repair / take apart). [[AI & Game Workspace/Game Design/Launch & Growth]] § 3.
- **Analytics spec (AN1, Luke 2026-12-18):** 12 onboarding funnel steps (joined → loaner shot → yard cleared → smelt / cut / drill / barrel / print → first rifle → beats Common → first order → second rifle), logged once each on new saves only; Cells economy events (orders, sales, starter in; Market buys out; dev tools never); custom events `PartMade`, `PartRuined`, `RifleBuilt`; all logging server-side through one `Server/Analytics` module, off in Studio. [[AI & Game Workspace/Game Design/Launch & Growth]] § 4.
- **Analytics build (AN2, 2026-12-18):** `funnelStep` is a saved set of logged steps (string keys "s1"…"s12", DataStore-safe) plus a `rifles` count for step 12, not a single last-step number; start Cells (1000) logged once as Onboarding/Starter on new saves only. [[AI & Game Workspace/Game Design/Launch & Growth]] § 4.
- **Analytics (2026-12-15):** log an onboarding funnel plus economy and custom events with `AnalyticsService`, read at the private alpha (Roadmap AN1–AN2).
- **Guns wear out:** 4 durability states with simple colours — **Pristine, Worn, Damaged, Broken** (2026-10-18).

## Machines
- **Bench controls, final pass (Luke 2026-12-16):** **A** on a part opens its **parts bar**; in the bar **LB / RB or the stick** choose and **A** selects (attaches); while the bar is open the highlight on the rifle can't move, so no other bar opens; **B** closes. Taking a part off = the **TAKE OFF** card first in its bar. **X is only for finishing: hold X (F) for a second, like the mill.** Replaces the A / bumpers / X-attach controls from earlier the same day.
- **Bench controls + building on the rifle (Luke 2026-12-16, after the RW2b playtest):** the free cursor is replaced by a **tab-style highlight** (D-pad / left stick / WASD; mouse hover; tap) that jumps between parts, pills and buttons. **A** on a part → your parts as chalk cards; **LB / RB** (Q / E) choose, **X** (F) attaches. **X on a part that's on takes it off.** Attached parts go **on the rifle being built** in the middle of the bench (about two-thirds size) and their chalk pill is wiped; missing parts are pills a little away from their spot. **No dashed lines.** Repair: same highlight, A → spares, X swaps; the worst part pulses.
- **Five-part rifle, trigger always on the receiver, exploded chalk diagram (Luke 2026-12-16):** the **Fire-Control Module is retired**: the receiver carries the fire control (and its wear, 0.03 + 0.06 → 0.09 a shot). Old rifles keep their stored `parts.module`, ignored; the Market stops selling modules and **buys old ones back for 150** (what they cost); the slot key `module` is never reused. **Every rifle always has a trigger**: it is **fixed hardware** (trigger + guard) the game adds at the receiver drawing's **trigger mount**, never part of the cut; the metal round the mount is core, so cutting into it is an overcut. The bench's chalk rifle is an **exploded parts diagram**: five generic boxes spread apart with dashes to the receiver, not sized from the parts, so it fits any custom-cut shape. **The game is built round custom-cut parts**: anything that shows or places a part (bench, rifle, held model) must work for any shape.
- **Assembly Bench chalk board (RW2 playtest, 2026-12-16, Luke):** no panels or popups over the screen. The camera looks **straight down** at the bench; the Mk1 outline, the ASSEMBLE / REPAIR boxes, the part cards and the buttons are **chalk on the bench top**. A **free cursor** moves like a mouse (left stick / WASD / mouse / tap) and whatever it is over lights up (attached part models glow). **REPAIR uses the same chalk board** (wear colours, worst pulses) — no 3D cradle; RW3 is dropped.
- **Custom-cut parts (2026-11-12, Luke):** players shape their own **receiver and barrel** inside two lines — cutting inside the **main outline** = overcut, metal left outside the **outer boundary** = undercut, the band between is free; nothing is uncuttable (carve it all away = Scrapped Part); the cut shape is saved and shown on the bench, the rifle and in hand as **stepped merged blocks**; parts have a **weight**; chatter from fast feeds stays; premade parts and pattern drawings come later. **Stock and grip move to the Bench Mill** as custom-cut parts from new **plastic and wood** blanks; the **FDM Printer keeps the magazine** and gets different magazines to print; **the held rifle is built first** and custom-cut edits it (Roadmap Phase 2b). **Shape never changes rarity** (chatter, overcuts and undercuts do); **weight = steadiness trade**; work orders can ask for a weight; custom drawings use a **finer grid than 32 × 20** (64 × 40 to start); **plastic and wood differ in weight and looks** and either can make the grip or stock. [[AI & Game Workspace/Game Design/Custom-Cut Parts]]
- **Assembly Bench controls (D7c-2 playtest, 2026-11-13, Luke):** the camera **orbits freely** round the cradle (right stick any time, even holding a part; R3 resets) instead of ±30° spring-back; the held part turns on **LB / RB** and tilts on **LT / RT**, hold **Y** = fine; **hold X** finishes (F on keyboard, FINISH on touch), the pause menu still has Finish; every empty slot shows a **glowing snap point** (outline box + diamond that shows through the bench) and the held part draws a line to its slot; your own character is hidden while you work.
- **Assembly Bench (D7a, 2026-11-12, Luke):** fixed three-quarter camera, trays each side; receiver first, then **any order with no order score**; left stick moves, right stick rotates, A snaps, B back to tray; **free retries — only the last snap counts**; fit per slot (position + angle at the snap) → assembly score = mean of five fits, mill rarity bands, time weighs 0 until a playtest says otherwise.
- **Rifle rarity (D7a, 2026-11-12, Luke):** weighted average of the five made parts' ranks — **barrel ×2, drilled receiver ×2**, grip / stock / magazine ×1 — rounded; a **Legendary assembly adds one rank, a Common assembly takes one**; the bought module is not counted. Assembly scales every stat by 0.95 → 1.05.
- **Lathe (D5a):** side camera; left stick = carriage along / tool in-out; A spindle, LT fine feed; T-04 profile of 40 slices; score = the mill's accuracy / overcut / time rules + **surface finish** from each slice's last pass (fast passes leave chatter rings) (2026-11-07, Luke).
- **FDM Printer (D6a):** slicer screen on the printer; orientation 360° (5° / LT 1°), infill 0–100 %, speed (clean / pushed / too fast), each with a hint band — exact best is trial and error; score orientation 40 + infill 30 + speed 30, mill bands, perfect = Legendary; 45–90 s print; pause / cancel; faults (odds rise with bad presets) caught with A in 5 s or the part is Scrapped; 4 kW (2026-11-08, Luke).
- **Machine models (2026-11-08, Luke):** Lathe, FDM Printer, Assembly Bench and any other code-built machine get real Blender models later (Roadmap W4); code-built models are placeholders until then and keep their part names.
- **Printer monitor (2026-11-08, Luke):** big round status light top-left of the screen (green / orange paused / red no power or fault) — a circle, the in-world exception to square corners; small power light on the bezel goes off with no power.
- **Printer orientation tips the part up (2026-11-08, Luke):** the slicer's angle rotates the part up off the bed (0° flat, 90° on end), not a flat spin on the bed.
- **Print Files arrive with the Printer (2026-11-08, D6d):** "Barrel Run" pays the FDM Printer blueprint plus all three Print Files (magazine, grip, stock); a print recipe is locked unless its Print File is in the backpack.
- **Look-at prompts for every machine (2026-11-08, Luke):** the §9 E-Forge/Generator rule (aim at a part → one prompt; Chips in its own panel) covers all machines; built before the Printer's slicer panel (Roadmap LA1–LA3, before D6c-2).
- **Blended model:** manual machines hands-on; CNC = setup + run, the automation upgrade; assembly hands-on all game (2026-10-17).
- **Machines are 3D interactive views** (RoPair-style), nothing like the Terminal; limited camera angles, very simple controls; right stick = rotation; LB / RB free (2026-10-17).
- **Roster order:** E-Forge + Bench Mill (starter) → **Drill Press → Lathe → FDM Printer → Assembly Bench** (the first-gun chain, 2026-10-20) → faction machines (Wiring Bench, Round Press, Finish Booth) → updates (Band Saw, CNC rework, Laser Engraver, Media Blaster, Injection Molder, Recycler, Metal Printer, Charge Bench). Full table: [[AI & Game Workspace/Game Design/Progression & Campaign]] §3 (2026-10-19; replaces the 2026-10-17 order).
- **Bench Mill:** benchtop mill shaped like a real one, styled futuristic; saved id `ManualMill`; clears the whole block (everything that isn't the part); 1 Metal Billet per receiver; magnetic chuck; overcut limit ruins the part immediately (warning first); one pass now, code ready for 3 depths; parts follow drawing templates (2026-10-17).
- **Cutter mesh size = tool table** diameter (`EndMill3` = 0.3 studs) (2026-10-18).
- **Skill → quality → rarity**; **machine tier decides which items** a machine can make (2026-10-17).
- **E-Forge:** kept; turns Scrap Metal straight into Metal Billet; later also a heat-treat oven with a tabbed screen; keeps a simple panel until then; oven/furnace look with **no conveyor** (2026-10-14/15/17).
- **CNC Mill** (`CncMill`, "Kestrel VM-1 CNC") keeps its Materials / Parts screen with locked entries until its rework (2026-10-15).
- One shared **Scrapped Part** item for every failed part; a **Recycler** later returns material (2026-10-17).
- Every machine is placed with a **blueprint** (one blueprint = one machine); moving is free; removing gives the blueprint back (2026-10-22, was: lost); machines cost only their blueprint (2026-10-15/17). Blueprints are the build menu (Inventory → Place); Reorganize Shop moves / removes (2026-10-22).
- **Assembly Bench rework (Luke, 2026-12-15):** no hands-on assembly (no slide / turn / snap, no fits, no assembly score). Opening it shows **ASSEMBLE / REPAIR** cards; ASSEMBLE is a flat 2D outline of the rifle — select a zone → pick a part → ATTACH, any order; REPAIR keeps the 3D view with wear bars → select a part → pick a spare → ATTACH. Rifle rarity = part rank only. First Gun Spec → Assembly Bench (RW1–RW3).
- 2026-12-18 CC1 (Luke): custom-cut numbers locked before Gate 2 — Time 0 pts (Accuracy 45, Overcuts 35, Finish 20); Polymer Block 20 Cells −15 / Hardwood Blank 30 Cells +15 weight; order weight classes 0–33 / 34–66 / 67–100; grid 64 × 40; Fast (30, reload ×0.8) and Extended (40, ×1.2) magazines, no short one; T-05 receiver band 8, overcut 20, par 150; T-06 barrel radius 4–7 between exact ends; rifle weight = mean ×3/×3/×3/×1. [[AI & Game Workspace/Game Design/Custom-Cut Parts]] § 8b.
- 2026-12-18 (Luke, after CC2): custom drawings stay at 64 × 40, not 96 × 60 (smooth cut 17 vs 25 blocks; sloppy 141 vs 226, over the 80 cap at both; CC4 picks the fallback).
- 2026-12-18 CC3: the saved shape shows the part as cut — overcut nicks stay cut and uncleared waste stays on (up to the 10 % the undercut rule allows), so a sloppy part looks sloppy. Custom drawings are marked `customShape` (drill drawings already use `.` as air).
- 2026-12-18 CC4: a cut part over the 80-block cap is rebuilt on a 2 × 2 coarser grid (repeat until it fits; core never lost). Cut parts keep their proportions (uniform scale on the stock mount).
- 2026-12-18 CC6a: custom drawings T-05–T-08 unlock with a new `CustomWork` contract after Hold the Line (gives 1 Polymer + 1 Hardwood); Fast / Extended magazine Print Files come from `BiggerMags` (deliver 2 Mk1 Magazines). Blanks sell for 8 / 12. Grip and Stock Print Files stay in Act 1 (`ActOneBarrelRun`), since Printed Furniture needs them before Custom Work.

## Progression (2026-10-19)
- **Companions:** hired **Crew** + **Merv**, the drone guide (2026-10-19).
- **Skill trees:** four Trades; players can eventually max them all (2026-10-19).
- **Launch with fewer than 12 machines**; the rest arrive in updates (2026-10-19).
- **End goal: Relight + MERIDIAN** — power the Kessler Substation back on; that wakes MERIDIAN (the grid AI behind the drones), which the player shuts down in the finale — [[AI & Game Workspace/Game Design/Progression & Campaign]] (2026-10-19).
- **Drone guide is named Merv**, from the "MER-1" label on its chassis (2026-10-19).
- **Merv is a main part of the game** (2026-10-19, night) — [[AI & Game Workspace/Game Design/Progression & Campaign]] §5b:
  - **Lore:** the **very first drone MERIDIAN built**, made to manage the grid; after the takeover the **Wire Jockeys reclaimed him** and repurposed him to guide survivors.
  - **Players start with the Wire Jockeys.** Changing faction **re-flashes Merv** (paint, voice, faction module) instead of a new drone; his upgrades stay.
  - **Central spawn:** Merv flies up and guides new players to their plot (details after the map).
  - His **scanner** (after launch, with Merv's Sensor Housing after the first loop — 2026-10-22; the Rotor Mount only fixes his rotor, 2026-10-20) → **supply crates**, both **random** and **specific** (story), plus wrecks / points of interest. **No resource nodes.**
  - **Merv's upgrades include weapons.**
- **Merv's model** is Luke's Blender build (`assets/blender/build_merv.py`, imported to `ServerStorage.Models.Merv`): quad-rotor drone, glowing eye, bent front-right bracket; part names `Merv_*` are fixed because code finds them (2026-10-19).
- **Merv runs the tutorial from the very start**, rather than a plain popup tutorial with Merv arriving afterwards to introduce the campaign (2026-10-19). The popup step list (B3) stays as the base; Merv takes over its presentation (B3.1).
- **Machine order:** Bench Mill → Drill Press → Lathe → **FDM Printer → Assembly Bench** (2026-10-19).
- **Weapons first (2026-10-20):** after learning the mill, Act 1 sets up the rest of the shop to make the **first gun (Mk1 rifle)**. Each new machine makes a part that sells right away and goes into that rifle; the printer's Merv part moved after launch (2026-10-22). Story lives inside the manufacturing (emails, Merv's lines, faction requests). Phase order: see **Launch plan** above (2026-10-22).
- **Drone attacks happen on your plot** (plot raids), alongside the co-op arena (2026-10-19).
- **Plot-raid rules:** warning first and the raid waits while you're in a machine view; drones target power → machines → crates; hit things are knocked offline, never deleted; neighbours can help; Peaceful toggle; first raid ends Act 2 (2026-10-19; still true after the 2026-10-20 re-order).
- **Launch with 9 machines:** E-Forge, Bench Mill, Drill Press, Lathe, FDM Printer, Assembly Bench, Wiring Bench, Round Press, Finish Booth (2026-10-19).
- **Factions:** everyone **starts with the Wire Jockeys** and can switch later (2026-10-19); the **23rd Regiment** (retired military unit, numbered-unit style; precision metal), **Brownstone Logistics** (finishes, batches, delivery), the **Wire Jockeys** (printing, wiring, power) (2026-10-19).

## Materials and items
- **Finished guns are their own item type (D7d, 2026-11-13):** `Weapon` ("Weapons" in the Market, spins in the details panel); `Mk1Rifle` moved there from Weapon Parts. The Fire-Control Module is **always Common** (it weighs 0 in assembly) and is never sold back.
- **Rarity raise limit (2026-11-03):** one process step can lift a part's rarity by **at most 2 ranks** — drilling a Common tops out at **Rare**; Epic and up need a later step (e.g. finishing). Data: `maxRarityRaise = 2` on drawing T-03 (TBD per machine).
- **Item stat card data (D2a1, 2026-11-03):** each hand-made part keeps up to 12 process steps (machine, drawing, score, rarity, input rarity); **"rarity points added" = rarity ranks gained in that step** (raw stock counts as Common, never below 0).
- **The rifle stores its parts (D7a, 2026-11-12):** one inventory entry `Mk1Rifle` with `parts` (each part's whole entry: uid, rarity, history, wear), `fits` per slot and its own history step (`kind = "assembly"`; `kind` is a new optional `ItemHistory` field, D7b). Durability = the worst part's wear. **Repair (built F8) = pull one worn part — it returns to the inventory exactly as it is — snap a fresh one, re-score the rifle**; the receiver never comes out; no full disassembly at launch.
- **Assembly rules (D7b, 2026-11-12):** the slot → part map lives in `AssemblyConfig.slots` (one table with the weights and stats), not as a `slot` field on `Items`; stats are whole numbers clamped 0–100, so a Legendary part reads 100 at any assembly score above 50 (F1 may change the curve); missing or unknown part rarities count as Common.
- **Materials are bought** at the Terminal Market; no resource nodes (2026-10-17). **Wrecks and supply crates also hold small amounts of materials, plus chips and parts** (2026-11-11; was: crates never hold materials).
- Routes: cheap **Scrap Metal** → E-Forge → **Metal Billet**, or buy Metal Billet (2026-10-17).
- Metal Billet: one type, Rare; saved id `MachinedMetal`, display "Metal Billet"; future families follow "X Billet" (2026-10-15).
- **E-Forge rework (D4a):** Round Stock = 2 Scrap → 1 in 30 s, always Rare, not in the Market; chip named **Round Die Chip** (`EForgeRoundDieChip`, Uncommon); "Round Stock" contract = 2 → 300 Cells + Lathe blueprint. (2026-11-07, Luke)
- Chips get their **own letter**, "Upgrade Chips" (Rosie, after "Drill Press"; the chip is attached, claiming it finishes the letter) — not bundled with the Drill Press reward (2026-11-07, Luke).
- First component **Mk1 Receiver** (`Mk1Receiver`) (2026-10-15).
- Refined Metal removed for now; id `RefinedMetal` kept. Iron Ore removed (2026-10-14/17).
- Materials have one fixed rarity per type; only components and products have their own rarity (2026-10-14).
- **Every process can raise a part's rarity** (drilling isn't capped by the blank). Items will carry a **stat card** (like the mill's finish card) showing each process's score and how many rarity points it added (2026-10-21; design TBD).
- **Machine placement gets limited by a level system or something like it, maybe not XP** (2026-10-21; design TBD).
- Backpack: hard **24 slots**; materials stack 4 per slot; components 1 (2026-10-14).
- No item ids anywhere in the UI (2026-10-13).

## Economy and contracts
- **"Hold the Line" ends Act 1 (D7d, 2026-11-13):** Rosie Hale orders 1 Mk1 Rifle → 2000 Cells; the module costs 150 in the Market; the rifle sells for 1200, more than its parts added up (860). All TBD until the playtest; K1 / E1 add the rarity multiplier.
- **Contract 4 "Drilled Blanks" is the "Drill Press" contract** (`ActOneDrillPress`, Rosie Hale): the Drill Press blueprint comes attached to it instead of being the "Mk1 Receiver" reward; D4b's E-Forge chip goes on it (2026-11-03, records what D1a built).
- **Rugged Terminal:** one desk + computer per plot, free, placed anywhere on the plot; Mail = contracts as emails from survivors (finished ones stay as read-only history); Market = buy materials/blueprints + sell (2026-10-14/18).
- Terminal runs on an internal battery; grid power unlocks extra features later (2026-10-14).
- Contracts unlock recipes / materials and can require a minimum rarity (2026-10-15/17).
- **Contracts start after the popup tutorial is finished** (2026-10-18).
- **New player:** 1000 Cells + Generator, Bench Mill and E-Forge blueprints + the free Terminal (2026-10-17).
- The Robux Shop is a tab in the settings menu (2026-10-18; was a side-bar button).
- A resource / material / component catalog is a "later, maybe" (2026-10-15).
- **Machine blueprints arrive attached to story emails:** claim once in Mail, then place; they are **not sold in the Market** (2026-10-21).
- **Contract senders get names players half-recognise** (e.g. Rosie Hale, Wire Jockeys) (2026-10-21).

## Power
- All machines need electricity; facility-level supply vs demand first, wiring/panels/breakers later (since v0.1).
- **Generators run on gas**; hold RT / mouse to refuel (glug + start sounds, timer, bar); gas is the only fuelled power — a deliberate small chore that nudges upgrades (2026-10-14/15).
- **Battery** placeable later; charges only from spare grid power (2026-10-15).
- Later fuel-free sources: reactor, solar, wind; generator upgrades wait for machine upgrades (2026-10-15).
- **Electricity lives on the HUD** in the **top-center multi-bar**: a simple supply-vs-demand comparison (2026-10-18), drawn in the A+ style (2026-10-19).
- **Generator Start / Stop** (control panel): Stop keeps the gas left and burns none; refused while running machines need that generator (same rule as picking it up), so a job never loses power halfway; refuelling a stopped generator leaves it stopped (2026-11-08, LA2c).
- **Generator Start / Stop removed (Luke, 2026-12-15):** the generator runs whenever it has gas; Refuel stays (RW8).

## Facility and world
- Plots in a ring around a **central spawn**; the centre is open for the Kessler hub map (substation, Rail Depot) (2026-10-13/17/19).
- Each plot has a **garage workshop** with large open doors and windows (2026-10-17, built 2026-10-18).
- **Premade building expansions:** storage, display, power, assembly, paint rooms and more, attached at **attachment points the player chooses** (Fallout Shelter style) (2026-10-18).
- The **base plot can be a lot smaller** (2026-10-18) → **16 × 16 cells (64 studs)**, ring radius 160; machines from older saves are carried inside, never deleted (B5, merged after Luke's playtest 2026-10-20).
- **Act 1 story contracts:** First Cut (deliver your first Mk1 Receiver) → **Rotor Mount** (Merv's repair part, drawing T-02; delivering it fixes his rotor) → Mk1 Receiver (2 for Sable); one story contract at a time; Merv announces each (Claude's proposal, kept after Luke's playtest 2026-10-20: "it works good"; rewards still TBD).
- **Settings are one set per player**, shared by all three workshops (B4, 2026-10-20).
- **Machines can sit anywhere**; some rooms are **specialized**, others are **simple empty rooms** for players to build their own space (2026-10-18).
- **Hallways** connect rooms so players can add more rooms than the plot square allows (2026-10-18).
- **Forklift:** **1 per plot** with **upgrades**, in its own **room slot**; **every player starts with it broken in the corner** and **machines parts to fix it** (2026-10-18).
- **Forklift repair** uses a separate machine per step — **E-Forge + Bench Mill** (cylinder head) → **Drill Press** (holes) → **Lathe** (axle shaft) → **snap in** (2026-10-18). Since 2026-10-20 it comes **after launch** (2026-10-22; was Phase F right after the weapon line) as a use-what-you-know job, not the machine tutorial; the forklift still sits broken in the corner from day one.
- **Forklift assembly is a glowing snap-into-place**, no Assembly Bench; used again only for upgrades (2026-10-18).
- **Rooms are all identical in size**; some special rooms are bigger. **Hallways are room-sized**; they work as plot expansion but are presented as hallways (2026-10-18).
- **Forklift** to move **crates**; **shipping trucks** (2026-10-18).
- No wall drawing; authored facility tiers with **voluntary rebirth** to a larger building (v0.3, Oct 2026).
- Machine limit per character level, once leveling exists (2026-10-14).

- **Drill Press:** the table locks while the bit is down (2026-10-21) — [[AI & Game Workspace/Game Design/Drill Press Spec]].
- **Drill Press controls as built (D1c, 2026-10-22):** keyboard depth stop on **1 / 2 / 3** (not Q / E: E is the spindle); RT squeeze = depth (D1a feel) capped by the stop, clean plunge rate in the metal, Shift = fast — until Luke's playtest.

## UI
- **Chips in the hands-on views live in the pause menu** (LA3b, 2026-11-08): a CHIPS row under Resume, so the cut is paused while the panel is up and gamepad / touch reach it the same way; B goes straight back to the cut.
- **Chip boxes get built into each machine's Blender model** (Luke 2026-11-08): the code-built boxes are uneven placeholders; W4 shapes one per machine, keeping the part names.
- **Chip box redesign** (Luke 2026-11-08): one bigger chip box on every chip machine's front — card slot on top, screen below showing a rarity-coloured floppy icon with a feature glyph (round die etc.) and the chip name; replaces the small "CHIPS" box and the Printer drawer as the Chips target.
- **Palette B "Steel Town"** — charcoal, weathered steel, rust, cream + safety orange — in `Client/Theme.luau` and the Blender palette; values in [[AI & Game Workspace/References/Reference Library]] (2026-10-19; replaces Field Unit's olive colours, Field Unit layout stays).
- Terminal **Mail** simplified: full screen, INBOX / OLD MAIL tabs, bigger condensed headings, buttons kept inside the screen (2026-11-07, Luke).
- Merv's tutorial card: **centre of the screen, larger**; A / Select dismisses it, the step waits on the HUD contract card until done, then the next card pops up; skip = hold X (2026-11-07, Luke).
- **Safety orange `#FF7A1A` is locked** in every palette (2026-10-19).
- **One consistent style** for every model, the map and all UI; props and machines fit Kessler Valley's time and place and stay Roblox-simple, not realistic (2026-10-19).
- Modes open from **side-bar buttons**, not key presses (2026-10-13).
- **UI style A+ "Stencil Plate"** (2026-10-19, night): modern and sleek in the retro-industrial look — charcoal **square / cut-corner** panels, **cream plates** for key numbers and labels, condensed bold uppercase type, hazard-stripe trim, polished coloured **octagon** controller glyphs, big numbers; **no bubbles or rounded corners**; Inventory and Build the **same cream**; light polish (sheen, edge highlight, shadow). Reference image + build rules: [[AI & Game Workspace/Game Design/UI & Screens]]. Replaces "more cartoony" (2026-10-18).
- **Controller glyphs are round, Xbox-style** (glossy circle, A green, B red, X blue, Y yellow; D-pad = drawn cross with the pressed arm lit; LB/RB/LT/RT/View/Menu = dark pills) — one standard for every screen; **buttons get one flashy kit** (chunks G1–G3, pulled forward from Phase 4) (2026-11-07, Luke). Replaces the octagon glyphs.
- Control tips use **controller button icons** (2026-10-18).
- **HUD layout:** left side keeps only **Inventory** and **Build** with their control tips on the left; the **Contracts** tab and the **Shop** box are removed from the side bar (contracts live in the Terminal; the Shop moves into the settings menu); a **top-center multi-bar** holds Electricity, the **settings gear** and later other things; **one tracked contract** at most (2026-10-18).
- **HUD pass (Luke, 2026-10-20):** power is a compact vertical gauge with the free kW; the multi-bar sits flush with the top of the screen; D-pad tips are drawn icons; the contract card sits **in the top-right corner** and can be hidden in Settings.
- **Needed screens:** loading screen, **main opening screen**, **player menu with save slots** — load and delete plots and **save on command** (Lumber Tycoon style), later stats / information / settings, and the **Shop** as a tab (2026-10-18).
- **3 save slots**, plus a **safety autosave every 5 minutes and whenever a machine is placed** (2026-10-18).
- **Tutorial** for controls and the basic idea, replacing contracts as the starting direction (2026-10-18); **led by Merv** from the first second (2026-10-19).
- **Confirm boxes only for destructive actions:** Play, Load and New never ask; Delete (and saving over another filled slot) shows a big red CONFIRM (2026-10-19).
- Terminal UI is good for now; refine later (2026-10-18). Market layout specced in D3a (2026-11-03).
- **Market after D3d (Luke, 2026-11-07):** no "For my machines" filter; a category stays **hidden** until it holds something that isn't locked; **Raw Materials and Machine Blueprints pinned** to the top; the Scrap Metal x4 offer is gone (the quantity stepper buys several). **Market Sell lists one row per rarity you hold** for parts and rifles (lowest first, each at its own price), so you choose which ones to sell; materials keep one row. **Mail-only items (story blueprints, chips, print files) are not listed in the Market at all** - it shows what it sells (Luke 2026-11-13; they used to sit in the list locked, then "Arrives in Mail").
- **One top stat row for every machine view (Luke, 2026-11-08):** Bench Mill, Drill Press and Lathe share the mill's tile row (`Client/MachineStats`) — PROGRESS · OVERCUTS · SURFACE · ON PACE on all, plus each machine's own (mill FEED; drill SPINDLE + DEPTH · STOP; lathe SPINDLE + FEED + TO LINE), status line under it, title plate below on the left.
- **Inventory lives on the top bar (Luke, 2026-11-07):** a flat cream **backpack** tile beside the settings gear (I / D-pad Up, orange outline while open); the left side buttons are gone (Build opens from the Inventory). Detail: [[AI & Game Workspace/Game Design/UI & Screens]] §5.
- **Look-at interactions, all machines (LA1, Luke 2026-11-08):** one key for every look-at action (E / X / tap; only Refuel is a hold — Chips became a plain press after LA2a, Luke 2026-11-08); Chips lives in a **chip box / cabinet on the front** of each machine and opens its own panel, plus a Chips button inside the hands-on view; Printer: screen = Use, drawer = Chips, nozzle = Fix fault; Terminal gets it too. Table in [[AI & Game Workspace/Game Design/UI & Screens]] §9a.
- UI is mocked up with **Claude Design** (UI kit, screens, icons, machine views) (2026-10-14).
- **E-Forge & Generator rework reference (Luke, 2026-11-04):** use the *E-Forge & Generator Concepts* UI — no floating titles (name decal on the model); **look-at prompts**, one per part, shown only while aiming at it (E-Forge: interface panel → Use, chip slot → Chips; Generator: control panel → Start/Stop, fuel cap → hold Refuel); E-Forge opens a **Terminal-style slide-in, smaller**, with separate **Operation** and **Chips** panels; recipe rows show **material icons**. Models improved later. Detail: [[AI & Game Workspace/Game Design/UI & Screens]] §9.
- **Look-at prompts removed (Luke, 2026-12-15):** every machine goes back to its name floating above it + proximity prompts on approach: Open = E / X, Chips = F / Y; Chips stays in the pause menus too. UI & Screens §9 (RW9). Logos for the bench's ASSEMBLE / REPAIR cards and a custom prompt plate are parked for Phase 5.

## Workflow
- The vault (`lukb655/gridfall-vault`) is the single source of truth for design; every game commit is logged automatically in [[AI & Game Workspace/Changelog]] (2026-10-21: `STATUS.md` and `docs/CHANGES.md` retired; the Roadmap's ticked boxes show what's next). The old design document `docs/GSD.md` was archived 2026-10-20 — agents must not use it.
- **No branches:** every change, code and docs, is committed straight to `main`; if something breaks, roll back with `git revert` (2026-10-20). Work must end on `main` even when a cloud session starts on a branch (2026-10-21, after two stranded branches were found).
- **Claude Code** (desktop or phone) edits the game repo and commits; Studio's Script Sync loads it after Luke pulls; Luke playtests (2026-10-21; replaces Claude editing in Studio and handing Luke commit commands).
- Claude doesn't playtest (saves credits) unless asked; Luke runs the test plans (2026-10-13).
- Warn before a request that bundles too much for one chat (2026-10-13).
- **Update the vault with every change** (2026-10-21; was milestones only): commits log to the Changelog automatically; finished tasks tick the Roadmap.
- Models are built by Claude in Blender from code and exported as FBX; Luke imports them into Studio (2026-10-17/18).
- **Keep Claude Code cheap** (2026-10-20): read only the short brief + the task's topic page, small tasks on a smaller model, `/clear` between tasks — [[AI & Game Workspace/AI Instructions/Claude Code Instructions]].
- **Work in Roadmap chunks** (Claude's call at Luke's request, 2026-10-21): one chunk per session, typed S / R / V / C / P with a tool and model each (the Bench Mill recipe); build chunks in Claude Code, spec chunks and audits in the chat app; UI polish is its own track with two revision rounds max — [[AI & Game Workspace/Game Design/Roadmap]].

## Superseded (what changed)
| Was | Now | When |
|---|---|---|
| Hands-on assembly: slide / turn / snap, fit per slot, assembly score nudges rarity (D7a) | Pick a part from a list → ATTACH on a 2D outline; no fits; rarity = part rank | 2026-12-15 |
| Spawn holding the loaner (R5 beat 1) | Loaner lies on the proving-yard ground; you pick it up (R16c) | 2026-12-19 |
| Proof run stamps a score on the rifle; proofed rifles pay up to +25 % (F7) | No proof; stats from the parts; the range is for testing only, no reward | 2026-12-15 |
| Rifle drawn = first person; sprint / crouch only with a rifle out (WF, F5e) | Third-person hip fire, first person only when aiming; sprint / crouch any time | 2026-12-15 |
| Look-at prompts on every machine; name decals, no floating title (LA1) | Floating name + proximity prompts (Open X, Chips Y) | 2026-12-15 |
| Generator Start / Stop on the control panel (LA2c) | Generator runs whenever it has gas | 2026-12-15 |
| Third person walking, over-the-shoulder hip fire, first person only when aiming; staged reload (RW7, F5d) | First person always; one-press reload; jams only on worn guns (R2) | 2026-12-18 |
| A+ "Stencil Plate" UI (cream plates, cut corners, no UICorner) | Clean dark + safety-orange accent, rounded corners, Montserrat (R4) | 2026-12-18 |
| O3 opening (Merv intro → loaner → bottles → plate → "build one better"); solar fix first + second break after first gun (R1 follow-up) | R5 onboarding: loaner bottles → Mill → one solar fix → Lathe → Bench reveal | 2026-12-18 |
| Barrel and magazine wear; the receiver never wears and never comes out (D7a proposal) | Barrel, receiver and module wear; grip, stock, magazine never do; the receiver can be swapped | 2026-11-15 |
| Magazine, grip and stock all printed on the FDM Printer (D6a) | Grip and stock are custom-cut on the Bench Mill from plastic or wood; the printer makes magazines only | 2026-11-12 |
| Every drawing has one exact outline; a finished part is the same model every time | Custom drawings have a free band between two lines; the part keeps the shape the player cut (T-01 keeps its single outline) | 2026-11-12 |
| Inventory and Build side buttons on the left edge | Backpack tile on the top bar next to the gear; no side buttons (Build opens from the Inventory) | 2026-11-07 |
| Market: empty categories dimmed, "For my machines" filter, Scrap Metal x4 offer | Locked/empty categories hidden, no filter, Materials + Blueprints pinned on top, buy several with the stepper | 2026-11-07 |
| No PvP | PvP only when both players opt in (marker with level, combat timer) | 2026-10-22 |
| Simple test lane at the workshop with the weapon line; full test range later | Shoot anywhere with ammo at props and drones in the map; firing range room in the rooms expansion | 2026-10-22 |
| Score → XP → personal level, "just a number in the first loop" | **Shop Rank** from delivered work + proof stamps | 2026-11-11 |
| Everything is bought; supply crates hold extras, never materials; crates after launch with Merv's scanner | Wrecks and supply crates around the map hold chips, materials and parts, at launch | 2026-11-11 |
| Phase order 1 Make a gun → 2 Map blockout + garage → 3 Fire it → 4 Loop polish → 5 Map art → 6 Publish | 1 Close the loop → 2 Fire it (minimum) → 3 Give Cells a job → 4 Teach + lay out → 5 Character and detail → 6 Publish | 2026-11-11 |
| Phase order D First Gun → E weapon line → F logistics → G hub map + raids → H automation → … → polish → launch | 1 Make a gun → 2 Map blockout → 3 Fire it → 4 Polish → 5 Map art → 6 Publish (WEAPONSMITH) → 7 raids, rooms, then the rest | 2026-10-22 |
| Mk1 = drilled receiver + barrel (from billet) + one printed stock + bought Hardware Kit | Receiver, pin holes, barrel (Round Stock), printed magazine + grip + stock (Nylon Filament), bought sealed fire-control module | 2026-10-22 |
| Assembly Bench with hand tools and fasteners | Big parts only, no hand tools or fasteners | 2026-10-22 |
| E-Forge: Scrap → Metal Billet only | E-Forge outputs Billet, Round Stock (chip), later Wire and Sheet | 2026-10-22 |
| Machine placement limits by level (proposal) | Limits from shop size; garage one door wide | 2026-10-22 |
| Printer brings the Battery and Merv's Sensor Housing in Act 1 | Both after launch | 2026-10-22 |
| CNC rework + Crew before launch (Phase H) | CNC hidden until automation, after launch | 2026-10-22 |
| Character level as a machine cap (Phase I) | Personal level from shooting XP, just a number in the first loop | 2026-10-22 |
| Build menu (side bar Build button, item bar of every machine); destroying a machine loses its blueprint; Terminal free from the build bar | **No build menu: blueprints are the menu** — Inventory → pick a blueprint → Place; **Reorganize Shop** (Inventory) moves or removes machines; **removing gives the blueprint back**; the Terminal has its own blueprint that can't be destroyed and is re-given on join if missing; **CNC locked** (off the Market too) until automation | 2026-10-22 |
| Forklift repair chain teaches the Drill Press + Lathe (Act 1), then printer → Assembly Bench (Act 2); Merv's scanner + story crates right after the Rotor Mount | **First-gun chain** teaches Drill Press → Lathe → Printer → Assembly Bench in Act 1; forklift, scanner, crates and raids follow in Act 2 | 2026-10-20 |
| Wave defense first, then the test range | Simple test lane with the weapon line, then wave defense | 2026-10-20 |
| CNC rework = first post-launch update | CNC rework + Crew before launch (Roadmap Phase H) | 2026-10-20 |
| Mk1 sidearm as the first gun | Mk1 rifle | 2026-10-20 |
| Field Unit colours (olive + graphite + orange) | Steel Town colours (charcoal, weathered steel, rust, cream + orange) | 2026-10-19 |
| "Modern and cartoony" HUD (chunky rounded icons, soft bubbles) | A+ "Stencil Plate" (square/cut corners, cream plates, octagon glyphs) | 2026-10-19 |
| Octagon controller glyphs | Round Xbox-style glyphs, one standard (G1) | 2026-11-07 |
| Merv = a salvaged drone / a broken-off piece of MERIDIAN | MERIDIAN's very first drone, reclaimed by the Wire Jockeys | 2026-10-19 |
| Player picks which faction to back first | Start with the Wire Jockeys; stay or switch at the end of Act 2; switching re-flashes Merv | 2026-10-19 |
| Art Direction & World: American industrial retro-futurism, farming-town Home District, Brownout late 2030s | Reverted — back to the Appalachian Kessler Valley look (campaign decisions kept) | 2026-10-19 |
| Gather with the Multitool at Scrap Piles; Lithium / Alumiscrap gathering | Buy everything at the Market | 2026-10-17 |
| Scrap → Refined Metal → CNC Machined Metal | Scrap → E-Forge → Metal Billet; Refined Metal parked | 2026-10-17 |
| Machines cost Scrap / Refined Metal + blueprint; starter = 2 blueprints or 8 Refined Metal | Blueprint only; starter 1000 Cells + 3 blueprints | 2026-10-15 → 10-17 |
| Machine = load a deck and wait on a timer | Hands-on 3D machines; timers only for process machines | 2026-10-17 |
| PvE and PvP as future pillars; then PvP "dropped as a focus" | No PvP; PvE wave defense + range | 2026-10-17 → 10-18 |
| Contracts as the first direction for new players | Popup tutorial first, contracts after | 2026-10-18 |
| Popup tutorial; Merv introduced later | Merv leads the tutorial from the start (popup steps kept underneath) | 2026-10-19 |
| Roster: … → Assembly Bench → printers later | Forklift chain → FDM Printer → Assembly Bench; launch with 9 machines | 2026-10-19 |
| Save menu: press twice / hold to delete | Big red CONFIRM box for Delete only | 2026-10-19 |
| UI designed in Figma | Claude Design canvas | 2026-10-14 |
| Contract tracker card on the right side, up to 3; Contracts + Shop side-bar buttons | One tracked contract upper right; contracts in the Terminal; Shop in the settings menu | 2026-10-18 |
| Electricity screen location open | HUD, top-center multi-bar | 2026-10-18 |
| Wave defense solo first, co-op later (proposal) | Multiplayer co-op | 2026-10-18 |
| Some machines only in matching rooms (proposal) | Machines anywhere; specialized + empty rooms | 2026-10-18 |
| Forklift fixed with Bench Mill parts on the Assembly Bench (proposal) | One machine per repair step; glowing snap assembly | 2026-10-18 |
| Machine order: Bench Mill → Assembly Bench → Drill Press → Finish Booth → Lathe | Forklift chain brings Drill Press and Lathe in early (before the Assembly Bench) | 2026-10-18 |
| Studio Script Sync loads scripts; merge commits | Rojo 7.7.1 loads scripts (escape hatch: tag `pre-rojo`); squash merges | 2026-10-18 |
| Luke never runs git → Luke commits/pushes himself | Claude pushes feature branches; Luke tests and merges | 2026-10-13 → 10-15 |
| Feature branch per task, never `main` | No branches; commit to `main`, roll back with git if needed | 2026-10-20 |
| Claude chat + Studio connection; vault only at milestones; Rojo files kept | Claude Code (desktop + phone) edits the repo; Script Sync loads it; every commit logs to the vault Changelog; one `CLAUDE.md`; Rojo files removed | 2026-10-21 |
| 3+ Machined Metal tiers; resources stack 10 | One Metal Billet; stack 4 | 2026-10-14/15 |
| Contract card upper right, not the corner; wide "8 / 15 kW" power meter | Contract card in the corner (hideable); compact vertical gauge with free kW | 2026-10-20 |
| Vault updated at milestones only | Vault updated with every change | 2026-10-21 |
| Order board | Terminal Mail | 2026-10-14 |
| Robux shop: cosmetics only, never sell quality, stats or rarity, no paying to skip machining (proposals) | No Cells for Robux; Robux buys blueprints, components, part kits, machine-time reducers, automation upgrades and more | 2026-12-16 |
| Act 1: First Cut → **Rotor Mount** (repairs Merv) → Mk1 Receiver | Rotor Mount contract and drawing T-02 cut; delivering First Cut repairs Merv; Mk1 Receiver follows First Cut. Ids kept as retired (Luke) | 2026-12-19 |
| Gun sounds: built-in placeholders, or pick from the Roblox free library | Gun sounds are our own, synthesised by `assets/sounds/build_gun_sounds.py` (like the mill sounds); Luke uploads them and the ids go in `Sounds.luau` | 2026-12-18 |

Related: [[AI & Game Workspace/Game Design/Game Direction]] · [[AI & Game Workspace/Game Design/Roadmap]]
- 2026-12-19 — Custom parts keep player-cut silhouettes but use fixed part envelopes and one shared scale (R22), finished edges (R26) and fixed hardware on top (R29); the Bench becomes an in-world seat with physical parts (R27); detached waste drops off at the Mill (R23); no orange tolerance outline. Why: Luke's first rework clip showed wrong proportions and a bench / mill mismatch. Refs: [[AI & Game Workspace/References/Style Refs 2026-12-19]].
- 2026-12-19 — Colour rules for Phase 5: safety orange only on usable things, walls kept quiet, rarity colours never used in the map, per-zone colour script (dim before power, warmer after). Ambient life runs client-side only, near the camera. Why: Luke's Pixar colour / living-map research request. Page: [[AI & Game Workspace/AI Research & Training/Colour, Ambience & Living Map (2026-12)]].
- 2026-12-20 — Shed fixes from Luke's Studio test: the roof stays on inside (fades only in build mode, and now casts shadow); the garage door rolls up inside the front wall, clear of the whole opening; warm hanging shop lamps (+ a work spot over the back row) added early on Luke's say-so; walls and roof Metal instead of rusty CorrodedMetal; starter machines spaced one cell apart (Lathe on the right wall, Terminal on the left), old packed saves moved once; Bench Mill `modelYaw` 180 → 0 so its operator side and hands-on camera face the room. Why: Luke — "door, views, texture, roof should be there, lights, mill backwards, machines too close".
- 2026-12-20 — After Luke's second test: the ladder's Roblox truss is invisible (climb only, two side by side for an easier grab) behind a rails-and-rungs ladder; the roof power box moves against the +Z railing (`BOX_DZ` = 4); machine prompts work only from inside your own garage walls; you spawn facing out the door toward the range; Merv's trail follows a walked path (out the door, round the shed); the Blender lamps get real lights and the code lamp shapes are dropped when the Blender shell is in; bench counter 10% smaller. Interior art pass → R31, Merv popup timing → R32. Why: Luke's playtest notes.
- 2026-12-20 — Two standing rules (in the game repo's `CLAUDE.md`): (1) every suggestion gets a design check first — core loop, first-minute fun, the five Pillars, the current phase; if it hurts the game or costs a lot for little fun, Claude says so with a simpler version and Luke decides; (2) props are sourced or generated then cleaned up, scripted modelling only for structure, a reference board before each area, Claude checks renders first. Why: Luke — keep the game coherent, simple and fun; modelling took too many tries. Page: [[AI & Game Workspace/AI Research & Training/Asset Generation Workflow]].
