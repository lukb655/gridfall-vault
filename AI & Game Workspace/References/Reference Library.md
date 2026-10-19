# Reference Library

Visual direction, colour options and the reference files in `Assets/`. Updated 2026-10-19.

## Visual direction
- **World and machines:** stylized industrial near-future, chunky readable silhouettes, grounded (weathered steel and charcoal panels, rust and cream details, safety-orange trim). Machines share a family look but never the same silhouette.
- **UI:** the Field Unit layout and look, now in the **Steel Town** colours (charcoal, weathered steel, rust, cream, safety orange) — made **more modern and cartoony** on the HUD and menus (rounded chunky icons, thick outlines, big numbers). The Terminal keeps its rugged green-screen look. Details: [[AI & Game Workspace/Game Design/UI & Screens]].
- **Light as state:** orange = heat / working, green = powered / ready; rarity shows as a coloured glow. Never colour alone — add an icon or text.
- Keep detail restrained: no pipe-and-cable clutter, no tiny fake text.

## One consistent style (locked 2026-10-19)
- **Every model, the whole map and all UI share one GRIDFALL look** — the same trim, bolts, status lamps, hazard stripes, label plates and colours everywhere, so a lamp on a machine, a lamp on a building and a lamp on the HUD look like the same object.
- **Props and machines fit the time and place:** Kessler Valley ~20 years after the 2079 Brownout — old Appalachian steel-and-rail town buildings, and near-future tech that has been patched and repaired for two decades. Ask of every prop: *would this be found in Kessler, or rebuilt from what was?*
- **Roblox-simple, not realistic:** big readable shapes, chamfers over fine curves, few parts, detail only where it tells the player something; stylized like a toy model of the real thing, not a CAD copy.
- **Gate:** no new model, map piece or UI screen merges until it fits these rules.

## Colours — palette B "Steel Town" (picked by Luke 2026-10-19)
**Safety orange `#FF7A1A` is locked** (`Theme.ACCENT`, 255 122 26) and stays in every option. Indicators stay amber `#F2C230` = heat / warning and green `#7FD36B` = powered / ready (never colour alone). Rarity colours are unchanged. **Picked: B — Steel Town.** In code: `Client/Theme.luau` (UI) and the Blender palette in `assets/blender/build_bench_mill.py` (game branch `feat/palette-steel-town`). A, C and D stay listed for reference only.

| Role | **A — Field Unit** (today) | **B — Steel Town** | **C — Coal & Rail** | **D — Hollow** |
|---|---|---|---|---|
| Feel | Rugged military gear | Mill town: charcoal steel, rust, cream | Coal, red-oxide primer, rail brown | Mountain forest, slate, birch |
| Dark base | Graphite `#2C2F22` | Charcoal `#2B2D2F` | Coal `#1F1F1E` | Deep pine `#2F3D33` |
| Main panel | Olive drab `#4B5039` | Weathered steel `#5E6B73` | Red-oxide `#8A3B2A` | Slate `#4E5A5E` |
| Earth tone | Olive dark `#2C2F22` | Rust `#7A4A30` | Rail brown `#5A4632` | Rust `#8B5A3C` |
| Light / labels | Stencil `#C9C7A8` | Cream `#E8DFC8` | Ash cream `#E2D6B8` | Birch `#ECE5D2` |
| Accent | Orange `#FF7A1A` | Orange `#FF7A1A` | Orange `#FF7A1A` | Orange `#FF7A1A` |

Final values (Steel Town): charcoal `#2B2D2F`, dark charcoal `#1E2022`, weathered steel `#5E6B73`, dark steel `#3E474D`, rust `#7A4A30`, cream `#E8DFC8`, safety orange `#FF7A1A`; indicators amber `#F2C230`, green `#7FD36B`. Change these here and in both code files together.

## Reference files (`Assets/`)
These are references from 2026-10-14/15, not final assets.

| File | Use |
|---|---|
| `Futuristic Glowing Industrial Furnace.png` | E-Forge shape and glowing chamber (no conveyor) |
| `Orange-Trimmed Sci-Fi Generator.png` | Generator body, vents, green lights |
| `Industrial Factory Asset Sheet.png` | Machine states and shared palette |
| `Futuristic Game Asset Concept Sheet.png` | Machine / item / UI family cohesion |
| `Industrial Sci-Fi Asset Showcase.png` | Mood; reduce detail for Roblox |
| `Meshy_AI_Neon_Forge_Station_20261014_texture.stl` | Generated E-Forge draft (needs Blender clean-up) |
| `Meshy_AI_Neon_Power_Core_20261014_texture.stl` | Generated Generator draft (needs Blender clean-up) |

Game models now come from scripted Blender builds — see [[AI & Game Workspace/AI Research & Training/Asset Generation Workflow]]. The UI mockups live on the Claude Design canvas (*GRIDFALL Terminal Mockups*).
