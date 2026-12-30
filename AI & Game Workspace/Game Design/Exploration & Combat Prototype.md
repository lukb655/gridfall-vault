---
title: Exploration & Combat Prototype
date: 2026-12-28
tags: [prototype, design, exploration, combat, manufacturing]
aliases: [World of the Machinist Prototype, Exploration Combat Prototype]
status: First expedition designed with Luke 2026-12-28 (section 15); not built, not validated
---

# Exploration & Combat Prototype

> [!important] Status and authority
> Luke selected **A — World of the Machinist: exploration and combat progression** on 2026-12-28. This page is the authoritative design brief for the prototype and its vertical slice. It is **not yet a blanket rewrite of locked game decisions or existing production specs**. Where it conflicts with older canonical pages, this prototype takes precedence only for prototype design tasks. Existing systems are to be retained, adapted, or parked after the slice is playtested.

## Quick links
- [[AI & Game Workspace/Game Design/Home]] — vault index
- [[AI & Game Workspace/Game Design/Game Direction]] — current legacy direction; conflicts are acknowledged pending prototype validation
- [[AI & Game Workspace/Game Design/Core Loop]] — legacy economic loop to evaluate
- [[AI & Game Workspace/Game Design/Roadmap]] — implementation plan and gate
- [[AI & Game Workspace/Game Design/Decisions Log]] — selection record and locked decisions
- [[AI & Game Workspace/Game Design/Project Status]] — what is built and verification status
- [[AI & Game Workspace/Game Design/First Gun Spec]] — existing starter weapon
- [[AI & Game Workspace/Game Design/Bench Mill Spec]] — current hands-on mill
- [[AI & Game Workspace/Game Design/Wave Defense & Test Range]] — existing combat/raid system
- [[AI & Game Workspace/Game Design/Progression & Campaign]] — legacy campaign structure to evaluate
- [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]] — workshop/base systems
- [[AI & Game Workspace/Game Design/Products Catalog]] — current product catalog
- [[AI & Game Workspace/AI Instructions/Claude Code Instructions]] — Claude task routing
- [[AI & Game Workspace/AI Instructions/Fable Design Brief]] — design-planning workflow

## 1. The player promise

**“I build my own weapons, venture into a dangerous ruined world, and use ingenuity and craftsmanship to reach places and overcome threats I couldn't before.”**

Gridfall is a **weapon-engineering and exploration sandbox with persistent PvE progression**. It is not a generic shooter with a crafting side activity, and not a conventional tycoon with combat bolted on. Hands-on manufacturing is the player's defining identity; exploration and combat give that craft purpose.

### Three pillars
1. **Craftsmanship:** operate machines, make components, physically assemble and customize functional fictional weapons. Player skill and design choices matter.
2. **Exploration and proving:** venture into dangerous industrial spaces, discover routes, threats, resources, technical knowledge, and secrets; use prepared equipment to overcome challenges.
3. **Ownership and expression:** build a personal workshop and arsenal that visibly reflect the player's designs, achievements, and style. Social/co-op features amplify this over time.

## 2. Core loops

### Moment-to-moment: explore, decide, engage, discover
Explore a location → encounter a threat, obstacle, or discovery → choose fight / evade / investigate / alternate route → act with the equipped build → unlock, loot, learn, or complete objective → continue exploring.

Exploration must not reduce to walking between enemy spawn points. Locations need navigational choices, interesting structures, environmental clues, gates, secrets, and meaningful risk/reward.

### Expedition loop: prepare, venture, return, engineer
Choose an expedition and objective → prepare a weapon/equipment → explore and fight → recover rewards and discoveries → return to workshop → machine, assemble, repair, or customize → gain a capability or new build option → choose the next expedition.

The workshop is a place to convert discoveries into possibilities—not an enforced economic chore.

### Long-term loop: capability and mastery
Explore accessible regions → acquire blueprints, materials, and manufacturing knowledge → develop machining and weapon-design options → overcome more demanding expeditions → discover deeper regions and advanced knowledge → repeat with more choice and mastery.

## 3. Location model and world progression

Use a **hub-and-region structure** initially: workshop/home base connected to distinct regions. Avoid building a large open world before the first slice proves the loop.

Location archetypes:
- **Outposts/camps (short):** compact enemy groups, focused objective, salvage/attachment/data reward; repeatable but varied.
- **Facilities/complexes (medium/long):** interconnected spaces, multiple encounters, environmental obstacles, access gates, alternate routes, deeper rewards and technical records.
- **Caves/tunnels/resource sites (exploration-heavy):** navigation, hazards, uncommon materials, hidden passages, unusual encounters, old machinery.

These are overlapping archetypes, not isolated modes. A facility can connect to tunnels; a cave can lead to a camp or abandoned production site.

Region tiers are **illustrative, not canon**: outskirts → industrial district → research zone → deepworks → major core facility. Name, lore, layout, and content require later design. Build one small region first.

## 4. Combat design direction

Combat should create engineering questions. Weapons should offer different roles and tradeoffs, not a linear ladder where each new item makes the old one obsolete.

Initial role hypotheses:
- **Compact:** maneuverable in close quarters; less effective at range or sustained use.
- **Precision:** controlled long-range use; slower or less flexible up close.
- **General-purpose:** dependable and adaptable; no extreme specialty.
- **Heavy:** strong against demanding threats; handling or resource tradeoffs.
- **Specialized:** useful against a particular enemy, environment, or objective; situational elsewhere.

Enemy variety should emphasize behavior, positioning, threat combinations, and environment rather than bullet-sponge health:
- basic scavenger;
- armored guard;
- flanker;
- heavy unit;
- security turret;
- elite/encounter leader.

This is a roster hypothesis; slice scope is one basic enemy type and one distinctive challenge only if existing implementation allows it cheaply.

Weapon statistics, enemy numbers, damage, and specific balance are **not locked by this page**. Do not author real-world weapon dimensions, recipes, compositions, or operational instructions. All items and mechanics remain fictional and abstract, per the existing safe-abstraction rule.

## 5. Rewards: connect world discoveries to workshop possibilities

Reward categories and intended function:
- **Blueprint/design knowledge:** unlock a new component or weapon configuration.
- **Attachment:** new build choice or combat utility.
- **Material:** makes a distinct component profile possible.
- **Technical data:** unlocks a manufacturing operation, tooling, or design family.
- **Access key/map clue:** opens another route, location, or expedition.
- **Unique component:** build-around item; potentially not reproducible.
- **Paint/finish/trophy/insignia:** identity, collection, display, social recognition.
- **Consumables/supplies:** support expedition preparation and recovery.

The player should return with something they can use, build around, display, or investigate. Combat rewards must not be only “gear that helps with more combat”; manufacturing knowledge and exploration unlocks must also advance non-combat capability.

## 6. Manufacturing progression mechanics (prototype design hypotheses)

Keep four concepts distinct:

- **Machine capability:** which operation families or complexity levels the machine supports.
- **Specialized tooling:** an equipped/selected tool that enables a particular operation or changes its challenge.
- **Manufacturing knowledge:** world-earned unlocks for designs, process families, material profiles, or operation options.
- **Player machinist skill:** how well the player executes the hands-on interaction; affects output quality within the machine/tool/design limits.

### Capability is about new options, not generic tier inflation
A capability unlock should let the player make something previously impossible, choose a different approach, or attempt a more demanding operation. Avoid upgrades that only add small percentage boosts.

### Tooling
Tooling should be tangible/configurable where that supports the fantasy, but not become inventory busywork. Tools should:
- enable an operation/design family, **or**
- meaningfully alter the operation challenge/quality ceiling, **or**
- specialize a machine at a cost to general flexibility.
Avoid tool durability and replacement costs in the first slice.

### Knowledge
Knowledge is primarily recovered in the world, not purchased as an abstract XP tree. A technical record can unlock an operation option, design family, tool package, or material profile. The reward should be testable in the workshop and useful for a future expedition.

### Materials
Initially use a small number of fictional, readable profiles with abstract game attributes such as workability, weight class, stability, durability, or specialty. Do not simulate metallurgy. Attributes must create a visible/gameplay tradeoff, not just a lore label.

### Illustrative progressive ladder
1. **Starter:** current basic Mill and Lathe; one operation per machine, one template, approachable scoring, one complete weapon. No tool loadout or knowledge tree.
2. **First world unlock:** one expedition discovery unlocks one additional operation or design option and one new template. This must create a different weapon use-case.
3. **Specialized tooling:** introduce one general-purpose tool and one specialized tool; player selects a tool slot/loadout. One enables or improves a distinct operation.
4. **Manufacturing knowledge:** recover a technical record in a facility; unlock one design family or operation. Connect the unlock to a new expedition challenge.
5. **Advanced mastery:** multi-stage operations, expanded tool packages, advanced machine capabilities, richer material profiles, and optional automation that supports—not replaces—manual craft. This is future scope, not the slice.

### Machine progression examples (not yet locked)
- **Mill:** starter template cut → expanded template/operation family → precision challenge or alternate tooling → advanced complex design.
- **Lathe:** starter turned profile → additional profile family → tooling specialization/precision challenge → complex design family.
- **Assembly station:** keep physical assembly; later unlock more component/configuration options, not skip assembly by default.
- **CNC/automation:** parked by Luke 2026-12-28, role undecided. Do not presume it copies all components or becomes the game's endgame. Explore whether it supports advanced repeatability, complex setups, or logistics after the craft loop proves fun. Basic Mill stays.

## 7. Quality, rarity, configuration, performance

Keep these separate:
- **Rarity:** scarcity of the blueprint, material, or component.
- **Quality:** player execution/manufacturing outcome.
- **Configuration:** selected parts and attachments.
- **Performance:** resulting in-game behavior.

A skilled player should be able to make excellent work from a common design. Rare design/materials should feel distinctive, not make all common builds obsolete. Existing implementation may currently conflate some of these; audit and propose changes rather than silently rewriting.

## 8. Workshop and automation philosophy

Workshop is home base, preparation space, craft space, collection, and expression. It should signal the weapon-engineering fantasy at first glance, with visible unfinished work, stations, display opportunities, and a clear expedition destination.

Automation is supporting infrastructure, not the central progression promise. It may eventually reduce logistics or enable advanced manufacturing; it should not erase the hands-on operation/assembly identity. Large tycoon economy, passive income, bulk copying, factory lines, and price-demand systems are not assumed in this prototype.

## 9. Risk, failure, and recovery (hypothesis)

The player should care about preparation but not fear experimenting with a crafted weapon.
- Expedition failure and consumable expenditure may be meaningful.
- Some carried loot may be lost or recoverable through a recovery run.
- Workshop, permanent blueprints, and major progression should remain safe.
- Default permanent weapon destruction is not recommended.
- Repair/damage may add tension if it is understandable and not repetitive upkeep.

Exact rules remain open. Prototype with a forgiving failure model first, then test whether tension is sufficient.

## 10. Multiplayer/social (later)

Co-op expeditions, weapon inspect/showcase, workshop displays, personal trophies, and shared preparation spaces are promising. Do not require trading or shared ownership for the vertical slice. Trading is later because it could bypass exploration/manufacturing unlocks and introduce economy/security costs. PvP is not a focus; existing opt-in decision remains unless Luke explicitly changes it.

## 11. First vertical slice (the validation gate)

### Slice objective
Prove that a new player can understand and enjoy the full loop: **make a weapon → prepare → venture into one dangerous location → fight/explore → gain a meaningful discovery → return wanting to make or modify another weapon.**

### Minimal scope
- One workshop/home base (reuse existing garage).
- One starter weapon design and current hands-on Mill/Lathe/Assembly systems where functional.
- Simple customization (existing attachments/finish if stable; do not expand menu for slice).
- One compact hostile camp OR small facility, not an open world.
- One enemy archetype with readable behavior.
- One focused objective plus at least one exploration/discovery beat.
- One reward that unlocks a tangible new manufacturing/build possibility (e.g. an attachment, template/design option, or technical knowledge; choose only one).
- A clear return path and visible workshop follow-up.
- Minimal tutorial messaging that communicates make/use/discover/return.
- No new economy, factory, trading, large map, campaign, or advanced automation required.

### Player flow
1. Workshop clearly presents unfinished weapon and expedition goal.
2. Player finishes/assembles/customizes starter weapon.
3. Player prepares and exits workshop.
4. Player navigates one compact location, makes at least one meaningful choice.
5. Player encounters and overcomes one combat challenge.
6. Player discovers/retrieves the reward (not just cash).
7. Player returns to workshop and sees a new build option.
8. Observe whether player independently wants to make/modify a weapon again.

### Success criteria (qualitative gate)
- Player can explain the fantasy without being coached: “I make my weapon and use it to explore/fight.”
- Player willingly leaves the workshop to pursue the goal.
- Combat preparation/weapon choice feels relevant.
- Reward is understood and sparks a build idea.
- After expedition, player independently chooses to return to machining/customization.
- Loop feels like one game, not a workshop tutorial followed by an unrelated shooter.

Luke's own playtest is the decision gate; do not substitute AI assumptions or analytics. A later new-player test is valuable but not required to start the slice.

### Test questions
- “What made you decide what weapon to build or bring?”
- “What did you find that made you want to return?”
- Most important observation: does the player choose to make or modify another weapon without a prompt?

## 12. Retain / adapt / park review after the slice

Do not preemptively delete or rewrite existing systems. After Luke plays the slice, classify each system with evidence: **Retain** (supports the loop and felt good), **Adapt** (supports it but needs different purpose/shape), **Park** (not needed now or distracts), or **Retire** (only with explicit decision and migration/cleanup plan).

| Existing system | Initial hypothesis (not final disposition) | Evidence needed from slice |
|---|---|---|
| Hands-on Mill / Lathe | Retain; foundational identity | Does player value craft and return to it? |
| Physical assembly/customization | Retain | Does assembly create ownership/excitement? |
| Current starter weapon/tutorial | Adapt | Does it communicate whole fantasy quickly? |
| Raider camps / home raid | Adapt; possible compact expedition substrate | Does it feel like exploration or just waves? |
| Existing health, gunplay, enemy AI | Retain/adapt based on feel | Is combat readable and satisfying in a location? |
| Scavenging / wreck cutting | Adapt; possibly world discovery/resource input | Does gathering create meaningful expedition decisions? |
| Work orders/contracts | Park or adapt as optional direction/goal | Do they support player-directed expedition without treadmill? |
| Pawn/selling, rarity-value multipliers | Park pending economic purpose | Does money motivate meaningful crafting or distract? |
| Shop Rank | Adapt/park; avoid arbitrary rank gate as main progression | Does it open choices or mainly gate content? |
| CNC copying, bulk sales, assembler, crate sales | **Parked by Luke 2026-12-28** (the CNC; the rest needs it). Not sure it comes back | Does automation support craft or replace it? |
| Tycoon expansion, passive income, assembly line | Park | Does base growth serve prep, expression, or capabilities? |
| Campaign/factions/Merv | Adapt as light world guidance, or park | Does narrative add curiosity without forcing linear quests? |
| Facility rooms/logistics/trucks | Adapt/park based on expeditions and home base needs | Does it improve traversal, preparation, or expression? |
| Wave defense/proving range | Adapt; not substitute for exploration locations | Is it an optional practice/activity or core expedition? |
| Opt-in PvP | Retain as existing deferred decision; outside slice | No slice evidence required |
| Trading/social features | Park until core progression is proven | Would it strengthen expression without bypassing unlocks? |

This table is a set of hypotheses. A system's existence in code is not proof that it belongs in the prototype.

## 13. Prototype implementation sequence (Claude Roadmap chunks)

One chunk/session; follow existing chunk conventions and gates. Exact ids should be allocated from the current Roadmap without reusing retired ids.

1. **S — Slice design/spec:** audit actual code and existing pages; pick the smallest location, enemy, objective, and one reward. Resolve any conflicting locked decisions explicitly. Define done-when and Studio test plan. No code.
2. **R/V — Expedition objective and location loop:** reuse existing world/raid primitives where suitable; add only necessary location/objective behavior. Server owns objective completion and reward.
3. **R/V/C — Reward-to-workshop unlock:** data-driven reward granting one new build/manufacturing possibility, persist safely if required, expose in existing workshop UI with minimal view.
4. **V — Return/readiness flow:** ensure expedition start, exit/return, failure recovery, and workshop feedback form a legible loop. Reuse current systems, avoid save migrations unless needed.
5. **P — Luke playtest and tuning:** no new systems; fix only issues found, then record observations and gate decision.
6. **S — Retain/adapt/park review:** evidence-based dispositions and update canonical pages/Decisions Log/Roadmap only after Luke approves the prototype outcome.

Do not schedule visual polish, large map expansion, content quantity, automation overhaul, economy rework, or trading ahead of this gate.

## 14. Decision boundary and canonicalization

Selected: exploration/combat progression as the **prototype direction**.

Not yet changed wholesale: the canonical legacy Game Direction, Core Loop, Launch Plan, Campaign, Product Catalog, existing save schemas, machine specs, and locked combat/economy decisions. The prototype can recommend superseding those after validation; it must not silently do so.

When Luke approves the slice outcome:
1. record explicit decisions in [[AI & Game Workspace/Game Design/Decisions Log]];
2. update [[AI & Game Workspace/Game Design/Game Direction]] and [[AI & Game Workspace/Game Design/Core Loop]] to the chosen validated direction;
3. revise [[AI & Game Workspace/Game Design/Roadmap]] and relevant topic specs;
4. update [[AI & Game Workspace/AI Instructions/Claude Code Instructions]] and game repo `CLAUDE.md` routing to canonical pages;
5. retain old details in git history/Archive where appropriate, rather than leaving competing current statements.

## 15. The first expedition (slice spec, designed with Luke 2026-12-28)

**In one line:** a camp hides an old machine shop. Cut your way in with the torch, find a lost drawing, get it home, and cut a gun you couldn't make before.

### Decided by Luke (2026-12-28)
1. **The find is the drawing of a light receiver.** Faster to aim, shoots and moves a little faster, more kick.
2. **It hides in an old machine shop** joined to a raider camp: a dead mill inside, the drawing pinned up beside it.
3. **The door is welded shut and you cut in with your torch,** during the fight or after it.
4. **The drawing is yours once you bring it home** and pin it anywhere on your garage walls; after that you can move it or take it down and keep the receiver (Luke 2026-12-29). Go down on the way and it is back at the camp; you lose nothing else.
5. **The CNC is parked,** and he isn't sure it comes back.

### How it plays
1. You own a rifle. **Merv says he picked up an old machine shop on his scanner,** and it shows on your map.
2. You drive there. The bubble over the camp shows its danger, as today.
3. Raiders come as you get close. **Your choice:** clear them first, or cut the door while they shoot.
4. Two steel bars hold the door. Cut both and it falls.
5. Inside: a dead mill, dust, and the drawing on the wall. Take it.
6. **A small drawing icon on your screen says you are carrying it.** Drive home.
7. Pin it anywhere on your garage walls. The new receiver opens on the Mill's list, marked NEW.
8. You cut it, build it into a rifle, and it aims faster and kicks more.

### Details (all *proposal*, Claude)
- **Only camp 3,** the closest one to most garages, where the grey yard was. The other two stay as they are.
- **The loot crate stays** and still needs all three waves. The drawing doesn't, so sneaking off with it under fire is allowed.
- **Everyone finds their own drawing.** One player opens the door for all; each takes their own copy off the wall. It is gone for you once it hangs at home.
- **The door comes back** when the camp fills again, never with someone near. The bars and the door give no metal.
- **Leaving the game on the way home** puts the drawing back at the camp too. Only "it hangs at home" is saved.
- **The home raid's thief can't take it.** It is not a backpack item.
- **The new receiver** is drawing **T-10**, cut from one Metal Billet on the Mill, with a free edge you shape yourself like T-05. It is still the same receiver item, so jobs, prices, edges and the Bench keep working. It has its own card on the Mill, next to Receiver, and a second window cut out so you can recognise it. *(Built 2026-12-28, EX1.)*
- **First numbers, TBD:** sights up in 25 % less time, 40 % more kick, 10 % more rounds a minute, and you move 10 % faster with it in hand (the last two and the extra kick: Luke 2026-12-28). They change those things themselves, not the 0-100 stats, because those stop at 100 and a great rifle would gain nothing.
- **Why it needs its own bonus:** today the lightest possible receiver moves two stats by only about 3 points out of 100. Nobody feels that.

### Left out on purpose
Sneaking past raiders · new enemies · a second drawing · a tunnel · finished art · any new shop, price or money. Shop Rank 13 still says "new receiver shapes"; that row gets looked at after the playtest.

### Build order
| Chunk | What | Done when |
|---|---|---|
| **EX1** R+C | The light receiver, its lock, its bonus, the saved unlock | Tests pass; the Dev panel unlocks it, and Luke can feel the difference between the two rifles |
| **EX2** V | The machine shop at camp 3 in plain blocks: door, bars, dead mill, taking the drawing | Luke can cut in and carry it; going down puts it back |
| **EX3** V | Home: pinning it up, the NEW mark, Merv's line, the map marker | The whole trip works from a normal save without the Dev panel |
| **Luke** | Plays it | The questions below |

EX2 and EX3 built 2026-12-29, Luke played them the same day: the fixed spot hid behind the Mill, so the drawing now hangs wherever you look (not seen in Studio yet); a door cut without beating the camp returns after 10 minutes with nobody near.

*Why this order:* the reward comes first. If the light rifle isn't fun to shoot, no trip can save it, and we find out after one session.

### For whoever builds it (checked in the code 2026-12-28)
- **Lock (built in EX1):** a drawing with `found = true` is locked until `data.drawings[key]` is true. Give it with `DrawingRules.grant` (server). EX3 calls that when the drawing is pinned up.
- **Drawing (built in EX1):** T-10 is `Mk1ReceiverLight`, with its own part card in `WeaponClasses`. The Mill's picker shows one drawing per material, so a second drawing under Receiver would hide T-05. Do the same for the next found drawing. No notches in the top rail: the big scope needs it flat.
- **Same joints:** barrel, grip, stock and magazine must sit where they do on T-01 (`PartFit`, `PartModel`).
- **Bonus:** on aim time and recoil in `WeaponRules.profile`, not in `effectiveStats`, which clamps at 100.
- **Save (built in EX1):** `drawings`, per save slot.
- **Door:** `WreckRules.cut` never leaves a piece shorter than 1.3 studs, so make each bar at least 3 long, across the gap between the frame and the door.
- **Ground:** only the camp's own 90 x 90 studs are sure to be level. Measure the shop's spot first and let its walls reach into the ground. Keep the ways in, the crate and the raiders' spots free.
- **Going down:** put the drawing back when the player goes down, not when the new body appears at home.

### After Luke plays it
- Would you do the trip again for another drawing?
- Did you cut the door during the fight or after it? Why?
- **The big one: did you go to the Mill by yourself when you got home?**

If yes, the next expeditions get their own drawings, and then §12 is decided system by system. If not, fix this one first.

ELI5: a treasure hunt where the treasure is a recipe, and you have to get it home before you can use it.
