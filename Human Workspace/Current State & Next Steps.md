# Current State & Next Steps

Updated 2026-10-20 (Claude, evening).

> [!summary] GRIDFALL in one minute
> **Make it. Machine it. Assemble it. Fire it.** You run every machine yourself and build fictional guns, ammo, armor, accessories and explosives in **Kessler Valley**, an Appalachian steel-and-rail valley 20 years after the 2079 Brownout. **Merv**, MERIDIAN's very first drone (reclaimed by the Wire Jockeys), guides you, finds supply crates and fights beside you. Your workshop grows room by room; you defend it from MERIDIAN's drones, play co-op wave defense, and end the campaign by relighting the substation. **No PvP.** Full picture: [[AI & Game Workspace/Game Design/Game Direction]].

## Where things stand
- **Phase B is done** (all playtested and merged): loading + start screen, 3 save slots, Merv's tutorial, Act 1 story contracts (First Cut → **Rotor Mount** fixes Merv → Mk1 Receiver), menu tabs, smaller plot. Game `main` = PR #18.
- **Phase C started:** the HUD layout is built on `feat/hud-refresh` (not merged) but in the **old rounded look** — the vault still said "cartoony" because the 2026-10-19 update never got merged. Fixed now (see below).
- Details: [[AI & Game Workspace/Game Design/Project Status]].

## Fixed today (2026-10-20, evening)
- **The vault now says the right things everywhere:** UI style **A+ "Stencil Plate"** with the exact rules for Roblox, a **reference image** Claude Code can open, and ready-made UI pieces (cut-corner panel, octagon button, hazard stripe) → [[AI & Game Workspace/Game Design/UI & Screens]].
- **Merv's big role** is written in: MERIDIAN's first drone, you start with the Wire Jockeys, switching re-flashes him, his scanner finds supply crates (random + story), central spawn, weapon upgrades → [[AI & Game Workspace/Game Design/Progression & Campaign]] §5b.
- **Roadmap from Phase C on:** C2 A+ restyle → D1 Merv's scanner + forklift chain → E hub map (central spawn, random crates) → F Act 2 → G combat → H range → I factions → J rooms → K Relight.
- **Claude Code reads much less:** it used to be told to read ~200 KB of pages every session (including a 114 KB old design document full of retired ideas). Now it reads a short brief plus the one page its task needs.

## Next steps — in order
1. **You:** merge the vault PR and the game PR (or tell Claude to).
2. **C2:** restyle `feat/hud-refresh` to A+ (paste-ready prompt below), playtest, merge.
3. **D1:** Merv's scanner + the first story supply crate.
4. Re-export the Bench Mill FBX in Steel Town colours.

> [!tip] Prompt for Claude Code (C2)
> On branch `feat/hud-refresh`: do task C2 from the vault Roadmap. Read only the Look section of `UI & Screens.md` and open `References/Assets/UI/GRIDFALL_HUD_Aplus_reference.png`. Keep the existing layout and logic; change the look to match the image.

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
