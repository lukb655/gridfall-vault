# Session Log

Quick human-readable handoffs, **newest first**. Add an entry whenever a meaningful session ends. Older detail is in git history.

## 2026-10-20 — B3.2 Act 1 story contracts (Luke away)
- **Done (Claude Code):** `feat/act1-contracts` — First Cut → Rotor Mount (Merv's repair, new drawing T-02) → Mk1 Receiver; one story contract at a time; Merv's story card points at the Terminal; delivering the Rotor Mount repairs him. Intro ids retired. 160/160 offline tests pass (run inside Studio). Quick Studio check with the dev kit on slot 3 (screenshots sent); Rojo plugin wasn't connected, so the changed scripts were copied into Studio from the branch files.
- **Decided (Claude, proposal):** "First Cut" = deliver the receiver you cut in the tutorial (no extra practice drawing); Merv's repair part = the Rotor Mount. Rewards 100 / 50 / 300 Cells (TBD).
- **Luke (from his phone):** "seems good", likes how friendly Merv is. Asked for B4 next on its own branch, and a summary of the day.
- **Done (Claude Code):** B4 player menu tabs on `feat/menu-tabs` (Stats, Info, Settings; start-screen Settings). Quick Studio check passed; fixed a settings bug found there (fast presses lost the last value).
- **Summary page:** [[AI & Game Workspace/Game Design/Today 2026-10-20]] — playtest list + every commit.
- **Later:** B5 smaller plot on `feat/smaller-plot`; all three combined on `test/all-three` (172/172 tests, Studio check passed). Merge is safe: only `STATUS.md` and the test-file tail conflicted (both sides kept).
- **Luke (evening):** "merge all three into main, it works good." Merged: B3.2 #16, B4 #17, B5 #18 (`main` = `daaa90f`, identical to the tested combined build). Branches deleted; `C:\Dev\gridfall` on `main`. **Phase B done.**
- **Resume here:** Phase C (HUD refresh + Electricity bar) or Phase D (forklift repair chain, rest of Act 1).

## 2026-10-19 (late night) — Merv merged, palette merged
- **Done (Claude Code):** B3.1 Merv runs the tutorial, first as a parts placeholder, then switched to Luke's Blender model (ServerStorage > Models > Merv); Luke playtested: "everything looks good and Merv functions well". Merged game PRs #13 (Merv tutorial), #14 (Merv build script, another session), #15 (palette Steel Town, another session). Vault status pages, checklists and decisions updated.
- **Decided (Luke):** merge `claude/revert-art-direction` — the art direction goes back to the Appalachian Kessler Valley look (Art Direction & World page removed; Steel Town colours kept). Merged and reconciled with tonight's pages.
- **Not merged:** game branch `docs/art-direction-pointer` (points GSD to the now-removed Art Direction page; drop it).
- **Resume here:** B3.2 Act 1 story contracts.

## 2026-10-19 (night) — save slots merged, tutorial built, Merv decision
- **Done (Claude Code):** B2 save slots merged (game PR #11) after Luke's playtest; B3 popup tutorial on `feat/tutorial` (Luke: "working good", not merged). Vault pulled up to GitHub (it was only behind, nothing lost), read end to end, and stale pages fixed; Roadmap phases re-ordered to the campaign acts.
- **Decided (Luke):** Merv leads the tutorial from the very start. Delete is the only save-menu action with a confirm (big red box).
- **Proposed (Claude):** Merv arrives damaged and an early Act 1 contract has you mill his replacement part (keeps "repaired in Act 1"); placeholder drone before the Blender model.
- **Resume here:** merge B3 → B3.1 Merv takes over the tutorial.

## 2026-10-19 (evening) — visual identity + world *(reverted later the same day — see above)*
- **Decided (Luke):** authoritative theme update — Alternate-History American Industrial Retro-Futurism, the style hierarchy, ten consistency rules, a multi-region American world with a compact Home District for the MVP; gameplay and scope unchanged.
- **Done (Claude):** new [[AI & Game Workspace/Game Design/Art Direction & World]]; updated Game Direction (setting), Decisions Log, UI & Screens, Asset Generation Workflow, Reference Library, Home, Claude Code Instructions, Progression & Campaign (note only), Roadmap (Phase C note), Current State. Branched off `claude/progression-v1` (unmerged) to avoid conflicts. Game repo: notice at the top of `docs/GSD.md` pointing to the vault.
- **Answered (Luke, same evening):** Brownout late 2030s; survivors stays with shops working together; farming-town Home District with future tech; tech-tier ladder locked; one consistent house style across models, map and UI, period-right and Roblox-simple; keep our orange; delete old neon references (done).
- **Resume here:** merge `claude/progression-v1` then `claude/visual-identity`; pick palette A / B / C.

## 2026-10-19 (morning) — vault caught up, progression draft
- **Done (Luke + Claude Code, last night):** Rojo switch, Claude Code config, Phase B1 loading + start screen (game PRs #8–#10). Luke: "the front door works."
- **Done (Claude):** status pages updated for B1; new draft [[AI & Game Workspace/Game Design/Progression & Campaign]] (end goal, 4 acts, 17-machine order, factions, contracts, Trades, Crew, events).
- **Resume here:** B2 save slots tonight; Luke answers the open decisions on the progression page.

## 2026-10-18 (evening, later) — forklift repair chain, room sizes
- **Decided (Luke):** each forklift repair step uses a separate machine — E-Forge + mill (cylinder head) → Drill Press (holes) → Lathe (axle shaft) → assemble; then printers and electrical machines. Forklift parts snap in with a glowing guide (no Assembly Bench; reused for upgrades). Rooms one standard size, some special rooms bigger; hallways room-sized (a plot expansion, presented as hallways).
- **Done (Claude):** Facility Rooms & Logistics, Game Direction, Decisions Log, Roadmap (new Phase D: forklift repair chain; later phases renumbered), Current State; merged (PR #9).

## 2026-10-18 (evening) — co-op, durability, rooms, hallways, forklift
- **Decided (Luke):** multiplayer wave defense; guns wear out (Pristine, Worn, Damaged, Broken); machines can sit anywhere, with specialized rooms and simple empty rooms; hallways to add more rooms than the square allows; 1 forklift per plot with upgrades and its own room slot, starting broken in the corner — players machine parts to fix it.
- **Done (Claude):** recorded on Wave Defense & Test Range, Facility Rooms & Logistics, Products Catalog, Game Direction, Decisions Log, Roadmap, Current State; merged the vault (PR #8).

## 2026-10-18 (later afternoon) — HUD layout, saves, rooms, arena, ammo
- **Decided (Luke):** HUD = Inventory + Build on the left with control tips; Contracts and Shop buttons removed (contracts in the Terminal, Shop in the settings menu); top-center multi-bar with Electricity + settings gear; max one tracked contract upper right (not the corner). 3 save slots + safety autosave every 5 min and on machine placement. Wave defense = teleport to another area or a separate server. Rooms attach at player-chosen points (Fallout Shelter style); smaller base plot. Ammo buyable with Cells first, crafting soon after the first gun.
- **Done (Claude):** recorded on UI & Screens, Facility Rooms & Logistics, Wave Defense & Test Range, Products Catalog, Game Direction, Decisions Log, Roadmap, Project Status, Current State; merged the vault (PR #7).
- **Resume here:** pull the vault in Obsidian; import the 5a models into Studio ([[AI & Game Workspace/Game Design/Test Plans]]).

## 2026-10-18 (afternoon) — Direction v3 + vault clean-up

### Decided (Luke)
- Products: fictional weapons, ammunition, armor, accessories, explosives and more, all on hands-on machines.
- **No PvP.** PvE **wave defense first**, then a **test range**.
- Premade rooms (storage, display, power, assembly, paint…), a forklift for crates, shipping trucks.
- Loading screen, main opening screen, save-slot menu (load / delete / save on command; stats / info / settings later), popup tutorial; contracts after the tutorial.
- HUD: cartoony side-bar icons in the same colours, controller button icons for control tips, contracts top right; a simple cartoony Electricity screen. Terminal UI stays for now.

### Done (Claude)
- New pages: [[AI & Game Workspace/Game Design/Game Direction]] (replaces Direction v2 + design doc v0.4), [[AI & Game Workspace/Game Design/Products Catalog]], [[AI & Game Workspace/Game Design/UI & Screens]], [[AI & Game Workspace/Game Design/Wave Defense & Test Range]], [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]].
- Rewrote Roadmap (merged the Long-Term Roadmap), Decisions Log (current only + "Superseded" table), Project Status, Test Plans, Home, Data & Systems Index, Claude instructions, asset workflow, reference library.
- Removed 12 outdated / duplicate files (Phase 1 pack, design doc v0.4, Core Loop MVP, Resource Acquisition, Figma workflow, legacy instructions, duplicate READMEs, an old session note, a stray empty file).

### Resume here
1. ~~Merge the vault branch~~ (done, PR #7).
2. Import the 5a models into Studio ([[AI & Game Workspace/Game Design/Test Plans]]).
3. Answer the open decisions on [[Human Workspace/Current State & Next Steps]].

## 2026-10-18 (night/morning) — Tasks 2–4 merged, 5a models built
- Task 2 *buy, don't gather* (PR #1) and task 3 *plot garage + Mail history* (PR #2) playtested by Luke and merged.
- Task 4 `MachiningRules` + 115 offline tests merged (PR #3).
- Task 5a: Bench Mill (24 named parts), Mk1 Receiver, Metal Billet, Scrapped Part built in Blender from a script and exported as FBX to `Documents\GRIDFALL\Models`. The laptop crashed before the Studio import.
- Vault: Bench Mill cutter size must match the tool table; "later idea": roughing + finishing cutters.

## 2026-10-17 — Direction v2: hands-on manufacturing
- Hands-on machining + assembly became the whole game (blended model: manual hands-on, CNC = automation, assembly hands-on).
- All materials bought; gathering removed. Starter: 1000 Cells + Generator, Bench Mill, E-Forge blueprints. E-Forge makes billets from scrap. Refined Metal parked. One Scrapped Part item.
- Machines are 3D RoPair-style views; roster and order locked; Bench Mill spec written ([[AI & Game Workspace/Game Design/Bench Mill Spec]]).

## 2026-10-15 — Phase 1 loop shipped
- Blueprints + Move, CNC Mill, Terminal remotes, Mail + Market apps, contract tracker, CNC screen with locked tabs, contract unlocks — all Studio-tested by Luke and on `main` (`8394283`).
- Vault split into Human Workspace / AI & Game Workspace; reference images and Meshy STLs added.
- Decided: firearms theme stays, semi-realistic, 16+ OK; Field Unit UI look; Claude pushes feature branches, Luke tests and merges.

## 2026-10-13/14 — Foundations
- Individual-item inventory + migration, rarity per material type, 24-slot backpack, facility power, gas generators, E-Forge, side bar, Rugged Terminal v1, Field Unit look. (Multitool + Scrap Piles were also built, later removed.)
- Vault created as the single source of truth, on GitHub as `gridfall-vault`.
