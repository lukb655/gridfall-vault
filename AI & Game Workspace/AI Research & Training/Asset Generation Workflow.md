# AI Research & Training — Asset Generation Workflow

> This folder documents repeatable AI-assisted workflows and evaluation criteria. It does not contain or imply fine-tuning model weights.

## Recommended pipeline

1. **Concept brief:** state gameplay purpose, silhouette, scale, interaction surfaces, palette, and what must be avoided.
2. **Reference review:** compare against the approved Reference Library; generate multiple views or a clean concept sheet where needed.
3. **Meshy prototype:** use the concept as input, but treat the mesh as a rough draft.
4. **Blender inspection:** check mesh integrity, topology, scale, origin/pivot, material slots, UVs, and excessive hidden geometry. Simplify where practical.
5. **Roblox integration:** import into Studio; verify collisions, anchoring, interaction distance, performance, and visual readability at the real gameplay camera.
6. **State variants:** create idle/active feedback with restrained emissive elements; do not rely on color alone.
7. **Approval:** only promote an asset to the approved set after a Studio check.

## Prompt structure

- Asset identity and gameplay role
- Primary silhouette and proportions
- Front/side/back readability
- Materials and restricted palette
- Required interactive elements
- Idle and operating state differences
- Explicit exclusions (unneeded pipes, cables, conveyor belts, text artifacts)
- Roblox optimization and low-poly constraints

## Evaluation rubric

Score 1–5: silhouette readability, family consistency, gameplay clarity, editability, geometry cost, material quality, and import reliability. Reject models that look attractive in a render but are unclear at gameplay distance or difficult to optimize.

## Current asset task

Start with E-Forge and Generator. They should share a visual family but not the same silhouette. E-Forge is an oven-like processing unit without conveyor input/output; Generator communicates power through vents and green status lighting.
