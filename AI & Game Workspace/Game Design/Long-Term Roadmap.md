# Long-Term Roadmap

> [!warning] Phases 2+ need re-planning (2026-10-17)
> Direction v2 makes hands-on machining and assembly the core. Phase 1 as written is done; the next phase is the Manual Mill + Assembly Bench slice from [[AI & Game Workspace/Game Design/Direction v2 - Hands-on Manufacturing]]. Dates below are from the old plan.

Made 2026-10-13 (Claude). The phase plan from today to soft launch. [[AI & Game Workspace/Game Design/Roadmap]] stays the short list of the current milestone's next steps; this page is the big picture. Editable copy with a timeline chart: [GRIDFALL Roadmap doc](https://claude.ai/code/artifact/716829af-8fe7-440e-978c-23b3dfbd5a95).

> [!summary] Estimate
> Polish starts around **Feb 8, 2027** (range: late Jan to early Mar) if the current pace holds — several evening sessions a week. Soft launch target ~late March 2027. First playable-by-a-stranger moment: end of Phase 1, ~Nov 8, 2026. Estimates, not deadlines.

## Summary
| Phase | What | Est. dates |
|---|---|---|
| 0 | Clear the test backlog | Oct 13 – Oct 18 |
| 1 | Close the core loop | Oct 19 – Nov 8 |
| 2 | Progression spine | Nov 9 – Nov 22 |
| 3 | Content + first firearm | Nov 23 – Dec 13 |
| 4 | Electricity v2 + power UI | Dec 14 – Dec 27 |
| 5 | UI system + menus | Dec 28 – Jan 17 |
| 6 | Art and world pass (overlaps 5) | Jan 4 – Jan 24 |
| 7 | Facility tier 2 + rebirth | Jan 25 – Feb 7 |
| — | Polish + private alpha | Feb 8 – Mar 21 |
| — | Soft launch (target) | ~Mar 28 |

Each task below is sized to about **one chat session**.

## Ordering rules (why this order)
1. **Loop before content.** Prove gather → make → sell → spend is fun with 1 resource and 1 component before adding 20.
2. **Systems before content.** Build orders/shop/levels once; then content is rows in data tables.
3. **Function before form.** UI and art come after a feature's flow stops changing.
4. **The guide comes after the things it teaches.**
5. **Menus are thin; do them late** (before the first outside playtest that needs them).
6. **Playtest at the end of every phase** — Luke's checklists catch bugs, a new player catches confusion.
7. **One task per chat.**

## Phase 0 — Clear the test backlog (this week)
- [ ] Run [[AI & Game Workspace/Game Design/Test Plans]]: E-Forge v2, hotbar, 24-slot inventory, build costs, gas generators, plot ring
- [ ] One bug-fix chat for anything broken
- [ ] Decide: keep the starter grant (8 Refined + 5 Scrap)?

## Phase 1 — Close the core loop (~3 weeks)
Goal: a new player gathers, makes one component, delivers it, gets Cells, buys something useful.
- [x] Design chat (no code) → [[AI & Game Workspace/Game Design/Phase 1 - Audit and Design Pack]] (2026-10-15; proposals await Luke)
- [x] Economy rules core: contracts, Market buy/sell, save fields, offline tests (no UI)
- [x] Blueprints for every machine (starter E-Forge + Generator blueprints, Scrap costs), Move vs Destroy
- [x] CNC Mill + Machined Metal + Mk1 Receiver (reuse E-Forge deck/power/job code as data)
- [x] Terminal remotes (deliver / buy / sell, must stand at the Terminal); Cells on the Terminal status bar
- [x] Terminal **Mail** v1: 3 fixed contracts; consumed once, paid once (replaces the order board)
- [x] Terminal **Market** v1: Buy (CNC Blueprint) + Sell
- [x] Side bar: Contracts tracker (max 3) + Robux Shop placeholder; Build button control hints
- [x] **CNC screen** (Terminal-style): Materials + Parts tabs, locked entries with a lock icon, ×N deck badges; contract completion unlocks a resource node + machining it
- [ ] *(Later, maybe)* resource / material / component catalog
- [ ] Rejoin / duplicate-request test pass on orders and shop
- [ ] First outside playtest (someone plays cold; note every confused moment)

## Phase 2 — Progression spine (~2 weeks)
- [ ] XP + character level (from salvaging, crafting, contracts); on HUD; saved
- [ ] Unlock table (data): machines, recipes, shop items by level
- [ ] Per-level machine limit
- [ ] **Lithium Scrap** node + harder gather (hold, fewer nodes, longer refill) → refines into **Lithium** — Luke 2026-10-15
- [ ] **Battery** placeable (blueprint + materials incl. Lithium; 15 kW out, 15 kW·min store shown as "15 kWh"): charges only from excess grid power, discharges when machines need more than Generators give; saved as timestamps like gas (no per-frame loops); charge gauge; offline tests
- [ ] Contracts v2: level-gated, rotating board
- [ ] Beginner guide v1: objective tracker that IS the first contracts, plus arrows/highlights
- [ ] Playtest: does a new player reach level 3 without help?

## Phase 3 — Content + first firearm (~3 weeks)
- [ ] Content catalog sheet (resources, tiers, recipes, components, prices, unlock levels)
- [ ] 2nd and 3rd resource nodes in the yard
- [ ] 4–6 fictional components with rarity + quality grade (C/B/A)
- [ ] Assembly bench + assembly screen (slots, missing/incompatible feedback, abstract stats)
- [ ] First complete fictional firearm + contracts for it
- [ ] Art pipeline test: ONE machine through Meshy → Blender → Studio; write the import rules
- [ ] Mood board (GPT image), 6–10 images, to lock visual style

## Phase 4 — Electricity v2 + power UI (~2 weeks)
- [ ] Design chat: circuits, breakers, battery, overload behavior
- [ ] Electrical panel object + assigning machines to circuits
- [ ] Breakers / overload with clear blocked reasons
- [ ] (Battery moved to Phase 2.) Later sources with no refuelling: reactor, solar, wind
- [ ] Power UI: panel screen (generation, demand, per-circuit load, breaker state) + HUD readout

## Phase 5 — UI system + menus (~3 weeks)
- [ ] Figma: tokens, type scale, buttons, cards, tabs, status chips ([[AI & Game Workspace/Game Design/Figma UI Workflow]])
- [ ] Rebuild screens: HUD → machine panel → inventory → shop → contracts → assembly → power → level/unlocks
- [ ] Main menu + loading screen
- [ ] Settings: audio, controller sensitivity, UI scale
- [ ] Controller and mobile pass (Studio device emulator)

## Phase 6 — Art and world pass (~3 weeks, overlaps Phase 5)
- [ ] Machines: E-Forge, generator, machining machine, assembly bench, panel
- [ ] Salvage yard and resource nodes
- [ ] Facility shell tier 1
- [ ] Item icons
- [ ] Sounds: machines, UI, ambience
- [ ] Lighting / atmosphere

## Phase 7 — Facility tier 2 + rebirth (~2 weeks)
- [ ] Design chat: what carries over vs resets; requirements; reward
- [ ] Tier 2 shell + capacity data
- [ ] Rebirth preview + confirm; machines that don't fit return to inventory

## Polish → alpha → soft launch (~3–6 weeks)
- [ ] Bug bash + performance check with many placed objects
- [ ] Balance pass (prices, timers, XP curve)
- [ ] Experience setup: icon, thumbnails, description, Maturity & Compliance questionnaire (weapon content affects the label), console settings
- [ ] Private alpha (5–10 players), then soft launch

## Later pillars
PvE (contained missions using manufactured gear) → PvP (one bounded mode) → monetization (passes/cosmetics) → more facility tiers.

## Tools and when
| Tool | Use | When |
|---|---|---|
| Roblox Studio + Claude connection | Code, greybox, testing | Every phase |
| Studio built-in generation (mesh, texture, material) | Quick props, textures, materials | Phase 3 test, Phase 6 bulk |
| Meshy | Machine/prop meshes from prompt or concept image | Phase 3 test (1 machine), Phase 6 bulk |
| Blender | Clean every AI mesh: polys, scale, pivot, collision, FBX export | With Meshy — never skip |
| ChatGPT image | Mood board, concept art for Meshy, icons, thumbnails | Phase 3, 5–6, launch |
| ChatGPT text | Design review, task critique, flavor text | Any design chat |
| Figma | UI system and screens | Phase 5 |
| Creator Store audio | Sounds | Phase 6 |

## Decisions needed, by phase
- [ ] Phase 0: starter grant
- [ ] Phase 1: contract payouts + Market prices (all design answers in)
- [ ] Phase 2: XP sources, level curve, unlocks for levels 1–10, machine limit per level
- [ ] Phase 3: 2nd/3rd material families (next: Alumiscrap → Refined Aluminum → Machined Aluminum), full component set, first firearm recipe
- [ ] Phase 2: battery fill/run times vs. gas tank (tune in playtest)
- [ ] Phase 4: circuit/breaker rules, overload behavior; reactor/solar/wind order
- [ ] Phase 7: rebirth keep vs reset

## Risks
- **Breadth before fun** — adding materials, menus or art before anyone finishes one order. Hold the line on Phase 1.
- Content, UI and art are slower per item than systems; Phases 3, 5, 6 will feel slower.
- Holidays fall in Phase 4; any lost weeks shift everything after by the same amount.
