# Reference Library

## Visual direction

- Stylized industrial sci-fi, readable silhouettes, chunky simple geometry.
- Palette: safety orange (`#FF8A00`-like), graphite/dark slate, cool light metal, blue UI, green power/status lights.
- Emissive color communicates state: orange = heat/processing, green = power/ready, blue = interface/interaction.
- Keep accessories restrained; avoid unnecessary pipes, wires, micro-details, and noisy surface text.
- Machines should share a family resemblance without being identical silhouettes.

## Current reference assets

| Asset | Intended use | Notes |
|---|---|---|
| Futuristic Glowing Industrial Furnace.png | E-Forge shape, front window, orange heat chamber | Prefer oven/furnace silhouette; no conveyor input/output on the current E-Forge direction |
| Orange-Trimmed Sci-Fi Generator.png | Generator body, vents, green power indicators | Distinct silhouette from the E-Forge |
| Industrial Factory Asset Sheet.png | General machine-state and palette guide | Compare idle/operating states |
| Futuristic Game Asset Concept Sheet.png | Machine/resource/UI family | Use for cohesion, not literal duplication |
| Industrial Sci-Fi Asset Showcase.png | Higher-detail mood and in-world presentation | Reduce detail for Roblox readability/performance |
| Meshy_AI_Neon_Forge_Station_20261014_texture.stl | Generated 3D starting point for E-Forge | Inspect topology, scale, pivots, materials, and polygon budget in Blender |
| Meshy_AI_Neon_Power_Core_20261014_texture.stl | Generated 3D starting point for Generator/power unit | Inspect and simplify before Roblox import |

## Import location

Place the seven supplied files under `Assets/` in this folder. Keep their original filenames. This makes Obsidian embeds and relative links predictable.

## Asset review checklist

- [ ] Silhouette reads clearly from gameplay camera distance.
- [ ] Idle and operating states are distinguishable without relying on color alone.
- [ ] Geometry and materials are feasible for Roblox Studio.
- [ ] Scale, pivot, collision, and interaction footprint are planned.
- [ ] No AI-generated text/logo artifacts remain.
- [ ] Textures/materials are optimized and do not inflate memory unnecessarily.
- [ ] Model has a clean hierarchy and documented source file.
