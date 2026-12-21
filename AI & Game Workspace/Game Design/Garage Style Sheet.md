# Garage Style Sheet (R31a, 2026-12-20)

One look for the whole garage: clean to see over and over, readable in 3 seconds, realistic in its ways but Roblox at heart. Every R31 chunk (and anything built in the garage after) follows this page. Visual board: https://claude.ai/artifact/4rQQKov3ew6twe1KqiyEhw (private to Luke until shared).

**Spec vs mood.** This page is the spec (exact values, rules). [[AI & Game Workspace/References/Garage/interior.png]] and `signage-kit.png` are the **mood** only — their orange frames, orange lamp shades, orange floor lines and logo floor stencil are **not** followed (they break the orange rule). A generated image (ChatGPT etc.) can add mood, never values.

## 1. Palette (Steel Town, see [[AI & Game Workspace/References/Reference Library]])
| Colour | Hex | Use |
|---|---|---|
| Dark charcoal | `#1E2022` | shadows, UI panels |
| Charcoal | `#2B2D2F` | walls, trim |
| Dark steel | `#3E474D` | frames, rails, beams, lamp shades, sign plates |
| Weathered steel | `#5E6B73` | machines, garage door |
| Rust | `#7A4A30` | wear, small accents |
| Cream | `#E8DFC8` | text, floor paint lines |
| Safety orange | `#FF7A1A` | **usable things only** |
| Amber / green | `#F2C230` / `#7FD36B` | working-warning / ready-powered (always with a word or icon) |
| *New:* bench wood | `#B07A45` | bench top only |
| *New:* pegboard tan | `#C9A574` | pegboards |
| *New:* concrete | `#6B6F72` | floor |

## 2. Surfaces
Walls charcoal Metal with vertical ribs, no rust stains · roof inside dark-steel panels + beams · floor smooth concrete, cream paint lines only (no neon) · door weathered-steel sections with a window row, frame dark steel · bench top thick warm wood with a rounded front edge · pegboard tan · machines weathered-steel body on a charcoal base · props chunky, few polygons, solid colours, gentle bevels.

## 3. The orange rule — orange means "you can use this"
**Keep orange:** door handle / grip · ladder rails · one start handle or button per machine · power-box door, fuse, loose wires (R15c) · sockets glowing when a held part fits (R30) · forklift body (drivable) · proving-yard firing line.
**Change (applied in R31c–R31f), from the `GarageParts.luau` audit:**
| Piece (code name) | Now | Becomes | Chunk |
|---|---|---|---|
| `Jamb` (door jambs) | orange | dark steel | R31c |
| `CatwalkRail`, `CatwalkPost` | orange | dark steel | R31f |
| `Deco_CrateSpot` | orange neon | cream paint (SmoothPlastic) | R31f |
| `SpotLine` (expansion outlines) | orange neon | cream dashed paint | R31f |
| Lamp shades (Blender shell) | orange | dark steel, warm bulb | R31f |
| Machine hazard stripes | orange-black | yellow-black | R31e |
| Big orange slab seen outside the garage (Luke photo 2026-12-20) | orange | find it, recolour | R31f |

## 4. Signs — one style
Station plate: dark-steel plate, weathered-steel border, cream Montserrat text, one line icon, the station's name in caps + what you do there in a few words: ASSEMBLE *Build your gun* · CLEAN *Scrub parts clean* · PAINT *Colour your gun* · MILL *Cut receivers* · LATHE *Turn barrels* · TERMINAL *Orders + shop*. No short codes (Luke 2026-12-20). **No orange on signs.** Same plate on every station, mounted at head height above it. Replaces machine-name stencils (already removed) and any other sign style.

## 5. Indicator bubble (mock round 1 of 2 — on the board)
One rounded pill per station, floating above it: round icon disc + name + state line, colour by state, a soft top gloss, Montserrat. States: **Ready** green · **Working 0:42** amber · **Needs you** orange · **Locked · Rank N** grey. Grows as you come close, fades with distance and inside a machine view. Replaces the floating name tags (R31b). Controller / touch read the same (no buttons in it).

## 6. Modelling rules (lessons from R16e and Luke's 2026-12-20 photos)
1. **Scale first:** character ≈ 5 studs, bench top 3 studs high, door opening 12 × 10 (`GarageRules`). Every model is measured against these before export.
2. **Structure is scripted** (walls, roof, door, frame, bench, machines — exact sizes from `GarageRules`); **props are sourced** (CC0 / Creator Store / generated) then cleaned up. Never hand-script a prop.
3. **No gaps:** the door fills its opening to 0.1 stud — measured in Studio, not guessed.
4. **Nothing clips:** a gun or part on the bench sits in a holder, 0.5 stud clear of the pegboard.
5. **One look:** only these colours; a grey-box stand-in is replaced, never left beside a finished model.
6. **Claude checks first:** render / Studio screenshot and fix before Luke sees it.
7. **Part sizes are a code problem, not a model problem:** wacky part sizes and odd attachment fits come from per-part scaling — fixed by R22 (shared scale + envelopes), not by re-modelling.
