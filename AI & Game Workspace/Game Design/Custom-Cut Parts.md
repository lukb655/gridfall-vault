---
title: Custom-Cut Parts
date: 2026-11-12
tags: [design, machining, parts]
aliases: [Custom parts, Custom-cut, Two-line drawings, Part shapes, Player-shaped parts]
---

# Custom-Cut Parts

Design pass 2026-11-12 (Fable, chat with Luke). Design only, no code. Extends the Cut engine ([[AI & Game Workspace/Game Design/Bench Mill Spec]]) and the Mk1 parts ([[AI & Game Workspace/Game Design/First Gun Spec]]); it replaces neither.

> [!abstract] One line
> The player decides the outside shape of the part. Two lines on the stock: cut inside the inner one and you damage the part, leave metal outside the outer one and it is too big. Everything between them is yours. The shape you cut is the shape on the bench, on the rifle and in your hands.

> [!warning] Status
> **§1 is locked (Luke 2026-11-12).** §2 to §7 are the design that follows from it, with starting numbers (*TBD*). **§8: Luke answered all six proposals the same evening.** **CC1 locked the open numbers (Luke 2026-12-18), see §8b.** Nothing in §9 is built until its *Needs* are met.
> Not verified this session: the game code was not read, only the vault. Part counts and string sizes below are estimates until chunk CC2 measures them.

---

## 1. Locked (Luke, 2026-11-12)
1. **Players shape their own parts.** The receiver and the barrel are cut to a shape the player chooses, inside limits. Two players' parts do not look the same.
2. **The shape is kept.** It shows at the finish reveal, on the Assembly Bench, on the assembled rifle and when the rifle is held.
3. **Stepped look.** A finished part is built from merged blocks (ordinary Roblox Parts). No EditableMesh and no CSG for finished parts.
4. **Two lines.**
   - **Main outline (inner).** Must be kept. Cutting inside it is an **overcut**.
   - **Outer boundary.** Keeps the part a set size and rough shape. Metal left outside it at Finish is an **undercut**.
5. **Nothing is uncuttable.** A player may carve the whole block away. The result is a Scrapped Part.
6. **Weight** is a property of the part: more metal kept = heavier.
7. **Bit chatter from feeding too fast stays.**
8. **The barrel works the same way** on the Lathe.
9. **Options later.** Players will also be able to buy premade parts and pattern drawings for good-looking shapes.
10. **Stock and grip move to the Bench Mill** as custom-cut parts, cut from new **plastic and wood** materials.
11. **The FDM Printer keeps the magazine**, and players will be able to print **different magazines** (more Print Files).
12. **The held rifle is built first** (Phase 2). Custom-cut then edits that model; it is not built from scratch here.
13. **Shape never changes rarity.** Rarity comes from **chatter, overcuts and undercuts**.
14. **Weight changes steadiness**: heavy is steadier, light is quicker.
15. **Work orders can ask for a weight.**
16. **A finer grid than today's 32 × 20** for custom drawings, because the grid becomes the model and complex shapes need the detail.
17. **Plastic and wood differ in weight and looks.** The player picks either for the grip and the stock.

ELI5: a coloring book with two outlines. Scribble inside the inner picture and you spoil it. Leave paper outside the outer line and it will not fit in the frame. Trim anywhere between the two lines however you like.

---

## 2. The three zones

A drawing splits the stock into three zones.

| Zone | Where | Rule | Template symbol (already in the format) |
|---|---|---|---|
| **Core** | Inside the main outline | Must stay. Cutting a cell = one overcut. | `#` |
| **Band** | Between the two lines | Free. Keep it or cut it. This is the player's shape. | `.` |
| **Waste** | Outside the outer boundary | Must go. Any left at Finish = undercut. | `1` |

Mini example (not a real drawing):
```
1111111111111111
111..........111
11..########..11
11..########..11
11....####....11
111....##....111
1111111111111111
```

- **The template format does not change.** `Templates.luau` already reads `#`, `1`–`3` and `.` ("spare stock, cutting it is free"). T-01 simply has no `.` cells. A custom drawing is a normal drawing with a band.
- **Mount points live in the core.** Barrel seat, grip tang, stock tang, magazine well, the **trigger mount** and the drilled pin holes are all core cells, so every custom part snaps exactly like a stock one. ELI5: the Lego studs never move; only the plastic between them changes.
- **Islands fall off.** At Finish the server keeps only band cells that touch the core (through other kept cells, edge to edge). Loose crumbs are removed and cost nothing.
- **Band width is the difficulty dial.** A narrow band (2–3 cells) leaves little room and is hard. A wide band is forgiving and gives more room for style.

---

## 3. Scoring (rarity still comes from skill)

The mill's four scores stay. Only what they count changes.

| Score | Points | Custom-cut rule | Change from today |
|---|---|---|---|
| Accuracy | 45 (CC1) | Waste cells cleared. Under 90 % at Finish = Scrapped (the undercut rule). | None. "Cut zone cleared" already means this. |
| Overcuts | 35 (CC1) | Core cells cut. Reaching the drawing's limit ruins the part at once. | None. |
| Finish | 20 (CC1) | Clean cells ÷ **all** cells cut (waste + band). Feeding too fast = rough = chatter. | Band cells now count. |
| Time | 0 (CC1) | Par per drawing, shown as a best time only. | Scores nothing on custom drawings (CC1). |

- Rarity bands and "Legendary needs zero overcuts" stay as they are.
- **The shape itself never moves the score (locked).** A fat part and a slim part cut equally well get the same rarity. Style is free; rarity is skill.
- **Time (CC1, locked 2026-12-18):** Time scores nothing on custom drawings; its 10 points and 5 of Finish's go to Accuracy (+5) and Overcuts (+10). Rarity = chatter + overcuts + undercuts.
- **Chatter shows on the part.** v1: the finished part's material follows its Finish score (bright and smooth at high, dull at low). Per-cell chatter marks on the walls are a Parking lot item.

> [!caution] Known risk: the lazy fat part
> Keeping the whole band means never cutting near the core, so overcuts become easy to avoid. Three fixes, cheapest first: narrow bands on harder drawings; par time set for a shaped part; **work orders that ask for a weight class** (locked), which forces cutting close to the core. Check at the CC4 playtest.

---

## 4. Weight

- **Part weight 0–100** = band cells kept ÷ all band cells. 0 = bare core, 100 = the full outer boundary. Barrel: the same idea by volume between minimum and maximum radius.
- **The blank's material shifts it.** Wood is heavier than plastic (*proposal*: wood adds, plastic subtracts, about ±15, clamped 0–100; CC1 sets the numbers). So a slim wood stock and a chunky plastic one can weigh the same.
- Stored on the part entry and shown on the stat card ("WEIGHT 62 · HEAVY").
- **Work orders can ask for a weight class** (light / medium / heavy), one optional field on the order next to the quality bar.
- **Weight is a trade, never a bonus (locked).** Rifle weight = weighted mean of its parts (receiver ×3, barrel ×3, stock ×3, grip ×1; *TBD*). Heavy: steadier under recoil, slower to handle. Light: quick to handle, kicks more. Start at ±10 on Recoil and Handling at the two ends (*TBD*, locked in F1).

ELI5: a heavy hammer hits steady but swings slow. Neither is "better"; you pick.

---

## 5. Per part

| Part | Machine | Custom? | Notes |
|---|---|---|---|
| Receiver | Bench Mill | **Yes (locked)** | Biggest surface, most mounts. Drill Press step unchanged: holes are in the core and the shape rides through. |
| Barrel | Lathe | **Yes (locked)** | §5a. |
| Stock | Bench Mill | **Yes (locked)** | The largest silhouette on the rifle and one simple mount. Same engine, new drawing. Plastic or wood blank. |
| Grip | Bench Mill | **Yes (locked)** | Small and quick. One mount. Plastic or wood blank. |
| Magazine | FDM Printer | **No (locked)** | It must fit the well exactly, so there is nothing to style. Variety comes from different Print Files. |
| Fire-Control Module | bought | No | Sealed, unchanged. |

### 5a. Barrel on the Lathe
- T-04 is a row of slices, each with one target radius. A custom barrel drawing gives each slice a **minimum radius** (core; going under = overcut) and a **maximum radius** (outer boundary; staying over at Finish = undercut).
- Both ends (the seat into the receiver and the muzzle end) have minimum = maximum, so they are exact like today and the barrel always fits.
- Between them the player turns steps, tapers and rings as they like.
- Accuracy, overcut and time rules as the mill, per slice. **Surface finish from the last pass over each slice stays** (chatter rings).
- The finished barrel is a stack of short cylinders; equal neighbours merge.

### 5b. Grips and stocks (locked: Luke said yes, 2026-11-12)
They are **custom-cut on the Bench Mill.** Reasons:
1. They are most of what you see on a rifle, so this is where "my rifle looks like mine" pays off.
2. They reuse the mill engine as it is. The cost is a drawing and a material row, not a new machine.
3. It replaces the two slider-heavy print jobs Luke finds unfun with the cut testers already called fun.

**Materials (Luke):** two new bought blanks, **plastic and wood** (working names **Polymer Block** and **Hardwood Blank**; names, saved ids and prices in CC1). **The blank sets the part's look and its weight** (Luke): either material works for the grip and for the stock, so one drawing accepts both blanks and the choice is the player's.

**Printer:** it keeps the magazine. More Print Files give different magazines (CC1 lists the first ones; each is a content row, not new code). The grip and stock Print Files stop being handed out once CC6 lands. Printed grips and stocks from older saves stay valid: they have no saved shape, so they show the stock model and still snap.

---

## 6. Saving and building the shape

ELI5: the game never saves a 3D model. It saves the graph paper, a short string of kept / cut marks, and rebuilds the blocks from it whenever the part appears.

### Data on the part entry (optional fields, so no save migration)
```lua
{ uid, itemId = "Mk1Receiver", rarity, history, wear,
  weight = 62,                       -- 0–100, §4
  shape  = { v = 1, drawing = "T06", cells = "<base64 bitmask>" },  -- mill parts
  -- shape = { v = 1, drawing = "T07", radii = "<one char per slice>" } -- lathe parts
}
```
- `cells`: one bit per grid cell, row by row, 1 = kept. Overcut nicks are part of it, so a sloppy part looks sloppy.
- Size estimate: 32 × 20 grid ≈ 110 characters; 64 × 40 ≈ 430 characters. A barrel ≈ 40–80 characters.
- **No `shape` = stock shape.** Parts made before this, found parts and bought premade parts need no migration.
- The rifle already stores each part's whole entry (`parts`, D7a), so shapes travel into the rifle and back out on a repair swap with no extra work.
- **Server authority:** the server writes `shape` from its own grid at Finish. The client never sends a shape.

### Building the model
*Built (Luke 2026-12-22 / 23, Roadmap LP2f, PF2, PF9): with the Edge Tool, a "Using Edge Tool" prompt comes after the reveal and before the score card: None (blocky), Chamfered or Rounded edges, on Mill and Lathe parts. PF10: the two edged looks follow a smoothed version of the cut (hand wobble ignored, real steps and grooves kept); None shows it exactly.*

- Pure module **`PartShape`** (Shared): encode / decode, drop islands, weight, and **merge cells into the fewest rectangles** (greedy). Barrel: radii → cylinders.
- **The trigger is never cut** (Luke 2026-12-16): every receiver drawing has a **trigger mount**; `PartModel.build` always adds the trigger + guard there as fixed hardware, whatever the cut shape. Cutting into the metal round the mount is an overcut (core). So every rifle always has a trigger. The bench draws parts as a generic exploded diagram, so it never depends on a part's shape.
- One builder **`PartModel.build(entry)`**: rectangles → Parts of the drawing's thickness, welded to one root that carries the mount Attachments. No `shape` → the stock model. **Every place that shows a part calls this one function**: mill reveal, bench trays, the rifle on the bench, the held rifle, the stat card preview.
- Budget (*estimate*): 20–60 blocks per milled part, about 10 cylinders per barrel, so roughly 100–150 blocks per rifle. Blocks are non-colliding, shadowless, massless and welded. Cap at 80 blocks per part; CC2's tests report real counts. Re-check in W3 with a full server holding rifles.
- **Silhouette only in v1.** Parts are cut straight through, so sides are flat. The grid already stores depth 0–3; pockets and lightening cuts are a later drawing feature, not new tech.
- The carved billet at the machine stays an EditableMesh (one per active job, as today). Finished parts do not use it, so they do not depend on the runtime-mesh setting.

### Finer grid (locked: finer than today)
Today's grid is 32 × 20. Luke (2026-10-23 and 2026-11-12): it is simple and fun but too coarse for complex shapes, and now the grid is the model. Custom drawings start at **64 × 40 cells at 0.05 studs**: twice as fine each way, four times the cells, same billet size, cutter 6 cells across. `width`, `height` and `cutterRadius` are already per drawing. T-01 keeps its grid.

The limit on going finer is block count, not the mill. CC2's tests report blocks per part at 64 × 40 and at 96 × 60; CC1 picks the finest grid that stays under the 80-block cap for typical shapes. **Measured (CC2, 2026-12-18):** smooth cut 17 blocks at 64 × 40, 25 at 96 × 60; a sloppy nicked cut 141 / 226, over the cap at both, so CC4 needs a fallback.

ELI5: smaller graph-paper squares draw smoother curves, but every extra step in the outline is one more block the game has to carry.

---

## 7. Drawings, patterns and premade parts
- **T-01 stays** as the first receiver: one exact outline, no band. It teaches "follow the line". The tutorial is re-taught once, in L1.
- **Custom drawings** (new rows, same output items, saved ids unchanged): *working numbers* **T-06** receiver, **T-07** barrel, **T-08** stock, **T-09** grip. CC1 assigns the real numbers.
- **Pattern drawings** (later, with U4): a bought guide that scribes a suggested line inside the band in a second colour. Following it gives a known good-looking shape. It is a guide only; scoring is unchanged. U4's planned "second receiver style" becomes the first pattern.
- **Premade parts** (bought or found, Core Loop §4g): arrive with no `shape`, or with an authored one for special finds.
- **Tight band = less room for rude shapes.** The outer boundary limits what a part can be made to look like. Review each drawing's band with that in mind.

---

## 8. Proposals and Luke's answers
| # | Proposal | Answer |
|---|---|---|
| P1 | Stock and grip become custom-cut mill parts from a bought blank (§5b). | **Yes** (2026-11-12), from plastic and wood blanks. Supersedes D6a for these two parts. |
| P2 | Magazine stays a predesigned printed part, so the printer stays at launch with one job. The other choice: retire the printer from the launch chain and sell the magazine in the Market. Decide after Gate 1 with testers' words. | **Printer stays for the magazine** (2026-11-12), with different magazines to print. |
| P3 | Shape never changes rarity. Weight is a trade (steadier vs quicker), numbers locked in F1. | **Yes** (2026-11-12): rarity = chatter + overcuts + undercuts; heavy = steadier. Time's 10 points: CC1. |
| P4 | Custom drawings use the 64 × 40 grid. | **Yes, finer than today** (2026-11-12); 64 × 40 to start, 96 × 60 tested in CC2. |
| P5 | Work orders may ask for a weight class ("light receiver"). | **Yes** (2026-11-12). One optional field on the order shape. |
| P6 | Build order: finish Phase 1 as planned, then Phase 1b (below) **before** Phase 2, because F1 and F4a define the stats and the held rifle and should be built once. | **No** (2026-11-12): build the held rifle first, then edit it. Custom-cut is **Phase 2b**, after Gate 2. |

## 8b. CC1 locked (Luke, 2026-12-18)
Done before Gate 2 at Luke's call (the game isn't ready for testers yet).

1. **Time:** 0 points on custom drawings. Accuracy 45 · Overcuts 35 · Finish 20. Par still shown as a best time.
2. **Blanks:** **Polymer Block** `PolymerBlock`, 20 Cells, weight −15 · **Hardwood Blank** `HardwoodBlank`, 30 Cells, weight +15 · metal 0. Clamp 0–100.
3. **Weight classes (orders):** Light 0–33 · Medium 34–66 · Heavy 67–100, checked against the delivered part's weight.
4. **Grid:** 64 × 40 at 0.05 studs for every custom drawing. **Final (Luke 2026-12-18, after CC2's counts): 64 × 40 stays.**
5. **Extra magazines** (Print Files from contracts): **Mk1 Fast Magazine** 30 rounds, reload ×0.8 · **Mk1 Extended Magazine** 40 rounds, reload ×1.2. No short magazine (Luke). Each magazine row gets capacity + reload multiplier (code in CC6).
6. **Drawings:**
   - **T-05 Custom Receiver** (Bench Mill, Metal Billet): 64 × 40; core = T-01's outline at 2× (all mounts unchanged); band 8 cells (0.4 studs); overcut limit 20; minCleared 0.90; par 150 s. Grid generated in CC3 from T-01, not hand-drawn.
   - **T-06 Custom Barrel** (Lathe, Round Stock): 40 slices; 1–4 exact radius 7 (seat), 37–40 exact radius 5 (muzzle); 5–36 min radius 4, max 7; overcut limit 8; minCleared 0.90; par 60 s.
   - **T-07 stock, T-08 grip:** same band and limits, drawn in CC6.
7. **Weight in the stat table:** rifle weight = weighted mean of parts (receiver ×3, barrel ×3, stock ×3, grip ×1); parts with no shape count as 50; ±10 Recoil / Handling at the ends (`WeaponConfig.weight = { neutral = 50, swing = 10 }`).

---

## 9. Chunks for Opus (Roadmap Phase 2b)
- **Seam, inside D7c-2 and F4a:** the bench view and the held rifle get every part model from one `PartModel.build(entry)`. Today it returns the placeholder. That is what makes custom-cut an edit to the held rifle instead of a rebuild. F1 leaves room for one weight input.
- **CC1** S — Time's 10 points (§3); names, ids, prices and weight numbers for the plastic and wood blanks; weight classes for orders; the first extra magazine Print Files; draw the custom receiver and barrel drawings (core, band, waste, mounts, par, overcut limit); weight rows for the K1 table. Chat, Luke present. *Needs: Gate 2, CC2 (block counts).*
- **CC2** R — `PartShape` (pure): encode / decode, islands, weight, rectangle merge, barrel cylinders. Tests, including block counts for worst-case shapes at 64 × 40 and 96 × 60. Works for any grid size, so it runs **before** CC1. *Needs: Gate 2.*
- **CC3** R — `MachiningRules` counts band cells in Finish and emits the shape; the mill session writes `shape` + `weight` on the part; the Drill Press carries both through. Tests. *Needs: CC1.* *Done when:* a finished receiver entry holds a shape that round-trips through save and load.
- **CC4** V — `PartModel.build` builds the blocks; the billet shows both lines (main outline white, outer boundary orange); mill reveal, bench, **the held rifle** and the stat card show the cut shape and the weight. *Needs: CC3, F4a.*
- **CC5** R+V — Lathe: minimum / maximum radius per slice, saved radii, cylinder model. *Needs: CC2.*
- **CC6** C — stock and grip drawings for the mill, the plastic and wood blanks in the Market, order and contract wording ("Printed Furniture" asks for the magazine only from here; old saves keep what they earned); extra magazine Print Files. *Needs: CC4.*
- **CC7** R — weight feeds `WeaponRules` (recoil and handling trade) and work orders can carry a weight class (`Orders.luau`, deliver check). Tests. *Needs: CC3.*
- **Later:** pattern drawings with U4; per-cell chatter marks and inventory icons that show the silhouette (Parking lot).

### Test outline (Luke, after CC4)
1. Cut one receiver keeping the whole band and one cut close to the core. Both finish; they look different on the reveal.
2. Weight reads high on the first and low on the second. Both get the same rarity if cut equally cleanly.
3. Cut into the core on purpose: overcut pips rise, the nick shows on the finished part, the limit still ruins it.
4. Leave waste outside the outer boundary and press Finish: the incomplete warning shows, then Scrapped.
5. Leave a loose crumb in the band: it is gone on the finished part.
6. Save, leave, rejoin: both shapes are unchanged in the backpack and on the bench.
7. Drill both, assemble one rifle with each: every part snaps and the rifle shows the cut shapes.
8. Equip each rifle: the held model matches the bench model.

**Gate question for real testers:** "Show me your rifle. Why did you cut it that way?"

Related: [[AI & Game Workspace/Game Design/Bench Mill Spec]] · [[AI & Game Workspace/Game Design/First Gun Spec]] · [[AI & Game Workspace/Game Design/Core Loop]] · [[AI & Game Workspace/Game Design/Roadmap]] · [[AI & Game Workspace/Game Design/Decisions Log]]
