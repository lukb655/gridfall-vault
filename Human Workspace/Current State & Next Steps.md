# Current State & Next Steps

Updated 2026-10-19 (Claude, late night).

> [!summary] GRIDFALL in one minute
> **Make it. Machine it. Assemble it. Fire it.** You run every machine yourself and build fictional guns, ammo, armor, accessories and explosives in **Kessler Valley**, an Appalachian steel-and-rail valley 20 years after the 2079 Brownout. **Merv**, MERIDIAN's very first drone (reclaimed by the Wire Jockeys), guides you, finds supply crates and fights beside you. Your workshop grows with premade rooms; a forklift moves crates to shipping trucks. You defend your plot from MERIDIAN's drones, play co-op wave defense, and end the campaign by relighting the substation — **no PvP**. Full picture: [[AI & Game Workspace/Game Design/Game Direction]].

## Decided tonight (2026-10-19, late)
- **Merv is a main part of the game** → [[AI & Game Workspace/Game Design/Progression & Campaign]] §5b:
  - He's **MERIDIAN's very first drone** (built to run the grid); the **Wire Jockeys reclaimed him** after the takeover.
  - You **start with the Wire Jockeys**. Switching faction **re-flashes Merv** (paint, voice, faction module) — he and his upgrades stay.
  - **"Merv's Bracket"** (B3.2) repairs him and turns on his **scanner**: he finds **supply crates** — random drops and specific story crates — plus wrecks and points of interest. No resource nodes.
  - Players will spawn in the **centre** and Merv flies up to **guide them to their plot** (after the map exists).
  - His **upgrades include weapons**.
- **UI style A+ "Stencil Plate"** → [[AI & Game Workspace/Game Design/UI & Screens]]: charcoal cut-corner panels, cream plates for the big numbers, Inventory and Build both cream, hazard-stripe trim, polished coloured octagon controller buttons, a little sheen and shadow. No bubbles or rounded squares. Reference board on the canvas **GRIDFALL UI Directions** (A+).
- **Setting back to Appalachian Kessler Valley, 2079 Brownout** — the retro-futurism pass is reversed on every page. Kept from it: one house style everywhere, Roblox-simple period props, the locked orange → [[AI & Game Workspace/Game Design/Art Direction & World]].
- **Roadmap re-planned from Phase B on:** B3.2 story contracts + Merv's Bracket → **B3.3 scanner + first story crate** → C HUD in the A+ style → D forklift chain → **new E: Kessler hub map** (central spawn, Merv's arrival, random crates) → F Act 2 → G combat (+ Merv's first weapon) → H range → I factions (switching, re-flash, Merv upgrades) → J rooms → K Relight.

## Where things stand
- On `main` (game): front door, save slots, Merv's tutorial with your Blender model, palette Steel Town (PRs #10–#15), all playtested except the palette.
- Details: [[AI & Game Workspace/Game Design/Project Status]].

## Next steps — in order
1. **B3.2** Act 1 story contracts: "First Cut" → **"Merv's Bracket"** → "Mk1 Receiver".
2. **B3.3** Merv's scanner + the first story supply crate.
3. B4 menu tabs → B5 smaller plot; re-export the Bench Mill FBX in Steel Town colours.
4. Phase C: HUD refresh in the A+ style.
5. **Tidy-up (you or Claude, any time):** the old vault branch `claude/revert-art-direction` and the game branch `docs/art-direction-pointer` are no longer needed — the revert is now done on `main` by hand — so both can be deleted.
Full plan: [[AI & Game Workspace/Game Design/Roadmap]].

## Still open (no rush)
- Merv: which faction modules, a switch fee/cool-down, what crates hold, whether a stun zap is his first weapon (Progression & Campaign §10).
- Approve building the shared detail kit before the next models (Art Direction §6).
- Wave-defense party size; repair cost per durability step.
- What each specialized room adds; how big special rooms are; hallway shapes and limits.

## Status language
**Planned**, **Implemented**, **Offline-tested**, **Studio-tested**, **Player-tested** are different things. A passing offline test is not a Studio test.
