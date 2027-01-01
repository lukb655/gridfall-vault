---
title: Facility Rooms & Logistics
date: 2026-10-18
tags: [design, facility, logistics]
aliases: [Room expansions, Forklift, Shipping trucks, Facility tiers, Rebirth, Hallways]
---

# Facility Rooms & Logistics

How the workshop grows and how goods move. Luke, 2026-10-18: **premade building expansions** and a **forklift** to move **crates** to **shipping trucks**. Locked items are his; the rest are *proposals*.

## Locked (Luke)
- Each plot starts with the **garage workshop**: since 2026-12-19 (Luke) a smaller, shorter **shed** with walls, a **gable roof** and **one garage door** you open and close — picking a save slot gives you one (since 2026-12-26; before, opening it the first time claimed the plot). The Bench is a long counter on the back wall with three walk-up sections (tools + pegboard, brushes + cleaners, spray cans). Since 2026-12-20 the roof stays on while you walk around (it lifts only in build mode), warm hanging lamps light the inside, and the door rolls up inside the front wall. Grows by Lumber Tycoon-style expansion slots. ~~2026-10-18: two open roll-up doors toward the center, windows, a roof that fades while you're inside.~~ (Roadmap R16e, R27)
- Players expand with **premade rooms**: **storage, display, power, assembly, paint** rooms and more. No wall drawing (since the v0.3 design: authored facilities, players customise by placing machines and power).
- A **forklift** moves **crates**; **shipping trucks** carry goods away.
- Long-term: bigger authored facilities through **voluntary rebirth**.
- **Rooms attach where the player chooses** from several available **attachment points**, like *Fallout Shelter* (2026-10-18).
- **The base plot can be a lot smaller** (2026-10-18) — the garage plus room space is the workshop.
- **Machines can sit anywhere.** Some rooms are **specialized**; others are **simple empty rooms** players fill to build their own space (2026-10-18).
- **Hallways** connect rooms so a player can add more rooms than the plot square allows (2026-10-18).
- **Forklift:** **1 per plot**, with **upgrades**; it comes with its own **room slot**; **every player starts with it — sitting broken in the corner**, and they **machine parts to fix it** (2026-10-18).
- **Room sizes:** all standard rooms are **identical in size**; some special rooms are **bigger** (2026-10-18).
- **Hallways are the same size as a room.** In practice they expand the plot, but they're presented as hallways, not as "plot expansions" (2026-10-18).

## Your base (Luke 2026-12-27; Roadmap Step 4, nothing built)
**Decided by Luke**
- **Before launch.** Replaces "rooms after launch" (2026-12-25).
- **Modular, not brick by brick:** buildings in set sizes with different designs and styles, so everything fits the theme and players can focus on milling.
- **More hours should show:** bases can get huge, larger, taller and in different colours.
- **Rooms you put together blend into one finished building,** like Tiny Glade.

**How it can work (*proposal*)**
- All rooms sit on one grid. Where two rooms touch, the wall between them opens and the roof and trim swap to matching pieces, so it looks like one building. Everything Tiny Glade does (free shapes, any curve) is too much for us; this keeps the feeling.
- Two plain rooms get tested first (TY15). If joining them doesn't feel good, we change the idea before making styles.
- Rooms earn their price: space for more CNCs, crates and your display wall.

ELI5: like LEGO made of whole rooms. Click two together and the seam disappears.

## Premade rooms (proposal)
Rooms are modules. The garage (and later each room) shows its free **attachment points**; the player picks one, sees a ghost preview, and confirms — like building out a vault in *Fallout Shelter*. Bought with Cells at the Terminal. ELI5: the garage has sockets on its walls; you choose which socket your new room plugs into.

| Room | What it adds |
|---|---|
| **Storage room** | Shelves and crate bays; extra storage beyond the 24-slot backpack |
| **Display room** | Wall mounts and cases to show off finished products (visitors can look; later "test it on the range") |
| **Power room** | Space for generators, batteries and panels; noise and fumes out of the work area |
| **Assembly room** | Assembly Bench, hand-tool wall, parts bins |
| **Paint room** | Finish Booth, Media Blaster, drying racks |
| **Empty room** | Blank space, any machines, the player's own design |
| **Forklift bay** | The forklift's room slot: parking, charger, upgrade bench (comes with the plot) |
| Later | Machine shop (big mills/lathes), print lab, ammo room, loading dock, office |

Rules: each room has its own build grid; **any machine can go in any room**. Specialized rooms add something extra (*proposal:* a bonus or built-in fixtures — e.g. the paint room's extraction fans speed up drying, the power room holds more batteries); **empty rooms** are blank space to design yourself. Room count per facility tier is limited (TBD).

### Hallways (locked)
A hallway is a **room-sized** connector tile with attachment points on its other sides. ELI5: when the garage's sockets are full, a hallway is an extension cord — it gives you new sockets further out, so the workshop keeps growing past the edge of the original square. Under the hood it's a plot expansion; players just see a hallway. Because rooms and hallways share one size (special rooms take 2+ slots), the layout is a simple grid of slots, like *Fallout Shelter*. *Proposal:* straight, corner and T-junction hallways; a per-tier slot limit.

## Crates, forklift, trucks (proposal)
> [!note] Two kinds of crate (2026-10-19)
> **Shipping crates** (here) carry your goods to trucks. **Supply crates** are found in the world with Merv's scanner and hold extras like blueprints and Merv parts — [[AI & Game Workspace/Game Design/Progression & Campaign]] §5b. (The Drill Press and Lathe blueprints now come from Act 1 contracts, 2026-10-20.)

- **Crates** hold many items of one product (e.g. 10 receivers) or a contract's full order.
- **Forklift (locked: 1 per plot, starts broken, upgradeable):** a drivable Roblox vehicle with lift/lower; controller-first (left stick drive, RT/LT lift). Crates are physical, server-owned objects.
  - **Starts broken in the corner** and stays there through Act 1 (Merv mentions it once). **Repaired in Act 2, after the first gun** (after launch, after raids and rooms — 2026-10-22), when there's volume to haul. Each repair step still uses a separate machine (2026-10-18) — but the player already knows them all, so it's a quick, satisfying job, not a lesson:

    | Step | Machine | Part (fictional) |
    |---|---|---|
    | 1 | **E-Forge + Bench Mill** | make a billet, then mill a new **cylinder head** |
    | 2 | **Drill Press** | **drill the holes** in the head |
    | 3 | **Lathe** | **turn a new axle shaft** |
    | 4 | **Snap assembly** | fit the parts on the forklift |

    After the forklift runs: first shipping truck and **batch contracts**.
  - **Assembly is a glowing snap-into-place:** hold a part near the forklift, a glowing ghost shows where it goes, it clicks in. **No Assembly Bench needed**; the same snap is only used again for **upgrades** (locked 2026-10-18).
  - ELI5: the forklift is like a project car in the corner. You learn your machines making your first gun; once you're making enough to need a truck, you use those same machines to get it running.
  - **Upgrades** (*proposal*): lift height, speed, battery, forks that carry two crates.
- **Shipping trucks** arrive at the plot's loading spot for contract deliveries and bulk sales; load the crate, the truck drives off, payment arrives.
- Small orders can still be delivered at the Terminal so the forklift is a step up, not a chore.

## Facility tiers and rebirth (from the v0.3/v0.4 design, still current)
- Voluntary: preview everything that resets and everything that's kept, then confirm.
- Kept: unlocks, rebirth level, achievements, discovered recipes/blueprints, cosmetics, paid items.
- Reward: more space, room slots, power capacity, machine classes, contracts.
- Never silently delete valuable inventory or paid items.

## Map (DS11 + DS12, Luke 2026-12-24; draft 9, 2026-12-25)
![[AI & Game Workspace/References/Map/Kessler Valley layout draft 9.png]]
**Approved by Luke 2026-12-25, and the greybox code builds it (MAP3).** Not seen in Studio yet. Older picture: [[AI & Game Workspace/References/Map/Kessler Valley layout draft 8.png|draft 8]].

**Size since 2026-12-26 (Luke, after walking the greybox): 70 % of draft 9,** about 11,300 x 13,200 studs, same layout. Distances and travel times further down this page are for full size: multiply them by 0.7 (heights shrink less, by about 0.84).

**Built from flat blocks (Luke 2026-12-26, MAP11):** the layout is still draft 13, but the ground is plain parts like Oaklands, not smooth terrain: [[AI & Game Workspace/References/Map/Valley in blocks, preview.png|preview]] · [[AI & Game Workspace/References/Map/Valley in blocks, whole map.png|whole map]]. Rules: low ground has three heights (-12, 0, 12); hills are stacked slabs with vertical rock sides and grass tops; roads are flat strips; terrain is only used for water; the land stays under 20,000 parts (a test checks) and never unloads. Details: [[AI & Game Workspace/AI Research & Training/Map Design - What Makes a Map Good (2026-12)]] § 6.

**Being reworked (Luke 2026-12-26, third walk):** smaller, flatter, wider roads, tall mountains stay. **Approved the same day: map draft 13,** 8,192 x 8,704 studs, [[AI & Game Workspace/AI Research & Training/Map Design - What Makes a Map Good (2026-12)]] § 3 (Roadmap MAP9). Everything below about draft 12 and older is replaced where it differs.

**Redrawn (MAP5, Luke 2026-12-26): the layout is map draft 12,** [[AI & Game Workspace/References/Map/Kessler Valley layout draft 12.png|whole map]] · [[AI & Game Workspace/References/Map/Draft 12, harbor.png|harbor]]. Garages 860-1,070 studs from the metal supplier. Rocky mountains north-west, south and east of them, forest west and north-east. Water carved the valleys; fields only on flat ground inside Luke's line. Landmarks seen from the supplier: Summit mast, fire lookout, white steeple, mine headframe, striped stack. South-west: harbor with a tiny town, a concrete dock with cranes, and a truck road to Brownstone's depot. North shore of the lake: big beach. Older place and distance notes further down this page describe draft 9.

**What's finished at launch (Luke 2026-12-25):** the whole valley is there, but only part is finished: enough to make it good, and we keep working on it after launch.
- **Closed at launch:** the datacenter, nuclear plant and Summit. You see them on the horizon, but the way in is blocked. Opening each one is an update.
- *Proposal, fully finished:* garages, metal supplier, town, factory, the roads between them and 4-5 camp spots. *Small but finished:* the three faction places and the vehicle supplier.
- **Three closer raider camps** (added to the greybox 2026-12-25, not on the draft 9 picture): north on the Valley road, east by the factory road, south-west near the town. Every garage has one 1 to 2.2 minutes away in the starter truck (was 3.3 to 4.3). Stolen things go to one of these; the far camps have better loot.

**New in draft 9 (2026-12-25)**
- **Luke:** the whole top left slowly climbs into one big mountain, with a **new rare area at the top**. Roads and height lines must look natural, never erratic or through mountains, and intersections must make sense.
- **The Summit:** about 1,135 studs, the highest point on the map (the old ridges reach about 840). The Datacenter now sits on its shoulder. **Open: what the rare area is and what it gives** (after launch, Luke 2026-12-25).
- **One road up:** two long traverses with wide hairpins, then round the top. It starts at the Datacenter's gate and runs along its red area, so the way up is dangerous. About 20,600 studs from the metal supplier, 9,000 of it the climb.
- **Roads redrawn** (measured with the greybox's own ground code). Deepest cut or fill: 26 studs on the main roads, dirt roads and railway, 38 on the Summit road. Draft 8 had 199 (Datacenter road) and 326 (railway).
- **Road rules:** main roads join the big places, dirt roads loop between them, each garage has its own driveway. Side roads meet at a square T, never on the railway. Each road crosses the railway at most once.
- **Changed routes:** the Datacenter road leaves at the truck stop and follows the north bank (about 12,100 studs from the supplier) · the factory road goes past the factory gate to the causeway instead of through the yard · the quarry road joins the grain elevator, quarry, 23rd Regiment and factory into a loop · the shore road is a loop, not a dead end · the railway leaves west through a gap in the ridge, not under it.
- **Ground:** ridges have real side hollows and no creases. Camps, farms and houses moved off steep ground and off the roads. Hills still block the view as before, and no garage sees a monument. The numbers now live in the game's `ValleyConfig` and `ValleyRules`; the `draft 9 source` folder is only the first draft.
- `References/Map/draft 9 source/` is only the first draft of those numbers, kept for reference.

**Locked by Luke**
- **It feels very big and open**, like Oaklands and Lumber Tycoon. Draft 1 (4,000 x 4,000, a round safe zone) was **way too small and too circular**: nothing should look like a ring. Mostly **farmland**, not lots of buildings, with more buildings and wreckage spread through it than today.
- **One small town**, Victorian mixed with modern, like **Bellefonte PA**: shops on the ground floor, apartments above, built as strips.
- **Monuments:** a **factory** (one of the first and easiest), a giant **datacenter** (one of the hardest) and a **nuclear power station** (the hardest), **farther out than everything else**. A couple more come later.
- **Every monument has a boss, a red area and survivors.** You **rescue the survivors, and they send you stuff in the mail** afterwards (2026-12-24).
- **Human raiders** fight you too, not only drones and robots.
- **Metal supplier (now Kessler Supply, § below) in the centre** of a **safer zone** where players start. **Player garages are scattered evenly but randomly** through it. Only **harmless scout drones** there. Inside it: § The prize terminal.
- **Not flat** (2026-12-24, about draft 4): real ups and downs, hills, **caves, rock formations, more forests and more buildings**. Water may separate parts of the map if needed. Size "almost right" if it matches Oaklands.
- **A big ridge between the datacenter and the starting area** (2026-12-24), so it doesn't feel close.
- **Every player gets a beat-up truck: really slow and unreliable** (2026-12-24). A **vehicle supplier**, down and to the left of Brownstone's rail depot, sells **new vehicles and upgrades**. Players can also **machine some parts** that make the truck more reliable. **Changed 2026-12-26: see § The truck** (free for everyone since 2026-12-27, no breakdowns at first, and upgrades are done in the Terminal).
- **There is a day and night cycle** (2026-12-24).
- **Raiders have temporary tent camps in random places** that players can find and raid (2026-12-24).
- **Every faction has its own spot on the map** (with small stores, 2026-12-23).
- **One river** loops round, passes near almost every monument, and runs through the town, so following it finds them.

**Proposals (Claude, not decided)**
- **Size 16,200 x 18,900 studs** (Luke 2026-12-24: draft 3's 12,000 x 14,000 was still too small; start from Oaklands' size). **Greybox it at this size first.** Luke 2026-12-24: he likes draft 8, and smaller is fine only if it has to be. Fallback sizes: [[AI & Game Workspace/AI Research & Training/Map Building & Art Workflow (2026-12)]] § 3.
- **Oaklands, measured, not official:** its wiki map image (v118) shows 8 square plots; if each pad is the 200-stud maximum plot, all its islands together span about **15,000 x 19,500 studs**, the home island is about **7,100 x 6,400**, and only about 28 % of the picture is land (roughly 95 million square studs). Error maybe 10 %, more if the pads aren't 200. Its trucks do roughly 65-100 studs a second.
- **Draft 5 has the same outer size with a big lake in it:** about 256 million square studs of land, 2.7 times Oaklands'. Much of it is ridge and forest, which is cheap to fill. Build it in pieces: the safer area, the town and the factory first (about one Oaklands home island), with ridges and fog hiding the rest.
- **Kessler Reservoir instead of an ocean:** a huge flooded lake fits an Appalachian valley, and a nuclear plant needs the cooling water. The river runs into it, so following the river still leads to the end goal.
- **The nuclear plant sits on its own island** at the end of a long causeway: one way in, easy to guard, and it can be loaded separately if it gets heavy.
- **Heights (first guess, tune on the grey-box):** ridges 400-600 studs (the highest peaks reach about 840; the Summit about 1,135, draft 9), hills in the valley 80-250, rock outcrops 20-60. Roads stay gentle enough for a truck.
- *(Reversed for the start area, Luke 2026-12-26.)* **Hills between every place (Luke 2026-12-24, replaces "the safer area gently rolling"):** long wooded hills stand between the garages, the supplier, the town and the big monuments, and the roads run through the gaps. Measured on the greybox: standing on low ground, the farthest low ground you can see is usually about 720 studs (was 1,580), and no garage can see the town, factory, datacenter, 23rd Regiment or nuclear plant on the ground. Tall stacks and towers may still show over the hills.
- **What the hills are for:** you never see the whole map at once, each crest shows the next landmark, cliffs give cover and high spots to shoot from. The towers and stacks still show over the hills.
- **The road to the datacenter goes round the east end of the big ridge:** about 12,100 studs from the metal supplier on draft 9 (8 min 20 s sprinting, about 3 min in a truck). You see its glow over the ridge before you ever get there.
- **Caves (6 on the map):** two in the ridge sides, one in the quarry ridge, two in the southern hills, and one in the big ridge as a **dangerous shortcut on foot** to the datacenter (opens later, so new players don't wander in). Loot, ore, robots hiding from the light.
- **More places:** small groups of houses along the roads, a sawmill, water towers. Woods and rock outcrops sit between the fields.
- **Garages sit about 1,600-2,000 studs from the metal supplier** (65-85 s sprinting). Oaklands' plots are 550-900 studs from their neighbours. Town: about 3 min sprinting, 1 min in a truck. Nuclear plant: about 10 min sprinting, 3.5 min in a truck.
- **The beat-up truck (numbers are guesses):** **60 studs a second since 2026-12-26** (Luke: 40 was too slow) against 24 sprinting, the same uphill; better trucks about 90-130. The truck times elsewhere on this page are for 70, so the starter truck takes about a sixth longer.
- **Unreliable but never unfair:** it overheats on long climbs, coughs and stalls, always with a warning first (smoke, a rattle). A quick hands-on fix (open the hood, about 10 s) always gets it going, no parts or money needed. It never dies in a fight just by bad luck. **Not in the first version (Luke 2026-12-26):** no breakdowns until driving feels good.
- **Who does what:** parts you **machine** fix reliability (*proposal:* water pump housing, axle shaft, brake drum: each one stops one kind of breakdown). What you **buy** adds speed, cargo and looks, or a whole new vehicle.
- **Vehicle supplier (spot chosen by Luke):** south-west of the rail depot, on a loop road from the town past Brownstone. About 11,000 studs by road from the metal supplier, so 4-5 min in the starter truck: the first big trip outside the safer area. *Proposal:* Merv or a job sends you there, and the way in stays light on enemies. **It sells new vehicles only (Luke 2026-12-26);** upgrades moved to the Terminal.
- **Rescued survivors (proposal, all numbers guesses):**
  - **The rescue:** find them locked up in a red area, sometimes in a raider camp. Free them (cut a lock, open a cage), then they run for it on their own. No escort: walking a slow helper out of a fight is rarely fun.
  - **The thank-you:** a letter in **Mail** now, and a **package at your garage** a while later. This keeps the 2026-12-20 rule that emails never carry items: the letter says a package is coming, the crate has the goods.
  - **What they send fits who they are:** a farmer sends metal scrap and food crates to sell, a mechanic truck parts, a hunter rounds, an engineer a drawing or a chip. Harder places hold better people.
  - **They keep writing:** a few more small packages over your next sessions, then an occasional note. A reason to log back in. Capped so rescues can't be farmed.
  - Some could later turn up in the town, so it fills with people you saved.
- **Day and night (proposal, all numbers guesses):**
  - **A full day is about 24 minutes:** 15 day, 2 sunset, 5 night, 2 dawn. The same for everyone on the server. The Terminal's clock already reads the game's time, so it will match by itself.
  - **Day** is for hauling metal, driving and town. **Night** is riskier and pays better: more drones, better loot, camps easy to spot by firelight. Raids like to come at night, but not only then.
  - **Never pitch black:** blue moonlight, lit windows, headlights, the flashlight attachment, glowing datacenter and steam lit from below at the nuclear plant. Check it on a phone.
  - **Inside the garage it stays bright,** so night never gets in the way of machining.
  - New players start in the late afternoon, so the first thing they see is the warm sunset look from Luke's photo.
- **Raider camps (proposal, all numbers guesses):**
  - The server picks **2-3 camps at a time** from 15 hand-picked flat spots outside the safer area (three of them close, 2026-12-25), so a tent never lands in a river or on a road. Different every time.
  - **Finding one:** campfire smoke by day, firelight by night, sometimes a tip on CHATT3R. Not on the map until you've seen it.
  - **What's there:** a few tents, 3-6 raiders, a crate, sometimes a parked truck. Harder and better the farther out it is.
  - **Loot:** CELL$, rounds, metal stock, truck parts, now and then an attachment. Rubies stay in red areas and raids.
  - **They pack up** after about 20 min if nobody is near, or a few minutes after being cleared, and a new camp appears somewhere else.
  - **First place for human raiders:** a small camp is easier to build and test than a monument, so build them here before the factory.
- **Test the grey-box with a fast dev car** until the truck is built.
- **The tutorial can't start with a 2-minute walk.** *Proposal:* new players start on the road by the garage they pick, or Merv drives them there.
- **The safer area has a lumpy edge** that follows the river on the west and south and hedges and ridges elsewhere. Drones get meaner past it.
- **Harder means farther:** the factory is just outside the safer area, the nuclear plant is out in the reservoir.
- **MERIDIAN stays where the story has it, under the Kessler Substation, which is now part of the power station:** the hardest place is the finale (Relight Night). *(The earlier idea of putting it in the datacenter is dropped.)*
- **Build one red area first: the factory.** It becomes the "one great red area before the private alpha" (DS3); the datacenter and power station follow after launch (Luke 2026-12-25).
- **Candidates for the next monuments:** quarry, rail depot, airstrip (already on the map as small stops), to fill the gap between easy and hard.
- **Human raiders:** same guns and rounds as players, so the gun code is reused, but their bullets do less damage to you (Luke 2026-12-27). The new work is their behaviour: finding a path, using cover, aiming fairly, reacting to being hit. Start with one simple type at a tent camp, then the factory. No blood: they drop their gear and go down or run.
- **Faction places:** **Wire Jockeys** inside the safer area, west side, in shacks round a dead radio mast (starting faction, so close and friendly) · **Brownstone Logistics** at the rail depot south of the river · **the 23rd Regiment** in a walled armory in the north-east, past the quarry, on the road up from the factory. The farther two are a reason to drive.
- **Rail depot** south-east of town (already in the story). Small stops between monuments: quarry, grain elevator, airstrip, truck stop. **Hills and forest** close off the edge.
- **Garage spots are fixed, hand-picked points** that look random, 6 for 6 players. Truly random spots could land in the river or on a road.
- **From any spot you can see something to go to**, and along roads there is something every 300-500 studs: barn, silo, wreck, water tower, broken-down truck, power pylon. Empty is what made the clip look unfinished.

**Town kit (from Luke's Bellefonte photos; ours is inspired by it, no real business names)**
- One strip module: ground-floor shopfront + awning, 1-2 floors of tall arched windows, a heavy cornice. Change width, brick colour (red, cream, tan stone) and roof to get a whole street.
- Roofs: flat with cornice, or dark slate mansard with dormers. Corner buildings get a round or pointed turret.
- One landmark: a **white clock tower on a brick courthouse**, tall enough to see from the safe zone.
- Stone river wall with a railing, black iron street lamps, power poles. Tree-covered hills behind.
- Modern bits: cars, box signs, solar panels, cables strung between roofs after the Brownout.
- Light in the reference: **warm low sun, hazy hills.** This is the sunset part of the day and night cycle.

**Monument looks (Luke's photos, 2026-12-24)**
- **Nuclear power station (hardest, seen from almost everywhere):** two big cooling towers with steam, **two domed reactor buildings**, a long turbine hall and a switchyard on an island; wind turbines in the cornfields on the shore facing it. Tall enough to steer by.
- **Factory:** a dense heavy plant dropped in the middle of open fields: tall stacks (one red-and-white striped), steel frames and pipe racks, big sheds, silos, a rail siding, smoke.
- **Farmland:** a patchwork of gold, green and yellow fields with hedgerows between them, leaning barbed-wire fences, old steel windpumps, pale dirt roads over low hills, forested ridges behind.

**Build rules:** far monuments get a simple distant version that never streams out, so towers and stacks show on the horizon, StreamingEnabled on, fields and grass as flat blocks (MAP11; was terrain), town buildings share a few meshes, most doors closed (2-4 buildings you can enter). Greybox first (Roadmap MAP2, moved forward 2026-12-24): walk it before any art. How we build places: [[AI & Game Workspace/AI Research & Training/Map Building & Art Workflow (2026-12)]].

**Open:** which monument is built first (proposal: the factory)?

## Map design sessions (moved forward, Luke 2026-12-24)
Why now: a TikTok viewer called the game "Claude slop". The clip opens on a default-looking sky and an empty grey floor. One session each, answers go here, no code. The greybox was moved forward to MAP2 (2026-12-24); covering the whole map with art still waits for Phase Z.

**Already decided:** plots spread out across a large map, Oaklands-style, with a central spawn (2026-12-20) · Kessler Valley, Appalachia, after the 2079 Brownout · ~~the dark Kessler Substation is the centre landmark~~ the metal supplier is in the centre (2026-12-24) · one great red area before the private alpha (DS3) · drones get harder and loot better further out · orange only on usable things, quiet walls, rarity colours never on the map.

**DS11 — look and mood**
1. Which 5–10 real places or photos should it feel like? (Luke's own shop and Pennsylvania photos are best; ask before using any taken at work.)
2. Weather: just haze, or rain and fog too? (Time of day is settled: a day and night cycle.)
3. How ruined is it: recently abandoned, or years overgrown?
4. What does a player see in the first 3 seconds?
5. Which Roblox games have ground and buildings Luke likes?

**DS12 — layout**
1. How long is the walk from spawn to a plot, and from a plot to the first drones?
2. Which landmarks can you see from anywhere (substation, water tower, rail bridge)?
3. Where do the metal supplier, the proving yard and the red area go?
4. What blocks the edge of the map: hills, river, rail line?
5. How much space is kept for faction places (DS7) and bigger garages?

**DS13 — first street in detail** ✓ *decided 2026-12-24, ART3 builds it*
**Locked by Luke**
- **One main road, garages on dirt roads off it.** Cracked, two lanes, crooked, running out between the hills at both ends. ~~The six garages stay where they are for now.~~ **They move to their spots on draft 8** (Luke 2026-12-24: the built map is tiny and the garages are way too close).
- **Not everything is worn (Luke 2026-12-31):** the Brownout was recent, so many places can look new. The factory is a bit run-down (raiders); the power station looks good and well kept. [[AI & Game Workspace/Game Design/Story & Lore]].
- **Worn but lived in:** weeds in the cracks, patched fences, rusty wrecks pushed to the side, farmed fields, working lamps near the garages.
- **First view (first 3 seconds, clips, thumbnail):** standing on the road looking down the street at sunset, garages lit up, hazy hills behind.
- **Wrecks and main props are Blender models** (car, pickup, tractor, power pole). Nothing blocky stands in for them.
- **Shootable:** mailboxes and road signs clang and swing · wrecks spark and clang, windows break, a hubcap falls off, a tyre goes flat · bottles and cans on fences · street lamps pop with sparks · scarecrows pop with a puff. Everything resets.

**Proposals (Claude, not decided)**
- Shot lamps come back on by themselves after a short while, so nobody can keep the street dark for others.
- What one garage has outside it (dirt road, mailbox, pole, lamp, fence) is one reusable set, so it can move with the garage to its spot on the big map.
- Haze only for now, no rain.

**Decided after (Luke 2026-12-24):** scarecrows and bottles pay a few CELL$, capped, no XP. The shooting range moves to the 23rd Regiment's base; the yard in the centre goes when ART3c is built.

## Open questions
- What does each specialized room add (bonus, fixtures, or just looks)?
- How big are special rooms (2 slots? 4?), and which rooms are special?
- Hallway shapes, prices and the per-tier slot limit.

Related: [[AI & Game Workspace/Game Design/Game Direction]] · [[AI & Game Workspace/Game Design/UI & Screens]] · [[AI & Game Workspace/Game Design/Roadmap]]

# The truck (VEH1, designed with Luke 2026-12-26) — built 2026-12-26: the drivable grey truck (VEH2), the Terminal call and the drone (VEH3), paint and two upgrades (VEH4a), the drive shaft you make (VEH4b)

**Locked by Luke**
- **You call it from a panel in the Terminal,** and a drone bigger than the parcel drone drops it in front of your garage. No spawners to place.
- **Paint and upgrades (Luke 2026-12-26):** tyres 600 and engine 1,500 CELL$ are bought in the Terminal's **Printshop**; paint is bought on the truck's page in the Vehicles app. Grey paint is free; black, white and tan 50 each; dark red, dark blue and dark green 100 each. Other colours will cost Robux later.
- **The faster pickup is a drive shaft you machine yourself** (VEH4b), not something you buy. **You buy its print first, at the Printshop with the other upgrades** (Luke 2026-12-27): once, for every truck, 400 CELL$ (*Claude's number*). Built 2026-12-26: turned on the Lathe from one Round Stock, fitted on the truck's page in the Vehicles app; pull 28 to 42 (*Claude's number*). *Proposals (Claude):* any quality works the same, it can't be pawned, and the drawing locks when your truck doesn't need one.
- **Only at your garage.** Lost, stuck or upside down: call it again and it comes home.
- **Customizing happens in the Terminal. New vehicles are bought at the vehicle supplier** on the map.
- **Your first truck is the grey one, free for everyone,** in the tutorial right after you sell gun 1 (Luke 2026-12-27; was: from the faction you pick, in its shape). Order: [[AI & Game Workspace/Game Design/UI & Screens]] § 4c. Factions get their own vehicle styles later, how is open.
- **No breakdowns at first.** Those can come once driving feels good.
- **60 studs a second, with a speedometer that shows half of it as MPH** (30 at full speed, so it looks realistic; Luke 2026-12-26, after driving it at 40). Sprinting is 24.
- **The truck is built before the raider** (FT3).
- **The bed is just a bed: you throw things in and drive off** (Luke 2026-12-28, after trying the first version). Nothing snaps into place, there are no bed spaces, and there is no limit on how much lies in the truck, on the road or around your garage.
- **Five seats: a bench for three in front, and one on each wheel well in the bed** (Luke 2026-12-28).

*Proposals (Claude, not decided)*
- Faction vehicle styles are looks only, so nobody picks a faction for its speed.
- One truck out at a time. Only the owner drives; up to four friends ride along. Standing at the back you get a wheel well first, else the bench.
- Calling it always works: anyone still sitting in it is set down safely first. It is put away when you leave the game.
- The drone sets off 3 seconds after you call, so you can walk outside and watch; the truck is down about 6 seconds later. If a friend's truck stands on the spot, yours lands further out.
- It lands on the driveway, clear of the parcels and of the spot where you appear.
- Better trucks: about 90-130 studs a second (moved up with the starter truck).
- As built today, everyone who has finished gun 1 has the grey truck. The new tutorial gives it when gun 1 is **sold**.
- Everyone's hands are empty in the truck for now: no shooting or carrying while you ride (VEH2 is built this way; Luke can change it).
- **How a load rides (rebuilt 2026-12-28):** it falls and tumbles for real, and once it lies still it is held to the truck just as it lies, so nothing bounces out or hangs in the air. Take one out and the rest of the pile falls into place. Works in a friend's truck too.
- Your own truck's load is saved with you and lies the same way in the next truck you call.
- A thing you let go of on the road lies there, yours only. If you die, it falls where you were. If you leave or it falls out of the world, it is on your garage floor.
- Raiders leave place-only things alone for now.

ELI5: order your truck on the computer, a big drone sets it down outside, and if you lose it you just order it again.

## Starter truck redesign (Luke 2026-12-27, not built)
**Decided by Luke**
- **The free grey vehicle and the beat-up starter truck are the same truck.** It needs a redesign before it goes in for good.
- **Look: a retro-futuristic farm pickup.** Modelled after the 1960s-70s with a modern take, a bit like Fallout. This is about the truck only; the valley keeps its look.
- **Factions get vehicle styles too, later.** How is still open.

**Design brief (Claude's proposal)**
- **Shape:** long flat hood, rounded fenders, small upright cab, short open bed. A chunky, simple outline you can read from far away.
- **The future as the 60s imagined it:** one round glowing power unit showing through the hood, a few chrome fins or vents, big round warm headlights. **Two or three such details at most;** more looks sloppy.
- **Wear:** faded grey paint with primer patches, rust along the bottom edges, one door that doesn't match, a dented tailgate. Beat-up on purpose, but well made.
- **Inside:** chunky dials, toggle switches, a small amber screen.
- **Bed:** wood slats and metal rails, sized so the metal you buy is seen lying in it.
- **Separate parts:** hood, power unit, wheels, front bumper, doors, bed rails, so upgrades can show on the truck. The paint colours must still work on it.
- **Our own design:** borrow the mood, never Fallout's cars, logos or colour schemes.
- **Faction styles as kits:** the same truck with that faction's paint, bumper, hood and lights, instead of three separate trucks.
- **The tutorial can be built with today's grey truck** and get the new model when it's ready.

## Kessler Supply (was "metal supplier"; Luke 2026-12-27, being designed, nothing built)
![[AI & Game Workspace/References/Map/Kessler Supply floor plan draft 2.png]]
Older picture: [[AI & Game Workspace/References/Map/Metal supplier floor plan draft 1.png|draft 1]]. Saved and code names stay "Metal supplier".

> [!important] Changed later on 2026-12-27: you gather your own metal
> Luke leans to a shop that **sells no materials**, but isn't sure. *Proposal:* it sells torches, machines, storage and rooms, and **buys your crates of copies at the dock**. Bundles of 10 and pallets of 20 become sizes you **haul**, not sizes you buy, so the metal prices below aren't used. Checked in Roadmap Step 1; the loop is in [[AI & Game Workspace/Game Design/Core Loop]] §0. The name, the size, storage and the place-only rule all stay.

**Decided by Luke 2026-12-27**
- The name is **Kessler Supply**.
- **Bigger, with room for future things and shelves.**
- **Storage is sold here,** not in a Terminal app.
- **Materials come in three sizes** (replaces 3 / 6 / 12):

| Size | Pieces | How it moves |
|---|---|---|
| **Pack** | 3 | the small buy |
| **Bundle** | 10 | set down on your floor, pull pieces out of it like the ammo box |
| **Pallet** | 20 | needs a **forklift** to load and unload the truck |

- **Big things are place-only: bundles, pallets, storage crates and the like never go in the inventory.** Otherwise players put everything in the backpack and the truck bed is useless.

**Still true from before:** a real place in the middle of the map · a pack, bundle or pallet vanishes when it is empty · stock is put on the machines by hand · the Terminal's Materials tab goes when this opens · the prize terminal moves inside.

**The backpack carries 12 pieces of raw material (Luke 2026-12-27, built)**
- It used to hold 144 (36 slots of 4), so players would have bought 48 packs instead of a bundle.
- **4 rows of 8 slots for everything. Raw materials stack by 3.** The column of 4 material cells is gone again (Luke 2026-12-27). An old save with more keeps it and just can't add any.
- Claude's calls: a Scrapped Part goes in the main slots, so failed parts never block your metal; two cells may hold the same material; storage crates stack materials by 3 too; the materials wheel sends its 20 pieces to your garage in a delivery box.
- *Proposal:* **a bundle opens only on your own garage floor,** so nobody empties it into the backpack at the shop.
- **Bigger is cheaper per piece,** so hauling pays (all TBD, always above what Pawn pays):

| | Pack of 3 | Bundle of 10 (10 % off) | Pallet of 20 (20 % off) |
|---|---|---|---|
| Metal Billet | 75 | 225 | 400 |
| Round Stock | 120 | 360 | 640 |
| Polymer | 60 | 180 | 320 |
| Hardwood | 90 | 270 | 480 |

**Truck beds (*proposal*):** a bundle takes 1 space, a pallet or a storage crate 2. The starter truck has **2 spaces**; better trucks have more, which is a reason to buy one.

**How a visit goes (*proposal*)**
- **Small shopping:** walk in, take packs off the racks, put them on the counter, one press on PAY, out.
- **Big shopping:** stop at the dock, pay at the post, carry the bundle in both hands (one at a time, no sprinting) and set it in your truck. Storage works the same way: look at it inside, get yours at the dock.
- **At home:** carry it in and set it on the floor. A bundle is never a build mode job; storage is.
- **Gun 2 in the tutorial** needs three packs: billets, round stock, and polymer or hardwood. 255 to 285 CELL$ together, so gun 1's sale covers it.

**Rules so it is never a chore (*proposal*)**
- What you paid for is saved. Leave, crash or lose the truck and it waits at your garage. Only you can take it.
- The racks never run out, and several players can pay at the same time.
- It is in the safer area: no raiders inside.

**Pallets come with the forklift: before launch (Luke 2026-12-27), Roadmap Step 5.** *Older text:* The forklift starts broken in your garage and its repair was planned for after launch (2026-10-22); that repair also uses the E-Forge and Drill Press, which are parked. *Proposal:* open with packs, bundles and storage, keep the pallet yard fenced off but visible, and add pallets together with the forklift. Then the shop has its own forklift for loading and you use yours at home.

**The place (sizes in studs, *proposal*)**
- **Yard 270 x 196,** about twice today's 175 x 148. It grows north and west; the road is in the way to the south-east. It needs the valley built again, and the wheel and the start spot must stay where they stand.
- **Shop 150 x 70,** about 24 high. The west quarter stays behind closed shutters until there is something to sell there, so the shop never looks empty.
- Drive through, never reverse: a loading lane, a passing lane, round the yard and out. A tall sign by the road.
- **Look:** an old steel-town hardware building, brick or ribbed steel, big sliding doors, a warm light inside. Orange only on what you can use. Rare metal sits in a locked cage until rank 15.

**Build order:** R41a plain blocks at real size, Luke walks and drives it → R41b the rules → R41c buying and hauling → storage (FS1-FS4) → SUP1 → art last.

**Watch in the playtest:** does the second trip still feel fine, and do you load the truck because you want to?

## The prize terminal (Luke 2026-12-27)
The Lucky Wheel in the metal supplier's yard is a plain stand-in Luke tried and loves ("incredibly fun"). When the inside of the metal supplier is finished it moves in there. Roadmap SUP1.

**Decided by Luke**
- It stands **inside the metal supplier**, as a **retro terminal in the style of a slot machine, with a screen**.
- It **plays like the regular Terminal**: same controls and feel.

**Stays as built:** one Lucky Bullet = one spin, you pick one of four wheels, every slice wins, the server decides (`WheelRules`, `WheelConfig`). Only the machine (`WheelLook`) and the screen (`WheelView`) change. Other players in the store still see it spin.

**Proposals (Claude)**
- **You load the bullet into the machine and pull a big charging handle, like racking a gun,** instead of a casino lever.
- **The screen shows the wheel, not reels**, and there are no 7s, cherries, coins or bets: Roblox bans gambling and simulated gambling, so the slot machine style stays in the cabinet's shape, lights and sounds. Check Roblox's rules again before launch.
- Green retro screen (the Terminal's console look), orange only on the handle and the bullet slot.
