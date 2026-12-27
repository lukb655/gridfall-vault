---
title: Map Design - What Makes a Map Good (2026-12)
date: 2026-12-26
tags: [research, map, design]
---

# What makes a map good, and what is wrong with ours (2026-12-26)

Luke, after walking draft 12: still too vast, terrain too complex, roads too narrow, too hilly; the tall mountains are nice; exploring is the fun of Lumber Tycoon 2 and Oaklands. This page is the research, a measured check of our map, and **draft 13** (approved by Luke and built into the greybox the same day, Roadmap MAP9). How we build places: [[AI & Game Workspace/AI Research & Training/Map Building & Art Workflow (2026-12)]].

## 1. What the research says
**How sure:** mostly designers' articles and forum advice, not hard data. No source gives a "right" size in studs.

1. **People remember a place by five things:** paths, edges, districts, junctions and landmarks (Kevin Lynch's study of real cities, [Wikipedia](https://en.wikipedia.org/wiki/The_Image_of_the_City)). A landmark needs one thing nothing else has. Zelda: Breath of the Wild's map is analysed the same way, giving up some realism to be readable ([Game Developer](https://gamedeveloper.com/design/realism-and-legibility-in-open-world-level-design)).
2. **Size is measured in time, not studs.** Skyrim and Fallout 3 are described as having something worth doing within about a minute ([Game Developer](https://gamedeveloper.com/design/the-importance-of-content-spacing-and-level-design-in-free-roam-games-)). A Roblox map tutorial says about 40 seconds between places ([DevForum](https://devforum.roblox.com/t/ruskis-tutorial-5-how-to-design-an-open-world-map/3554962)).
3. **What makes a map bad:** long trips with nothing on the way, no landmark visible from the ground, every place looking or playing the same, and driving that is only an obstacle (same Game Developer article, about LA Noire and Fallen Earth). Big but mostly empty loses to small and detailed ([PC Gamer](https://www.pcgamer.com/size-isnt-everything-in-open-world-games)).
4. **Make it feel big instead of being big:** caves, height, trees and far background hills ([DevForum](https://devforum.roblox.com/t/help-tips-for-extremely-large-open-world-maps-10k-studs/3670141), opinion).
5. **Roads on Roblox:** one lane about 1.5 cars wide ([DevForum](https://devforum.roblox.com/t/question-about-road-sizes/490325), opinion); a road tool's default is 22 studs a lane, 46 in all ([DevForum](https://devforum.roblox.com/t/road-creator-tutorial/2852323)).

**Lumber Tycoon 2 and Oaklands** (fan pages, no developer source found)
- **LT2:** six big areas, each with its **own look, music and wood**, plus small odd ones (maze, volcano, swamp), caves and tunnels, joined by roads, bridges and ferries ([fan blog](https://lumbertycoon2information.blogspot.com/2018/12/lumberland.html)). *You explore because the thing you want only grows there.*
- **Oaklands:** a home island where most business happens and a richer island over a bridge. Roads make you a bit faster, most junctions have signposts, the lighthouse shows from very far away, and there are secrets: a shop in a hidden cave, a sunken car, a blocked crystal dome ([wiki](https://namu.moe/w/Oaklands)).
- **Our reading:** exploring is fun there because each area **has something you can't get at home**, not because the map is large.

## 2. Our map, measured (draft 12, from the game's own ground code)
**Good, keep it**
- The three rock mountains, each with its own landmark on top. The fields with the metal supplier in the middle.
- The river loop: a clear edge you always recognise. The gorge, harbor, beach and town each look different.

**Bad**
- **Too long:** harbor 4 min 36 s in the starter truck, factory to rail depot 4 min 30 s although they are neighbours: **no road joins them**.
- **Empty stretches:** 2 minutes on the main road with nothing beside it.
- **Too steep:** 38 % of the land is over 25 degrees. About 30 small hills and random rocks hide the big shapes you should steer by.
- **Shrinking made it hillier:** the code lowers hills less than it shrinks the map. Only shrinking to 50 % would raise 38 % to **43 %**.
- **Roads:** 30 studs wide (dirt 16), and they swerve left-right about twice every 1,000 studs.
- **Nothing special to find yet** in the caves, forest or islands.

## 3. Draft 13 (approved by Luke 2026-12-26, built as MAP9)
![[AI & Game Workspace/References/Map/Kessler Valley layout draft 13.png]]
Same scale side by side: [[AI & Game Workspace/References/Map/Draft 13, same scale as today.png|now and draft 13]].

| | Now | Draft 13 |
|---|---|---|
| Size in studs | 11,264 x 13,312 | **8,192 x 8,704** (less than half the area) |
| Main / dirt road width | 30 / 16 | **48 / 28** |
| Ground beside the roads steeper than 8 degrees | 41 % | **20 %** |
| Land over 25 degrees (now mostly the big mountains) | 38 % | **33 %** |
| Longest main-road stretch with nothing beside it | 124 s | **37 s** |
| Supplier to town / factory | 1:50 / 1:55 | **1:16 / 1:24** |
| Supplier to harbor | 4:36 | **2:49** |
| Factory to rail depot | 4:30 | **1:35** |

*Times: starter truck at 40 studs a second, no stops. "Nothing beside it" = no building, farm or camp spot within 200 studs.*

- **Flat valley floor, mountains as walls.** 29 smaller hills and side ridges go; the big mountains stay.
- **One new road, River road** (factory to rail depot), makes **the big circle:** supplier, town, depot, factory, supplier, about 4 min 50 s. Everything else hangs off it.
- **Long gentle bends**, and the empty forest above the harbor is squeezed.
- **You can see the factory from the garages** (Luke 2026-12-26: something to want early, and the easiest raid). The datacenter, nuclear plant and 23rd Regiment stay hidden from every garage.
- **Fixed while building:** harbor pieces resized, Summit road rerouted with longer zigzags, one road cut made shallower, a raider camp moved out of the town.
- Data and drawing scripts: `References/Map/draft 13 source/`.

## 4. Making it worth exploring (proposal, after the layout is approved)
1. **One reason per area:** each area has a material, part or loot you can't get elsewhere. This does the most.
2. **8-10 secrets**, each hinted at by something you can see: smoke, a light, a broken fence, tyre tracks. Every one pays into the next build.
3. **Signposts at every junction**, and roads a bit faster than grass.
4. **One colour and sound per area,** so you know where you are without the map.
5. What we can do that they mostly didn't: day and night, raider camps that move, things that react when shot.

## 5. Luke's Oaklands drive (about 20 minutes)
1. Drive from your plot to the main shop, then to the far island. **Time both.**
2. How many trucks fit side by side on the road?
3. Close the map: what do you steer by?
4. Stop when you get bored. How long since the last interesting thing?
5. What made you leave the road, and was it worth it?

## 6. Building it simply: how Oaklands' land looks (2026-12-26)
**Seen in Oaklands' wiki pictures** ([Finlay](https://oaklandsrblxwiki.miraheze.org/wiki/Finlay), [Locations](https://oaklandsrblxwiki.miraheze.org/wiki/Locations)): big flat or gently sloped green pieces, rock cliffs with vertical sides and flat grass tops, mountains as stacked slabs, roads as flat strips, sand banks, flat blue water, one plain colour per surface. I found nothing from its makers on how they build it, so this is what the pictures show, not their method.

**From Roblox's forum** (players' experience, not official numbers): lots of small wedges can cost more than smooth terrain, so few, big pieces matter: [wedges against terrain](https://devforum.roblox.com/t/differences-between-triangle-terrain-and-roblox-smooth-terrain-performance-wise/474171), [efficient terrain](https://devforum.roblox.com/t/guide-making-efficient-terrain/2291922).

**What we do:** a 64-stud grid; flat squares are merged into big boxes, slopes are one or two wedges, cliffs are long wall boxes with a grass cap. About 12,000 pieces, 18,000 parts at most. Loading speed in Studio is not measured yet.
