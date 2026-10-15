# Current State & Next Steps

> [!summary] Project in one minute
> GRIDFALL is a Roblox industrial progression/base-building game. The intended experience is a real, expandable game with deliberate systems and coherent art direction—not a collection of disconnected AI-generated assets.

## Current state (last confirmed)

- The private game repository is [[https://github.com/lukb655/ROBLOXGAME101226|ROBLOXGAME101226]].
- The private Obsidian vault is [[https://github.com/lukb655/gridfall-vault|gridfall-vault]].
- A `feature/inventory-economy` implementation branch was previously pushed; offline checks passed, but Roblox Studio validation was not confirmed.
- The design direction includes individual non-stacking items with rarities.
- Core game pillars currently include resource acquisition, processing scrap into refined metal, power generation, crafting/components, and contracts.
- The visual direction is a consistent low-poly / stylized industrial sci-fi look: dark graphite, safety orange, restrained emissive status lights, clear silhouettes, and simple geometry.
- New E-Forge and Generator concept images and two Meshy-generated STL models have been supplied for the reference library.

## Planned development direction

1. **Verify the playable foundation** in Roblox Studio before expanding systems. Separate offline/unit checks from in-engine validation.
2. **Lock the MVP loop:** acquire scrap → process it in the E-Forge → obtain refined metal/components → fulfill contracts or craft upgrades → earn progression/reinvest.
3. **Make systems data-driven and modular:** item definitions, rarity, machine recipes, power requirements, contracts, and progression should be expandable without rewriting core logic.
4. **Integrate inventory/economy carefully:** preserve the non-stacking item decision unless explicitly revised; test edge cases and persistence.
5. **Build the visual kit consistently:** E-Forge, Generator, Terminal, scrap metal, refined metal, and operating/idle states. Treat concept art as guidance, not final geometry.
6. **Validate every milestone in Roblox Studio:** placement, interaction, UI readability, performance, multiplayer/server authority, persistence, and exploit resistance.
7. **Only then expand** into more recipes, machines, contracts, upgrades, and polish.

## Next session checklist

- [ ] Open the game repo and inspect current branch/working tree.
- [ ] Run existing automated/offline checks and record the exact result.
- [ ] Open the project in Roblox Studio and test the current inventory/economy branch.
- [ ] Identify the single biggest blocker to a complete end-to-end MVP loop.
- [ ] Update this page and [[Human Workspace/Session Log]] before stopping.

## Important distinction

A passing offline test is not proof that the game works in Roblox Studio. Mark features as **implemented**, **offline-tested**, **Studio-tested**, or **released** separately.
