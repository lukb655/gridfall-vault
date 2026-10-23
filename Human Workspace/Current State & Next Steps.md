# Current State & Next Steps

Updated 2026-10-21 (Claude, after the full audit you asked for).

> [!summary] GRIDFALL in one minute
> **Make it. Machine it. Assemble it. Fire it.** You run every machine yourself and build fictional guns, ammo, armor, accessories and explosives in **Kessler Valley**, an Appalachian steel-and-rail valley 20 years after the 2079 Brownout. **Merv**, MERIDIAN's very first drone (reclaimed by the Wire Jockeys), guides you. Your workshop grows room by room; you defend it from MERIDIAN's drones and end the campaign by relighting the substation. **No PvP.** Full picture: [[AI & Game Workspace/Game Design/Game Direction]].

## Where things stand
- **Phases A, B, C done.** Phase D (First Gun) has started: the Drill Press 3D view (D1a) is built and waiting on your playtest.
- **The audit found and fixed:** your last HUD pass (compact power gauge, D-pad tips, corner contract card + setting, the side-button fix) had never reached `main` — restored. The Drill Press preview was stuck on a branch — now on `main`. Four do-nothing placeholder boxes are gone from the build menu. Old files and stale pages cleaned up; every status page now matches the code. Details: [[AI & Game Workspace/Game Design/Project Status]].
- Offline tests: 173 / 173.

## Your next steps — in order
**Updated 2026-10-22:** the launch plan is approved — [[Human Workspace/GRIDFALL Roadmap]] (yours, plain language) and the AI working plan [[AI & Game Workspace/Game Design/Roadmap]] now match. D1b is done.
1. In Claude Code: **"Do the next Roadmap chunk."** That's **D1c** (wire the Drill Press view to the server + finish reveal). Keep saying it after each chunk.
2. When D1c is in, `git pull` in `C:\Dev\gridfall` and run the **D1a/D1c** checklists in [[AI & Game Workspace/Game Design/Test Plans]]; answer the D1a control questions.
3. Before Phase 4: upload the 3 UI sprites (`assets/ui/`) and send the ids (Roadmap L6).

## How we work from here
- **Claude Code for building**, one chunk per session, `/clear` between. Opus for new engines and views, Sonnet for data rows and tuning.
- **This chat app for design** (the S chunks: Item types + Market, E-Forge rework, Lathe, Printer, Assembly Bench, then the weapon and world specs) and the occasional audit — with you there to answer.
- **UI styling happens in Phase 4** with a reference image and two revision rounds max. No restyling inside machine work.
- Plan with chunks: [[AI & Game Workspace/Game Design/Roadmap]]. Phase 1 design: [[AI & Game Workspace/Game Design/First Gun Spec]].

ELI5: the Bench Mill was cheap because we did it like a recipe — write it down, build the rules, build the screen, you test it. We're doing every machine the same way, one step per session, and keeping the fiddly look-and-feel work in its own box so it can't eat the budget.

## Still open (no rush)
- D1a playtest questions (trigger-depth, free vise vs snapping to holes).
- First Gun Spec proposals: chip slots per machine, item icons, contract names and reward amounts.
- Merv: faction modules, switch fee/cool-down, crate contents, stun zap as first weapon.
- Wave-defense party size; repair cost per durability step; specialized room bonuses and sizes.

## Status language
**Planned**, **Implemented**, **Offline-tested**, **Studio-tested**, **Player-tested** are different things. A passing offline test is not a Studio test.
