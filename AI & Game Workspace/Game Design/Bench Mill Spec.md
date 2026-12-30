# Bench Mill Spec

Written 2026-10-17 (Claude) for task 1 of the hands-on direction ([[AI & Game Workspace/Game Design/Game Direction]]). Design only, no code. Built on game `main` = `2737b73`. Revised the same night after Luke's answers: **the machine is a 3D close-up, not a flat screen.**

> [!success] Status: LOCKED (direction) — numbers TBD
> Luke 2026-10-17: 3D interactive view (RoPair-style workbench feel, nothing like the Terminal); **limited camera angles, very simple controls**, easy to understand and hard to get lost in; **right stick = rotation**, LB / RB stay free for other binds; **benchtop mill shaped like a regular mill, styled futuristic**. Feeds, scores, bands and times are starting values for playtests.

**Mockup:** Claude Design canvas *GRIDFALL Terminal Mockups*, bottom row — "Bench Mill — 3D machining view (gamepad)" and "Bench Mill — finish reveal". They're drawn illustrations of the in-game camera; the real look comes from the Blender models (section 6).

> [!abstract] One line
> The billet sits on a magnetic chuck, painted blue with the part outline scratched into it. You steer the spinning cutter and mill away everything that isn't the part. Stay off the line, don't rush, and at the end the part is all that's left. How clean you cut decides the rarity.

---

## 1. What you see (3D)

### The machine view
- Walk up and **Operate** → the character locks in place and the camera moves to a close **3/4 view of the chuck**, about 55° down.
- **The camera rides with the table.** On a real mill the table moves under a fixed spindle. Here the billet stays still on screen and the head appears to glide over it. ELI5: you're sitting on the table looking at your part, so the part never runs away from you.
- **Limited look (right stick):** yaw ±35°, pitch 35°–75° from the default view, no zoom. It stays where you leave it; **R3 snaps back** to the default. You can never lose the part.
- Behind the billet, the futuristic bench mill: handwheels turn, table and saddle slide, spindle spins, chips fly. Only a thin HUD sits on top (section 2).

### The billet
- A real 3D block on a **magnetic chuck** (a glowing plate that holds it from below — a vise would have nothing left to grip once the block is cleared): **3.2 × 2.0 studs, 0.6 thick** (0.1 stud per grid cell, see below).
- **Blue layout dye** on top with the **part outline scribed in bright white**. That's how machinists mark up stock: paint it, scratch the lines, cut to them.
- Cutting removes the dye: **clean cuts show bright, smooth metal walls**; **rough cuts show dull, ragged walls**; **overcuts glow red** where the cutter bit into the part.
- One pass = **through-cut** for now, and **the whole block outside the part is cleared**. At Finish the **part lifts off the chuck** (the reveal; since 2026-12-23 a custom drawing shows the real part here, not the billet), turns slowly, lit from below in its rarity colour.
- Later depth levels (no code now): each level is a third of the thickness (0.2 studs), so steps, pockets and slots show as real ledges.

### Under the hood it's still graph paper
The 3D block is just a picture of a grid the server owns:
- **32 × 20 cells**, each storing a **depth 0–3** (today 0 or 1). Same grid for scoring, saving and validation.
- **Template grid** (per drawing): `#` part (must stay), `1`–`3` cut to that depth, `.` spare stock (cutting it is free).
- The **cutter is round, 3 cells across** (radius 1.5), position continuous, cuts every cell whose centre is inside it. It can travel up to 1.5 cells past the billet edge so the edges can be cleared.
- **Spindle off = tool raised** (moves fast, cuts nothing). **Spindle on = tool down** (cuts what it touches; turning it on over the part is an overcut).

ELI5: the server keeps score on graph paper; your screen shows a block of metal carved to match that paper.

### How the 3D block is built (for the code tasks)
- **EditableMesh** (Roblox lets a script build and reshape a mesh while the game runs). The client builds the billet mesh when a job starts: a top quad per cell at its height, plus walls wherever a neighbour is lower. Colours come from vertex colours: dye blue (uncut top), bright steel (clean wall/floor), dull steel (rough), red (overcut).
- When cells change, only those cells and their neighbours' walls are rebuilt, never the whole mesh.
- Budget: Roblox caps a mesh at **60k vertices / 20k triangles**; this billet needs a few thousand. Client memory is limited, so one EditableMesh per active job, destroyed on exit.
- **Must switch on** the mesh/image API in **Experience Settings › Security** (Luke, once, in Studio) or it fails in the published game.
- **Fallback** if EditableMesh misbehaves: one small Part per cell, removed as it's cut (640 parts; fine for one billet on screen).
- The scribed lines are thin Parts / Beams laid on top of the billet, hidden as the cells under them go.
- Chips: ParticleEmitter at the cutter, more and bigger when rough. Sounds: spindle hum, cutting whine, chatter when rough, a clunk on an overcut.

---

## 2. Controls (simple on purpose)

### Feed (cells per second)
| Mode | Speed | Notes |
|---|---|---|
| Rapid (spindle off) | up to **10** | tool raised |
| Cutting | up to **8** | stick push = speed |
| **Clean** | **≤ 5** | cells cut at or under this are clean |
| Fine feed (hold) | caps at **2.5** | full stick = slow and clean; corners and the line |

Faster than 5 while cutting = **rough** cells (chatter sound, stronger rumble). ELI5: push a saw too hard and the cut gets ragged.

Stick directions always match the billet as seen from the default view (up = away from you), even while you look around, so moving never feels backwards.

### Gamepad (first)
| Input | Action |
|---|---|
| Left stick | Move the cutter |
| **RT hold** | Spindle on / cut (0.3 s spin-up, the quill dips) |
| LT hold | Fine feed |
| Right stick | Look around (limited) |
| R3 | Reset view |
| D-pad | Nudge 1 cell per press |
| **X hold 1 s** | Finish |
| B | Pause: Resume / Finish / Abandon |
| LB / RB | Free. Reserved for depth step when depth exists |

Haptics: light rumble while cutting, stronger when rough, one sharp pulse on an overcut.

### Keyboard + mouse
| Input | Action |
|---|---|
| WASD | Move at clean speed (4.5) |
| + Shift / + Ctrl | Fast (8, rough) / fine (2.5) |
| Arrow keys | Nudge 1 cell |
| Space or left mouse hold | Cut |
| Right mouse drag | Look (same limits) · **R** resets |
| F hold 1 s | Finish |
| Esc / Backspace | Pause |

### Touch
- Left half: floating thumbstick. Bottom right: big **CUT** hold button (96 px) with **FINE** above it (64 px).
- Drag anywhere else = look (same limits); double-tap = reset view.
- Top right: PAUSE (Finish lives in the pause menu, hold to confirm). Taps ≥ 44 px.

### The HUD (thin, never a panel)
- Top left: **BENCH MILL · MK1 RECEIVER · T-01**. Top right: power lamp + kW, timer vs par.
- Bottom left: **overcut pips** (x / 10) and **cleared %**. Bottom centre: **feed bar** (green clean / amber rough). Bottom right: **On pace: RARE**.
- One line of button prompts along the bottom.

### Flow at the machine
1. Walk up → **Operate** (hold X / E / tap).
2. Pick a drawing: a small card row over the machine (drawings you own, locked ones with a lock icon), with "Needs 1 Metal Billet" and the power state. ◀ ▶ (D-pad / A-D / tap) to pick, A to load.
3. Server takes the billet → it drops onto the chuck, the chuck lights up (magnet on) → cut.
4. Finish → **reveal** → **A Cut Another** or **B Done**.

### Power
- **5 kW only while the spindle runs** (TBD). No power: spindle won't start, lamp red.
- Generator runs dry mid-cut: spindle stops, cut is kept, timer pauses, refuel and carry on.

### Preview: Assembly Bench controls (designed properly in Roadmap D4a — [[AI & Game Workspace/Game Design/First Gun Spec]])
Same camera rules (limited, R3 reset). The difference: on the bench the **right stick rotates the held part or the assembly around 3 axes** — stick left/right = yaw, up/down = pitch, **hold LT + stick left/right = roll**; it softly snaps to 15° steps when you let go so parts line up. Left stick moves a hand cursor, A grabs/places, LB / RB stay free (e.g. cycle the parts tray).

---

## 3. Scoring → rarity → Scrapped Part

### Live counters (HUD)
- **Cut zone cleared** — required cells reached their target depth / all required cells.
- **Overcuts** — part cells cut, counted once each. Pips out of the drawing's limit.
- **Finish** — clean cells / all required cells cut.
- **Feed** — current speed + clean / rough.
- **Timer** vs **par**.
- **On pace for** — the rarity you'd get if you kept this quality and finished.

### When a cut becomes a Scrapped Part
| Trigger | Result |
|---|---|
| Overcuts reach the drawing's limit (**Mk1: 10**) | **Ruined immediately**: spindle stops, the part cracks/dulls red, "PART RUINED". Warning at 7 (amber pips + beep). |
| Finish pressed with **< 90 %** of the cut zone cleared | Scrapped. The Finish prompt warns first: "Part incomplete — finishing now scraps it." |
| Abandon (pause menu) | Nothing cut yet: the metal comes back. Once any is off: Scrapped. |
| Player leaves the game mid-cut | Scrapped (granted before the save on leave). Stops "rage-quit to re-roll". |

Scrapped = the billet is gone, **+1 Scrapped Part** (id `ScrappedPart`, Material, Common, stacks 3 in the main backpack slots, sells for a little; the Recycler later turns it back into Scrap Metal). One shared item for every failed part (locked).

### Quality score (0–100) for a finished part
| Part | Points | Formula |
|---|---|---|
| Accuracy | **40** | `(cleared − 0.90) / 0.10`, clamped 0–1. Below 90 % is scrapped, so 90 % = 0 pts, 100 % = 40. |
| Overcuts | **25** | `1 − overcuts / limit` |
| Finish | **25** | clean cells / required cells cut |
| Time | **10** | full at or under par; falls to 0 at 2 × par. A bonus, never a penalty below 0. |

### Rarity bands
| Rarity | Score | Extra rule |
|---|---|---|
| Common | 0–49 | |
| Uncommon | 50–69 | |
| Rare | 70–84 | |
| Epic | 85–94 | |
| Legendary | 95–100 | **and zero overcuts** |

Sanity checks with the formula:
- New player: 95 % cleared, 6 overcuts, 50 % clean, slow → 20 + 10 + 12.5 + 0 = **42 Common**.
- Decent: 99 %, 2 overcuts, 80 % clean, a bit over par → 36 + 20 + 20 + 5 = **81 Rare**.
- The mockup's result card: 98.6 %, 4 overcuts, 81 %, 1:31 under the 2:00 par → 34 + 15 + 20 + 10 = **79 Rare**.
- Near perfect: 100 %, 0, 96 %, under par → 40 + 25 + 24 + 10 = **99 Legendary**.

### Server authority (for the code tasks)
- Client sends cutter samples (x, y, spindle) at **20 Hz**, batched **every 0.25 s**.
- Server rejects a batch if it holds more samples than the time since the last batch allows (+3 slack), or if any step is longer than `maxSpeed × 0.05 s × 1.25 + 0.25 cells`.
- Server sweeps the cutter circle between samples (steps of 0.25 cells), marks cells, and decides clean / rough from **its own** speed measurement.
- Finish, rarity and the Scrapped Part are computed only on the server's grid. The client's copy is just for smooth drawing.

### What rarity does (proposal, later tasks)
- Contracts already support `minRarity` ("deliver an Uncommon+ receiver").
- Market sell price multiplier by rarity: ×1 / ×1.5 / ×2.5 / ×4 / ×7 (TBD).
- Assembly later: a firearm's rarity comes from its parts plus how well it's assembled.

---

## 4. Drawing T-01 — Mk1 Receiver (fictional, abstract)

A blocky, made-up silhouette: a body, a raised top rail, a rear lower step, a front lower lug and one window through the middle. No real-world dimensions or features (safe-abstraction rule, [[AI & Game Workspace/Game Design/Game Direction]]).

```
     x: 0         1         2         3
        01234567890123456789012345678901
y 00    11111111111111111111111111111111
  01    11111111111111111111111111111111
  02    11111111111111111111111111111111
  03    11111111111111111111111111111111
  04    1111111###################111111
  05    1111111###################111111
  06    1111########################1111
  07    1111########################1111
  08    1111#######1111111##########1111
  09    1111#######1111111##########1111
  10    1111#######1111111##########1111
  11    1111########################1111
  12    1111########################1111
  13    1111######11111111#######1111111
  14    1111######11111111#######1111111
  15    111111111111111111#######1111111
  16    11111111111111111111111111111111
  17    11111111111111111111111111111111
  18    11111111111111111111111111111111
  19    11111111111111111111111111111111
```
`#` part (218 cells) · `1` cut away, 1 pass (422 cells: everything that isn't the part, window included).

**Clear the whole block** (Luke 2026-10-17): every cell that isn't the part gets milled away; there's no spare stock in T-01 (the `.` symbol stays in the format for later drawings). When you're done, the part is all that's left on the chuck.

Checked by script: **all 422 cells can be reached by the 3-cell cutter without touching the part**, as long as the cutter may travel up to **1.5 cells past the billet edge** (you feed in from outside the stock, like a real mill). So a perfect score is possible.

### Data shape (`Shared/Data/Templates.luau`, written in task 4)
```lua
Mk1Receiver = {
	id = "T01",                 -- drawing number shown on screen
	displayName = "Mk1 Receiver",
	output = "Mk1Receiver",     -- item id (exists)
	input = { itemId = "MachinedMetal", count = 1 }, -- Metal Billet
	machines = { "ManualMill" },-- machine tier gate (saved id; players see "Bench Mill"): which machines can cut it
	width = 32, height = 20,
	passes = 1,                 -- depth levels used (max 3)
	cutterRadius = 1.5,         -- cells
	overcutLimit = 10,
	minCleared = 0.90,
	par = 120,                  -- seconds (TBD; clearing the whole block)
	unlockedBy = nil,           -- starter drawing
	rows = {
		-- '#' part, '1'..'3' cut to depth, '.' spare (the grid above)
	},
},
```
Global tuning (feed speeds, score weights, bands) goes in one `MachiningConfig` table so playtests change numbers in one place.

---

## 5. Mockup

On the canvas, two artboards (1280 × 720, Field Unit colours and fonts — **retired look**; HUD text and plates now follow the A+ style in [[AI & Game Workspace/Game Design/UI & Screens]]), drawn as the in-game camera would see them:
- **3D machining view:** billet on the magnetic chuck, blue dye, white scribed outline, cleared areas with bright walls, a rough strip, two red overcuts on the rail corner, the cutter throwing chips in the window pocket; thin HUD (overcut pips, cleared %, feed bar, On pace: RARE, timer, power) and one prompt line.
- **Finish reveal:** the receiver lifting off the chuck with a blue (Rare) glow under it and a compact score card.

Not drawn: drawing picker, pause menu, touch overlay. They're small; worth a board before task 5 if wanted.

---

## 6. Blender model list

General rules:
- Roblox scale: 1 Blender unit = 1 stud (check the size in Roblox's 3D Importer).
- **Every moving part is its own object**, origin (pivot) on its axis of motion, at rest, scale/rotation applied.
- Names exactly as below (code finds parts by name). FBX per model.
- Look: **a regular benchtop mill silhouette, styled near-future** — chamfered armour panels, enclosed motor housing with vents, sealed bellows way covers, LED light strips and glowing index rings in safety orange, graphite + olive panels (Field Unit, as built; re-export in Steel Town colours pending). Grounded, not sci-fi chrome.
- Low-poly, flat-shaded; each mesh under ~4k tris, the whole mill under ~12k.

### Bench Mill (saved id `ManualMill`, display name "Bench Mill" — working name TBD)
On its own steel bench / cabinet so it reads at plot scale. Footprint **2 × 1 cells (8 × 4 studs)** TBD, about 6.5 studs tall with the bench. Operator at the front (−Z). Roblox axes: X left/right, Y up, Z toward/away.

| Object | Moves | Pivot / notes |
|---|---|---|
| `Mill_Bench` | static | steel cabinet, drawer fronts, orange kick strip |
| `Mill_Base` | static | mill base bolted to the bench |
| `Mill_Column` | static | upright with the head rail |
| `Mill_Head` | **Y** slide (depth, later) | benchtop mills move the head, not a knee; motor housing on top |
| `Mill_Saddle` | **Z** slide | on the base ways, bellows covers front/back |
| `Mill_Table` | **X** slide | on the saddle; T-slots as grooves; **the camera parents here** |
| `Mill_MagChuck` | rides with table | magnetic chuck plate; top face named `ChuckFace` (grid pattern; plain steel since 2026-12-24, the Lamp shows the state) |
| `Mill_Quill` | **Y** slide | dips 0.2 studs on spin-up |
| `Mill_Spindle` | **rotate Y** | spins while cutting |
| `Mill_Cutter` | rotate with spindle | separate so tools can swap later; end-mill look; **diameter must match the tool table** (see below) |
| `Mill_Handwheel_X` | **rotate X** | table end; glowing orange index ring |
| `Mill_Handwheel_Z` | **rotate Z** | saddle front |
| `Mill_HeadCrank` | **rotate** | depth crank (later) |
| `Mill_SpindleSwitch` | rotate (2 states) | flips with RT |
| `Mill_ControlPod` | static | side pod: lamp face named `Lamp`, e-stop |
| `Mill_EStop` | static | red mushroom, orange collar |
| `Mill_HoloDRO` | static | thin transparent pane on an arm; face named `DROScreen` for a SurfaceGui (X / Y readout) |
| `Mill_WorkLight` | static | light bar on the head; lens face `Lens` (emissive) |
| `Mill_PowerConduit` | static | cable down to the floor (matches E-Forge) |
| `Stock_Billet` | on the chuck | placeholder only; the real billet is the EditableMesh |

**Cutter size = tool table** (Luke, 2026-10-18): the `Mill_Cutter` mesh's diameter must match its tool's `diameter` in `Shared/Data/MachiningTools.luau` × 0.1 stud per cell. `EndMill3` = 3 cells = **0.3 studs (0.3 Blender units)**. ELI5: the server cuts with an invisible circle of that size; if the model is bigger or smaller, players see the cutter touch metal it didn't cut (or cut metal it didn't touch). Each later cutter (roughing / finishing) gets its own mesh at its own table diameter. If a model and the table disagree, the table wins and the model gets fixed.

Motion is code-driven (no rigging): table / saddle follow the cutter, handwheels turn by distance moved, spindle + cutter spin on RT, quill dips on spin-up, chuck face glows on load.

### Mk1 Receiver (finished part)
- One mesh `Mk1Receiver`, extruded from the drawing's part outline: about **2.4 × 1.2 studs**, **0.6 thick** (same as the billet), window cut through.
- Small bevel on outer edges; machined flat faces; fictional details only (engraved "MK1", two dummy pin holes). Nothing real-world.
- Under ~800 tris. Bright machined steel; optional blue dye left on the top face to match the cut.
- **Attachments** (empties → Attachments) for the Assembly Bench: `Snap_Rail`, `Snap_Front`, `Snap_Rear`, `Snap_Pin_1`, `Snap_Pin_2`.
- Rarity shows as light / UI colour, not a different mesh.

### Nice to have
- `MetalBillet` (bevelled block) and `ScrappedPart` (gouged, half-cut chunk).
- Renders of all three on a flat background for item icons.

---

## Decided (Luke 2026-10-17)
- **Cut style: clear the whole block** (Luke's call) — everything that isn't the part is milled away; par 2:00 (TBD).
- **1 Metal Billet per receiver.**
- **Overcut limit ruins the part immediately** (clear feedback), with a warning at 7.
- Leaving mid-cut = Scrapped Part; timer pauses when power drops; no mouse-follow steering (keeps controls simple).

## Later ideas (not now)
- **Custom-cut drawings (Luke 2026-11-12):** a free band (`.` cells) between the main outline and an outer boundary, so the player chooses the part's shape and it is kept. Design and chunks: [[AI & Game Workspace/Game Design/Custom-Cut Parts]].
- **Two cutters — roughing (big, fast) + finishing (small, precise)** (Luke, 2026-10-18). A big roughing end mill clears the bulk of the block quickly but leaves rough walls; a small finishing end mill is slower but cuts clean right up to the line and into tight corners. That's how real shops do it, and it adds a choice: rough it out fast, then come back with the finisher. The code is ready for it: cutters are rows of data in `Shared/Data/MachiningTools.luau` (diameter, depth per pass, feeds), so the pair is two more rows plus a way to swap tools at the machine. A slow pass over a rough wall already upgrades it to clean in `MachiningRules`. Numbers, swap control and whether the second cutter is bought or unlocked: TBD.

## Status (2026-10-18)
- Tasks 2–4 are on `main` (buy-don't-gather, plot garage, `MachiningRules` + 115 offline tests).
- **5a models:** built from `assets/blender/build_bench_mill.py` on `feature/bench-mill-models` and exported as FBX; **Luke imports them into Studio next** (checklist in [[AI & Game Workspace/Game Design/Test Plans]]). Mill: 24 named parts, ~2,300 tris.
- **5b** server (`MachiningService`, placeable + blueprint) and **5c** client (3D view, controls, HUD, finish reveal) follow; 5c needs the Experience Settings toggle for runtime mesh editing.

Related: [[AI & Game Workspace/Game Design/Game Direction]] · [[AI & Game Workspace/Game Design/Roadmap]] · [[AI & Game Workspace/AI Research & Training/Asset Generation Workflow]]


---

## 7. Machine terminal and progression direction (Luke 2026-12-28)

The machine's **existing built-in screen is the operator terminal**. Do not replace it with a full-screen overlay or separate floating setup menu. Tune the current screen / SurfaceGui as needed for readable type, useful layout, proper angle and scale at the operating camera distance, and reliable controller / keyboard / mouse / touch interaction. Keep the 3D workpiece as the focus.

### Setup and active machining
- Setup is a compact job sheet: drawing / part preview and drawing number, stock, operation only if multiple operations are available, tool only if there is a real choice, fixture only when relevant, and one clear **START JOB** action.
- Hide redundant choices. If there is only one valid stock, operation or tool, don't force the player through a selection step.
- During the cut, show only useful live information. Reveal depth controls only for multi-level drawings; show overcuts only when they occur; do not duplicate a DRO or measurement already legible on the physical machine.
- Results stay compact and let the finished part / reveal do the work rather than presenting another dense dashboard.

### Mill capability progression
Keep the Bench Mill as the player's base mill and deepen it before considering a second mill model:
1. Existing starter: profile milling with the general-purpose cutter and one depth level.
2. First capability unlock: controlled depth / multiple depth levels. The current template `passes` field and reserved LB / RB depth controls are the starting point. Add a drawing that actually requires multiple levels; don't expose depth controls on one-level jobs.
3. Later: roughing and finishing cutters, with a clear speed-versus-finish trade-off; then pocket work and more involved fixtures if new drawings need them.

Operations belong to the process; the drawing describes the resulting geometry; cutters and fixtures are separate physical tooling choices. Upgrade chips remain modifiers and should not be conflated with cutters. Each unlock must change the player's process or choices, not merely add a percentage bonus. See [[AI & Game Workspace/Game Design/UI & Screens]] §8 for the shared Mill / Lathe plan and implementation order.

## 8. Depth cutting and metal left (MS5, designed 2026-12-29; rules built in MS6 2026-12-29, control and visuals built in MS7 2026-12-29)
Luke approved the shape of this on 2026-12-29 ("Yes, design that"). The numbers are Claude's placeholders, tuned after playing. It replaces MS4's one preset pocket.

### The stop
- Bought once, mounted in its cradle on the Mill (built).
- With it fitted, a receiver job has a **depth setting: FULL, 1/3 or 2/3.** FULL is the default and cuts exactly as without the tool.
- Changed at the Mill while cutting, as often as you like. No second screen. Gamepad, keyboard/mouse and touch each get a control, picked at build.
- The cutter never goes deeper than the setting. Cutting again at a deeper setting deepens the spot.

### The three areas of a drawing
| Area | FULL | 1/3 or 2/3 |
|---|---|---|
| **Working parts** (bore, screw holes, rail: a small set marked on each drawing) | overcut | overcut |
| **Body** (the rest of the solid part) | overcut | **shaved: your design** |
| **Band** (the optional edge, as today) | cut away | shaved |
| **Waste** | cleared | lowered, but not cleared until cut at FULL |

So the body can never be cut right through, a slip at FULL is still an overcut, and the outline still has to be cleared (no blob guns).

### Rarity: how cleanly you cut
Unchanged: waste cleared, overcuts, clean cutting, time. Shaving never adds or removes points. **The time score locks once all the waste is cleared**, so designing afterwards costs nothing.

### Metal left: weight and reliability
- **Band left** = share of band metal still there, 0 to 100 (a cell shaved 1/3 counts 2/3).
- **Body shaved** = share of the body's volume removed, 0 to 1.
- **Metal** = band left - 40 x body shaved, held between 0 and 100.
- **Weight** = metal + the blank's shift (polymer -15, hardwood +15), held between 0 and 100. LIGHT / MEDIUM / HEAVY as today.
- **Reliability** = (metal - 50) / 5, rounded: from -10 to +10, added to the receiver's own reliability. A part with no metal figure (bought, or made before this) gets 0.

Without the stop, weight works as it does today. New: a receiver with its band left on is also a bit more reliable, and one with it cut off a bit less.

### The reveal
Rarity, **WEIGHT n (LIGHT / MEDIUM / HEAVY)**, **RELIABILITY +/- n**, overcuts x / limit. The part and the finished gun show both shave depths.

### For the build
- Each receiver drawing needs its working parts marked. MS4's `pocket` field and 250 CELL$ price stay or go: the price stays, the field goes.
- Shapes saved by MS4 (`low`) must still load and draw.
- Receivers only for now. Stocks and grips come later if this is fun.
