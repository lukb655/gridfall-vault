---
title: Launch & Growth
date: 2026-12-15
tags: [plan, launch, marketing, analytics]
aliases: [Marketing, Growth plan, First five minutes, Loaner rifle, Analytics, Video research]
---

# Launch & Growth

Written 2026-12-15 by Claude (Luke asked: is GRIDFALL a good, not-too-niche concept, is the roadmap right, how to market it, and how to work with Claude without the game getting sloppy). Luke approved adding it, plus the **loaner rifle** and **analytics** chunks (Roadmap O1–O3, AN1–AN2). Lines marked *proposal* wait for Luke.

ELI5: a good Roblox game has to do three things — make a stranger click it, make them stay past the first two minutes, and make them come back tomorrow. GRIDFALL's machines are good at the third. This page is about the first two, plus telling people it exists.

## 1. Is the concept good? Yes — with one risk
- **Proven appetite.** The Forge (Roblox, May 2025: a crafting minigame decides weapon quality) peaked at about 870K concurrent players in Dec 2025. Weird Gun Game (build-your-gun shooter, Jan 2025) passed 100M visits. "Make it well, then use it" works on Roblox.
- **Roblox is asking for it.** Jumpstart says shooters are underrepresented and wants deep mechanics, skill challenges and 16+/18+ players.
- **The difference:** in The Forge the crafting is a ~30 s minigame between fights. In GRIDFALL the crafting **is** the game. That is the hook and the risk: is cutting six parts by hand still fun on the third rifle? Only real testers answer that (Gates 1–3).

## 2. Roadmap check (2026-12-15)
**Right:** publish at Act 1 scope; function → loop → feel → look; Fable plans, Opus builds one chunk per session.

**Fix:**
1. **Gate 1 never ran.** No tester words are in the Session Log, and Phase 2 was built on top. *Proposal:* run Gate 1 and Gate 2 together now (rifle, proof run and ammo exist).
2. **Time to first shot is too long.** Roblox ranks heavily on players who leave in under 60 s and in 61–180 s ("first play bounce"). The gun is the hook, but a new player mills, drills, turns, prints and clears ~5 contracts before firing anything. **Fix (Luke, 2026-12-15): the loaner rifle**, § 3.
3. **Scope keeps growing in "minimum" phases** (R6 lean, staged reload, custom-cut parts, opt-in PvP, drones, hotbar models for everything). *Proposal:* anything no tester asked for goes to the Parking lot or Phase 7. **Luke to decide:** does Phase 2b (custom-cut parts) stay before launch or move to the first update?
4. **No reason to play with friends.** Roblox counts "intentional co-play days" (joins, invites, private servers). Plots sit alone today. **Decided 2026-12-25 (Luke): crews of up to 4 with "Try my gun"** ([[AI & Game Workspace/Game Design/Core Loop]] §3d).

## 3. First five minutes — the loaner rifle (Roadmap O1–O3)
**Goal:** a brand-new player fires a gun **within 2 minutes of joining**, then wants to build a better one. ELI5: let them taste the cake before asking them to bake it.

Locked (Luke, 2026-12-15): new players get a loaner Mk1 early in Merv's tutorial and shoot it before touching a machine.

**O1 spec (Luke, 2026-12-17):**
- **Item:** `LoanerMk1`, "Merv's Loaner" — a Mk1 built from fixed Common parts, **Worn** durability, visibly beat-up (code-built, same `PartModel.rifle` as a real rifle). Rifle rarity **Common**.
- **When:** right after Merv's greeting, before the first machine. Merv puts it in hotbar slot 1 with 2 magazines of Rifle Rounds (free, given once).
- **Where:** Merv guides the player to the proving yard: shoot **3 bottles, then the steel plate**; Merv: "build one better than this" → the first Bench Mill step. No proof run (removed in RW4).
- **"Beat this" = rarity.** The stat card of every rifle the player builds shows **"beat this: Common"**; it lights up (beaten) once that rifle is Uncommon or better.
- **Rules:** can't be sold, delivered to orders, repaired or taken apart. **Kept as a keepsake** — Merv never takes it back; the rules stay on it forever.
- **New saves only.** Existing saves skip it (they already have the loop).
- **Act 1 (L1) keeps this opening** and maps the rest of the tutorial after it.

## 4. Analytics — see where players quit (Roadmap AN1–AN2)
Locked (Luke, 2026-12-15): log a funnel so drop-off is measured, not guessed. Roblox's `AnalyticsService` has onboarding funnel, economy and custom events; results show on the Creator Dashboard. They come from **live servers** (private alpha and later), not Studio playtests.

*Locked (AN1, Luke 2026-12-18).* All logging goes through one new server module, `Server/Analytics` (AN2): every call wrapped in `pcall`, does nothing in Studio, never fired from the client. Names stay fixed once live (like saved ids).

**Onboarding funnel** (`LogOnboardingFunnelStepEvent`, once per player). New saves only: the slot gets a saved `funnelStep` (the set of steps already logged, since steps can arrive out of order); saves without it never log, so old players don't skew step 1.

| # | Step | Fired in |
|---|---|---|
| 1 | Joined | `Main.legacy` — new save's slot loads |
| 2 | Loaner picked up | `ProvingYard` — ground pickup |
| 3 | Bottles cleared | `TutorialService` — 3rd bottle hit |
| 4 | Plot claimed | `Main.legacy` `buildOnPlot` |
| 5 | First receiver cut | `MachiningService` `grant` — Mill |
| 6 | Solar fixed | `SolarService` — fixSolar |
| 7 | First barrel | `MachiningService` `grant` — Lathe |
| 8 | First own rifle | `AssemblyService` `finish` |
| 9 | Tutorial finished | `TutorialService` — plate hit |
| 10 | First work order delivered | `TerminalService` — deliver |
| 11 | First own rifle above Common | `AssemblyService` `finish` — rarity beats Common |
| 12 | Second own rifle | `AssemblyService` `finish` — rifles built = 2 |

Steps can arrive out of order (e.g. print before smelt); each logs the first time it happens.

**Economy events** (`LogEconomyEvent`, currency `Cells`, ending balance = `data.cells`). One spot: `TerminalService` `economyAction` already sees each receipt's Cells.

| Flow | Source / sink | Transaction type | Item SKU |
|---|---|---|---|
| In | Work order / contract delivered or claimed | Gameplay | order or contract id |
| In | Market sale | Shop | item id |
| In | Starter grant (`MachineService.giveStarter`) | Onboarding | `Starter` |
| Out | Market buy (ammo, filament, stock…) | Shop | offer id |

Dev-tool Cells (`DevTools`) are never logged.

**Custom events** (`LogCustomEvent`, at most 3 low-variety fields each):
- `PartMade` — value = seconds on the machine; fields: machine, rarity. Fired with steps 4–8's code, every time. Answers "part rarity per machine" and "minutes per part".
- `PartRuined` — value 1; field: machine. Fired in `MachiningService` `endRuined`. Shows which machine beats players.
- `RifleBuilt` — value = rifles built this session; field: rarity. Fired in `AssemblyService` `finish`.

**Watch at alpha:** the step with the biggest drop is the next thing to fix. Step 12 (second rifle) is Gate 1's question answered by numbers.

## 5. Marketing
**How Roblox picks games (2026):** the home-page Recommended for You sort ranks on play-through rate (does the icon/thumbnail get clicks), first-play bounce, play days per user (Day 1, 2–7, 8–28) and playtime, then co-play days and spending. Since mid-2026 it measures retention over **28 days**, not 7. A sticky loop beats a loud launch.

**Lead with "Try my gun" (Luke 2026-12-25):** a friend picks up a gun you made. *Proposal, the clip:* your hands cutting it → handing it over → the friend firing it: "You MADE this?" Film it only once it really works in the game.

**Before launch (start now):**
- Post 15–30 s TikTok / YouTube Shorts devlog clips: "machined this rifle by hand → shot it." The cut-then-fire contrast is the whole pitch in one clip. 2–3 a week.
- Discord + a Roblox group; post Studio clips and ask followers into the private alpha.
- **Jumpstart:** rolling applications. Apply with a 60 s gameplay video once Gate 2 passes.

**Experience page (Phase 6):**
- Custom thumbnail is **required** to get home-page impressions; it must match real gameplay. *Proposal:* a rifle mid-cut on the Bench Mill beside the same rifle firing at the proving yard.
- Name **Apocalypse Machinist** (Luke 2026-12-23; was GRIDFALL: WEAPONSMITH), once Luke has checked it's free to use; description says in one line what you do ("Machine every part. Build your rifle. Prove it.").
- Maturity questionnaire → Moderate. Players 9–15 only see Moderate games that pass Roblox's selection; the 16+ core isn't affected. Stay out of Restricted.

**After launch:**
- **Ads Manager** only once Day-1 and Day-7 return rates from the funnel look healthy — ads amplify a good loop, they can't fix a weak one. Small test budget first.
- Update on a steady rhythm (raids, rooms) and post each one as a clip.

**Money (Phase 7 Robux shop) — decided (Luke, 2026-12-16):** players can **never buy Cells**. Robux sells things that help make Cells or better weapons — premium blueprints, components, **manufacturing kits that come with parts**, **machine-time reducers**, **automation upgrades** and more — plus cosmetic finishes, extra save slots, private servers and Premium playtime payouts. *(Replaces the 2026-12-15 proposal "never sell quality, stats or rarity".)*

*Open details for Luke (answer before Phase 7 is planned):*
- **Kit parts' rarity:** do parts that come in a kit have a fixed rarity (e.g. always Uncommon), or roll like machined parts? Can rifles built with kit parts be delivered to work orders and count for the personal-best plate?
- **Machine-time reducers:** hands-on machines have no timers (locked), so these would speed up the **process** steps (E-Forge smelting, FDM printing) and later automation. *Proposal:* time-limited (e.g. 30 min) so they can be bought again.
- **Automation upgrades:** they need the automation phase (CNC rework + Crew) to exist first; until then the shop can't sell them.
- **Premium blueprints:** new designs only (different looks, new stat spread), or better base stats than the free versions?
- Test each product on its own after launch: keep it only if sales go up while session time and D7 hold ([[AI & Game Workspace/AI Research & Training/Video Research - Game Design]] §2, proposal 9).

## 6. Working with Claude without getting sloppy
- **Roles:** Fable designs, re-plans and audits; Opus builds one chunk per session; **Luke and real testers judge fun.** Claude can't feel fun — never let it grade the loop.
- **Studio's built-in MCP server** (Assistant Settings › MCP Servers › quick connect for Claude Code) lets Claude read Output errors and screenshots after Luke's playtest. Code still lives in git via Script Sync.
- **One style sheet for all art** (A+ Stencil Plate, Steel Town): Blender for models, Claude Design for UI, checked against it. Consistency is most of "not sloppy."

## 7. Video research (2026-12-16) — *proposals*
Six YouTube transcripts (Roblox Creators, MoseyTube77, SmartyRBX, Develuper) were checked against this page. Most of it backs what's here; the new parts are on [[AI & Game Workspace/AI Research & Training/Video Research - Game Design]] §2:
- First shot within **60 s** (not 2 min) — tightens O1.
- Show a Legendary Mk1 in Merv's garage on day 1 (something to aim for).
- A daily reason to return without machining timers: daily featured work order *or* daily crate respawns.
- Plan the **week-2 update** before launch; upload a **gameplay video** to the experience page; submit the **Standout** nomination; track the under-16 Kids and Select threshold (check in Creator Hub).
- Co-play option C: Cells bonus while a friend is in the server + invite button.
- Robux shop: a "+" by the Cells counter, add products one at a time, keep only if session time and D7 hold. Robux rules decided 2026-12-16 (§5): no Cells; blueprints, components, part kits, machine-time reducers and automation upgrades are allowed. Extra consumable ideas: finish applications, range ammo packs, order re-rolls.

Related: [[AI & Game Workspace/Game Design/Roadmap]] · [[Human Workspace/Current State & Next Steps]] · [[AI & Game Workspace/Game Design/Core Loop]] · [[AI & Game Workspace/Game Design/Progression & Campaign]]
