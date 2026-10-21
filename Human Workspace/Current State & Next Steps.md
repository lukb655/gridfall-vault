# Current State & Next Steps

Updated 2026-10-20 (Claude, night).

> [!summary] GRIDFALL in one minute
> **Make it. Machine it. Assemble it. Fire it.** You run every machine yourself and build fictional guns, ammo, armor, accessories and explosives in **Kessler Valley**, an Appalachian steel-and-rail valley 20 years after the 2079 Brownout. **Merv**, MERIDIAN's very first drone (reclaimed by the Wire Jockeys), guides you, finds supply crates and fights beside you. Your workshop grows room by room; you defend it from MERIDIAN's drones, play co-op wave defense, and end the campaign by relighting the substation. **No PvP.** Full picture: [[AI & Game Workspace/Game Design/Game Direction]].

## Where things stand
- **Phases A, B and C are done**: Bench Mill, front door (start screen, saves, Merv's tutorial, Act 1 opening contracts, smaller plot) and the A+ HUD.
- **New plan (you, 2026-10-20): weapons first.** The next phase sets up the rest of the shop to make the first gun. The forklift waits in the corner until there's volume to haul.
- Details: [[AI & Game Workspace/Game Design/Project Status]].

## The new phase order
**D First Gun → E Weapon line → F Logistics (forklift) → G Hub map + Merv's scanner + raids → H Automation** → I factions → J rooms → K Relight. Full plan: [[AI & Game Workspace/Game Design/Roadmap]]; the story map: [[AI & Game Workspace/Game Design/Progression & Campaign]] §9.

| Step | Machine | Makes (sells on its own) |
|---|---|---|
| D1 | Drill Press | drilled Mk1 Receiver |
| D2 | Lathe | Mk1 Barrel |
| D3 | FDM Printer (+ Battery) | Merv's part, Mk1 Grip / Stock |
| D4–D5 | Assembly Bench | **Mk1 rifle** — end of Act 1 |

ELI5: you learn one tool at a time, but every tool earns money the day you get it, and the five things you've made click together into your first gun.

## Next steps — in order
1. **You:** commit the vault changes (commands in the chat) and merge.
2. **D1 Drill Press** — new chat: "Do Roadmap task D1."
3. Re-export the Bench Mill FBX in Steel Town colours (any time).

## Keeping Claude Code cheap (your side)
- **`/clear` between tasks** — a long chat re-sends everything every prompt.
- **Small tweaks on a smaller model** (`/model` → Sonnet); Opus for big features.
- **Turn off connections you don't need** for the task (e.g. Blender when not modelling) — each one adds its tool list to every prompt.
- Give exact asks ("make the Build plate cream") instead of "fix the HUD".

## Still open (no rush)
- Merv: faction modules, switch fee/cool-down, crate contents, stun zap as first weapon.
- Wave-defense party size; repair cost per durability step.
- What each specialized room adds; special room sizes; hallway shapes and limits.
- Delete the old game branch `docs/art-direction-pointer` (obsolete).

## Status language
**Planned**, **Implemented**, **Offline-tested**, **Studio-tested**, **Player-tested** are different things. A passing offline test is not a Studio test.
