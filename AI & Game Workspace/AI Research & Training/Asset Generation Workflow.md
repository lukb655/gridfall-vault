# Asset Generation Workflow

How GRIDFALL 3D models and icons get made. **Look, palette and style rules: [[AI & Game Workspace/Game Design/Art Direction & World]]** (reference files: [[AI & Game Workspace/References/Reference Library]]). Updated 2026-10-19.

## Current pipeline (since 2026-10-17)
1. **Spec first.** The topic page lists every object by name, what moves, pivots and the triangle budget (example: [[AI & Game Workspace/Game Design/Bench Mill Spec]] section 6). Code finds parts by name, so names are fixed before modelling.
2. **Claude builds the model in Blender from a Python script** (through the Blender connection), saved in the game repo under `assets/blender/` (e.g. `build_bench_mill.py`). ELI5: the script is a recipe; change one number and rebuild the whole machine exactly.
3. **Rules:** 1 Blender unit = 1 stud; front = −Y (operator side), up = +Z; every moving part is its own object with its pivot on its axis of motion; low-poly, flat-shaded; one shared 16-swatch palette texture (`GF_Palette.png`) so each object is one MeshPart with one texture.
4. **Gameplay sizes win.** A mesh that must match data (the cutter diameter = the tool table) follows the data, never the other way round.
5. **Claude checks it in Blender** (preview renders from several angles, triangle counts) and **exports FBX** to `C:\Users\mlj25\Documents\GRIDFALL\Models`.
6. **Luke imports into Studio** (Home › Import 3D, scale = Stud, one model, keep names) into `ServerStorage › Models`.
7. **Claude verifies in Studio** through the Studio connection: names, sizes, pivots, front direction. Only then is an asset "Studio-tested".

Generated meshes and concept images are optional starting points only (the old Meshy drafts were deleted 2026-10-19): anything generated must go through Blender clean-up (scale, pivots, topology, materials, collision, poly budget) before Studio.

## Locked asset rules
- **Every asset follows the Art Direction page:** function before decoration, a readable silhouette, chunky physical controls (switches, lamps, dials, small readouts with big numbers), purposeful wear. Every model must pass the **house style** check (Art Direction §2): fits Kessler Valley ~20 years after the 2079 Brownout (near-future tech, patched), Roblox-simple, built from the shared detail kit once it exists. Today's models get re-checked against it when the kit lands.
- **E-Forge:** oven/furnace with a front-loading chamber; **no conveyor input or output**; distinct from the Generator.
- **Generator:** vents, green power/status lights, its own silhouette.
- **Terminal:** readable screen, restrained glow, no fake text.
- **Bench Mill:** a regular benchtop-mill silhouette, styled near-future (chamfered panels, safety-orange LED rings that read as status lamps), grounded, not chrome sci-fi. Built 2026-10-18; re-export with the Steel Town palette pending.
- **Merv:** `assets/blender/build_merv.py` (PR #14); part names `Merv_*` are fixed (code finds them); `Merv_Bracket_FR` is the part "Merv's Bracket" replaces. Faction re-flash = recolour + decal on the label plate, never a new mesh (*proposal*).
- **Products** (receivers, guns, ammo, armor, explosives): fictional details only, nothing real-world; rarity shows as light / UI colour, not a different mesh.

## Icons
Item and side-bar icons: renders of the models on a flat background, or drawn on the Claude Design canvas in the **A+ "Stencil Plate" style** (flat shapes on a cream plate or charcoal tile, orange accent, no rounded bubbles), in Steel Town colours. Catalog and part-inspection views may use a technical-drawing look (drawing templates, callouts). See [[AI & Game Workspace/Game Design/UI & Screens]].

## Checklist
- [ ] Fits the house style and rules on the Art Direction page (Kessler time and place, Roblox-simple).
- [ ] Names and pivots match the spec.
- [ ] Reads clearly at gameplay distance; idle vs active readable without colour alone.
- [ ] Under the triangle budget; one palette texture.
- [ ] Scale checked in Studio's importer; collision sensible.
- [ ] No fake text or brand marks.
- [ ] Studio check recorded honestly in [[AI & Game Workspace/Game Design/Project Status]].
