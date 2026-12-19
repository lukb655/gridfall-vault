---
title: Changelog
tags: [status, log]
aliases: [Change log, Game changes]
---

# Changelog

Every commit to the game repo adds a line here automatically (newest first): date, commit, what changed. Plan: [[AI & Game Workspace/Game Design/Roadmap]] · what's tested: [[AI & Game Workspace/Game Design/Project Status]].

<!-- log -->
- 2026-12-19 `620baef` Quieter guns and new controller buttons: no casing sound, crouch on B, D-pad Down tap for fire mode and hold to inspect, hotbar on bumpers only
- 2026-12-18 `788bf0c` Add slide, smoother crouch and sprint, flip-over inspect and idle fidgets (R11)
- 2026-12-18 `8e73061` Rifle now plays our own uploaded sounds (shot, reload, bolt, dry click, jam, casing, hit tick)
- 2026-12-18 `659820f` Mag out, mag in and bolt sounds rebuilt to match measured real AR-15 recordings (no boomy low end, short bright multi-click actions)
- 2026-12-18 `add2f7d` Our own rifle sounds: synth script and 9 clips (shot crack and thump, mag out and in, bolt, dry click, jam, casing, hit tick), wired to new sound slots
- 2026-12-18 `fd5eefc` Gun bob is now visible when walking and sprinting (bigger bob plus a small rock and roll)
- 2026-12-18 `8533ad3` Gun feel: spring bob/sway/tilt, recoil kick with recovery, one-press animated reload, jams on worn guns, shot sounds, casings, hit tick
- 2026-12-18 `61e2cfe` Leaving a machine view now faces you forward instead of at the floor
- 2026-12-18 `ef027aa` First person always: camera lock, gloved viewmodel with held gun copy, wall-clip push-back
- 2026-12-18 `ed73da8` New garage also starts with the Terminal placed, plus a one-time tip that machines can be moved any time
- 2026-12-18 `77d13b7` New garage starts with Mill, Lathe and Bench placed; new saves no longer get Generator/E-Forge blueprints
- 2026-12-18 `1ecac81` Mill receiver drawing now cuts the drilled receiver, Round Stock sold at the Terminal, new saves get a starter stock, grip and magazine
- 2026-12-18 `544b6e8` Update UI style rule to the new clean dark + orange look
- 2026-12-18 `02de584` Bench Mill picker lets you choose a plastic or wood blank; dev robots for custom stock and grip; Fast/Extended magazines work in dev repair
- 2026-12-18 `3eeb02c` Add Custom Stock and Grip drawings, plastic and wood blanks, Fast and Extended magazines, and a Custom Work contract
- 2026-12-18 `b1fdda2` Rifle weight now changes recoil and handling in play; work orders can require a weight class
- 2026-12-18 `0fe421a` Lathe: custom barrel drawing T-06 with minimum and maximum radius, saved radii and cylinder model
- 2026-12-18 `c6ba85b` Custom-cut receivers: block model, 80-block fallback, weight on stat card, orange band line, T-05 speed scaling
- 2026-12-18 `bc3c2f9` Custom Receiver drawing T-05: band cells count in Finish, finished parts save their shape and weight, drilling keeps them
- 2026-12-18 `0831ef9` Add PartShape rules for custom-cut parts: save format, island drop, weight, block merging
- 2026-12-18 `245d2af` Add Analytics module: onboarding funnel, economy and part/rifle events (live servers only)
- 2026-12-17 `ae65031` New players get Merv's opening: rifle in hotbar slot 1, shoot 3 bottles then the steel plate, "build one better", and rifle stat cards show "beat this: Common" (O3)
- 2026-12-17 `b8efa86` Add Merv's Loaner: a beat-up Common Mk1 rifle with 2 magazines of rounds, given once to new saves and never sellable, deliverable or repairable (O2)
- 2026-12-17 `0f8de42` Machines show their name and status floating above them again with proximity prompts (Open, Chips, Hold to Refuel, Log in, Fix fault), and the look-at prompts and outlines are removed (RW9)
- 2026-12-16 `761f9e7` Generators always run while they have gas: Start / Stop is removed, and old stopped saves resume running with their gas intact (RW8)
- 2026-12-16 `aee3f02` Add subagent crew (scripter, tester, vault-keeper) and /chunk command
- 2026-12-16 `014af10` Rifle fires in third person: drawing it keeps the camera over the right shoulder with the character facing the camera and the mouse locked to the dot, hip shots fly from the muzzle to the point under the dot, and aiming or inspecting still switches to first-person sights
- 2026-12-16 `23fa920` Sprint and crouch work with nothing in hand: a new Movement controller owns Shift / L3 sprint and C / R3 crouch everywhere outside menus and machine views; the rifle still lowers while sprinting and steadies when crouched
- 2026-12-16 `41ac5f5` RW4: the proof run is gone - no proof stand or prompt at the proving yard, work orders pay by rarity only (no proof bonus in Mail or on delivery), and the proof rules and tuning are removed; old proof stamps stay saved but are ignored
- 2026-12-16 `0027099` Assembly Bench controls: A opens a part's bar, bumpers or the stick choose, A attaches (TAKE OFF is the first card when a part is on); the highlight stays put while the bar is open; X is only for finishing - hold it for a second like the mill
- 2026-12-16 `fb00257` Assembly Bench: tab-style highlight instead of a cursor (A selects, bumpers choose a part, X attaches; X on a fitted part takes it off), parts go onto the rifle being built and wipe their chalk outline, and the dashed lines are gone
- 2026-12-16 `26a38be` Rifles now have five parts: the Fire-Control Module is retired (the receiver does its job, old ones sell back for 150), every receiver has a fixed trigger and guard, the bench's chalk rifle is a spread-out parts diagram that fits any part shape, and attaching to a filled spot swaps the part
- 2026-12-16 `e39ec7c` Assembly Bench view redone as a chalk board: the camera looks straight down at the bench, the rifle outline, buttons and part cards are drawn in chalk on the bench top, and a free cursor lights up whatever it is over; repair uses the same board (no 3D cradle)
- 2026-12-16 `5cd5bd4` RW2: the Assembly Bench is now a parts form - it opens on ASSEMBLE / REPAIR cards; ASSEMBLE shows a flat rifle drawing with six spots, pick a spot, pick a part, Attach (or Detach), then Assemble Rifle; repair uses the same drawing coloured by wear until RW3; the slide-and-snap code is gone
- 2026-12-15 `acfe494` RW1: rifles no longer get an assembly score - parts attach in any order with no snapping, and a rifle's rarity and stats come from its machined parts alone; the stat card hides old proof stamps
- 2026-12-15 `4508636` F8c: the Assembly Bench has a REPAIR card - pick a rifle, see a wear bar over each part (worst one pulses), hold A to pull a worn part off and snap a fresh one on to swap it (receiver too)
- 2026-12-15 `8da7f63` F8a + F8b: Rifle Rounds in the Market (box of 20 for 20 Cells) and reloads now use them; the Assembly Bench server can repair a rifle by swapping any worn part, receiver included (Dev robot to try it; the bench view is F8c)
- 2026-12-15 `658d44f` F7 proof run: hold E / Y at the proof stand with a full magazine, fire it at the plate, and the score is stamped on the rifle (PROOF row on the stat card); stamped rifles earn up to +25 % on work orders
- 2026-11-16 `69c5e23` Y1: proving yard grey-box in the map centre - lane, proof plate, bottles, signs and pop-up targets that react to hits
- 2026-11-16 `cdd913d` Lean works like Rainbow Six Siege: LB / RB (Q / E) lean only while aiming, pressing again stands you up, and the lean stays after you lower the sights
- 2026-11-16 `6704b4a` F5e handling: with the rifle out you can sprint (rifle lowers, no firing), crouch for a steadier aim, lean left and right to peek, and hold T to inspect the rifle
- 2026-11-16 `f90840b` F5d staged reload: reloading is now magazine out, magazine in, bolt; stopping part-way keeps the step you reached, and reloading before the rifle runs dry skips the bolt
- 2026-11-16 `1658794` F5c bullets fly: each shot is now a fast bullet with travel time and a little drop, flown by the server and drawn as a faint streak instead of the instant yellow line
- 2026-11-16 `82c0399` F5b first person: drawing the rifle goes first person with the rifle in view, hold right mouse / LT to aim for a tighter shot, shots kick the view and aiming sways; weapon feel design session recorded (flying bullets, staged reload, handling)
- 2026-11-16 `78e1a11` Hotbar: controller RB / LB switch to the next / previous item, and the hotbar stays on screen in the backpack where clicking a slot takes the item off
- 2026-11-16 `1fe6db3` F5a the rifle fires: hold the trigger to shoot, R reloads, V switches AUTO / SEMI, with a rounds plate and crosshair; the server checks every shot and decides where it lands (aiming and recoil come in F5b)
- 2026-11-16 `00a9695` F4a hotbar: four slots at the bottom of the screen, a To hotbar button in the backpack, and the Mk1 rifle you built appears in your hand (it does not fire yet)
- 2026-11-15 `5f9d36c` F3 weapon rules: rifle stats now turn into spread, recoil, wear, jams and a proof score (rules and tests only, nothing in game yet)
- 2026-11-13 `c270794` Mail lists work orders under the story contract with who is asking, what to bring, the quality bar and the pay, plus DELIVER and DECLINE buttons; a new order arrives after either, and the Terminal's mail count includes orders (E3)
- 2026-11-13 `f14535a` Work orders: a data table of repeatable orders (Orders.luau) and pure rules that roll them, keep up to 3 open beside the story contract, pay through the contract deliver code and replace one when it is delivered or declined; saved on the slot, older saves load with an empty board (E2)
- 2026-11-13 `8871e97` Market Sell lists one row per rarity you hold for parts and rifles, each at its own price, and selling takes that rarity so you choose which ones go; Mail-only blueprints, chips and print files are no longer listed in the Market
- 2026-11-13 `841a081` Quality pays: selling pays each part its own rarity's price and a contract pays its listed Cells at the bar plus the rarity multiplier for parts over it, with the bonus in the receipt, message and Mail view; fixed-rarity materials always pay the listed price (E1)
- 2026-11-13 `840c8ac` Fix the vault Changelog hook for commits made from a Claude worktree: find the vault next to the main checkout, drop git's inherited env so the vault commit can't land in the game branch, and never run inside itself
- 2026-11-13 `84f1914` Mk1 Rifle gets its own Weapons item type and a 1200 sell price, the Fire-Control Module is sold in the Market for 150, and Rosie's "Hold the Line" contract (deliver 1 Mk1 Rifle for 2000 Cells, with Merv's line) closes Act 1 (D7d)
- 2026-11-13 `9419e7f` Fix the Assembly Bench finish reveal crash (the rifle model's move call), the Furnace screen refresh error (part name label) and the Terminal Market category highlight error
- 2026-11-13 `74e8cc2` Assembly Bench fixes: camera orbits freely round the bench, LB/RB turn and LT/RT tilt the held part, glowing snap points with a line from the part to its slot, hold X to finish, your character hides while you work, finish reveal no longer crashes and shows the rifle is in your backpack
- 2026-11-13 `e1fd10e` Assembly Bench view: fixed camera, tray cards, pick up / slide / turn / snap against a glowing ghost with a live fit preview, hold to pull a part off, pause menu, finish reveal with the rifle's stat card; every part model from PartModel.build; trays now on the right sides (D7c-2)
- 2026-11-12 `f9f2ddc` Assembly Bench: place it from its blueprint, plain code-built bench, server snaps six parts into one Mk1 Rifle that saves its parts, fits, stats and score; Dev kits for the parts and a bench robot (D7c-1). Vault: every open test plan passed 2026-11-12 (D5d, LA2b, LA2c, chip boxes, LA3b, D7b check)
- 2026-11-12 `6ce6c79` Assembly rules: six slots, receiver first, snap tolerance to fit and assembly score, rifle rarity and five stats from the parts, repair-by-swap rescoring, history steps get a kind (D7b)
- 2026-11-12 `8540746` R0: CLAUDE.md matches the Roadmap (round Xbox glyphs, Phase 5 restyles, Core Loop page, Needs + Parking lot rules); vault: printer re-test passed 2026-11-12, D6c/D6d Studio-tested, printer look parked
- 2026-11-08 `d1092cc` Printer fixes: slicer buttons can't freeze after a server error, NO POWER warning on the panel, lights keep updating when power goes off, orientation now tips the part up instead of spinning it flat
- 2026-11-08 `d1f6fa0` Printer parts: buy Nylon Filament, print Mk1 Magazines, Grips and Stocks from Print Files, Barrel Run pays the printer + files, new contract Printed Furniture pays the Assembly Bench blueprint (D6d)
- 2026-11-08 `111d80a` FDM Printer slicer panel: 3D bed preview you can orbit, orientation / infill / speed sliders with hints, time + risk + best score, print controls and a fault warning with countdown (D6c-2)
- 2026-11-08 `33168a9` Chips row in the hands-on pause menu: swap a machine's chip mid-cut, B goes straight back to the cut (LA3b)
- 2026-11-08 `2350500` Bigger chip box on every chip machine: card slot on top, screen showing a rarity-coloured floppy with the chip's feature icon; Bench Mill's moved to its front
- 2026-11-08 `628f8e6` Look-at prompts on the Bench Mill, Drill Press, Lathe and Terminal, with front chip boxes and name stencils (LA3a)
- 2026-11-08 `d98a928` Generator Start / Stop on its control panel: stopping keeps the gas, machines lose power, Start resumes (LA2c)
- 2026-11-08 `c894125` Refuel by aiming at the Generator's whole gas tank, not just the cap
- 2026-11-08 `e26ed71` Look-at prompts on the E-Forge and Generator: control strip, chip box and fuel cap, with name decals (LA2b)
- 2026-11-08 `1fc4b6c` Chips prompt is a plain press, no hold
- 2026-11-08 `93cde4a` Look-at prompts on the FDM Printer: aim at the screen, drawer or print head for one prompt (LA2a)
- 2026-11-08 `0cf9a25` Printer: hide the Fix fault prompt unless a print actually has a fault
- 2026-11-08 `e9363d6` Printer monitor: big round status light top-left, power light turns off with no power
- 2026-11-08 `93839ad` Printer monitor now faces the player and has a green power light and status icon
- 2026-11-08 `3be4d25` FDM Printer machine: placeable printer with code-built model, growing print on the bed, print start/pause/resume/fix-fault on the server
- 2026-11-08 `db754bb` Printer print rules: settings decide print time, quality and fault risk; prints can pause, cancel and fail
- 2026-11-08 `16ad682` Barrel Run contract: Round Stock now pays the Lathe blueprint (claimable in Mail for earlier saves), deliver a Mk1 Barrel for 450 Cells, barrel sells for 220
- 2026-11-08 `5a171f7` Lathe tool easier to see: bigger light-gold insert with a bright edge and outline on a near-black holder
- 2026-11-08 `61d2870` Machine views share one top stat row (overcuts, surface finish, each machine's own tiles); lathe tool touches the metal when it cuts, finer stick control, thicker guide line that previews the cut
- 2026-11-07 `189a6ae` Lathe 3D view: spinning sliced bar, profile line, carriage and cross slide on the stick, chatter rings, finish reveal (D5c-2)
- 2026-11-07 `ac15843` Add the Lathe machine, its code-built model and the server session (D5c-1)
- 2026-11-07 `9866ed5` Add the Lathe turn engine and the T-04 Mk1 Barrel drawing (D5b)
- 2026-11-07 `6cc1d87` Inventory opens from a new backpack tile on the top bar next to the settings gear; the side Inventory button is gone
- 2026-11-07 `308300e` Terminal, Inventory, start screen, settings, info and tutorial buttons use the glossy button kit; the last text control hints are drawn as controller glyphs
- 2026-11-07 `541e9a1` One glossy button kit for every machine panel: shine, bevel, hover / press / selected looks and the controller glyph on the left (E-Forge, Chips, Drill Press, Bench Mill)
- 2026-11-07 `419e2cd` Metal Billet and Round Stock show their new icons
- 2026-11-07 `47b9a99` One controller glyph standard: round Xbox-style A/B/X/Y, D-pad cross and pills drawn by ControlTip on every screen; new Billet and Round Stock icons
- 2026-11-07 `3cd9ebd` E-Forge panel gets an output picker with locked outputs, a chip slot row with a Chips button, and x2 count badges
- 2026-11-07 `2906df7` Merv's tutorial card pops up in the centre, bigger; A or Select dismisses it and the step waits on the contract card until done
- 2026-11-07 `1db84ba` Chips get their own Upgrade Chips letter (no longer the Drill Press reward); Mail is full screen with Inbox / Old Mail tabs, bigger text and buttons that stay on screen
- 2026-11-07 `9ccf4f4` E-Forge makes Round Stock with the new Round Die Chip; Drill Press contract pays the chip (old saves claim it in Mail); new Round Stock contract
- 2026-11-07 `c142b0b` Market: drop the For my machines button and Scrap Metal x4, hide locked categories, pin Materials and Blueprints on top
- 2026-11-07 `100a398` Rebuild the Terminal Market: categories, item list, details with 3D view, lock reasons, filter and buy quantity
- 2026-11-03 `f04fe85` Give every machine one upgrade-chip slot with a Chips panel to put chips in and take them out
- 2026-11-03 `2432483` Give every item and machine drawing an item type, plus the Market category list
- 2026-11-03 `6438476` Backpack stat cards: hand-made parts show each machine step with its score, rarity change and rarity added (D2a2)
- 2026-11-03 `cebb3f4` Drilling can raise a part's rarity by at most 2 ranks (a Common blank drills to Rare at best)
- 2026-11-03 `282afa8` Hand-made parts now keep a saved log of each machine step (score, rarity, rarity gained) for the coming stat cards (D2a1)
- 2026-11-03 `1541f50` Bench Mill's FRONT marker now sits on its operator side while placing (follows the model's turn)
- 2026-11-03 `77d6bc6` New machines turn to face you while placing, with an orange FRONT stripe and floor arrow showing the front (D1g)
- 2026-11-03 `f6daf97` New save slots show their own Cells: the HUD now follows the new slot's balance instead of freezing on the last slot's (D1f)
- 2026-11-03 `6000f5f` Drill Press chain checked done (D1d, D1e): add a test that keeps the CNC hidden; log playtest bugs in the Roadmap
- 2026-10-22 `ff8d25d` Drill Press runs a real scored job: pick T-03, drill the marked holes with a depth stop, hold Finish for the Bench Mill's reveal (Drilled Mk1 Receiver or Scrapped Part)
- 2026-10-22 `cb092b9` Apply approved launch plan (GRIDFALL: WEAPONSMITH): opt-in PvP rule, Phase 1 spec pointers, UI styling in Phase 4
- 2026-10-22 `d8a4766` Drill Press: Blender model script, DrillRig turns about machine axes
- 2026-10-22 `061a8b2` No build menu: place machines from their blueprints in the Inventory; Reorganize Shop moves or removes them and gives the blueprint back; the Terminal gets its own blueprint; CNC locked until automation
- 2026-10-22 `1e5b255` Build menu shows only Terminal, E-Forge, Generator and Bench Mill; CNC blueprint off the Market until automation
- 2026-10-21 `886a7aa` Audit: chunked Roadmap workflow in CLAUDE.md, tools/test.sh for offline tests, sync skips Luke-only boxes
- 2026-10-21 `95ec8e2` Cleanup: build menu shows only real machines, CNC preview teases first-gun parts, remove InventoryDebug + stray Untitled.blend, fix stale file names in comments
- 2026-10-21 `f3d7027` Restore Luke's last HUD pass that missed main: compact power gauge, drawn D-pad tips, contract card top-right + setting, HudKit layout fix
- 2026-10-21 `8b72d3b` Drill Press 3D view preview: code-built model, vise, quill feed and holes
- 2026-10-21 `d516054` CLAUDE.md: design-only sessions commit the vault directly
- 2026-10-21 `5fa2b03` Lean Claude Code setup: one short CLAUDE.md, Script Sync only, auto vault log

## Before 2026-10-21 (moved from the game repo's `docs/CHANGES.md`)
### 2026-10-20
- **Workflow** (`feat/back-to-script-sync`): back to editing in Studio with Script Sync; `CLAUDE.md` rewritten (one task per chat, one screenshot per UI change, Luke commits). Rojo files left in place, unused; tag `last-rojo` = last Rojo `main`. LocalScripts move from `.client.luau` to Script Sync's `.local.luau` when Luke re-links the folders.
- **C2** A+ restyle (`feat/hud-refresh`, not merged): `Theme` A+ tokens (`PANEL`/`PLATE`/`GLYPH`/`MERV`/`TRACK`, `HUD_FONT` Oswald Bold, `SPRITES` ids TBD), `RADIUS`/`RADIUS_PANEL` = 0 (all screens go square). New `HudKit` (panel/plate/stripes/glyph; square fallback until sprites are uploaded). Restyled `SideBar`, `HudBar` (+ Cells from `leaderstats`), `ContractTracker`, `ControlTip`, Merv's tutorial card (moved to bottom centre per the locked HUD layout), `MillUiKit` badges. No server or save changes.
- **Docs** (`docs/agent-docs`): `GSD.md` archived; this file started; `STATUS.md` rewritten; `CLAUDE.md` read order and cost rules; A+ UI reference + sprites in `assets/ui/`.
- **B5** smaller plot (PR #18): plot 16 × 16 cells (64 studs), ring radius 160; `BuildRules.fitToPlot` moves out-of-bounds machines from old saves to the first free spot on load (never deletes).
- **B4** player menu tabs (PR #17): `StatsRules` + `data.stats`; `Data/HowTo`; settings one set per player in the slots binder (`Data/Settings`, `Shared/SettingsRules`, `Client/Settings`).
- **B3.2** Act 1 story contracts (PR #16): First Cut → Rotor Mount (T-02, item `RotorMount`, `MervRepaired` attribute) → Mk1 Receiver; intro contract ids retired; CNC Mk1 recipe unlocks with Act 1 "Mk1 Receiver".

### 2026-10-19
- **Palette Steel Town** (PR #15): `Theme.luau` + hard-coded colour copies + Blender palette.
- **B3.1** Merv runs the tutorial (PR #13), Merv build script (PR #14): `Client/Merv`, `Client/MervRig`, `Data/Merv`; `ServerStorage.Models.Merv` copied to `ReplicatedStorage.ClientModels`.
- **B3** tutorial (PR #12): `Data/Tutorial`, `TutorialRules`, `TutorialService`, `Client/TutorialController`.
- **B2** save slots (PR #11): DataStore `GridfallSlots_v1`; old `GridfallPlayer_v1` only read (backup).
- **B1** loading + start screen (PR #10).
