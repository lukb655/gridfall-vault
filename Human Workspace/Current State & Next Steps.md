# Current State & Next Steps

Updated 2026-10-21 (Claude, after the full audit you asked for).

> [!summary] GRIDFALL in one minute
> **Make it. Machine it. Assemble it. Fire it.** You run every machine yourself and build fictional guns, ammo, armor, accessories and explosives in **Kessler Valley**, an Appalachian steel-and-rail valley 20 years after the 2079 Brownout. **Merv**, MERIDIAN's very first drone (reclaimed by the Wire Jockeys), guides you. Your workshop grows room by room; you defend it from MERIDIAN's drones and end the campaign by relighting the substation. **No PvP.** Full picture: [[AI & Game Workspace/Game Design/Game Direction]].

## Where things stand
- **Phases A, B, C done.** Phase D (First Gun) has started: the Drill Press 3D view (D1a) is built and waiting on your playtest.
- **The audit found and fixed:** your last HUD pass (compact power gauge, D-pad tips, corner contract card + setting, the side-button fix) had never reached `main` — restored. The Drill Press preview was stuck on a branch — now on `main`. Four do-nothing placeholder boxes are gone from the build menu. Old files and stale pages cleaned up; every status page now matches the code. Details: [[AI & Game Workspace/Game Design/Project Status]].
- Offline tests: 173 / 173.

## Your next steps — in order
1. `git pull` in `C:\Dev\gridfall`, open Studio, run the **Audit restore check** and **D1a** checklists in [[AI & Game Workspace/Game Design/Test Plans]] (~15 min total). Tell Claude Code what you found.
2. Then in Claude Code: **"Do Roadmap D1b."** After that, keep saying "Do the next Roadmap chunk."
3. Any time: upload the 3 UI sprites (`assets/ui/`) and send the ids (Track U).

## How we work from here
- **Claude Code for building**, one chunk per session, `/clear` between. Opus for new engines and views, Sonnet for data rows and tuning.
- **This chat app for design** (the S chunks: Lathe, Printer and Assembly Bench specs) and the occasional audit — with you there to answer.
- **UI is its own track** with a reference image and two revision rounds max. No restyling inside machine work.
- Plan with chunks: [[AI & Game Workspace/Game Design/Roadmap]]. Phase D design: [[AI & Game Workspace/Game Design/First Gun Spec]].

ELI5: the Bench Mill was cheap because we did it like a recipe — write it down, build the rules, build the screen, you test it. We're doing every machine the same way, one step per session, and keeping the fiddly look-and-feel work in its own box so it can't eat the budget.

## Still open (no rush)
- D1a playtest questions (trigger-depth, free vise vs snapping to holes).
- First Gun Spec proposals: grip + stock as one printed part, Merv's part = Sensor Housing, contract names and rewards.
- Merv: faction modules, switch fee/cool-down, crate contents, stun zap as first weapon.
- Wave-defense party size; repair cost per durability step; specialized room bonuses and sizes.

## Status language
**Planned**, **Implemented**, **Offline-tested**, **Studio-tested**, **Player-tested** are different things. A passing offline test is not a Studio test.
