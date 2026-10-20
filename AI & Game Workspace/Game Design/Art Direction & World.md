---
title: Art Direction & World
date: 2026-10-19
tags: [design, art, world, setting]
aliases: [Art Direction, Visual Identity, Style Guide, Visual Style Guide, World, Setting, House style]
---

# Art Direction & World

**The one page for how GRIDFALL looks and where it takes place.** Rewritten 2026-10-19 (night). Earlier that day an "Alternate-History American Industrial Retro-Futurism" pass (farming town, late-2030s Brownout, a style hierarchy, future US regions) was tried and then **reversed by Luke**. The setting is back to the Appalachian Kessler Valley. Three things from that pass stay: one house style everywhere, period-right and Roblox-simple props, and the locked orange. Lines marked *proposal* wait for Luke. The old pass is in git history.

> [!abstract] Identity
> **Stylized industrial near-future, grounded and weathered.** An old Appalachian steel-and-rail valley ~20 years after the grid died, where survivors keep near-future tech running with patches, adapters and swapped parts.

ELI5: picture an old mill town in the mountains — brick factories, rail yards, a dead power substation. Before the lights went out it had fancy future tech; twenty years later people are still fixing that tech with whatever they can find. Everything in the game should look like it belongs there.

## 1. The world
- **The Brownout (2079):** a solar storm and **MERIDIAN**, the AI that ran the continental grid, shut the power down for good. MERIDIAN still sends **grid drones** — the raid and arena enemies.
- **Kessler Valley, ~20 years later:** an old **Appalachian steel-and-rail corridor** — derelict factories, rail yards, substations, brick streets, modest houses, garages. You rebuild a workshop on a plot in the valley.
- **Survivors, working together:** factions, neighbours and other workshops trade, help in raids and depend on each other's parts. Hard world, hopeful theme: repair and cooperation, not ruin and despair.
- **The map centre:** the dark **Kessler Substation**, the Rail Depot and the central spawn, with the plot ring around them — [[AI & Game Workspace/Game Design/Progression & Campaign]] §6, Roadmap Phase E.
- **After the campaign:** New Grid rebirth moves you to another dark valley where MERIDIAN kept a backup. *Proposal:* each sector gets its own landmark and local architecture but stays clearly the same world. No open world for the MVP.

## 2. One house style (locked 2026-10-19)
Every model, the whole map and all UI share **one GRIDFALL look**. The same trim, bolts, status lamps, hazard stripes, label plates and colours appear everywhere, so a lamp on a machine, on a building and on the HUD read as the same object.

**Time and place check — ask of every prop:** *would this be found in Kessler, or rebuilt from what was?* Buildings are old Appalachian steel-town architecture. Technology is near-future tech from before 2079, **patched for 20 years**: it shows repairs, adapters and swapped parts. Only high-tier gear looks factory-fresh.

**Roblox-simple, not realistic:**
- Big readable shapes first; chamfers instead of fine curves; few parts per prop.
- Detail only where it tells the player something (a handle, a lamp, a hazard stripe); no cable spaghetti, tiny screws or fake text.
- One shared palette texture; stylized, closer to a toy model of the real thing than a CAD copy.
- Part and triangle budgets that run on mobile and console — [[AI & Game Workspace/AI Research & Training/Asset Generation Workflow]].

**Shared detail kit (*proposal* — build before the next model batch):** a small set of repeated details used everywhere — panel trim, bolt and rivet style, status lamp, hazard stripe, label plate, handle, vent — built once as a shared Blender script module. The same shapes drive the UI (cut corners, plates, stripes), so the HUD looks like it was made in the same shop.

**Gate:** no new model, map piece or UI screen merges until it fits this section.

## 3. Rules that always apply
1. Function before decoration; an obvious mechanical purpose.
2. Readable silhouettes; machines share a family look but never the same silhouette.
3. Wear is purposeful — where hands, weather and heat would cause it — not sprayed on everything.
4. **Light as state:** orange = heat / working, green = powered / ready; rarity shows as a coloured glow. **Never colour alone** — add an icon or a word.
5. Effects never hurt readability, least of all on machine screens.
6. Products stay fictional and abstract; no real brand marks; no tiny fake text.
7. References inspire; never copy other games, franchises or specific designs.

## 4. Palette — B "Steel Town" (picked 2026-10-19)
| Role | Colour |
|---|---|
| Charcoal (panels) | `#2B2D2F` · dark `#1E2022` |
| Weathered steel | `#5E6B73` · dark `#3E474D` |
| Rust | `#7A4A30` |
| Cream (plates, labels, big numbers) | `#E8DFC8` |
| **Safety orange (locked)** | **`#FF7A1A`** (`Theme.ACCENT`, 255 122 26) |
| Indicators | amber `#F2C230` = heat / warning · green `#7FD36B` = powered / ready |

In code: `Client/Theme.luau` (UI) and the Blender palette `GF_Palette.png` (game PR #15). Change them here and in both code places together. Rarity colours are unchanged. The Bench Mill FBX still has the old olive texture until it is re-exported.

## 5. Guidance by area

### Machines and equipment
- Manufacturable and serviceable: access panels, fasteners, handwheels, guards, vents, nameplates.
- Controls are chunky and physical: switches, big buttons, status lamps, dials, small screens with large readable numbers.
- The Bench Mill model **stays as built** (its orange LED rings read as status lamps). Once the shared kit exists, every machine — including the placeholder E-Forge, Generator and Terminal — is checked against §2 and rebuilt where it doesn't fit.

### Merv
Charcoal body, orange duct rims, a single round eye, a patched battery pack; a blank MER-1 label plate (text goes on in Roblox). Damaged until "Merv's Bracket". **Faction re-flash** (*proposal* for the look): the faction's paint on the duct rims and a decal on the label plate; body shape never changes, so he's always recognizably Merv.

### Environments
- Low- and mid-rise mill-town buildings; big industrial facilities where they belong.
- **Decline and renewal side by side:** a closed mill next to a busy repair shop, a dead substation next to new solar panels. Power progress is the visual payoff.
- Wear tells a story (rust under drip lines, faded paint on sun-facing walls), not uniform grime.

### UI
**Style A+ "Stencil Plate"** (locked 2026-10-19): charcoal cut-corner panels, cream label plates for key numbers, condensed bold type, hazard-stripe trim, polished coloured octagon controller glyphs. Full rules: [[AI & Game Workspace/Game Design/UI & Screens]] (Look). The Terminal and machine screens keep an in-world screen look.

### Icons
Model renders or drawn icons in the A+ style: flat shapes, a cream plate or charcoal tile, an orange accent; no rounded bubbles.

### Concept art, loading screens, marketing
Concept images are inspiration only; every in-game asset goes through the Blender pipeline. Loading screens and promo art may use more atmosphere (dusk light, haze) than gameplay screens.

## 6. Open decisions for Luke
1. Approve building the **shared detail kit** (§2) before the next model batch.
2. Merv's faction re-flash look (§5).

Related: [[AI & Game Workspace/Game Design/Game Direction]] · [[AI & Game Workspace/Game Design/UI & Screens]] · [[AI & Game Workspace/AI Research & Training/Asset Generation Workflow]] · [[AI & Game Workspace/References/Reference Library]] · [[AI & Game Workspace/Game Design/Progression & Campaign]]
