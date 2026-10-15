---
type: reference-index
project: GRIDFALL
created: 2026-10-15
tags:
  - references
  - assets
  - 3d-modeling
---

# Industrial Sci-Fi Machine Assets

Reference library for the orange-and-charcoal industrial machine art direction used for GRIDFALL.

## 3D model files

- `Meshy_AI_Neon_Forge_Station_20261014_texture.stl` — Meshy-generated forge / E-Forge model.
- `Meshy_AI_Neon_Power_Core_20261014_texture.stl` — Meshy-generated power core / generator model.

## Concept images

- `Futuristic Glowing Industrial Furnace.png` — E-Forge / industrial furnace concept.
- `Orange-Trimmed Sci-Fi Generator.png` — generator concept, rear/side view.
- `Industrial Factory Asset Sheet.png` — machine family, state variations, orthographic views, palette and modeling notes.
- `Futuristic Game Asset Concept Sheet.png` — E-Forge, generator, terminal, and resource concepts.
- `Industrial Sci-Fi Asset Showcase.png` — higher-detail machine and in-game environment reference.

## Art-direction notes

- **Primary palette:** industrial orange, charcoal / blue-gray, restrained cyan or green status lighting.
- **Silhouette:** chunky, readable, low-poly-friendly geometry with reinforced corners and a stable base.
- **Machine states:** communicate idle versus active through emissive lights, furnace glow, and simple status indicators.
- **Modeling constraints:** prioritize clear silhouettes, simple shapes, low part counts, and readable details at Roblox gameplay camera distance.
- **E-Forge:** oven-like front opening with a glowing interior; avoid a conveyor input/output design.
- **Generator:** distinct from the E-Forge; use side/rear vents and a different top exhaust silhouette.
- **Terminal:** compact control station with a bright screen and simple interaction surface.
- **Resources:** scrap metal is the common raw resource; refined metal is the processed resource.

## Asset handling

Place the seven original binary assets in this folder beside this note. Keep source exports intact; create optimized Roblox-ready versions separately rather than overwriting the originals.

Suggested future organization:

- `References/Images/` — PNG concept art and asset sheets
- `References/Models/Source/` — original STL exports
- `References/Models/Roblox-Ready/` — optimized / converted models

> **Import status:** This note is committed to the vault. The original PNG and STL binaries still need to be added to the repository; the GitHub file-writing connection available here only accepts text for the standard file-contents operation, and the two STL exports are large (16.4 MB and 7.4 MB).