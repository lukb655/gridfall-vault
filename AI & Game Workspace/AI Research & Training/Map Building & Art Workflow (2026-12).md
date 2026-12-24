---
title: Map Building & Art Workflow (2026-12)
date: 2026-12-24
tags: [research, map, workflow, assets, animation]
---

# Map building and art workflow (research 2026-12-24)

Luke, after seeing renders of the first street: no more building junk and going back over it; **greybox first, then cover it with models and textures**, and use premade assets that fit our style. This page is the way we build places from now on. The map itself: [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]] § Map.

**How sure is this?** *Official* = Roblox's own docs. *Practice* = level design books and developers. *Ours* = Claude's choice or sum. Nothing here has been tested in our game yet.

## 1. What went wrong with the first street
- It went straight to a "finished" look. Nobody walked it while changes were still cheap.
- It was built round the old garage circle, not the map Luke approved. **Garages are 160 studs from their neighbours; on draft 8 it is about 1,230 to 1,720.**
- The hills are plain balls, and the tests only checked that things don't overlap, not that they look right.

## 2. The five steps (every new place)
| Step | What it is | Done when |
|---|---|---|
| **1 Goal + board** | One line on what the player does there, plus 5-10 real photos and 1-2 Roblox games | Luke says "yes, that feeling" |
| **2 Greybox** | Real sizes, plain blocks, plain ground, a few flat colours. No textures, no props | **Luke has walked and driven it** and says the layout is right |
| **3 Finished corner** | One small piece taken all the way: ground, trees, props, light, sound | Luke would post a clip of it, and it runs well on a phone |
| **4 Cover the rest** | Swap grey blocks for the same approved kit, big shapes first, small clutter last | No grey left in that area |
| **5 Speed check** | Measure on the slowest phone, merge and trim | Meets the budget in § 6 |

**Rules**
- **No step starts before the one above is approved.** Early art locks in early mistakes (practice: [Level Design Book, env art](https://book.leveldesignbook.com/process/env-art)).
- **Walk it, don't fly round it.** Test with gravity, run speed and the truck's speed ([blockout](https://book.leveldesignbook.com/process/blockout)).
- **Expect the first greybox to be wrong.** That is what it's for, so it must be quick to rebuild: positions in one data file, one number for the map's scale (ours).
- **Greybox blocks keep the name and size of what replaces them,** so a swap can't move a door or a road (ours, from Roblox's course: [greybox](https://create.roblox.com/docs/tutorials/curriculums/environmental-art/greybox-your-environment), [polished assets](https://create.roblox.com/docs/tutorials/curriculums/environmental-art/develop-polished-assets), [construct your world](https://create.roblox.com/docs/tutorials/curriculums/environmental-art/construct-your-world)).
- **Bring several things to half finished, step back, then go on.** Don't perfect one fence.
- **The greybox never goes in the public game.** Luke walks it in a copy of the place (ours).

**What to check on the walk:** Do I know where to go? Can I always see something worth going to? Is any walk boring? Does the truck make the hills? Do my garage and my neighbours' feel far enough apart? Does it feel big?

## 3. Map size: full draft 8 first, smaller only if we must
Luke 2026-12-24: he likes the layout, and it may be smaller in studs **if it has to be**. No page we read gives a Roblox limit that rules out full size. Not proven either: the greybox has to show it.

| | **Full size (try first)** | Half size (fallback) |
|---|---|---|
| Map | **16,200 x 18,900** | 8,100 x 9,450 |
| Garage to nearest garage | **1,230-1,720** | 610-860 (Oaklands' plots: about 550-900, our measurement) |
| Garage to metal supplier | **1,470-2,070** (61-86 s sprinting) | 740-1,040 (31-43 s) |
| Supplier to town, straight line | **3,570** (2.5 min sprinting, 1.5 min starter truck) | 1,785 (74 s, 45 s) |
| Supplier to factory, straight line | **5,270** (3 min 40 s sprinting) | 2,640 (1 min 50 s) |
| Supplier to nuclear plant, straight line | **12,000** (8 min 20 s sprinting) | 6,000 (4 min 10 s) |

- **What full size costs:** four times the ground to fill, and longer trips, so an empty stretch hurts more. The truck matters much more.
- **The terrain picture still works:** full size needs 4,725 pixels one way and Roblox's limit is 4,096, so it is stretched to about 4.6 studs per pixel (Studio only warns above 8). The same picture can be imported smaller, so changing size is cheap in the greybox.
- **Go smaller only if** a phone can't run it, things shake near the edges, or Luke finds the trips boring. Far from the centre positions get less exact; developers report jitter but nobody gives a trustworthy Roblox number. Full size reaches 9,450 studs out, half size about 4,700.
- **Spacing:** The Witcher 3's team wanted something to see about every 40 seconds ([TweakTown](https://www.tweaktown.com/news/59420/witcher-3s-40-second-rule-kept-players-engaged/index.html)). At our sprint (24 studs a second) that is about 950 studs, so our "every 300-500 studs along roads" is already denser.

## 4. Ground, hills and far mountains
**Ground: one height picture, not stacked balls**
- Studio's Terrain Editor turns a black-and-white picture into land (lighter = higher) and a second, coloured picture paints the materials. Up to 4,096 x 4,096, one pixel per 4 studs for full detail ([official](https://create.roblox.com/docs/studio/terrain-editor)).
- Claude makes both pictures with a script from draft 8. Luke imports them once.
- **Real hill shapes:** Pennsylvania's ridges are long, even and roughly parallel, with wide farmed valleys between ([Wikipedia](https://www.wikipedia.org/wiki/Ridge_and_Valley)). No domes. US government height data of the real place is [free and public domain](https://www.usgs.gov/faqs/what-are-terms-uselicensing-map-services-and-data-national-map); use it as the pattern, squeezed to our size.
- **Ground materials:** Roblox now allows up to 62 custom ground materials (Expanded Terrain, [fully released October 2026](https://devforum.roblox.com/t/4950620)). Part of its speed-up was rolled back on 15 December, and ground thinner than 64 studs can vanish. **Not needed for the greybox; decide at step 3.**

**Far mountains: three layers**
1. **Real ground:** the ridges at the map's edge, which you can walk up to.
2. **Two rows of low-poly ridge shapes** past the edge, paler and bluer the farther they are. Never walked on. Claude makes them in Blender from the same height data.
3. **Haze and sky** behind. [Atmosphere](https://create.roblox.com/docs/environment/atmosphere) has Density, Haze, Offset and a StartDistance that keeps close things clear.

- **Must be tested on a phone first:** Roblox only promises to draw about 500 studs on the lowest graphics ([official](https://create.roblox.com/docs/performance-optimization/design)), so row 2 may disappear there.
- **Backup:** paint the ridges into the [skybox](https://create.roblox.com/docs/environment/skybox) (six pictures). Unknown: how that looks at night in our day cycle.
- **Towers, stacks and big buildings:** set the model's LevelOfDetail to SLIM. Roblox then shows a simple version past the loading distance ([official](https://create.roblox.com/docs/workspace/streaming/slim)). Works for models that don't move and weren't made while the game runs, so **finished landmarks belong in the place file, not in start-up code.**

## 5. Premade assets
**Licence** = what the maker's page said on 2026-12-24. CC0 = free for anything, no credit needed. **Nothing is downloaded yet;** open the licence file inside each download before using it. Fit is judged from the page only.

| What | Use it for | Licence |
|---|---|---|
| **[Quaternius Stylized Nature MegaKit](https://quaternius.itch.io/stylized-nature-megakit)** — **downloaded 2026-12-24**, `C:\Dev\gridfall-assets\stylized-nature-megakit`. The free version has **68 of the 116** models: 20 trees (5 leafy, 5 pine, 5 dead, 5 twisted), bushes, ferns, grass, flowers, pebbles, 3 medium rocks, stone paths | Woods, hedges, weeds: **first pick**. Trees are 1,600-10,100 triangles each, too heavy for thousands: make lighter copies for the woods | CC0 |
| **[Quaternius Farm Buildings](https://quaternius.itch.io/lowpoly-farm-buildings)** — **downloaded 2026-12-24**, `C:\Dev\gridfall-assets\farm-buildings`. 13 models, flat colours, 190-7,800 triangles | Farms (Luke: try these) | CC0 |
| **[Quaternius Ultimate Crops](https://quaternius.com/packs/ultimatecrops.html)**, 102 models. **Luke OK'd the download 2026-12-24; not downloaded yet:** its Google Drive folder said "Quota exceeded", try again later | Fields | CC0 |
| **[Quaternius Ultimate Buildings](https://quaternius.com/packs/ultimatetexturedbuildings.html)**, 76 modular pieces | Maybe the town; must look like Bellefonte | CC0 |
| **Our own cars, made in Blender** (Luke 2026-12-24: simple ones we fine-tune) | A sedan, a pickup and a tractor, each with a clean and a wrecked look | Ours |
| **[Quaternius Cars](https://quaternius.com/packs/cars.html)**, 8 models | Size and shape reference for our own | CC0 |
| **[Quaternius Pickup](https://poly.pizza/m/qn4grQgHm8)** | Size reference for our pickup. *Kenney Car Kit is out: too simple (Luke 2026-12-24), so our own cars need more shape than that* | CC0 |
| **[Quaternius Survival](https://quaternius.com/packs/survival.html)** and **[Zombie Apocalypse Kit](https://quaternius.com/packs/zombieapocalypsekit.html)** | Camp and wreckage clutter | CC0 |
| **[Kenney Survival Kit](https://kenney-assets.itch.io/survival-kit)**, 70+ models | Raider camps | CC0 |
| **[Poly Haven](https://polyhaven.com/license)** and **[ambientCG](https://docs.ambientcg.com/license/)** | Asphalt ([ambientCG's look good](https://ambientcg.com/list?type=material&q=asphalt), Luke 2026-12-24), dirt, rust and wood pictures, repainted simpler (they look realistic) | CC0 |
| **Cartoon Warehouse Pack** (Luke has it) | Pallets, drums, crates, barriers | Roblox use OK, never share the files |
| **[KayKit Halloween Bits](https://kaylousberg.itch.io/halloween-bits)** — **downloaded 2026-12-24**, `C:\Dev\gridfall-assets\halloween-bits`. 63 models, all under 2,100 triangles: skull, skull on a post, bones, ribcage, broken fences, lanterns, candles, dead and autumn trees, graveyard pieces | Raider skulls and bones: **Luke's pick, "we can use a lot of that"** (2026-12-24). Animal skulls on posts and painted skull signs keep it non-gory | CC0 |
| **[Quaternius Skull](https://poly.pizza/m/ExZmhOIjka)**, **[Kenney Graveyard Kit](https://kenney-assets.itch.io/graveyard-kit)** | Spares for the same job | CC0 |
| **[Atomic Realm Post-Apocalyptic World](https://atomicrealm.itch.io/post-apocalyptic-world)** | Raider camps: **Luke's pick** (2026-12-24). Spiked barricades, rusty pickup, tents | **Ask first.** Page says credit is "appreciated but not required" but names no licence and doesn't mention Roblox. Luke is asking the maker; don't download or use before a yes |
| Barbed wire, cages, flags, scrap walls | No free set found | Make them in Blender |
| **[WindShake](https://github.com/boatbomber/WindShake)** (code) | Trees that sway | MIT; new code from outside, **ask Luke first** |

**Not cleared:** the [Synty Nature Pack](https://create.roblox.com/store/asset/6933438443/Synty-Nature-Pack) on the Creator Store looks like a good fit and is listed as published by Roblox, but its page wouldn't load for us; check it in Studio. The [39 free themed packs](https://devforum.roblox.com/t/free-31-themed-asset-packs-650-props/5005552) (one is a farm) state no licence in the post.

**We make these in Blender:** far ridges, power poles, road signs, mailboxes, scarecrows, the factory, the datacenter, the nuclear plant. No cleared pack has them, as far as the pages show.

**Making packs look like one game**
- Every model gets our Steel Town colours on one shared small texture, soft edges and our scale (character about 5 studs). A model that can't be made to match isn't used.
- Newer Quaternius packs can use their own licence (QAL): fine inside a game, but **the files may not be shared, and this vault is public.** Same rule as the Cartoon packs.
- Creator Store models can carry scripts: delete every script before using one.
- Roblox limits: 20,000 triangles per mesh; keep pictures at 1,024 x 1,024 or smaller ([meshes](https://create.roblox.com/docs/art/modeling/specifications), [textures](https://create.roblox.com/docs/art/modeling/texture-specifications)).

## 6. Keeping it fast
- **Reuse the same few models.** Copies of one mesh with one texture are drawn together, which is the biggest saving ([official](https://create.roblox.com/docs/performance-optimization/improve)). *Ours:* about 6 trees, 4 rocks, 3 bushes for the whole valley, turned and resized.
- One tree = one or two meshes, few triangles. One developer's trees had about 15,000 triangles each, and a forest of them killed the game.
- **Starting budget:** under 1,000 draw calls and 1,000,000 triangles in view. That is Roblox's own example, not a rule. Shift+F2 shows the numbers.
- Small and far things cast no shadow; leaves have no collision.
- With streaming on, distant things may not exist yet on a player's screen: **every client script that looks for map parts has to wait for them.** Check this in the greybox chunk.

## 7. Animation: how we make things move
| What moves | How | Examples |
|---|---|---|
| Follows the player's hands | **Springs in code** | Gun sway, kick, landing dip |
| Simple A to B | **Tweens**, on each player's screen, not the server | Doors, levers, a sign swinging, a mailbox flap |
| Hands doing a set action | **Keyframed clip** | Reload, inspect, loading a part |
| Hand must touch a moving thing | **IKControl** | Hand on a crank or grip |
| Trees and grass | Wind (GlobalWind moves grass; WindShake for trees) | The valley |

**Order for a clip** (practice)
1. Act it out or film it on a phone.
2. **Rough poses only:** 4 or 5 key poses that jump from one to the next. This is the animation's greybox; Luke approves it here.
3. Smooth between the poses, fix the timing.
4. Polish: a small wind-up before, a small overshoot after, loose parts following late.
5. Add markers at the exact frames for sound and sparks, so they always line up ([official](https://create.roblox.com/docs/animation/events)).

- Opening a clip in Studio's Curve Editor converts it for good, so save a copy first ([official](https://create.roblox.com/docs/animation/curve-editor)).
- Blender export: bake on; NLA strips, all actions and forced start/end keys off; simplify 0 ([official](https://github.com/Roblox/creator-docs/blob/main/content/en-us/art/emotes/export-settings.md)).

## 8. Still unknown
- How a map this size runs on a phone. Only the greybox can tell.
- Whether the far ridge shapes show on low graphics.
- What the packs look like next to our garage: needs the downloads.
- How Oaklands was built: nothing found from its developers.
