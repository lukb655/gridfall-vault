# Session Log

Quick human-readable handoffs, **newest first**. Add an entry whenever a meaningful session ends. Older detail is in git history.

## 2026-12-16 — video research (TikTok "Make Claude Learn Game Design" method)
- **Asked (Luke):** follow the TikTok's method — research GitHub for the best way to study YouTube, then study top videos on retention, gameplay loops, UI, monetization and what makes a game fun, and apply them to GRIDFALL; add it to the vault.
- **Found (Claude):** kimtaeyoon83 transcript MCP is the tool, but YouTube blocks cloud sessions, so the six transcripts were read in a browser. Most findings back Launch & Growth; new ones are a 60 s first shot, a daily reason to return, a week-2 update, a gameplay video on the experience page, Standout nomination, and Robux-shop placement. The videos' Robux boosts clash with "never sell quality, stats or rarity".
- **Done (Claude):** new [[AI & Game Workspace/AI Research & Training/Video Research - Game Design]]; Launch & Growth §7; links from Home and UI & Screens. Nothing decided, no Roadmap boxes, no game code changed.
- **Decided (Luke, same day):** no Cells for Robux; Robux can buy blueprints, components, manufacturing kits with parts, machine-time reducers, automation upgrades and more (Decisions Log, Launch & Growth §5, Progression & Campaign).
- **Waiting on Luke:** which proposals (Video Research §2) to keep; the open Robux-shop details in Launch & Growth §5.
- **Resume here:** unchanged — the next game chunk in [[Human Workspace/Current State & Next Steps]].

## 2026-12-15 — launch & growth check, loaner rifle, analytics
- **Asked (Luke):** best way to build Roblox games with Claude; is the roadmap right; is GRIDFALL too niche; how to market it.
- **Found (Claude):** concept has proven appetite (The Forge, Weird Gun Game; Jumpstart wants shooters); Gate 1 never ran; first shot comes too late for Roblox's bounce signals; scope creep in Phase 2; no play-with-friends reason.
- **Decided (Luke):** add the loaner rifle (O1–O3) and analytics (AN1–AN2) to the Roadmap; marketing plan written down.
- **Done (Claude):** new [[AI & Game Workspace/Game Design/Launch & Growth]]; Roadmap chunks O1–O3, AN1–AN2, Gate 1 + 2 proposal, Phase 4 friends decision, Phase 6 thumbnail + funnel boxes, new risk; Decisions Log, Home, Current State. No game code changed.
- **Waiting on Luke:** testers' words (Gates 1 + 2); Phase 2b before or after launch; O1 answers.
- **Resume here:** Claude Code: F8c, then O1 (chat, Luke present).

## 2026-11-11 — Fable design pass: loop defined, roadmap re-ordered
- **Asked (Luke):** a Fable design brief; go through the vault and rework it; fix the roadmap being split between wants and needs; order every step so Opus never works backwards; a clear gameplay loop (testers say it lacks); highest-priority tasks first, detail after.
- **Found (Claude, vault + game repo):** the loop was never closed (8 one-time contracts, no rifle); sell prices are flat per item so quality doesn't pay; Cells buy nothing; no repeatable orders; detail work (glyphs, look-at prompts, chip boxes) was built ahead of the Assembly Bench; rifle stats were due to be coded (D7b) before being designed (F1).
- **Done (Claude):** new [[AI & Game Workspace/Game Design/Core Loop]] and [[AI & Game Workspace/AI Instructions/Fable Design Brief]]; [[AI & Game Workspace/Game Design/Roadmap]] rewritten (Close the loop → Fire it → Give Cells a job → Teach + lay out → Detail → Publish) with *Needs* on every chunk and a Parking lot; Current State rewritten; Decisions Log, Home, agent instructions, First Gun Spec and stale pointers updated. No game code changed.
- **Answered (Luke, same day):** all six loop questions yes; added scavenging — chips, materials and parts found in wreckage and supply crates around the map (Roadmap X1–X4, Phase 4). K1 recorded.
- **Waiting on Luke:** the printer re-test; the testers' actual words.
- **Resume here:** Claude Code: "Do the next Roadmap chunk" (R0), then D7a in chat.

## 2026-10-21 (night) — full audit + chunked roadmap
- **Asked (Luke):** clean up both repos to match every change; find anything broken, redundant, old or mismatching; a clear framework for the rest of Phase D into E; pick Claude Code vs the chat app.
- **Found + fixed (Claude):** Luke's last HUD commit (`e882276`) was pushed to `feat/back-to-script-sync` after it merged → restored to `main`. D1a Drill Press preview was only on branch `d1-drill-press-3d-view` → on `main`. Build menu listed 4 free placeholder boxes → removed from the menu (saves still load). CNC preview cards teased old-direction parts → first-gun parts. Removed `InventoryDebug`, `assets/Untitled.blend`, the vault's 23 MB of unused Meshy STLs, duplicate UI sprites and `desktop.ini`. Status, Data Index, Test Plans rewritten; stale lines fixed in Game Direction, Decisions Log, Wave Defense, Products, Progression, UI & Screens, Bench Mill Spec. Old branches checked: nothing on them is missing from `main` any more; deleting them on GitHub was left for Luke (needs his OK). New `tools/test.sh`; 173/173 offline tests.
- **Decided (Claude, at Luke's request):** build in Claude Code, design in the chat app; Roadmap chunks typed S / R / V / C / P; UI polish as its own track. New page [[AI & Game Workspace/Game Design/First Gun Spec]] (proposals for Luke).
- **Resume here:** Luke playtests the restore check + D1a → "Do Roadmap D1b."

## 2026-10-20 (night) — re-plan: weapons first
- **Decided (Luke):** Phase C is done. Skip the forklift for now; after the Bench Mill, set up the rest of the shop to make the first gun. Each new machine makes a sellable part that also goes into the gun; the printer also makes a Merv part. Story stays inside the manufacturing. Forklift stays broken in the corner until Act 2.
- **Done (Claude):** Roadmap re-planned (D First Gun → E weapon line → F logistics → G hub map + scanner + raids → H automation → I–K unchanged); Progression & Campaign Acts 1–2, machine table and the §9 map redrawn; Decisions Log, Facility Rooms, Game Direction, Products Catalog, Wave Defense updated; first gun is now the **Mk1 rifle**; a simple test lane moves ahead of wave defense; CNC rework + Crew move before launch.
- **Resume here:** D1 Drill Press.

## 2026-10-20 (evening) — vault audit: A+ UI written down, Merv, cheaper agent reads
- **Found (Claude):** the 2026-10-19 vault update (Merv, A+ UI, new roadmap; vault PR #15) was never merged, so `main` still said "cartoony" HUD — Claude Code built `feat/hud-refresh` from that (rounded `Theme.RADIUS`). The game repo's `STATUS.md` "Next up" listed finished work, and `docs/GSD.md` (114 KB old v0.3 design) was on every agent's read list — both wrong guidance and a big part of the usage cost.
- **Done (Claude):** rebuilt the update on today's `main` (Rotor Mount name kept); UI & Screens now has the A+ rules in Roblox terms + a **reference image and UI sprites** in `References/Assets/UI/`; Roadmap C2 restyle, D1 scanner, E hub map, F–K; Merv §5b; Decisions Log; slimmer agent brief (read only the task's page); passed test checklists folded to one line; "Today 2026-10-20" folded into this log. Game repo: `STATUS.md` rewritten, `GSD.md` → `docs/archive/`, new short `docs/CHANGES.md`, `CLAUDE.md` read-order + cost rules, sprites in `assets/ui/`. Vault PR #15 closed (superseded).
- **Resume here:** merge both PRs → C2 A+ restyle of `feat/hud-refresh` → D1 Merv's scanner.

## 2026-10-20 — B3.2 Act 1 story contracts (Luke away)
- **Done (Claude Code):** `feat/act1-contracts` — First Cut → Rotor Mount (Merv's repair, new drawing T-02) → Mk1 Receiver; one story contract at a time; Merv's story card points at the Terminal; delivering the Rotor Mount repairs him. Intro ids retired. 160/160 offline tests pass (run inside Studio). Quick Studio check with the dev kit on slot 3 (screenshots sent); Rojo plugin wasn't connected, so the changed scripts were copied into Studio from the branch files.
- **Decided (Claude, proposal):** "First Cut" = deliver the receiver you cut in the tutorial (no extra practice drawing); Merv's repair part = the Rotor Mount. Rewards 100 / 50 / 300 Cells (TBD).
- **Luke (from his phone):** "seems good", likes how friendly Merv is. Asked for B4 next on its own branch, and a summary of the day.
- **Done (Claude Code):** B4 player menu tabs on `feat/menu-tabs` (Stats, Info, Settings; start-screen Settings). Quick Studio check passed; fixed a settings bug found there (fast presses lost the last value).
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
- **Done (Claude):** new the Art Direction & World page (later removed); updated Game Direction (setting), Decisions Log, UI & Screens, Asset Generation Workflow, Reference Library, Home, Claude Code Instructions, Progression & Campaign (note only), Roadmap (Phase C note), Current State. Branched off `claude/progression-v1` (unmerged) to avoid conflicts. Game repo: notice at the top of `docs/GSD.md` pointing to the vault.
- **Answered (Luke, same evening):** Brownout late 2030s; survivors stays with shops working together; farming-town Home District with future tech; tech-tier ladder locked; one consistent house style across models, map and UI, period-right and Roblox-simple; keep our orange; delete old neon references (done).
- **Resume here:** merge `claude/progression-v1` then `claude/visual-identity`; pick palette A / B / C.

## 2026-10-19 (morning) — vault caught up, progression draft
- **Done (Luke + Claude Code, last night):** Rojo switch, Claude Code config, Phase B1 loading + start screen (game PRs #8–#10). Luke: "the front door works."
- **Done (Claude):** status pages updated for B1; new draft [[AI & Game Workspace/Game Design/Progression & Campaign]] (end goal, 4 acts, 17-machine order, factions, contracts, Trades, Crew, events).
- **Resume here:** B2 save slots tonight; Luke answers the open decisions on the progression page.

Older entries (2026-10-13 → 10-19 evening) are in git history.
