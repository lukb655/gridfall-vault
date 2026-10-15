GRIDFALL

GAME SYSTEMS DESIGN DOCUMENT

A firearms-focused manufacturing, workshop-building, and industrial progression game for Roblox

Version 0.4  |  Working draft  |  13 October 2026

Design principle: Build the smallest complete manufacturing loop first.
Everything else should extend it—not become a dependency.

## Document control

### How to use this document

- Treat this as the current source of truth for game intent and system boundaries.

- Keep undecided values labelled TBD rather than inventing them in code.

- When changing a rule, update the design document and the matching task/issue.

- Use a separate implementation plan for technical steps and a separate content catalog for item/recipe values.

- Review scope after each playable milestone; do not silently turn optional features into dependencies.

## 1. High concept and setting

### 1.1 High concept

GRIDFALL is a grounded, blue-collar firearms manufacturing and progression game set in an Appalachian valley after the collapse of a continent-wide power grid. Players rebuild a workshop, salvage or purchase materials, operate machines, manufacture fictional firearm components, assemble complete fictional firearms, fulfill faction and industrial contracts, and reinvest earnings into better tools, larger spaces, and more capable production. PvE and PvP are planned future gameplay pillars, not dependencies for the first playable milestone.

### 1.2 Setting foundation

- The Brownout: In 2079, a solar storm and the failure of an AI-managed continental grid caused cascading shutdowns. The grid never fully recovered.

- Kessler Valley: Twenty years later, the game takes place in an old Appalachian steel-and-rail corridor filled with derelict factories, rail yards, substations, and settlements.

- Power is scarce and valuable. Cells are the working currency, associated with stored electrical energy. The exact economy and exchange rules remain a balance decision.

- Tone: practical, weathered, industrial, occasionally dry or funny; gritty but not gory.

- Story delivery: work orders, salvaged logs, terminals, environmental details, and faction dialogue. Avoid requiring expensive cinematic content for the first prototype.

### 1.3 Factions (setting assets, not first-prototype dependencies)

Keep the faction names and broad roles as the current lore direction; do not build faction reputation, combat AI, or a large world just to prove the first manufacturing loop.

## 2. Product pillars and design constraints

## 3. Core gameplay loop

The game is successful at prototype stage when this loop is playable end-to-end:

1. Receive an order or choose a product to make.

1. Check the recipe, required materials, quality target, and payout.

1. Acquire materials from starting stock, a simple vendor, or a basic salvage source.

1. Build or place the necessary machine and connect it to the required utilities.

1. Queue a manufacturing job and observe progress, inputs, and machine state.

1. Collect the resulting component, with its material, quality, and identity preserved.

1. Assemble compatible components into a finished fictional product.

1. Deliver the product to the order board and receive currency and progression credit.

1. Spend the reward on materials, machine upgrades, or workshop expansion.

First-prototype success criterion: a new player can complete the loop in a short session, understand why each step happened, and want to make a second product.

### 3.1 Core-loop boundaries

- The order board is the first reliable goal source; free-form trading can come later.

- The first prototype needs one small, mixed set of fictional firearm components that can eventually be assembled into one complete fictional firearm. Keep the first component catalog small and data-driven.

- The product family is fictional firearms and firearm components. Component compatibility, recipes, performance values, and assembly are game abstractions; do not model real-world firearm construction instructions or technical specifications.

- Do not require combat, an open world, multiplayer markets, a test range, or realistic ballistics to fulfill an order.

- A test range and combat are later ways to expose abstract product stats—not dependencies for the first manufacturing milestone. PvE and PvP are intended future pillars.

## 4. First playable prototype (vertical slice)

Target: one small workshop, one order board, two machines, a short material chain, a small mixed set of fictional firearm components, one simple assembly flow, and a complete contract/reward/reinvest loop.

### 4.1 Explicit non-goals for version 0.1

- PvP, base raiding, and player-versus-player item loss.

- A huge seamless open world.

- Vehicles with freeform construction.

- Fully programmable automation or a general-purpose logic system.

- Detailed real-world firearm engineering or simulation.

- A global economy simulation.

- A large faction questline or branching cinematic story.

## 5. Workshop building system

### 5.1 Core requirements

- The player has a persistent build area or workshop plot.

- Objects can be placed, rotated, moved, copied, and deleted.

- Grid snapping is the default, with a controlled fine-adjust option if feasible.

- Placement preview communicates valid placement, collision, footprint, and any required clearance.

- Machine placement is separate from machine operation: the building system owns location; the machine system owns jobs and state.

- The first version can use simple floor tiles or a predefined room. Structural walls, mezzanines, stairs, catwalks, and decorative detail can be layered in later.

### 5.2 Placeable categories

### 5.3 Placement rules to decide before coding

☐  World/build grid unit and rotation increments.

☐  Whether machines require floor support, clearance, or access on specific sides.

☐  Maximum placed-object count per plot for performance.

☐  How objects are selected on controller and touch.

☐  Whether moving a machine cancels its active job or requires the job to finish first.

☐  How placement data is saved and validated on the server.

Recommended starting point: grid-first placement with a generous preview and simple snapping. Add fine placement only after the controller and touch flows are reliable.

## 6. Materials, items, and components

### 6.1 Separate item definition from item instance

A definition describes what an item is. An instance describes the specific item the player owns. This distinction prevents every manufactured component from becoming a one-off code special case.

### 6.2 Material families for the first slice

These are starting game categories, not a locked real-world materials model. Keep the first recipe chain short enough that players can learn it by playing.

### 6.3 Rarity versus quality

- Rarity describes how uncommon, specialized, or progression-gated an item definition is.

- Quality describes the result of a particular manufactured instance.

- A common component can be high quality; a rare component can be low quality.

- Avoid using rarity as a random synonym for quality. The UI should show both separately when both matter.

### 6.4 Quality model (first pass)

Quality can later be calculated from machine capability, installed upgrades, maintenance, material suitability, and a player action or process bonus. For the first slice, use a deterministic formula or a very small number of understandable modifiers. Do not introduce hidden random failure before the player understands the process.

### 6.5 Component compatibility

- Each component definition declares a slot/category and any compatibility tags.

- Each assembly definition declares required slots and accepted tags.

- Assembly UI shows missing, incompatible, and optional slots before the player commits.

- Finished-product stats are calculated from component data and a small set of clear modifiers.

- A blueprint stores a configuration, not free items. Crafting the blueprint still requires materials and machine time.

### 6.6 Safe abstraction for modular weapons/equipment

Firearms are the game's defining product theme. Model them as fictional, game-defined assemblies. Keep component effects expressed as abstract gameplay values—such as handling, stability, reliability, ergonomics, or contract suitability—rather than real-world dimensions, machining tolerances, functional construction details, or operational firearm instructions.

## 7. Machines and manufacturing

### 7.1 Machine framework

- A machine accepts jobs, checks requirements, consumes inputs, tracks progress, and produces output.

- A machine definition specifies supported recipe tags, job duration, input/output rules, power demand (when power is implemented), upgrade slots, and interaction UI.

- The machine system should be data-driven: new recipes and machines should mostly be added through data, not new one-off scripts.

- The server owns job start, resource consumption, progress state, and output creation.

### 7.2 Suggested first machine pair

For the first slice, use the existing greybox machine catalog where possible. The suggested chain is a Scrap Furnace → Printer → Assembly Bench, but only implement the minimum machines required to demonstrate the first component-to-firearm progression. The prototype tests manufacturing gameplay, not real-world machine or firearm accuracy.

### 7.3 Manufacturing job lifecycle

1. Player selects a recipe from the machine UI.

1. UI previews required inputs, output, duration, quality range, and any missing requirement.

1. Server validates machine ownership, recipe compatibility, inventory quantities, and machine state.

1. Server consumes or reserves inputs according to the chosen design rule.

1. Job moves through queued → running → completed, or blocked/cancelled if the rules allow it.

1. Progress is updated at intervals rather than through unnecessary per-frame simulation.

1. On completion, the server creates the output instance and records its material/quality.

1. Player collects output or it is placed into a connected output container.

### 7.4 Machine upgrades

- Upgrade modules must fit a defined machine slot or capability category.

- Upgrades should create choices: speed versus quality, power draw versus throughput, flexibility versus specialization.

- For the prototype, one upgrade per machine is enough to prove the system.

- Upgrades are data, not custom code branches wherever possible.

- Machine wear and maintenance are later depth systems; start with stable predictable jobs.

## 8. UI / UX direction

The interface should feel like an industrial control system: clear labels, strong hierarchy, readable numbers, and obvious causes for blocked actions. The style can be weathered and industrial without making text hard to read.

### 8.1 Primary screens

### 8.2 UX rules

- Never communicate a failure only with color; include text or an icon and a clear reason.

- Show missing input counts directly, e.g., 'Steel stock: 2 / 4'.

- Show why a recipe is unavailable and how to fix it.

- Use large text, high contrast, and a controller-friendly focus order.

- Keep actions consistent across mouse, controller, and touch.

- Use radial menus only when they genuinely improve controller navigation; do not force every screen into a radial menu.

- Use Figma or a paper sketch for the first 4–5 screens before implementing UI logic.

## 9. Orders, economy, and progression

### 9.1 Orders as the first goal system

- An order lists item/product definition, quantity, minimum quality, deadline if used, payout, and optional bonus conditions.

- The first order system should be template-based and deterministic, not a full dynamic economy.

- Completing an order consumes eligible items and grants currency.

- Failed/expired orders should not punish players harshly during the first prototype.

### 9.2 Example order (illustrative values only)

### 9.3 Progression ladder

Progression should unlock new decisions and capabilities—not simply multiply every number. Avoid designing all five stages in detail before the first stage is playable.

## 10. Optional modules and integration boundaries

Architectural rule: optional systems may read from core systems and call documented interfaces, but the core loop must not require their presence.

## 11. Technical architecture (Roblox)

### 11.1 Recommended system boundaries

### 11.2 Data-first approach

Keep machine definitions, item definitions, recipes, upgrade definitions, and order templates in data tables/modules. Scripts should interpret those definitions through shared systems. This makes it possible to add content without copying logic.

### 11.3 Server authority and validation

- The server validates every request that changes items, currency, machine jobs, placements, or order rewards.

- Clients can display previews and request actions; they do not decide whether a transaction is valid.

- Check ownership, distance, permissions, item counts, recipe compatibility, placement limits, and cooldowns where relevant.

- Use stable IDs for item definitions and saved objects; avoid relying on display names.

- Use periodic job updates rather than a separate heavy per-frame loop for every machine.

### 11.4 Suggested project structure

- src/Server — server-side services and authoritative rules

- src/Client — UI, input, placement preview, interaction presentation

- src/Shared — shared types, utility functions, constants

- src/Data/Items — item definitions

- src/Data/Recipes — recipe definitions

- src/Data/Machines — machine definitions

- src/Data/Orders — order templates

- src/Data/Upgrades — machine upgrade definitions

- docs — design document, decisions, test plan, and setup notes

The exact folder names can change. The important boundary is server/client/shared/data, not the spelling of each folder.

## 12. AI-assisted development workflow

### 12.1 Give each assistant a job

### 12.2 The task handoff pattern

1. Write one task with a clear goal, non-goals, files allowed to change, acceptance criteria, and test steps.

1. Ask GPT to critique the task and identify edge cases before implementation.

1. Ask Claude Code to inspect the repository and propose a plan before editing.

1. Approve the plan; implement only that task.

1. Run the project and test in Roblox Studio. Ask GPT or Claude to help interpret errors, but provide the actual output.

1. Review the diff, check security/ownership validation, and commit the working version.

1. Update the design doc only when the behavior is intentionally changed—not merely because the code currently does something.

### 12.3 Starter repository instructions

Create a short CLAUDE.md / project instructions file containing:

- Game pillars and first-prototype scope.

- Server-authoritative rule: clients never decide item ownership, currency, recipe completion, or rewards.

- Controller-first UI requirement.

- Data-driven definitions for items, machines, recipes, and orders.

- Naming and Luau style conventions.

- How to run and test the project.

- No unrequested architecture rewrites; ask before adding dependencies.

- Acceptance criteria must be verified in Roblox Studio, not assumed.

## 13. What to connect / install first

Do not connect every possible service on day one. Start with Studio, version control, and a readable plan. Add automation only when it removes a repeated task.

Security note: inspect third-party Roblox models and scripts before using them. Never paste secrets, tokens, or credentials into prompts or commit them to a repository.

## 14. Task list: starting from zero

Use these as small, finishable tasks. Check them off only when the result has been tested.

### Phase 0 — Define the prototype (first 1–2 sessions)

☐  Create a project folder and save this document as the living GSD.

☐  Create a one-page scope note: what is in the first prototype and what is explicitly out.

☐  Write the core loop in one sentence and the 9-step loop in Section 3.

☐  Choose the first product family and no more than 4–8 component definitions.

☐  Choose the first 3–5 material types and 4–8 recipes.

☐  Choose the first two machine types.

☐  Sketch five UI screens: HUD, inventory, machine panel, assembly, order board.

☐  Create a list of unknown decisions and mark each as blocking or non-blocking.

### Phase 1 — Tooling and blank-place test

☐  Install/open Roblox Studio and create a blank experience.

☐  Complete a short Studio familiarization session: Explorer, Properties, Play, Output, anchoring, and basic parts.

☐  Create a private GitHub repository and make the first commit.

☐  Decide whether to start with Studio-only scripts or set up Rojo; if using Rojo, verify sync with one test script.

☐  Create the basic project folder structure and project instruction file.

☐  If using Studio MCP, connect it and test a read-only action against the blank place.

☐  Confirm that a clean copy/rollback works before allowing AI to edit multiple files.

### Phase 2 — Build the workshop shell

☐  Create one simple workshop plot and spawn point.

☐  Implement a placeable floor pad or predefined build area.

☐  Implement placement preview, rotate, confirm, and cancel.

☐  Add server-side placement validation and a maximum placed-object count.

☐  Save and reload placed-object definitions in a basic test.

☐  Test with mouse and keyboard; then test controller/touch input early rather than at the end.

### Phase 3 — Item and inventory foundation

☐  Define the item schema and stable item IDs.

☐  Implement inventory quantities and storage transfers.

☐  Add a simple way to grant test materials in Studio.

☐  Build an inventory UI that shows name, quantity, category, and item details.

☐  Add server-side validation for every inventory transfer.

☐  Test invalid requests: negative amounts, missing items, wrong ownership, and exceeding capacity.

### Phase 4 — First manufacturing job

☐  Create a data-driven recipe definition.

☐  Implement the machine state model: idle, queued/running, blocked, completed.

☐  Build the first machine interaction panel.

☐  Validate inputs on the server before starting a job.

☐  Consume/reserve inputs consistently and create output only once.

☐  Add a second machine with a different recipe/process role.

☐  Display progress and clear blocked reasons.

☐  Test leaving/rejoining during a job and decide how persistence should behave.

### Phase 5 — Component assembly and order loop

☐  Define component slots/tags and compatibility rules.

☐  Create an assembly UI with missing/incompatible slot feedback.

☐  Calculate a small set of abstract product stats from the selected components.

☐  Create three order templates with quantity, minimum grade, and payout.

☐  Implement delivery validation and reward grants on the server.

☐  Add a simple upgrade purchase or workshop expansion as the reinvestment step.

☐  Play the complete loop from spawn to reward without developer-only shortcuts.

### Phase 6 — Save, test, and scope review

☐  Persist inventory, currency, placed objects, unlocked recipes, and relevant machine state.

☐  Test reconnects, duplicate requests, invalid data, and interrupted sessions.

☐  Test a fresh player with no prior knowledge; record every confusing moment.

☐  Profile with realistic object counts and avoid per-frame loops for inactive systems.

☐  Fix the highest-impact usability and data-loss bugs before adding more content.

☐  Decide whether power management is the next core-depth feature or should wait.

☐  Only then expand materials, machine upgrades, automation, or optional modules.

## 15. The first design playtest to make

Do not begin by building a giant map, a complete machine catalog, or polished models. Build a greybox vertical slice with placeholder parts. The first playable test should answer one question: “Is it satisfying to turn raw material into a custom product, deliver it, and use the reward to improve my workshop?”

### First-session playtest script

1. Spawn in a small, unfinished workshop.

1. Open the order board and accept one simple order.

1. See exactly which materials and components are required.

1. Collect starter materials from a crate or simple vendor.

1. Place or approach the first machine and make an intermediate material.

1. Use the second machine to make a component.

1. Open the assembly screen and fit compatible components.

1. Deliver the product and receive the reward.

1. Buy one upgrade or place one new workshop object.

1. Leave and rejoin to verify the workshop and inventory are still there.

### Pass/fail criteria

Use placeholder art. Make the interactions understandable first. If this loop is not fun, more content will not fix it.

## 16. Suggested first-week schedule

This is a sequence, not a deadline. If a task takes longer, keep the task small and finish it before adding new systems.

## 17. Open decisions log

## 18. Definition of done for the first prototype

☐  A new player can enter the workshop and understand the first objective.

☐  The player can acquire materials, place/use two machines, and complete a recipe chain.

☐  Manufactured components retain material and quality information.

☐  The player can assemble a compatible product and see a readable result summary.

☐  The player can fulfill an order and receive a reward exactly once.

☐  The player can use the reward to improve the workshop.

☐  Core progress survives leaving and rejoining.

☐  Server-side checks reject invalid item, placement, crafting, and reward requests.

☐  The core loop works with PvP, the test range, and extraction missions completely absent.

☐  The project has a known-good commit and a short list of the next three tasks.

## Appendix A — Useful prompts for the AI workflow

### Design review prompt for GPT

You are reviewing GRIDFALL's game systems design. Treat the GSD as the source of truth. Do not add features outside the first-prototype scope. Review the specific task below for missing states, edge cases, data ownership, exploit risks, UI feedback, and test cases. Separate must-fix issues from optional ideas. Do not write code unless asked. Task: [paste one task].

### Implementation prompt for Claude Code

Read the project instructions and the relevant GSD sections first. Do not edit files yet. Summarize the current architecture, propose the smallest implementation plan for this task, list files you expect to touch, and identify risks. Wait for approval before editing. Implement only the approved scope. Preserve server authority, data-driven definitions, and existing conventions. Report changed files, tests run, and any unverified assumptions. Task: [paste one task and acceptance criteria].

### Debug prompt

Here is the exact error/output, expected behavior, actual behavior, and the smallest reproduction. Diagnose likely causes first. Do not propose a rewrite before identifying the failing boundary. Suggest one minimal fix and a test that proves it. [paste logs and relevant code].

## Appendix B — Reference basis

This draft consolidates the GRIDFALL concept and the uploaded “Roblox Industrial Game — Dev Plan” (working title, Brownout, Kessler Valley, Cells, faction concepts, modular manufacturing, machine progression, power grid, extraction as a later genre layer, and controller-friendly UI). Additional system boundaries, MVP scoping, data architecture, task breakdown, and AI workflow recommendations are design proposals in this document and should be treated as editable decisions—not established lore.

## Change note — Version 0.2

This revision adds the Facility Blueprint System as the preferred direction for base construction. It replaces individual grid-piece wall placement as the primary building workflow. Existing manufacturing, inventory, orders, and machine systems remain separate and should integrate with the blueprint through defined interfaces.

## 19. Facility Blueprint System (proposed core building system)

### 19.1 Design intent

Players design a facility from a top-down or isometric blueprint interface. They draw the outer footprint and interior wall lines, choose room functions and architectural openings, then let the game generate the 3D structure. The player focuses on facility layout and manufacturing flow instead of manually placing every wall segment.

- Building freedom comes from drawing boundaries, dividing rooms, choosing openings, and arranging machines—not placing every wall on a tile grid.

- The system should use soft snapping, alignment helpers, and dimension readouts without forcing the player to build from individual grid blocks.

- Building capacity is progression-based. The player earns a defined construction budget and/or footprint allowance as they level up.

- The blueprint editor is a planning and validation tool; the manufacturing game remains the primary gameplay.

- Rooms such as machine shops, storage rooms, showrooms, and test facilities can have suggested layouts and unlockable templates.

### 19.2 Player workflow

1. Open the facility blueprint editor from the player's build plot.

1. Choose a footprint size within the current plot and construction allowance.

1. Draw the exterior boundary; the editor displays dimensions, area, and remaining build allowance.

1. Draw interior partition lines to divide the footprint into rooms.

1. Select wall segments to add doors, windows, gates, or other openings.

1. Assign room types or leave rooms unassigned for general use.

1. Place machine and furnishing footprints in the plan, with rotation and clearance previews.

1. Review warnings for invalid geometry, blocked access, unsupported room features, or insufficient allowance.

1. Confirm the blueprint; the server validates it and generates the 3D structure.

1. Save the layout as a named blueprint so it can be reused or revised later.

### 19.3 Building allowance and progression

Avoid counting every wall segment as an independent slot if it makes the system hard to understand. Prefer a visible Building Allowance made up of a few understandable limits.

These can be presented as one simple allowance meter to the player, while the implementation keeps separate internal limits. The exact formula and whether construction uses currency/materials are open balance decisions.

### 19.4 Geometry and placement rules

- Start with a closed exterior boundary made from straight wall segments; avoid unrestricted curves in the first prototype.

- Allow free drawing with soft snapping to useful angles, endpoints, and existing walls. Dimension labels should make the result predictable.

- Support simple polygon footprints eventually, but begin with rectangles and orthogonal partitions if needed to reduce complexity.

- Every generated wall segment has a defined height, thickness, material, and opening state.

- Doors and windows are properties of wall segments or defined wall openings—not separate free-floating pieces that can accidentally overlap.

- The server validates closed boundaries, intersections, overlapping segments, maximum dimensions, and object counts before accepting a blueprint.

- Use deterministic generation so the same saved blueprint produces the same building after rejoining.

### 19.5 Machine footprints and production flow

Every machine or major fixture declares a footprint, allowed rotations, access sides, and clearance zones. The blueprint view displays those areas before the player commits.

The numbers above are examples from the concept, not final Roblox studs or locked dimensions. Decide the in-game measurement unit and machine clearance rules before building the validator.

- Show collision footprint separately from clearance footprint.

- Warn when a machine fits physically but blocks a door, passage, or another machine's access side.

- For the first version, use simple reachability checks and hand-authored access sides; full navigation simulation is unnecessary.

- Do not force every room to be rectangular if the implementation can support polygons safely, but prefer reliable geometry over unrestricted drawing complexity.

### 19.6 Room types and room templates

Room types should be recommendations and unlocks, not rigid class restrictions. A player should be able to place a machine in a general room unless a specific gameplay rule genuinely requires a specialized room.

### 19.7 Room quests and achievements

- Use construction goals to teach the system: build a machine shop, add storage, create an assembly room, or expand the facility.

- Rewards should include useful plans, room templates, cosmetics, titles, or modest progression benefits—not mandatory chores that interrupt manufacturing.

- Track goals through blueprint metadata and room/object tags rather than visual guesses.

- Make test range and showroom achievements optional unless those systems become part of the core game.

- Avoid rewarding empty or exploitative room shapes; validate minimum dimensions and required features.

### 19.8 Multi-floor expansion

- Design blueprint data to include a floor/level identifier from the beginning, even if only ground level is enabled at launch.

- Treat each floor as a separate plan linked by stairs, ladders, lifts, or defined vertical connections.

- Later unlocks may include second and third floors, basements, roof/exterior areas, and utility yards.

- Every vertical connection must reserve a footprint and connect valid levels; a floor cannot be considered accessible merely because it exists.

- Basements require a separate decision about excavation, retaining walls, water, and whether they are constructed rooms rather than terrain deformation.

### 19.9 Technical representation

Store a blueprint as structured data rather than saving a pile of generated wall parts as the source of truth.

- The client may preview and edit a draft blueprint, but the server validates and stores the accepted version.

- Generated walls and openings should be reproducible from blueprint data.

- Use a version field so the blueprint format can evolve without silently corrupting saved bases.

- Separate the blueprint editor from the runtime manufacturing systems. Machines reference their placed-object records but continue to use the machine framework.

### 19.10 MVP scope for the blueprint system

- One floor and one build plot.

- Rectangular exterior footprint with dimension labels.

- Straight interior wall lines and basic room division.

- Doors and windows placed on selected wall segments.

- Two room tags: general workshop and storage, with additional types added as data.

- Machine footprints with rotate, collision, and access-clearance previews.

- A small fixed set of room/object limits and a clear remaining-allowance indicator.

- Confirm/cancel workflow and server validation.

- Save and reload the blueprint deterministically.

### 19.11 Deferred scope

- Curved walls and freeform sculpting.

- Second/third floors, basements, terrain excavation, and roof construction.

- Structural integrity simulation, detailed building physics, or destructible walls.

- Complex utility routing through walls.

- Procedurally generated room interiors.

- Full architectural template marketplace or player-shared blueprints.

### 19.12 Acceptance criteria

- ☐  A player can draw and validate a footprint without placing individual wall pieces.

- ☐  The editor clearly displays dimensions, room divisions, openings, and remaining allowance.

- ☐  A machine that does not fit or blocks required access is visibly flagged before confirmation.

- ☐  The server rejects malformed, oversized, overlapping, or unauthorized blueprint data.

- ☐  The generated 3D building matches the accepted plan and is repeatable after rejoining.

- ☐  Room/object metadata can trigger an achievement or quest without relying on visual guesses.

- ☐  The manufacturing loop remains playable if showroom and test-range room types are disabled.

## 20. Updated first design playtest

The first building-system playtest should prove that the player can create a usable workshop plan quickly, fit machines into it, and return to manufacturing. Do not test every possible room type or multi-floor behavior yet.

1. Open the blueprint editor and draw a small rectangular shop.

1. Divide a corner into a storage room using one partition line.

1. Add a door and one window through wall-segment controls.

1. Place a lathe-sized placeholder footprint and rotate it.

1. Attempt to place a machine that blocks the doorway; verify that the editor warns the player.

1. Confirm the blueprint and generate the walls in 3D.

1. Walk through the doors and verify that the layout is usable.

1. Save, leave, rejoin, and confirm that the same layout regenerates.

1. Complete one manufacturing order inside the generated workshop.

# Version 0.3 — Development Direction, Facility Rebirth, AI Workflow, UI and Art Pipeline

This revision changes the recommended building approach. The earlier freeform Facility Blueprint System in Section 19 is retained as historical exploration, but is no longer the recommended MVP direction. The current recommendation is a tiered, authored-facility system with player customization focused on machines, electrical infrastructure, and production layout.

## 21. Design pivot: authored facilities and facility rebirth

### 21.1 Decision

Do not build a freeform architectural editor for the first playable version. Players should not need to draw walls, rooms, windows, or doors. Instead, each progression tier grants a larger, authored facility shell. The player customizes the usable interior by placing machines, storage, electrical equipment, and other supported objects within designated placement areas.

### 21.2 Why this is the recommended direction

- Reduces UI, geometry, collision, persistence, and validation complexity.

- Lets the team spend early development time on the distinctive manufacturing loop.

- Makes facility quality and visual storytelling easier to control.

- Allows facility shells to be modeled and polished independently from gameplay code.

- Keeps meaningful player creativity in production planning, machine placement, power routing, and efficiency.

### 21.3 Facility tiers

### 21.4 Rebirth / prestige rules

Rebirth is a voluntary, clearly explained progression milestone, not a forced reset on every level-up. A player qualifies after meeting defined requirements, reviews a preview, and chooses whether to start the next facility tier. The new facility replaces the previous shell and may require the player to rebuild their production line.

- Carry over: permanent unlocks, rebirth level, achievements, discovered recipes/blueprints, cosmetics, and explicitly designated account-wide progression.

- Reset or convert only after design is settled: current facility placement, temporary production setup, and any tier-specific inventory or resources.

- Never silently delete valuable inventory or paid/premium items. Show a pre-confirmation summary of every reset, conversion, and retained item.

- Reward rebirth with concrete capabilities: more space, machine capacity, electrical capacity, machine classes, contracts, and/or visual customization.

- Avoid making rebirth a purely cosmetic reset; each tier should change what production strategies are possible.

- Allow players to delay rebirth while they finish current contracts or prepare resources, unless a specific game mode intentionally differs.

### 21.5 Placement and electrical customization

- Facility shells contain clearly defined placement areas, anchor points, or soft snapping guides. Avoid requiring players to place individual wall pieces.

- Machines use authored footprints, orientation rules, collision checks, and optional maintenance/access clearance.

- Player creativity centers on choosing machine combinations, positioning machines, routing cables/conduits, assigning circuits, sizing generation/storage, and balancing power demand.

- Electrical placement should be a gameplay system with readable feedback: connected/disconnected, circuit capacity, breaker state, generation, stored energy, and active demand.

- Start with simple power links and a small number of circuit types. Add detailed wiring only after the basic manufacturing loop is fun.

- Use one data model for a placed machine's identity, position, rotation, tier requirements, power draw, and save data. Do not rely on the visual model as the source of gameplay truth.

### 21.6 MVP scope for facilities

- One starter facility shell and one larger upgrade shell.

- A handful of valid machine placement zones or floor-space areas.

- Machine placement, rotation, collision checks, and clear invalid-placement feedback.

- A basic generator or power source, one electrical distribution object, and two machines with different power demands.

- A visible power status panel showing supply, demand, and circuit state.

- Facility tier data separated from the visual building model so the shell can be replaced without rewriting progression.

- Persistent save/load for tier, machine placement, electrical connections, inventory, and progression.

- A rebirth preview and confirmation UI only after the underlying save/reset rules are implemented and tested.

### 21.7 Deferred facility features

Defer freeform wall drawing, player-designed room geometry, multi-floor building editors, structural simulation, fully physical cable routing, player-shared architectural blueprints, and elaborate procedural interiors. Revisit only if the core game proves that players need them.

## 22. Development workflow: build a vertical slice before a large game

The project currently has a rough building system and is still early. Treat the existing implementation as a prototype, not a reason to continue the same architecture automatically. First inspect and understand the current project. Keep working features where sensible, but simplify or replace the building editor if it is becoming a bottleneck.

### 22.1 First playable milestone

- Player spawns in the starter facility and can move around.

- A simple, usable UI opens and closes reliably.

- Player can access inventory/materials and one order board.

- Player can place two placeholder machines inside valid areas.

- Player can connect a basic power source to those machines or assign them to a simple circuit.

- Player can start and finish one manufacturing recipe.

- Player can deliver one order and receive a reward.

- Player can buy one upgrade and save/rejoin without losing valid progress.

### 22.2 Implementation rules for Claude

- Start with a repository/project audit. Do not rewrite the project or generate many files before explaining the current architecture.

- Work in small, reviewable vertical slices. One task should have a clear user-visible outcome and acceptance tests.

- Before editing, list the relevant files, current behavior, proposed change, and risks. Ask a question only when a missing decision materially blocks safe implementation; otherwise state a reasonable assumption.

- Respect existing conventions and avoid broad refactors while implementing a feature.

- Separate configuration/data from behavior. Machine definitions, recipes, facility tiers, item definitions, and progression rewards should be data-driven where practical.

- Keep authoritative state changes and rewards on the server. Validate client requests for placement, inventory, crafting, power changes, and purchases.

- Avoid per-frame loops for systems that can update on events or at modest intervals.

- After edits, run available checks, inspect output/errors, and provide exact Studio testing steps. Never claim a test passed if it was not run.

- Summarize changed files, behavior added, known limitations, and the next smallest task. Do not bundle unrelated features.

- Use placeholder geometry and simple UI before polishing models or adding content.

## 23. Claude prompt system

Use the project brief as persistent context, but give Claude one specific task per implementation prompt. The prompts below are templates. Replace bracketed fields and attach the latest design document or point Claude to it in the repository.

### 23.1 Foundation prompt — project audit and build plan

You are my senior Roblox gameplay engineer and technical design partner for GRIDFALL, an industrial manufacturing progression game. The current project contains only a rough building system and is not yet a complete playable game.

Read the project's design document and inspect the existing repository/Roblox Studio project before making changes. The current direction is:
- Manufacturing and production planning are the core gameplay.
- Players receive contracts, acquire materials, operate machines, manufacture components/products, deliver orders, earn currency, and upgrade.
- Players customize their factory by placing machines and configuring electrical infrastructure inside authored facility shells.
- Facility rebirths are optional progression milestones that unlock larger authored buildings and new capabilities. Do not implement the old freeform wall-drawing editor as the default MVP.
- The first playable version should be small, stable, saveable, and easy to extend.

For this task, DO NOT implement gameplay features yet. Audit what exists and return:
1. A concise architecture map of the project and the purpose of important scripts/modules.
2. What currently works, what is incomplete, what is duplicated, and what is risky.
3. Whether the rough building system should be retained, simplified, or replaced, with reasons.
4. A proposed minimal folder/module architecture that fits the current project rather than imposing unnecessary complexity.
5. A dependency-ordered plan of small vertical slices to reach the first playable milestone.
6. The first implementation task, including files likely to change and measurable acceptance criteria.

Do not assume a feature works just because code exists. Do not delete or rewrite files. Do not invent test results. Clearly separate observed facts from recommendations and assumptions.

### 23.2 Implementation prompt — one vertical slice

Implement only this task: [ONE CLEAR TASK].

Before editing, inspect the relevant code and briefly state the current behavior, files you intend to change, implementation approach, and acceptance criteria. Preserve existing project conventions. Do not refactor unrelated systems or add future features “for completeness.”

Requirements:
- Use server-authoritative validation for any reward, inventory, crafting, placement, power, or progression change.
- Keep definitions/configuration separate from runtime logic where practical.
- Handle invalid input and missing data safely.
- Make UI feedback clear for success, failure, loading, and unavailable actions.
- Add or update focused tests/checks where the project supports them.
- After implementation, run the checks available to you and report exact results. If a check requires Roblox Studio or manual playtesting, say so and give me the steps.

Acceptance criteria:
[3–7 observable outcomes]

At the end, report: changed files, what changed, tests actually run and their results, remaining limitations, and the single best next task. Stop after this task.

### 23.3 Debugging prompt

Investigate this bug without guessing: [EXPECTED BEHAVIOR], but currently [ACTUAL BEHAVIOR]. Reproduction steps: [STEPS]. Relevant output/errors: [LOGS].

First trace the behavior through the existing code and identify the most likely root cause, with evidence. Do not immediately rewrite the system. Propose the smallest safe fix, explain any uncertainty, then implement that fix only. Add a regression check or a repeatable Studio test procedure. Report what you verified versus what still needs manual testing.

### 23.4 UI implementation prompt

Implement the following UI screen in Roblox Studio: [SCREEN / FLOW]. Use the attached reference/wireframe if provided. Match the established GRIDFALL visual language: industrial, clean, readable, restrained colors, clear hierarchy, strong contrast, and no unnecessary decoration.

First identify whether shared UI components, theme tokens, and navigation patterns already exist. Reuse them rather than creating a parallel system. Make the layout responsive for desktop and mobile-safe where practical. Keep presentation separate from gameplay state. Buttons must perform real actions or be visibly disabled/placeholders; do not create fake interactions. Include loading, empty, success, and error states when relevant.

Implement only this screen/flow, explain how to open it in Studio, and list any data/API assumptions that still need wiring.

### 23.5 Data-model prompt

Design a minimal data schema for [MACHINES / RECIPES / ITEMS / FACILITY TIERS / PLAYER SAVE]. Review the existing schema first. Return a small example dataset, field definitions, validation rules, default/migration behavior, and how runtime code reads it. Keep it extensible without speculative fields. Do not implement until the schema and edge cases are agreed upon.

### 23.6 End-of-session handoff prompt

Prepare a handoff for the next coding session. State the current project state, implemented behavior, exact files changed, tests run and their outcomes, known bugs, decisions made, unresolved questions, and the next smallest task. Update the project's progress log/design notes if one exists. Do not claim unverified behavior. Keep the handoff concise but sufficient for a fresh session.

## 24. UI and 3D art production pipeline

### 24.1 Recommended tool stack

### 24.2 What Claude can and cannot do for models

- Claude is useful for generating Roblox Lua code that assembles blockout machines from Parts, creates repeatable modular props, positions assets, sets attributes, and builds simple UI layouts.

- Claude can help design a model specification, dimensions, component breakdown, naming convention, collision strategy, and performance budget.

- Claude can help write Blender Python scripts for procedural hard-surface or low-poly assets, but results still need to be opened, inspected, corrected, exported, and tested.

- Claude should not be expected to reliably deliver polished, art-directed, production-ready 3D assets with no human review. Complex meshes, topology, UVs, materials, scale, pivots, collision, and visual style need inspection.

- The creator still needs to import or create the models in Roblox Studio, check orientation/scale, set collision and anchoring, configure prompts/attachments/attributes, and test them in-game.

- Use simple, readable silhouettes and a consistent modular kit first. Unique detailed assets can come after the gameplay loop is proven.

### 24.3 Art asset order of operations

1. 1. Greybox the starter building and machine footprints using Studio Parts.

1. 2. Build one representative machine as a placeholder with the final interaction points, power port, collision, and attributes.

1. 3. Test placement, interaction, power, manufacturing, saving, and rejoining with placeholder assets.

1. 4. Create one polished machine in Blender and establish scale, pivot, material, naming, and import conventions.

1. 5. Create the starter facility shell and a second-tier shell, using modular/reusable elements where possible.

1. 6. Add environmental set dressing (conduit, lights, racks, signs, floor markings) only after readability and performance are good.

1. 7. Replace placeholders gradually without changing the gameplay data contract.

### 24.4 UI workflow

- Start with the most frequently used screen: the machine interaction/manufacturing panel, followed by inventory and the order board.

- Sketch a wireframe in Figma or on paper; define a small color/type/spacing system and reusable buttons, cards, tabs, and status indicators.

- Implement the first screen in Roblox Studio with placeholder data before designing every screen.

- Use Studio's device emulator and playtesting to verify layout, input, text size, safe margins, and responsiveness.

- Keep a single navigation model and shared theme so later screens feel like one game.

- Do not let UI polish block the first end-to-end contract-to-reward loop.

## 25. Updated next steps

1. Freeze the building-system scope: no freeform wall editor in the MVP.

1. Give Claude the foundation audit prompt and ask it to inspect the existing project without editing.

1. Review the audit and choose the smallest safe first implementation task.

1. Build the first playable loop with placeholder Parts and a minimal functional UI.

1. Create a consistent machine/facility asset contract (model name, pivot, footprint, interaction point, power port, attributes, collision behavior).

1. Use Blender for a small number of custom models after the placeholder workflow works; import through Roblox Studio's supported mesh importer.

1. Only then expand facility tiers, rebirth, additional machines, and visual polish.

## 26. References for the tool workflow

Roblox Creator Hub — Blender workflow: https://create.roblox.com/docs/art/blender

Roblox Creator Hub — Importer: https://create.roblox.com/docs/studio/importer

Roblox Creator Hub — Custom 3D assets: https://create.roblox.com/docs/art/modeling

Roblox Creator Hub — UI design implementation: https://create.roblox.com/docs/tutorials/curriculums/user-interface-design/implement-designs-in-studio

Roblox Creator Hub — Style Editor: https://create.roblox.com/docs/ui/styling/editor

Anthropic — Claude prompting best practices: https://docs.anthropic.com/en/docs/build-with-claude/prompt-engineering/claude-prompting-best-practices

## Change note — Version 0.4

This revision makes firearms and firearm components the explicit central product direction. The first product family is a small mixed set of fictional components, followed by assembly of a complete fictional firearm. PvE and PvP are added to the long-term roadmap as future gameplay pillars. The existing build/save implementation is to be preserved where sound; this is a design-direction update, not a request to restart the codebase.

## 27. Firearms-first product direction and roadmap (current)

### 27.1 Product identity

GRIDFALL is about building a firearms manufacturing operation in a damaged industrial world. The player's central progression is from producing individual fictional firearm components to assembling complete fictional firearms, then improving manufacturing capability, quality, workshop capacity, and access to higher-value contracts. Firearms are not a side activity or a late cosmetic theme; they define the product catalog and the long-term gameplay identity.

### 27.2 First product family: a small mixed component set

The initial content set should contain a deliberately small, mixed selection of fictional firearm components that demonstrates multiple manufacturing steps and can later fit together into one simple fictional firearm. Exact component definitions remain a content-design decision and should be represented as data. The first pass should prioritize clear silhouettes and readable Roblox-scale models over technical realism.

- Define only the minimum component set needed to demonstrate raw materials → manufactured components → assembly → contract delivery.

- Use fictionalized, abstract component definitions and game-facing stats. Do not encode real-world firearm dimensions, machining tolerances, functional construction instructions, or real-world build guidance.

- Preserve component identity, material family, quality grade, compatibility tags, and item count in the game data model.

- Once the component loop is stable, add a simple complete fictional firearm assembly as the first major product milestone.

- Expand to more firearm platforms, attachment families, cosmetic variants, and deeper customization only after the first product loop is tested.

### 27.3 First playable manufacturing loop

1. Acquire a small set of abstract materials from starting stock, a vendor, or a simple salvage source.

1. Use existing greybox machines where possible to manufacture the first fictional components.

1. Inspect component output and see material/quality information in the UI.

1. Assemble the initial component set into a simple fictional product or fulfill component contracts if the full assembly step is not yet ready.

1. Deliver one order, receive Cells, buy a material or machine kit, and save/rejoin without losing valid progress.

Scope guard: this first loop does not require combat, realistic ballistics, a firing range, an open world, faction AI, PvE encounters, or PvP. Those systems should consume and create demand for the manufacturing progression later, not delay proving it.

### 27.4 Future gameplay pillars: PvE and PvP

PvE and PvP are intended long-term pillars. They should be considered when defining item metadata, inventory ownership, progression, and server-authoritative validation, but they are explicitly deferred until the manufacturing loop, save/load behavior, and economy are reliable.

#### PvE — later phase

- AI-controlled threats, missions, salvage opportunities, and faction-linked objectives can create demand for manufactured equipment and materials.

- Begin with a small contained encounter or mission rather than a seamless open world.

- Keep combat stats readable and game-oriented; do not make realistic firearm simulation a prerequisite for content.

#### PvP — later phase

- Potential modes include controlled competitive encounters, objective-based contests, or risk-based expeditions; exact mode and rules remain TBD.

- Keep inventory, item ownership, rewards, damage, and match outcomes server-authoritative.

- Do not assume base raiding, persistent player-versus-player item loss, or unrestricted combat in the workshop. These are separate design decisions.

### 27.5 Roadmap order

1. A — Stabilize the foundation: Fix the known shutdown-save race; playtest the existing build/save v2 in Roblox Studio; verify placement, removal, rejoin, and persistence. Preserve working code and avoid unrelated refactors.

1. B — Define the first firearm component set: Lock a small mixed fictional component catalog, a short list of abstract material types, a handful of recipes, and a few starter contracts. Keep definitions data-driven.

1. C — Inventory and ownership: Add owned materials and machine kits, server-side inventory operations, Cells spending/rewards, and leaderstats synchronization. Placement consumes an owned kit; removing a machine returns it.

1. D — Manufacturing vertical slice: Implement one timed recipe, machine interaction UI, component quality, a simple assembly flow, order delivery, one reward, one purchase, and save/rejoin edge-case tests.

1. E — Facility and power progression: Replace the temporary plot slab with authored facility tiers; introduce simple capacity-based power and block jobs clearly when capacity is insufficient. Return machines that do not fit to inventory on tier change.

1. F — Complete firearm product milestone: Assemble the first complete fictional firearm from the initial component family, show abstract game stats, and add contracts that reward quality and compatibility.

1. G — PvE foundation: Prototype a contained AI encounter or mission that uses manufactured gear and yields useful salvage or contract progress.

1. H — PvP foundation: Prototype one bounded competitive mode after combat, networking, persistence, and exploit prevention are mature enough for controlled testing.

1. I — Expand and polish: Add more product families, machines, upgrades, faction contracts, deeper power customization, cosmetics, and larger facility tiers based on playtest results.

### 27.6 Continuity rules for implementation

- Do not restart the repository or replace the current build/save system merely because the design direction changed.

- Begin with the known save-shutdown race and an actual Roblox Studio playtest before adding new gameplay features.

- Retain the current server/client/shared separation and existing placement validation unless a specific tested defect requires a focused change.

- Add firearms content as data and presentation on top of the manufacturing framework; do not build separate one-off scripts for every component.

- Keep future PvE/PvP as roadmap context only until the manufacturing vertical slice is complete.

- After each bounded task, report changed files, checks run, Studio steps still required, known limitations, and the next smallest task.

### 27.7 Next Claude Code task

We are continuing GRIDFALL from the existing repository and current implementation. Do not restart the project or rewrite working systems. The current design direction is firearms-focused manufacturing: first a small mixed set of fictional firearm components, then complete fictional firearms. PvE and PvP are future gameplay pillars, not part of this task.

Task 1 only: inspect and fix the known PlayerData shutdown-save race. Review PlayerData.release, releaseAll, PlayerRemoving, BindToClose, and in-flight save/retry behavior. Make the smallest safe change so BindToClose waits for all in-flight saves, including saves initiated by PlayerRemoving, without treating a released flag as proof that a save completed. Respect Roblox's shutdown time limit with a bounded wait. Preserve session-locking, retries, migrations, and normal leave behavior. Review duplicate-save and stuck-session risks.

Before editing, state the relevant code path, files to change, root cause, and acceptance criteria. Then implement only this fix, run available static checks, show the diff, and provide exact Roblox Studio test steps for quick save, placement/removal followed by immediate shutdown, and rejoin persistence. Do not claim Studio tests passed unless actually run. Do not add inventory, recipes, firearms content, power, PvE, or PvP in this task.

| Field | Current decision |

| --- | --- |

| Project name | GRIDFALL (working title) |

| Genre | Workshop tycoon + modular manufacturing; expandable into industrial colony building and PvE extraction |

| Platform | Roblox; controller-friendly and designed to work on PC, mobile, and console |

| Primary player fantasy | Build a workshop, design production capability, manufacture custom products, and grow into a serious industrial operation |

| Current version | 0.1 — concept and first-prototype scope |

| Status labels | CORE = required; CANDIDATE = planned but not locked; OPTIONAL = independently removable; LATER = explicitly out of first prototype |

| Decision rule | If a feature does not strengthen the core loop, postpone it or make it optional. |

| Faction | Identity / role | Possible gameplay use |

| --- | --- | --- |

| Foundry Union | Machinists and welders restarting old mills | Starting contracts, basic manufacturing progression |

| Voltline | Merchants who control batteries and energy trade | Materials, power equipment, economy hooks |

| Printwrights | Technicians preserving 3D-printing knowledge | Rare machine modules, advanced blueprints |

| Rustcrows | Scavenger gangs | Possible hostile NPCs or world pressure later |

| Sentinels | Legacy grid-security drones | PvE encounters and rare machine components later |

| Pillar | What it means in play | Design test |

| --- | --- | --- |

| Player-built production | The player chooses layout, machines, and upgrades instead of using only fixed menus. | Can two players arrange distinct workshops that both work? |

| Manufacturing has identity | Materials, machine capability, condition, and process affect item outcomes. | Does a manufactured part feel different from a generic shop purchase? |

| Readable cause and effect | UI explains what is missing, why a job failed, and what an upgrade changes. | Can a new player diagnose a blocked job without guessing? |

| Progress through reinvestment | Selling products funds better machines, capacity, and space. | Does the next purchase unlock a meaningful new choice? |

| Modular scope | Optional features connect through stable interfaces and can be removed. | Can the game ship without PvP or the test range? |

| Controller-first usability | Menus are legible and navigable without a mouse. | Can a controller player build, queue a job, and fulfill an order? |

| Include in first playable | Defer until the loop is proven |

| --- | --- |

| One saved player workshop | Shared/crew-owned factories |

| Basic placement: floor pads or a small build area, rotate, snap, move, delete | Freeform structural construction and large multilevel buildings |

| Inventory and storage with clear capacity rules | Global player market and complex logistics |

| Two machines with different roles (e.g., furnace/material processor + printer or machining station) | Full machine catalog and endgame processes |

| 3–5 raw materials and 4–8 recipes | Dozens of material families and recipe chains |

| Component item instances with material and quality | Deep item history, detailed wear simulation, random failure trees |

| One assembly UI and one product family | Huge modular catalog and advanced combat simulation |

| Three order templates and simple rewards | Dynamic global economy and faction reputation |

| Basic save/load and server-side validation | Cross-server markets and complex persistence migrations |

| Readable HUD and machine interaction UI | Polished cinematic UI and elaborate tutorials |

| Category | Examples | First-prototype status |

| --- | --- | --- |

| Structure | Floor tile, wall, door, support | Minimal floor/build area only |

| Production | Furnace, printer, machining station, assembly bench | Two machine types |

| Storage | Small material bin, component shelf | One or two containers |

| Utilities | Generator, cable, panel, breaker | Optional in first slice; simple power flag can stand in temporarily |

| Decoration | Lights, signs, paint, display cases | Later |

| Logistics | Conveyors, chutes, pipes | Later |

| Definition fields | Instance fields |

| --- | --- |

| itemId; displayName; category; icon; description | instanceId; itemId; quantity or unique-item identity |

| allowed materials; compatible slots; tags | materialId; qualityGrade; condition if used |

| base stats; recipe inputs; output type | manufacturing metadata when needed; owner/location |

| base value; unlock requirement; rarity tier | optional provenance/blueprint reference |

| Material | Identity | Gameplay role |

| --- | --- | --- |

| Scrap alloy | Common reclaimed metal | Basic structural and machined component recipes |

| Steel stock | Reliable, heavier industrial material | Durable components and higher-value orders |

| Polymer feedstock | Printable plastic feedstock | Lightweight housings and printed components |

| Copper salvage | Electrical conductor | Future electrical components; optional in first slice |

| Circuit scrap | Recovered boards and electronics | Future control modules; optional in first slice |

| Grade | Meaning | Possible effects |

| --- | --- | --- |

| C | Rough/entry result | Lower sale value or a small stat penalty |

| B | Standard acceptable result | Baseline output and most basic contract eligibility |

| A | Excellent result | Small stat/value bonus or premium-order eligibility |

| Machine | Purpose | Example output | Why include it |

| --- | --- | --- | --- |

| Material processor / furnace | Convert mixed salvage into usable stock | Steel stock or refined alloy | Makes input preparation visible |

| FDM-style printer or simplified machining station | Turn prepared stock/feedstock into components | Housing, grip, bracket, or fictional module | Demonstrates a different process and recipe gate |

| Screen | Must answer | First version |

| --- | --- | --- |

| HUD | Where am I? What resources/currency do I have? What should I do next? | Currency, quick inventory access, current order |

| Build menu | What can I place? How much does it cost? Will it fit? | Category list, preview, rotate, place/cancel |

| Inventory | What do I own and where is it? | Stacks, item details, move/store/use |

| Machine panel | What can this machine make? Why is it blocked? | Recipe list, inputs, progress, output, state |

| Assembly screen | Which components fit? What stats will the product have? | Slots, compatibility, missing requirements, result preview |

| Order board | What is required, what is the payout, and can I complete it? | Three simple order types |

| Progress / unlocks | What does the next upgrade unlock? | Short list of upcoming machine or recipe unlocks |

| Field | Example |

| --- | --- |

| Client | Foundry Union |

| Request | Deliver 3 standard industrial sensor housings |

| Requirement | Grade B or better |

| Payout | 120 Cells (placeholder; balance later) |

| Optional bonus | Deliver before the timer expires |

| Stage | Player capability | Unlock direction |

| --- | --- | --- |

| Garage | Basic storage and one simple production chain | Starter materials, first machine |

| Machine Shop | Multiple processes and better quality control | Machine modules, more recipes |

| Production Facility | Parallel jobs and improved throughput | Automation and power distribution |

| Industrial Plant | Specialized machines and longer chains | Advanced materials, larger contracts |

| Foundry | High-end manufacturing and showcase capability | Late-game content and optional expansion systems |

| Optional module | Connects to core through | Can be removed if… |

| --- | --- | --- |

| Test range / product simulator | Finished product stats and configuration data | You can show product value/quality in UI and contracts instead |

| PvP | Product configuration, inventory, player sessions, match rules | It requires rebalancing the whole game or makes manufacturing secondary |

| PvE / extraction missions | Contracts, loot item definitions, inventory, progression | Mission development blocks workshop iteration |

| Player market | Item definitions, instance ownership, currency, transaction service | Trading exploits or moderation needs overwhelm the team |

| Crew/shared workshop | Ownership and permission layer on building/inventory/machines | Solo ownership rules are not stable |

| Advanced electricity | Machine power-demand interface and machine state | The first prototype needs a simpler power abstraction |

| Showroom / display wall | Blueprints, product metadata, cosmetics | The core loop needs more work first |

| Automation / conveyors | Recipe jobs, machine inputs/outputs, logistics nodes | Machine and inventory rules are still changing |

| System | Owns | Should not own |

| --- | --- | --- |

| Item catalog | Definitions, categories, tags, base stats | Player ownership or UI state |

| Inventory/storage | Item instances, quantities, transfer validation | Recipe rules or machine timers |

| Recipe/manufacturing | Input/output rules, job lifecycle, quality calculation | World placement |

| Machine framework | Machine identity, state, compatible jobs, upgrade slots | Global economy |

| Building/placement | Placeable objects, transforms, placement validation, plot save data | Crafting outcomes |

| Orders/economy | Order requirements, delivery validation, rewards | Machine implementation |

| Persistence | Save/load player-owned state and versioning | Game rules |

| UI/client | Presentation, input, previews, requests to server | Final authority over currency/items/jobs |

| Tool | Best role | Use it for | Avoid |

| --- | --- | --- | --- |

| GPT / ChatGPT | Design partner and reviewer | System design, edge cases, UI flows, data schemas, test plans, comparing trade-offs, reviewing diffs and debugging explanations | Asking it to invent the entire project in one enormous prompt |

| Claude / Claude Code | Repository-level implementation partner | Reading project files, making scoped code changes, refactoring across files, writing tests/checklists, implementing one task at a time | Letting it make broad architectural changes without a plan or review |

| Roblox Studio | Runtime truth | Building scenes, testing placement/physics/UI, profiling, playtesting and verifying actual Roblox behavior | Assuming generated code works without running it |

| Git + GitHub | Version history and recovery | Commits, branches, issue tracking, comparing changes, rollback, review | Using AI-generated code without a clean checkpoint |

| Figma (optional) | UI sketching | Wireframes for build menu, machine panel, inventory, order board | Polishing visuals before the flow is validated |

| Notion or Markdown docs | Planning memory | Design doc, decisions, task board, bug list, weekly milestone notes | Keeping the only copy of the plan buried in chat history |

| Priority | Tool or connection | Purpose | When |

| --- | --- | --- | --- |

| 1 | Roblox Studio | Build and playtest the actual experience | Day 1 |

| 2 | Git + GitHub repository | Version history, recovery, review, issue list | Day 1 |

| 3 | Rojo workflow | Keep scripts as files and sync them into Studio; use only after basic Studio orientation | Week 1 |

| 4 | Claude Code + Studio MCP workflow | Let Claude inspect/edit project files and, if configured, inspect the Studio place | After a blank-place smoke test |

| 5 | A single design home: Markdown in repo or Notion | Keep design decisions, tasks, and scope visible | Day 1 |

| 6 | Figma (optional) | Mock up UI screens before implementing | Before UI work |

| 7 | Blender / asset sources | Create or source models and textures | After the prototype loop works |

| Pass if… | Fail if… |

| --- | --- |

| Player understands the next action without verbal help | Player is unsure what to do or why a button is disabled |

| Machine UI makes inputs, time, output, and status obvious | Player cannot tell whether the job is running or blocked |

| Items remain consistent across inventory, machines, assembly, and orders | Items duplicate, disappear, or lose component identity |

| The order reward enables a meaningful next step | Reward feels disconnected from workshop progression |

| The loop works after reconnecting | Core progress is lost or duplicated |

| Session | Goal | Deliverable |

| --- | --- | --- |

| 1 | Lock first-prototype scope | One-page scope and first-loop diagram |

| 2 | Set up tools and version control | Blank Studio place + working commit/rollback |

| 3 | Greybox the workshop | Player can move around a simple room/plot |

| 4 | Prototype placement | Place, rotate, cancel, and save one object |

| 5 | Define items and inventory | Small item catalog and working inventory |

| 6 | First machine job | One recipe consumes inputs and produces output |

| 7 | Review and document | Short playtest notes, bugs, next 3 tasks |

| Decision | Current recommendation | Status |

| --- | --- | --- |

| Exact first product family | One fictional modular industrial/security equipment family | Open |

| First machine pair | Material processor + printer or simplified machining station | Open |

| Starting materials | 3–5 material categories | Proposed |

| Building precision | Grid-first; fine adjustment later | Proposed |

| Power in first prototype | Use simple machine availability first; add real grid after loop works | Proposed |

| Currency | Cells tied to power lore; use simple placeholder economy initially | Proposed |

| Quality calculation | Small deterministic formula before adding randomness | Proposed |

| Test range | Optional module | Not required |

| PvP | Optional module; no implementation commitment | Not required |

| Multiplayer workshop ownership | Solo plot first; design permissions as future extension | Open |

| Allowance type | What it limits | Example progression use |

| --- | --- | --- |

| Footprint allowance | Maximum total ground area and/or boundary dimensions | Early garage, then larger industrial floor |

| Construction budget | Complexity or cost of structural features and room modules | More rooms, premium openings, specialty facilities |

| Facility level | Which room templates, floor levels, and structural options are available | Second floor or basement unlocked later |

| Object capacity | Number of machines, storage units, and fixtures for performance and balance | More production capacity as the player progresses |

| Object | Footprint example | Validation behavior |

| --- | --- | --- |

| Lathe | 2 × 4 units (illustrative) | Reserve its body area and required operator/access clearance |

| Long test lane | 15 × 2 units (illustrative) | Require a clear length and an appropriate room assignment if the test feature is enabled |

| Storage rack | Defined footprint | Keep its interaction face accessible |

| Assembly bench | Defined footprint | Reserve a usable working side |

| Doorway | Opening width and wall segment | Must connect to a traversable route or exterior access |

| Room type | Purpose | Possible requirement / unlock |

| --- | --- | --- |

| General workshop | Flexible space for core production | Available at start |

| Machine shop | Recommended placement and clearance for machining equipment | Basic manufacturing milestone |

| Material storage | Storage organization or capacity bonus | Inventory/storage milestone |

| Assembly room | Space for assembly benches and product configuration | First assembly milestone |

| Showroom | Display finished products, quality grades, trophies, and saved designs | Display/collection quest |

| Test range | Optional controlled space for abstract product testing | Optional feature unlock; not required for core progression |

| Utility room | Generators, batteries, panels, and other infrastructure | Power-system milestone |

| Office / contract room | Order board, planning screens, or NPC contact point | Optional convenience or cosmetic feature |

| Blueprint data | Purpose |

| --- | --- |

| blueprintId, version, ownerId | Identity, versioning, and ownership |

| footprint polygon / boundary points | Defines the building outline |

| wall segments and opening records | Defines partitions, doors, windows, and gates |

| room regions and roomType tags | Identifies room areas and supports quests |

| placed object records | Machine/fixture definition ID, transform, rotation, floor, and settings |

| floor links | Connects floors and vertical access |

| allowance summary | Records the calculated cost/complexity for UI and validation |

| Tier | Facility concept | New capability | Player-facing purpose |

| --- | --- | --- | --- |

| 1 — Starter | Small improvised workshop | Few machine slots, limited power, basic storage | Teach manufacturing and electrical basics |

| 2 — Expansion | Larger industrial shop | More machine positions, circuits, storage, better machine classes | Create a meaningful production layout |

| 3 — Advanced | Multi-bay industrial facility | Higher power capacity, specialized bays, advanced production | Support complex contracts and specialization |

| Future tiers | Large complex / multi-building site | Additional bays, floors, logistics, specialized infrastructure | Long-term prestige and endgame goals |

| Need | Recommended starting tool | How it fits |

| --- | --- | --- |

| Gameplay/UI implementation | Roblox Studio | The actual ScreenGui/layout/components and in-game interactions must be implemented and tested here. |

| UI planning / wireframes | Figma or simple screenshots/sketches | Plan screens, hierarchy, spacing, colors, and user flows before coding. Do not build a complex design pipeline before the first UI exists. |

| 3D modeling | Blender (free) | Create custom machine meshes, props, modular building pieces, and environment assets; export supported formats and import into Studio. |

| Blockout / basic geometry | Roblox Studio Parts and Models | Use simple parts for the first playable version. Do not wait for finished art to test game systems. |

| Textures / decals | Blender materials and image tools | Use restrained materials, labels, warning decals, and color variants; keep performance and readability in mind. |

| Code / project edits | Claude Code plus Roblox Studio | Claude can author scripts, UI instance creation, data modules, and procedural placeholder models; Studio remains the runtime verification environment. |

| Version history | Git/GitHub if the workflow supports it | Save known-good milestones and make it possible to review or revert AI-generated changes. |