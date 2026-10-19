---
title: Art Direction & World
date: 2026-10-19
tags: [design, art, world, setting]
aliases: [Art Direction, Visual Identity, Style Guide, Visual Style Guide, World, Regions, Setting]
---

# Art Direction & World

**The one page for how GRIDFALL looks and where it takes place.** Set by Luke on 2026-10-19 (the "Authoritative Theme & Visual Direction Update"). It replaces the old one-line direction "stylized industrial near-future" from [[AI & Game Workspace/References/Reference Library]]. Gameplay is unchanged — this is a look-and-setting revision, not a reboot. Lines marked *proposal* or listed under **Open decisions** wait for Luke.

> [!abstract] Identity
> **Alternate-History American Industrial Retro-Futurism.** A recognizable American world of towns, machine shops, rail, ports and power plants — shaped by manufacturing, electrical infrastructure, repair culture, industrial decline and technological renewal. Familiar and grounded, never a generic sci-fi or survival look.

ELI5: picture a normal American factory town, but its technology took a different path — chunky 1980s-style control panels, old atomic-age brand logos, some new solar gear going up — and every machine looks like a real thing someone built and services.

## 1. Style hierarchy
The styles are **tools with jobs**, not equal layers on every asset. Pick the one that owns the job; borrow from others only as accents.

| Rank | Style | Its job | Use it on | Don't |
|---|---|---|---|---|
| **Foundation** | **Industrial Americana + Industrial Retro-Futurism** | Architecture, machinery, infrastructure, materials, atmosphere | Brick main streets, modest houses, garages, workshops, warehouses, industrial parks, rail, substations, ports; painted steel, concrete, glass, rubber, oxidized metal, worn labels, service panels | Make every place ruined, dirty or dystopian. Industrial Brutalism and Machine Age Modernism may shape *big* facilities only |
| **Primary — technology** | **Cassette Futurism** (1970s–80s) | How tech looks and feels to touch | Machine controls, power equipment, the Terminal, control cabinets, CRT-style screens, toggle switches, status lamps, dials, readable gauges | Magic-looking tech; touchscreens floating in air |
| **Primary — graphics** | **Retro Technical Publishing** | Explaining parts and machines | Drawing templates, exploded/assembly views, numbered callouts, part inspection, catalogs, blueprints, manuals, schematic lines, grids, halftone print texture | Decorative "blueprint" noise that hurts readability |
| Secondary | **Neo-Brutalism** (graphic design, not buildings) | Bold UI layout and hierarchy | Inventory, machine/part pickers, contract and mission dashboards, catalogs, menus, info panels, promo graphics: thick borders, blocky geometry, high contrast, assertive type | Turn in-world buildings into concrete brutalism |
| Secondary | **Atompunk** | Alternate technological history | Legacy machines, old manufacturer brands and ads, experimental/research equipment, optimistic period graphics | A universal 1950s theme |
| Secondary | **Solarpunk** | Restoration and renewal | Solar/wind/battery gear, restored workshops, rebuilt neighbourhoods, community projects, environmental recovery — the visual payoff of power progress | Replace the industrial identity; it grows *on* the industry |
| Selective | **Y2K Futurism** | High-tier / advanced digital | Advanced electronics, high-tier or experimental machines, corporate tech, special digital interfaces: chrome, translucent plastic, metallic gradients, rounded forms as **accents** | Apply chrome and gloss everywhere |
| Supporting | **VHS / analog media + retro comic art** | Story and marketing | Recovered recordings, briefings, loading screens, promo/lore art, historical documents; occasional scanline or printed-comic texture | Run distortion over normal gameplay or any manufacturing screen |

**Tech-tier read (*proposal*):** worn atompunk legacy gear → working cassette-futurist shop gear → clean Y2K-accented high tier, with solarpunk marking restored power. Visual sophistication tells the player how advanced a machine is.

## 2. Consistency rules
1. **Function before decoration.**
2. **Readable silhouettes** and an obvious mechanical purpose.
3. **Consistent** materials, lighting, typography and colour conventions.
4. **Visual progression** shows capability, condition and tech level.
5. **Wear is purposeful** — where hands, weather and heat would cause it — not sprayed on everything.
6. Advanced tech can be **cleaner and more precise** while staying industrial.
7. Each region has **its own architecture** but is clearly the same world.
8. **Effects never hurt gameplay readability.**
9. **Achievable in Roblox** — part and triangle budgets, few textures, mobile performance (see [[AI & Game Workspace/AI Research & Training/Asset Generation Workflow]]).
10. **References inspire; never copy** other games, franchises or specific designs.

Kept from earlier rules: never show state by colour alone (add icon or text); no tiny fake text or real brand marks; products stay fictional and abstract.

## 3. Palette (draft — not final)
- **Base:** charcoal, concrete gray, muted earth tones, aged cream.
- **Accent:** safety orange.
- **Indicators:** restrained amber and green (orange/amber = heat, working, warning; green = powered, ready).
- **Regional / renewal accents:** blues, teals and greens for coast and restored energy sites.
- The locked **Field Unit** UI colours (olive, graphite, safety orange, `Client/Theme.luau`) already sit inside this range and stay in use until Luke approves final values. **Final hex values get written here only after review.**

## 4. Guidance by area

### Machines and equipment
- Look **manufacturable and serviceable:** access panels, fasteners, cable glands, nameplates, handwheels, guards, vents.
- Controls are **cassette-futurist:** physical switches, chunky buttons, status lamps, analog dials, small CRT-style readouts with large readable numbers.
- Each machine has its own silhouette; shared family details (paint, trim, lamp style) tie them together.
- Existing models (Bench Mill, E-Forge, Generator, Terminal) **stay as built**; the Bench Mill's LED rings already read as status lamps. Future passes lean toward lamps/dials over light strips — no rebuild required.

### Environments
- **Low- and mid-rise** American towns, not skyscraper skylines. Larger industrial and research facilities where they belong.
- Environments show **decline and renewal side by side**: a closed mill next to a busy repair shop, a dead substation next to new solar panels.
- Wear tells a story (rust under drip lines, faded paint on sun-facing walls), not uniform grime.

### UI
- **Layout:** neo-brutalist structure — thick borders, blocky panels, strong hierarchy, high contrast, big numbers.
- **Machine views and assembly:** retro technical publishing — drawing templates, numbered callouts, exploded views, dimension-style lines (game values only, never real dimensions).
- **In-world screens (Terminal, machine displays):** cassette-futurist CRT look.
- The locked **cartoony** HUD/menu style (chunky rounded icons, thick outlines) and **Field Unit** colours stay; they combine with neo-brutalist borders and hierarchy. Details: [[AI & Game Workspace/Game Design/UI & Screens]].

### Products, items and icons
- Products stay fictional; rarity still shows as glow/UI colour, not a different mesh.
- Icons: model renders or drawn icons in the cartoony Field Unit style; catalog/inspection views may use technical-drawing presentation.

### Concept art, loading screens, marketing
- Atompunk ads, technical-catalog layouts, retro comic and VHS treatments fit here — the strongest place for the secondary styles.
- Concept images are **inspiration only**; every in-game asset still goes through the Blender pipeline.

## 5. The world

### Shape
A **fictionalized United States** players will eventually travel across. A **persistent workshop is home**; missions and contracts introduce other places, problems, materials and infrastructure.

### Home District — the MVP setting
A **middle-class American industrial town**: residential streets, a downtown with brick storefronts, garages and repair shops, an industrial park, rail, a dark substation, and your modest garage workshop. All current and near-term work (plots, garage, rooms, raids, arena, the Relight campaign) lives here.
- The current name for this area is **Kessler** (Kessler Valley, Kessler Substation — see [[AI & Game Workspace/Game Design/Progression & Campaign]]). Appalachian steel-and-rail details may stay as **local flavour**, but they are not the identity of the whole game.

### Future regions — ideas, **not approved production content**
| Region | Character |
|---|---|
| **Manufacturing Belt** | Factories, machine shops, rail yards, foundries, warehouses, industrial supply |
| **Coastal Network** | Working harbours, shipyards, marine repair, ports, coastal power, weathered commercial districts |
| **Energy Frontier** | Low-rise towns, big power plants, renewables, substations, research sites |
| **Advanced Industrial Corridor** | Specialized factories, research centres, precision shops, advanced engineering |

*Proposal:* these map naturally onto **New Grid** sectors after rebirth ("MERIDIAN had backups in other valleys" → other regions). Nothing here adds MVP scope: **no open world, no nationwide map**.

### Story boundaries
- The **cause of the industrial decline, the tech history and the national storyline stay open** beyond what is already locked.
- Already locked (2026-10-19): the Relight + MERIDIAN campaign, Merv, the three factions, the dark substation. How the **Brownout** fits the new identity is an open decision below.

## 6. Open decisions for Luke
1. **Brownout date (2079).** A far-future date fights an *alternate-history* retro look. *Proposal:* drop the year, or move the divergence into the past so the tech froze around the cassette era.
2. **How dark is the world?** The old text says the grid "shut down for good", a derelict valley and *survivors*. The new direction wants functioning, familiar towns with decline *and* renewal. *Proposal:* the Brownout becomes a long, severe grid failure that hollowed out industry, but towns, businesses and neighbours still exist; contract senders become locals/clients rather than survivors. (Terminal code text says "survivors" — a later code pass if this changes.)
3. **Region names and whether rebirth sectors = regions.**
4. **Final palette values** (section 3), and whether olive stays as the UI base.
5. **Tech-tier visual ladder** (section 1 proposal).
6. **Retire the old neon/sci-fi reference images** as mood boards, or keep them? (They predate this direction.)

Related: [[AI & Game Workspace/Game Design/Game Direction]] · [[AI & Game Workspace/Game Design/UI & Screens]] · [[AI & Game Workspace/AI Research & Training/Asset Generation Workflow]] · [[AI & Game Workspace/References/Reference Library]] · [[AI & Game Workspace/Game Design/Progression & Campaign]]
