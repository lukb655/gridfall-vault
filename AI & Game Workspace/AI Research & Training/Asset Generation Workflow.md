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
- **Every asset follows the Art Direction page:** function before decoration, a readable silhouette, cassette-futurist controls (switches, lamps, dials, CRT-style readouts), purposeful wear, and the style assigned to that kind of object (e.g. Y2K accents only on high-tier tech, solarpunk on restored power). Every model must pass the **house style** check (Art Direction §2b): fits a late-2030s farm town, Roblox-simple, built from the shared detail kit once it exists. Today's models get re-checked against it when the kit lands.
- **E-Forge:** oven/furnace with a front-loading chamber; **no conveyor input or output**; distinct from the Generator.
- **Generator:** vents, green power/status lights, its own silhouette.
- **Terminal:** readable screen, restrained glow, no fake text.
- **Bench Mill:** a regular benchtop-mill silhouette, styled near-future (chamfered panels, safety-orange LED rings that read as status lamps), grounded, not chrome sci-fi. Built 2026-10-18; no rebuild needed for the new direction.
- **Products** (receivers, guns, ammo, armor, explosives): fictional details only, nothing real-world; rarity shows as light / UI colour, not a different mesh.

## Icons
Item and side-bar icons: renders of the models on a flat background, or drawn on the Claude Design canvas in the **cartoony Field Unit style** (thick outlines, chunky shapes, olive / graphite / safety orange). Catalog and part-inspection views may use a technical-drawing look (Retro Technical Publishing). See [[AI & Game Workspace/Game Design/UI & Screens]].

## Checklist
- [ ] Fits the style hierarchy, consistency rules and house style (period + Roblox-simple) on the Art Direction page.
- [ ] Names and pivots match the spec.
- [ ] Reads clearly at gameplay distance; idle vs active readable without colour alone.
- [ ] Under the triangle budget; one palette texture.
- [ ] Scale checked in Studio's importer; collision sensible.
- [ ] No fake text or brand marks.
- [ ] Studio check recorded honestly in [[AI & Game Workspace/Game Design/Project Status]].
