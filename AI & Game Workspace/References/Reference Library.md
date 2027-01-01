# Reference Library

Visual direction, colour options, design canvases and the reference files in `Assets/`. Updated 2026-10-20.

## Visual direction
- **World and machines:** stylized industrial near-future, chunky readable silhouettes, grounded (weathered steel and charcoal panels, rust and cream details, safety-orange trim). Machines share a family look but never the same silhouette.
- **UI:** style **A+ "Stencil Plate"** (2026-10-19) in Steel Town colours — charcoal square/cut-corner panels, cream plates, big condensed numbers, coloured octagon controller glyphs; no rounded bubbles. The Terminal keeps its green-screen look. Rules, values and the reference image: [[AI & Game Workspace/Game Design/UI & Screens]].
- **Merv:** charcoal body, orange duct rims, one round eye, patched battery pack, blank MER-1 plate. Faction re-flash (*proposal*) = recolour the rims + a decal on the plate, never a new shape.
- **Light as state:** orange = heat / working, green = powered / ready; rarity shows as a coloured glow. Never colour alone — add an icon or text.
- Keep detail restrained: no pipe-and-cable clutter, no tiny fake text.

## One consistent style (locked 2026-10-19)
- **Every model, the whole map and all UI share one GRIDFALL look** — the same trim, bolts, status lamps, hazard stripes, label plates and colours everywhere, so a lamp on a machine, a lamp on a building and a lamp on the HUD look like the same object.
- **Props and machines fit the time and place:** Kessler Valley a few years after the 2079 Brownout (Luke 2026-12-31; was ~20) — old Appalachian steel-and-rail town buildings, and near-future tech that has been patched and repaired ever since. **Some of it still looks brand new** (Luke 2026-12-31); don't put rust on everything. Ask of every prop: *would this be found in Kessler, or rebuilt from what was?*
- **Roblox-simple, not realistic:** big readable shapes, chamfers over fine curves, few parts, detail only where it tells the player something; stylized like a toy model of the real thing, not a CAD copy.
- **Gate:** no new model, map piece or UI screen merges until it fits these rules.

## Colours — palette B "Steel Town" (picked by Luke 2026-10-19)
**Safety orange `#FF7A1A` is locked** (`Theme.ACCENT`, 255 122 26) and stays in every option. Indicators stay amber `#F2C230` = heat / warning and green `#7FD36B` = powered / ready (never colour alone). Rarity colours are unchanged. **Picked: B — Steel Town.** In code: `Client/Theme.luau` (UI) and the Blender palette `GF_Palette.png` (merged, game PR #15). A, C and D stay listed for reference only.

| Role | **A — Field Unit** (retired) | **B — Steel Town** | **C — Coal & Rail** | **D — Hollow** |
|---|---|---|---|---|
| Feel | Rugged military gear | Mill town: charcoal steel, rust, cream | Coal, red-oxide primer, rail brown | Mountain forest, slate, birch |
| Dark base | Graphite `#2C2F22` | Charcoal `#2B2D2F` | Coal `#1F1F1E` | Deep pine `#2F3D33` |
| Main panel | Olive drab `#4B5039` | Weathered steel `#5E6B73` | Red-oxide `#8A3B2A` | Slate `#4E5A5E` |
| Earth tone | Olive dark `#2C2F22` | Rust `#7A4A30` | Rail brown `#5A4632` | Rust `#8B5A3C` |
| Light / labels | Stencil `#C9C7A8` | Cream `#E8DFC8` | Ash cream `#E2D6B8` | Birch `#ECE5D2` |
| Accent | Orange `#FF7A1A` | Orange `#FF7A1A` | Orange `#FF7A1A` | Orange `#FF7A1A` |

Final values (Steel Town): charcoal `#2B2D2F`, dark charcoal `#1E2022`, weathered steel `#5E6B73`, dark steel `#3E474D`, rust `#7A4A30`, cream `#E8DFC8`, safety orange `#FF7A1A`; indicators amber `#F2C230`, green `#7FD36B`. Change these here and in both code files together. Garage-only extras (R31a, 2026-12-20): bench wood `#B07A45`, pegboard tan `#C9A574`, concrete `#6B6F72` — rules in [[AI & Game Workspace/Game Design/Garage Style Sheet]].

## Style references
- **2026-12-24 unboxing ref** (Build an AI clip from Luke, 30 s; link kept out of this public vault). Seconds 2-10: flatten boxes, carry the stack, recycling bin. Seconds 24-29: breaker panel (for Electrical). Notes: [[AI & Game Workspace/Game Design/Core Loop]] §4e3.
- **2026-12-19 toon / proportion refs** (Weird Gun Game, Build an AI, icon sheets, cartoon packs): [[AI & Game Workspace/References/Style Refs 2026-12-19]] — files in `Assets/Style Refs 2026-12-19/`.

## Design canvases (Claude Design) and their exports
Agents can't open a canvas — they read the **PNG exports** in `Assets/UI/`.

| Canvas | Board | Export |
|---|---|---|
| **GRIDFALL UI Directions** (2026-10-19) | **A+** = the picked HUD style (A "Stencil Plate" + some of C's flash). A, B "Control Room", C "Hazard Signage" kept for comparison | `Assets/UI/GRIDFALL_HUD_Aplus_reference.png` |
| **E-Forge & Generator Concepts** (2026-11-04) | Picked for the E-Forge + Generator rework: look-at prompts, E-Forge slide-open Operation + Chips panels (models are placeholders) | `Assets/UI/GRIDFALL_EForge_*.png`, `Assets/UI/GRIDFALL_Generator_*.png` — rules in UI & Screens §9 |
| *GRIDFALL Terminal Mockups* (2026-10-14) | Older Field Unit-era Terminal + Bench Mill HUD | — (Terminal layout only; its colours and rounded style are retired) |

UI sprites for Roblox (white, tint with `ImageColor3`) live in the game repo's `assets/ui/`: `ui_chamfer_9slice.png` (9-slice, 64 px, 12 px cuts, `SliceCenter` 16,16,48,48), `ui_octagon_glyph.png` (controller button), `ui_hazard_stripe_tile.png` (tile).

## Reference files (`Assets/`)
Mood references from 2026-10-14/15, not final assets. They are **neon / sci-fi** — use them for shapes only; Kessler's look is weathered and grounded.

| File | Use |
|---|---|
| `Futuristic Glowing Industrial Furnace.png` | E-Forge shape and glowing chamber (no conveyor) |
| `Orange-Trimmed Sci-Fi Generator.png` | Generator body, vents, green lights |
| `Industrial Factory Asset Sheet.png` | Machine states and shared palette |
| `Futuristic Game Asset Concept Sheet.png` | Machine / item / UI family cohesion |
| `Industrial Sci-Fi Asset Showcase.png` | Mood; reduce detail for Roblox |

The two Meshy STL drafts (23 MB, never used) were removed 2026-10-21; they're in git history. Game models come from scripted Blender builds or code-built parts — see [[AI & Game Workspace/AI Research & Training/Asset Generation Workflow]].
- [[AI & Game Workspace/References/Bench & UI Refs 2026-12-20]] — 7 Roblox shots (2026-12-20): gun cleaning screen, minimal base HUD, button shine, breaker panel, garage door in/out, bench front view. Feeds R33d, R33h, R33i, R33j, R16f.
