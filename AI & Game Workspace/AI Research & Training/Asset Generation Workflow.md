# AI Research & Training — Asset Generation Workflow

> Repeatable GRIDFALL asset workflow. This documents AI-assisted prompting and review; it does not imply fine-tuning model weights.

## Non-negotiable E-Forge concept rule
**The E-Forge is an oven/furnace with a front-loading chamber. It must not have conveyor-belt input or output.** Do not add a conveyor, feed belt, exit belt, or conveyor-like tray to the concept, generated mesh, or Roblox model. An internal grate or rack visible inside the chamber is acceptable; it is not an external conveyor. Keep the E-Forge visually distinct from the Generator.

## Approved visual direction
- Stylized industrial sci-fi with chunky, readable geometry and clear silhouettes.
- Dark graphite/slate body, safety-orange structural accents, cool metal, blue interface elements, green power indicators, orange heat glow.
- Machines share a visual family but must have distinct silhouettes.
- Avoid clutter, excessive pipes/cables, tiny details, gibberish text, and decorative features that do not support gameplay readability.
- Optimize for Roblox; a good render is not proof of a good game asset.

## Pipeline
1. **Concept brief:** define gameplay purpose, camera distance, proportions, silhouette, interaction points, palette, states, and exclusions.
2. **Reference review:** inspect [[AI & Game Workspace/References/Reference Library]] and relevant images. Accepted decisions outrank visual suggestions.
3. **Concept creation:** make a clean concept image or multi-view sheet. For E-Forge, explicitly state oven chamber and no conveyor input/output.
4. **Meshy prototype:** use the approved concept as guidance; treat generated mesh as a draft.
5. **Blender inspection:** check topology, normals, scale, origin/pivot, UVs, material slots, hidden geometry, and polygon count; repair/simplify.
6. **Roblox integration:** verify scale, collision, anchoring, interaction footprint, camera readability, and performance in Studio.
7. **State feedback:** distinguish idle/operating states with restrained emissives and shape/state cues; do not rely on color alone.
8. **Approval:** only label an asset Studio-tested/approved after the relevant in-engine review occurs.

## Prompt structure
- Asset identity and gameplay function.
- Main silhouette and proportions; front/side/back views where useful.
- Approved materials and palette.
- Interaction surfaces and required indicators.
- Idle/operating-state differences.
- Explicit exclusions and locked concept rules.
- Roblox optimization requirements: clean geometry, sensible material count, stable pivot, practical collision.

## Per-asset rules

### E-Forge
- Oven-like front-loading furnace; one or two glass doors are acceptable.
- Glowing orange/yellow processing chamber.
- **No conveyor input or output.** No external belt or conveyor-like tray.
- Distinct from the Generator; do not rely on smokestacks as the primary shared silhouette.

### Generator
- Communicate electrical generation through vents, power/status lights, and a distinct body shape.
- Green is the primary active/ready indicator.
- Do not copy the E-Forge's oven door or chamber silhouette.

### Terminal
- Readable screen, restrained blue interface glow, clear interaction surface.
- Use clean placeholder UI; do not rely on AI-generated tiny text.

### Resources
- Scrap Metal reads as mixed salvaged metal.
- Refined Metal reads as clean processed ingots.
- Icons remain distinguishable at small UI sizes.

## Evaluation rubric
Score 1–5 for silhouette readability, family consistency, gameplay clarity, editability, geometry cost, material quality, and import reliability. Reject assets that look attractive in a render but are hard to read at gameplay distance or difficult to optimize.

## Final checklist
- [ ] Matches latest accepted concept and Decisions Log.
- [ ] E-Forge has no conveyor input/output.
- [ ] Generator and E-Forge silhouettes are clearly distinct.
- [ ] Scale, pivot, hierarchy, collisions, and interaction area are sensible.
- [ ] No unwanted text/logo artifacts.
- [ ] Optimized for Roblox performance.
- [ ] Studio verification status recorded accurately.
