# Asset Generation Workflow

How GRIDFALL 3D models and icons get made. Look and palette: [[AI & Game Workspace/References/Reference Library]]. Updated 2026-10-21.

## Code-built first (since 2026-10-21)
New machines start as **code-built models** made of plain Parts (like `Server/DrillPressModel`), so gameplay never waits on Blender. When the machine's design has passed its playtest, a Blender model with the same name (`handsOn.model`) in `ServerStorage › Models` replaces it automatically. Blender work is its own chunk, never inside a gameplay chunk.

## What we model vs. what we source (Luke 2026-12-20)
Scripted models came out blocky and took many tries (built blind from coordinates; a long Blender → FBX → importer chain). From now on:
- **Props** (tools, shelves, chests, clutter): start from existing models (Roblox Creator Store, Poly Pizza / Sketchfab / Poly Haven CC0) or a generated mesh, cleaned up to the style rules below.
- **Structure** (walls, roof, bench, machines — anything with gameplay sizes): scripted Blender / code, as below.
- **Before modelling an area:** a small reference board (real workshop photos + 1–2 Roblox games Luke likes).
- **Claude checks renders itself** before Luke sees anything.
- **Importing:** Studio's importer may scale / turn / move a piece; the game auto-fits garage pieces to their measured Blender box (`GarageModels.AUTHORED`, re-measure when a `.fbx` changes).

## Blender pipeline (since 2026-10-17)
1. **Spec first.** The topic page lists every object by name, what moves, pivots and the triangle budget (example: [[AI & Game Workspace/Game Design/Bench Mill Spec]] section 6). Code finds parts by name, so names are fixed before modelling.
2. **Claude builds the model in Blender from a Python script** (through the Blender connection), saved in the game repo under `assets/blender/` (e.g. `build_bench_mill.py`). ELI5: the script is a recipe; change one number and rebuild the whole machine exactly.
3. **Rules:** 1 Blender unit = 1 stud; front = −Y (operator side), up = +Z; every moving part is its own object with its pivot on its axis of motion; low-poly, flat-shaded; one shared 16-swatch palette texture (`GF_Palette.png`) so each object is one MeshPart with one texture.
4. **Gameplay sizes win.** A mesh that must match data (the cutter diameter = the tool table) follows the data, never the other way round.
5. **Claude checks it in Blender** (preview renders from several angles, triangle counts) and **exports FBX** to `C:\Users\mlj25\Documents\GRIDFALL\Models`.
6. **Luke imports into Studio** (Home › Import 3D, scale = Stud, one model, keep names) into `ServerStorage › Models`.
7. **Luke checks it in Studio** (names, sizes, pivots, front direction) — Claude only uses the Studio connection when asked. Only then is an asset "Studio-tested".

Meshy / generated meshes and concept images are optional starting points only: anything generated must go through Blender clean-up (scale, pivots, topology, materials, collision, poly budget) before Studio.

## Locked asset rules
- **Every model follows the one-style rules** in [[AI & Game Workspace/References/Reference Library]]: same detail kit and colours as the map and UI, fits Kessler Valley's time and place, Roblox-simple (2026-10-19).
- **E-Forge:** oven/furnace with a front-loading chamber; **no conveyor input or output**; distinct from the Generator.
- **Generator:** vents, green power/status lights, its own silhouette.
- **Terminal:** readable screen, restrained glow, no fake text.
- **Bench Mill:** a regular benchtop-mill silhouette, styled near-future (chamfered panels, safety-orange LED rings), grounded, not chrome sci-fi.
- **Merv:** `assets/blender/build_merv.py` (PR #14); part names `Merv_*` are fixed (code finds them). Faction re-flash = recolour + decal, never a new mesh (*proposal*).
- **Products** (receivers, guns, ammo, armor, explosives): fictional details only, nothing real-world; rarity shows as light / UI colour, not a different mesh.

## Icons
Item and side-bar icons: renders of the models on a flat background, or drawn on the Claude Design canvas in the **A+ "Stencil Plate" style** (flat shapes on a cream plate or charcoal tile, orange accent, no rounded bubbles), Steel Town colours. See [[AI & Game Workspace/Game Design/UI & Screens]].

## Checklist
- [ ] Matches the shared style, fits the time and place, Roblox-simple.
- [ ] Names and pivots match the spec.
- [ ] Reads clearly at gameplay distance; idle vs active readable without colour alone.
- [ ] Under the triangle budget; one palette texture.
- [ ] Scale checked in Studio's importer; collision sensible.
- [ ] No fake text or brand marks.
- [ ] Studio check recorded honestly in [[AI & Game Workspace/Game Design/Project Status]].
