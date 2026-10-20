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

ELI5: picture an old middle-class American farm town — main street, feed store, grain elevator, pole barns — that got tech we don't have yet right before the grid went down in the late 2030s. Twenty years on, people are still patching that tech with chunky, cassette-era-style parts. Every prop should look like it belongs in that town in that time, and stay simple enough for Roblox.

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

**Tech-tier ladder (locked 2026-10-19):** worn atompunk legacy gear → working cassette-futurist shop gear → clean Y2K-accented high tier, with solarpunk marking restored power. Visual sophistication tells the player how advanced a machine is.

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

## 2b. The GRIDFALL house style (Luke, 2026-10-19)
The styles above are ingredients. **GRIDFALL needs its own recognizable theme**, applied the same way to **every model, the whole map and all UI** — not a mix that changes from asset to asset.

**Time and place check — every prop:**
- **Buildings:** lots of **old middle-class farming-town** architecture — brick main streets, feed and hardware stores, grain elevators, co-ops, farmhouses, barns, metal pole barns, water towers, small factories and garages.
- **Technology:** things that **don't exist yet** but would by the **late 2030s**, built right before the Brownout and **patched for ~20 years** since. It shows repairs, adapters and swapped parts; only high-tier gear looks factory-fresh.
- **Ask of every prop:** *would this exist in a late-2030s American farm town, or be rebuilt from what did?* If not, change it.

**Roblox-simple, not realistic:**
- Big readable shapes first; chamfers instead of fine curves; few parts per prop.
- Detail only where it tells the player something (a handle, a lamp, a hazard stripe); no cable spaghetti, tiny screws or fake text.
- One shared palette texture; stylized, not photoreal — closer to a toy model of the real thing than a CAD copy.

**One shared kit (*proposal* — build before the next model batch):**
- A small set of repeated details used everywhere: panel/trim profile, bolt and rivet style, status lamp, hazard stripe, label plate, handle, vent. Built once as a shared Blender script module so every model uses the same pieces.
- The same kit's shapes and colours drive map props and UI (frames, icons, buttons), so a lamp in the world, on a machine and on the HUD look like one object.
- **Gate:** no new model, map piece or UI screen merges until it passes this section and §2.

## 3. Palette — choose one (Luke picks; orange is fixed)
> [!success] Picked 2026-10-19: **B "Steel Town"** — charcoal `#2B2D2F`, weathered steel `#5E6B73`, rust `#7A4A30`, cream `#E8DFC8`, safety orange `#FF7A1A`. Built into `Client/Theme.luau` and the Blender palette (game PR #15). The table below is the earlier option set, kept for reference.

**Locked:** our safety orange **`#FF7A1A`** (`Theme.ACCENT`, 255 122 26) stays in every option. Indicators stay amber = heat / warning, green = powered / ready, never colour alone. Rarity colours are unchanged. The current **Field Unit** colours stay in use until Luke picks.

| Role | **A — Workshop Classic** | **B — Field Unit Evolved** | **C — Farm Town** |
|---|---|---|---|
| Feel | Neutral shop floor: concrete, charcoal, cream | Today's olive look, warmed up | Barn, brick and sky; most "small town" |
| Dark base | Charcoal `#2B2D2F` | Graphite `#33373B` | Charcoal `#2E2A27` |
| Mid base | Concrete gray `#8A8D8F` | Olive `#5B6142` | Barn red-brown `#7A3B2E` |
| Light / paper | Aged cream `#E8DFC8` | Sand `#CBBF9A` | Aged cream `#EDE3CC` |
| Earth tone | Rust brown `#6B5A45` | Olive drab `#4B5039` | Field tan `#B59A6A` |
| Accent | Safety orange `#FF7A1A` | Safety orange `#FF7A1A` | Safety orange `#FF7A1A` |
| Indicators | Amber `#F2A900` · Green `#5FBF4A` | Amber `#F2C230` · Green `#7FD36B` | Amber `#F2A900` · Green `#5FBF4A` |
| Renewal / coast extra | Teal `#3E7C7F` | Teal `#3E7C7F` | Sky teal `#4F8A8B` |

After the pick: write the final values here, then update `Client/Theme.luau` and the Blender palette texture (`GF_Palette.png`) together in one task.

## 4. Guidance by area

### Machines and equipment
- Look **manufacturable and serviceable:** access panels, fasteners, cable glands, nameplates, handwheels, guards, vents.
- Controls are **cassette-futurist:** physical switches, chunky buttons, status lamps, analog dials, small CRT-style readouts with large readable numbers.
- Each machine has its own silhouette; shared family details (paint, trim, lamp style) tie them together.
- The Bench Mill model **stays as built** for now (its LED rings read as status lamps). Once the shared kit exists, every machine — including today's placeholder E-Forge, Generator and Terminal — is checked against §2b and rebuilt where it doesn't match.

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
- Concept images are **inspiration only**; every in-game asset still goes through the Blender pipeline. The old neon/sci-fi references and Meshy drafts were deleted 2026-10-19; new references get made for this direction.

## 5. The world

### Shape
A **fictionalized United States** players will eventually travel across. A **persistent workshop is home**; missions and contracts introduce other places, problems, materials and infrastructure.

### Home District — the MVP setting
A **middle-class American farming town** with an industrial edge: residential streets, a brick main street, feed store and co-op, grain elevator and barns, garages and repair shops, an industrial park, rail, a dark substation, and your modest garage workshop. All current and near-term work (plots, garage, rooms, raids, arena, the Relight campaign) lives here.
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
- Already locked (2026-10-19): the Relight + MERIDIAN campaign, Merv, the three factions, the dark substation.
- **The Brownout: late 2030s** (was 2079). The game takes place about 20 years after. Tech built up to the Brownout is "future" to us but old and patched to the player.
- **Survivors stays.** The world is hard, but the theme is **shops working together**: neighbours, factions and other workshops trade, help in raids and depend on each other's parts. Survival through cooperation and repair, not ruin and despair.

## 6. Open decisions for Luke
1. ~~**Palette**~~ — picked: Steel Town (2026-10-19).
2. **Region names** and whether rebirth sectors = regions — later.
3. **House-style kit** (§2b): approve building the shared kit before the next model batch.

Answered 2026-10-19: Brownout moved to the **late 2030s**; **survivors** stays, with shops working together; tech-tier ladder locked; old neon references and generated models deleted (new ones will be made).

Related: [[AI & Game Workspace/Game Design/Game Direction]] · [[AI & Game Workspace/Game Design/UI & Screens]] · [[AI & Game Workspace/AI Research & Training/Asset Generation Workflow]] · [[AI & Game Workspace/References/Reference Library]] · [[AI & Game Workspace/Game Design/Progression & Campaign]]
