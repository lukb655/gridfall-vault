---
title: Progression & Campaign
date: 2026-10-19
tags: [design, progression, campaign]
aliases: [Merv, MER-1, Unlock tree, Campaign, Progression, Machine unlock order, Skill trees, Relight]
---

# Progression & Campaign

**v2 — 2026-10-19.** The structure is locked by Luke (see the box below); numbers and small details marked *proposal* get tuned in playtests.

> [!success] Locked by Luke (2026-10-19)
> - **Companions: Crew + Merv drone** (§5).
> - **Skill trees: four Trades, and players *can* max them all** (order is the choice, not exclusion).
> - **Launch with fewer than 12 machines** (§3 now proposes 9).
> - **End goal: Relight + MERIDIAN** (A + B in §1b).
> - **The drone guide is Merv.** Its scratched chassis label reads **MER-1**; players think it's just a nickname until the twist shows it's a fragment of MERIDIAN.
> - **Order: FDM Printer → Assembly Bench** (printer first in Act 2).
> - **Drone attacks hit your plot** — plot raids (§6b).
> - **Factions: the 23rd Regiment, Brownstone Logistics, the Wire Jockeys** (§4), with the machining focuses in §4.
> - **Launch with 9 machines** (the set in §3).
> - **Plot-raid rules** as written in §6b, first raid at the end of Act 2.

> [!note] Setting update (2026-10-19)
> The look and the wider world now live on [[AI & Game Workspace/Game Design/Art Direction & World]]. **Nothing on this page changes:** Kessler is the **Home District** (a middle-class American industrial town), and future sectors after New Grid can become other American regions. Brownout moved to the **late 2030s** (game ~20 years later); **survivors** stays, with shops working together.

This page builds on locked decisions (starter kit, forklift repair chain, wave defense, rooms, rebirth) and fills the gap Luke named: *a real path from the first cut to a real ending, with an exact machine list and the point where the player starts choosing.*

> [!abstract] In one line
> **Relight the Valley.** You start in a dead garage, fix a forklift, build your first gun, back the survivor factions you choose, and end the campaign by powering the Kessler Substation back on. Then you can rebirth into a bigger facility and keep going.

ELI5: right now the game is "unlock things until there's nothing left." This page gives it a story with a finish line. Every machine you unlock is a step toward turning the lights back on in the valley.

## 1. The end goal — Relight, then MERIDIAN (Locked: A + B)
- The **Kessler Substation** sits dark in the map centre (the centre was left open for a new map — this is its landmark).
- The **AI-run grid** that caused the Brownout still sends **grid drones** — these are the wave-defense enemies, so combat has a reason to exist.
- The final campaign chain asks for **one masterwork from each product family + grid components** (transformer core, breaker gantry, perimeter defence kits), delivered by truck.
- **The twist:** powering the substation wakes **MERIDIAN**, the AI that ran the grid and has been sending the drones all along. Merv turns out to be a broken-off piece of MERIDIAN — it's been helping you because it remembers what the grid was *for*.
- **Finale: "Relight Night"** — two parts: (1) hold your plot and the substation while it powers up; (2) push into MERIDIAN's core under the substation and shut it down (co-op). Win → the valley lights come on, Merv chooses to stay with you, an ending email, the **Relighter** title, and **New Grid** (rebirth) unlocks.
- **Rebirth reason:** MERIDIAN had backups in other valleys — the next sector is one of them.

**How the story drips out (no cutscenes, locked):** Merv's lines, Terminal emails, and raid behaviour. Early drones are dumb scavengers; as you progress they get organised and start targeting your power — a hint that something is steering them. Merv glitches more often as you get closer to the substation.
- After the ending the game keeps going (§8), but the player *finished* something.

## 1b. Other end-goal options (to compare)
Each works with Merv as the guide and gives rebirth a story reason.

| # | End goal | The story | Merv's role | What rebirth means |
|---|---|---|---|---|
| A | **Relight** (current draft) | Power the Kessler Substation back on | A salvaged grid drone that wants the lights on | Move to the next dark sector |
| B | **Shut down MERIDIAN** | The AI that ran the grid is still alive under the substation, sending the drones. Build your way to its core and switch it off | A piece of MERIDIAN that broke away — and slowly remembers what it was. Twist at the end | MERIDIAN had backups in other valleys |
| C | **The Last Train** | Rebuild and arm the old armored rail train to carry the valley's survivors out to a lit city past the mountains | Was the train's conductor drone | The train stops at the next station = a new, bigger facility |
| D | **Restart the Foundry** | Bring Kessler Works, the giant dead steel mill, back to life | Old Foundry maintenance drone | The Foundry *becomes* your new facility |
| E | **Signal Out** | Build a long-range transmitter tower to contact whoever is left in the world | A comms drone that heard a reply once | The answer leads to a new region |

**Locked: A + B.** (Was Claude's pick: — Relight is the goal the player chases, and when the substation comes on, MERIDIAN wakes up for the finale. Merv's twist pays off the tutorial guide. **C** is the strongest rebirth story if Luke wants trains and trucks to matter most.) C–E stay here as ideas for later sectors.

## 2. The campaign in four acts
Target play time to the ending: **~15 hours** for a normal player. Times are rough targets for tuning.

| Act | Name | Levels | Time | How guided | Ends with |
|---|---|---|---|---|---|
| 1 | **Lights On** | 1–5 | ~45 min | Fully guided, one story contract at a time | Forklift runs, first truck delivery |
| 2 | **First Iron** | 5–12 | ~2 h | Light guidance; side contracts appear | First gun built + first plot raid survived |
| 3 | **Open Valley** | 12–30 | ~6–10 h | **Player's choice** — three faction paths in any order | Rank 3 with all three factions |
| 4 | **Relight** | 30–40 | ~3–5 h | Story chain again, big goals | Relight Night → ending → New Grid |

### Act 1 — Lights On (guided)
All locked decisions; only the contract wording is new.
1. Loading screen → start screen → save slot → **Merv's tutorial** (locked 2026-10-19: Merv runs it from the first second — move, Build, Generator + gas, E-Forge, Terminal, buy Scrap, billet, Bench Mill, first cut). The step list is built and playtested as the plain popup version (B3); Merv takes it over in B3.1.
2. **"First Cut"** — forge a billet on the E-Forge, mill a practice part on the Bench Mill.
3. **"Mk1 Receiver"** — first real contract and first pay (exists today).
4. **Forklift step 1** — mill the cylinder head.
5. **Forklift step 2** — contract reward = **Drill Press** blueprint; drill the head.
6. **Forklift step 3** — reward = **Lathe** blueprint; turn the axle shaft.
7. **Forklift step 4** — snap the parts in; drive the first crate to the first **shipping truck**.

### Act 2 — First Iron (light guidance)
1. **FDM Printer** unlocks → print a grip; printer power draw is the moment the **Battery** gets introduced (power lesson). *(Locked: printer before Assembly Bench.)*
2. **Assembly Bench** unlocks → build the **Mk1 sidearm** (receiver + Lathe barrel + printed grip + Market hardware kit).
3. Ammo bought with Cells (locked) → **first plot raid**: a small, scripted drone attack on your garage, beaten with the gun you just built. This is the Act 2 climax. The co-op arena unlocks right after.
4. Side contracts start arriving from three factions → the player **picks who to back first** (§4). This is the first real decision.

### Act 3 — Open Valley (the player decides)
Three faction paths, each with 4 reputation ranks. **Every path is needed for the ending, so the choice is order and depth, never "lose content."** Cross-faction unlocks come from level, not rep.

### Act 4 — Relight
The story chain returns: build the substation parts, unlock the late machines, prepare for Relight Night.

## 3. The machine list — exact, in unlock order
**17 production machines + 5 power + the Terminal.** **Launch with 9** (Luke: fewer than 12): the six core machines + one machine per faction, so all three paths exist on day one. The rest arrive as updates — each update is a reason for players to come back.

**Launch 9:** E-Forge, Bench Mill, Drill Press, Lathe, FDM Printer, Assembly Bench, Wiring Bench (Wire Jockeys), Round Press (23rd Regiment), Finish Booth (Brownstone). The current CNC Mill stays as-is at launch; its rework (§5 #1) is the first big update.

**Update order (proposal):** 1) CNC rework + Crew together (automation update) · 2) Band Saw + armor · 3) Laser Engraver + Maker's Mark · 4) Media Blaster, Recycler, Injection Molder · 5) Metal Printer + Charge Bench with the next campaign chapter.

At launch the Relight chain only asks for things the 9 machines can make (guns, ammo, electrical parts, finishes); armor and charges join it when their machines ship.

| # | Machine | Engine | Unlocked by | Act | Makes / teaches | Launch? |
|---|---|---|---|---|---|---|
| 1 | **E-Forge** | Process | Starter | 1 | Billets; later heat-treat | launch (exists) |
| 2 | **Bench Mill** | Cut | Starter | 1 | Receivers, heads, plates | launch (exists) |
| 3 | **Drill Press** | Cut (depth) | Forklift step 2 | 1 | Holes, pins | launch |
| 4 | **Lathe** | Cut (round) | Forklift step 3 | 1 | Barrels, shafts | launch |
| 5 | **FDM Printer** | Process | Act 2 story | 2 | Polymer grips, stocks, housings | launch |
| 6 | **Assembly Bench** + hand tools | Bench | Act 2 story | 2 | Finished guns | launch |
| 7 | **Wiring Bench** *(new)* | Bench (small) | Wire Jockeys rank 1 | 3 | Electrical components: optics, battery packs, forklift upgrades | launch |
| 8 | **Round Press** *(new name)* | Bench (station) | 23rd Regiment rank 1 | 3 | Ammo crafting (abstract calibre classes) | launch |
| 9 | **Finish Booth** | Surface | Brownstone rank 1 | 3 | Paint → powder coat | launch |
| 10 | **Band Saw** | Cut (2D) | 23rd Regiment rank 2 | 3 | Armor plates | update 2 |
| 11 | **CNC Mill** (rework) | Cut (auto) | Level 18 | 3 | Runs your recorded programs (§5) | exists; rework = update 1 |
| 12 | **Laser Engraver** | Surface | Brownstone rank 2 | 3 | Maker's Mark, value boost (§5) | update 3 |
| 13 | Media Blaster | Surface | Brownstone rank 3 | 3 | Surface prep → better finish quality | update |
| 14 | Injection Molder | Process | Level 24 | 3 | Mass polymer parts | update |
| 15 | Recycler | Process | Level 20 | 3 | Scrapped Parts → material | update |
| 16 | Metal Printer | Process | Act 4 story | 4 | Complex parts, transformer core | update |
| 17 | Charge Bench | Bench | Act 4 story | 4 | Stylized charges for wave defense | update |

**Power (separate track):** Generator (starter) → Battery Bank (Act 2) → Breaker Panel (Wire Jockeys 1, protects from flares) → Solar Array (Wire Jockeys 3) → Micro-Reactor (Act 4).

> [!success] Order settled (Luke, 2026-10-19)
> Forklift chain (Bench Mill → Drill Press → Lathe) → **FDM Printer → Assembly Bench**. This replaces the Oct 17 roster order in the Decisions Log.

### Machine limits by level (locked idea, numbers proposed)
Character level caps how many **production** machines you can place (power and Terminal don't count): Lv 1 = 3 · Lv 5 = 5 · Lv 10 = 7 · Lv 15 = 9 · Lv 20 = 11 · Lv 30 = 14 · Lv 40 = 18. Duplicates allowed (two Bench Mills) — that's a real choice.

## 4. Factions and contracts
Three survivor groups email you at the Terminal. **Names locked (Luke, 2026-10-19)**; each is built around one **machining focus** so backing a faction changes *how* you work, not just what you unlock.

ELI5: each faction is a customer who cares about a different part of the craft. One wants perfect cuts, one wants beautiful finishes delivered on time, one wants clever electrical parts.

### The 23rd Regiment — precision metal (Cut engine)
- **Who:** a **retired military unit** that never stood down after the Brownout, holed up in the old Kessler armory. Veterans and their kids; call themselves "the Twenty-Third." Blunt, practical, pay well for quality. (The number can change; the numbered-unit style is locked.)
- **Machining focus:** **tight cuts.** Their contracts ask for **higher-rarity** milled, drilled and turned parts — receivers, barrels, plates. Harder drawing templates (more holes, tighter outlines) unlock with rank.
- **Ranks:** 1 Round Press (ammo) → 2 Band Saw + armor plates → 3 rifle receivers + long barrels on the Lathe → 4 perimeter defence kits for Relight.
- **Perk of backing them:** wider overcut warning on Cut machines for their jobs; first access to armor.
- **Raid link:** most of their contracts arm *you* too — they're the "survive the raids" path.

### Brownstone Logistics — finish, volume and delivery (Surface engine + logistics)
- **Who:** a pre-Brownout freight company that kept running on diesel and stubbornness. They run the old switchyard and the Rail Depot. Business-minded, deadline-driven, everything on a manifest.
- **Machining focus:** **finish and repeatability.** Contracts want **batches** (5–20 of the same part, same finish), paint/powder-coat colours, engraving, crated and trucked. Rewards consistency over a single masterpiece.
- **Ranks:** 1 Finish Booth → 2 Laser Engraver + storage room + bigger crates → 3 Media Blaster + forklift upgrades + second truck bay → 4 breaker gantry for Relight (heavy truck delivery).
- **Perk of backing them:** better sell prices and Rush bonuses; trucks arrive faster.
- **Raid link:** convoys and the Rail Depot; raids that target your crates and loading spot.

### The Wire Jockeys — electrical and printed parts (Process engine + power)
- **Who:** former grid line-workers and scavenger techs who jury-rig anything that holds a charge and climb dead towers nobody else will touch. Still trying to get the lights back on. Merv's favourite people.
- **Machining focus:** **printing + wiring.** Contracts want printed housings and grips, Wiring Bench electronics (optics, battery packs, "pulse" accessories), and power gear. Fewer metal cuts, more puzzle-like wiring and print settings.
- **Ranks:** 1 Wiring Bench + Breaker Panel → 2 optics + pulse accessories → 3 Solar Array + battery upgrades → 4 transformer specs for Relight.
- **Perk of backing them:** machines draw less power; flare storms hurt you less.
- **Raid link:** later raids go for your power; the Wire Jockeys' gear is how you keep the lights on during one.

All three are required for Act 4, so the choice is **order and depth**. A player who backs the 23rd Regiment first becomes a precision machinist early; Brownstone first becomes a trader; Wire Jockeys first becomes the power/tech player.

**Contract types:**
- **Story** — one at a time, drives the acts, always pinned.
- **Faction** — repeatable, gives rep + Cells; up to 3 offered per faction.
- **Spec** *(late Act 3+)* — asks for **stats, not an item**: "handling ≥ 40, reliability ≥ 60, painted." You pick the parts, quality and finish. This is where the player designs builds.
- **Rush** — optional bonus for fast delivery. No timer on the machines themselves (locked: no machining timers).
- **Valley** — server-wide drives during events (§6).

## 5. Unique features — the shortlist
Ranked by how much they make GRIDFALL stand out vs. how hard they are.

1. **Your hands train your robots.** The CNC can only run a part you've made by hand, and its output quality is capped by **your best manual run** (it records it). Automation is earned skill, not a purchase. *Nobody else does this.*
2. **Maker's Mark + build sheets.** Every product remembers who made it and each part's quality. The Laser Engraver stamps your mark; customers email back about it; the display room shows it off.
3. **Spec contracts.** Late-game contracts ask for stats, so the player designs the build instead of following a recipe.
4. **Crew (companions) — Locked.** Hire survivors at Level 15. Each has a trade and a trait (e.g. "careful: +quality, slower"). Assign them to: run a CNC program, haul crates with the forklift, refuel generators, or tend the E-Forge. They never do the hands-on manual work — that stays yours. Max crew grows with facility tier.
5. **Merv, the drone guide — Locked.** A salvaged grid drone that becomes your tutorial voice and a small follower (tips, points at objectives, chirps on events). Ties the tutorial to the story; can get cosmetic skins later.
   - **Merv runs the tutorial from the very start** (Luke, 2026-10-19) — no separate popup tutorial with Merv arriving afterwards. Reasons: one voice the whole game (controls → story → raid warnings), the MERIDIAN twist needs the player's first minutes with Merv, and no "now the real story starts" seam.
   - *Proposal (keeps "repaired in Act 1"):* Merv **arrives damaged** — one sputtering rotor, crooked flight, glitchy text — and can only talk and point. An early Act 1 story contract has you **mill him a replacement part** on the Bench Mill, so the first real cut has a personal reason. Fixed, he flies smoothly and becomes the follower. His glitches start as damage and later turn out to be MERIDIAN bleeding through.
   - *Proposal (presentation):* Merv's speech bubble (name + a chirp per line) replaces the popup card; Merv flies to the target instead of the floating arrow; Skip stays for returning players. A simple placeholder drone first, the Blender model after the feel is approved.
6. **Skill trees ("Trades") — Locked: maxable.** Four trees — Machinist, Assembler, Finisher, Engineer, ~10 perks each (~40 total). 1 point per level from Lv 2, so a player maxes everything around **Lv 41** — just after the campaign ending (Lv 40). The choice is **which tree first**, which shapes how your first 10 hours feel. No respec needed. Perks make you *better or faster*, never auto-play.
   - Machinist: steadier cutter, wider tolerance warning, second cutter size, extra CNC program slot.
   - Assembler: snap assist, fastener speed, better assembly quality bonus.
   - Finisher: smoother paint, cheaper powder coat, engraver patterns.
   - Engineer: generator runs longer, battery capacity, machines draw less power, crew efficiency.
7. **Living valley (reactive events).** See §6.

**What we deliberately skip:** idle "wait for it" timers on machines, paying Robux to skip machining, random loot boxes.

## 6. Reactive events and map features
**Map centre (new map):** the dark **Kessler Substation**, the **Rail Depot** (where trucks and convoys arrive), a **Scav Bazaar** trader, and gates to the **Arena** and **Test Range**.

| Event | What happens | Why it matters |
|---|---|---|
| **Flare storm** | Sky flickers; power surges trip unprotected machines | Teaches the Breaker Panel; solar output boosted after |
| **Supply convoy** | Train at the Rail Depot sells rare stock / discounts for a few minutes | Reason to visit the hub |
| **Plot raid** | Drones attack your workshop (§6b) | The main combat in your own space |
| **Walk-in survivor** | An NPC shows up at your garage with a personal request | Story flavour, rep |
| **Market swing** | One product family pays more today | Gives sell-vs-contract decisions |

*Proposal:* events start in Act 2, max one at a time, and none can destroy player items.

## 6b. Plot raids (Locked: drones attack your plot)
Combat comes to you. The co-op **arena** (teleport, locked) stays as the bigger, harder mode with better rewards; **raids** are the frequent, small fights at home.

**How a raid works (*proposal*):**
1. **Warning first.** Merv chirps and a top-of-screen warning shows ~60 s before drones arrive. **If you're in a machine view, the raid waits** until you step out (or 3 min max) — a raid never ruins a cut in progress.
2. **Drones come from the map edge** toward your plot, in 1–3 small waves.
3. **What they go for:** your **generators/power**, then **machines**, then **crates** at the loading spot. Never the inventory.
4. **You fight with what you built** (guns, ammo, later armor). Neighbours can jump in and help — co-op without a teleport — and get a share of the salvage.
5. **If you win:** **salvage** (drone parts → a material used in electrical and Relight parts), Cells, rep.
6. **If drones get through:** hit things are **knocked offline**, not destroyed — a sparking machine you fix with a short hold-to-repair (or a small part from the Wiring Bench later). A raided crate loses a little of its value. **No item is ever deleted.**

**Defences (later, as products):** turrets (23rd Regiment), shield/jammer pylons (Wire Jockeys), reinforced doors and crate cages (Brownstone), and **Crew** can man a turret.

**Pacing:** first raid is scripted (Act 2 climax). After that, roughly one raid per 20–30 minutes of play, scaling with level and Relight progress; never while a player is in their first 45 minutes; a settings toggle for **Peaceful** (no raids, fewer rewards) so builders aren't forced to fight.

**Story link:** early raids are scavenger drones; mid-game they target power on purpose; after the substation powers up, MERIDIAN's drones arrive in formation — Relight Night is the biggest raid of all.

ELI5: every so often robots try to break into your shop. You get a warning, you grab the gun you made, and you defend it. If they win, your machines just need a quick fix — you never lose your stuff.

## 7. When the player gets to decide
- **0–45 min (Act 1): no choices.** One goal at a time; learn the mill, drill, lathe, snap.
- **~1 h:** first small choices — sell or keep, refine scrap or buy billets (exists).
- **~2 h (end of Act 2): first big choice** — which faction to back first.
- **Act 3 onward, the decisions are:**
  - Faction order and how deep to go with each.
  - Which machines to place under the level cap (duplicate your best machine, or widen?).
  - Which skill tree to grow first.
  - Power path: generators + batteries vs. solar vs. reactor.
  - Room layout and which special rooms.
  - Manual vs. CNC + crew for each product.
  - Spec-contract builds.
  - When to rebirth.

## 8. After the ending
- **New Grid (rebirth):** voluntary, preview what resets and what stays (locked rules). You move to **Sector 2**, a bigger authored facility with more room slots and power cap; unlocks, rep, Maker's Mark history and paid items stay.
- Each sector adds a **harder spec-contract tier** and one new product line.
- **Endgame loops:** masterwork hunting (best-quality leaderboards per part), display room, weekly Valley events, harder wave tiers.
- **Monetisation that fits** (*proposal*): cosmetic finishes, Merv skins, workshop decor, an extra save slot. Nothing that skips skill.

## 9. Diagram
```mermaid
flowchart TD
  T[Tutorial] --> A1[E-Forge + Bench Mill<br/>Mk1 Receiver]
  A1 --> F1[Forklift: cylinder head]
  F1 --> DP[Drill Press]
  DP --> LA[Lathe]
  LA --> FK[Forklift runs<br/>first truck]
  FK --> PR[FDM Printer + Battery]
  PR --> AB[Assembly Bench<br/>Mk1 sidearm]
  AB --> WD[First plot raid]
  WD --> CH{Pick a faction first}
  CH --> MI[23rd Regiment<br/>precision cuts, ammo, armor]
  CH --> HA[Brownstone<br/>finishes, batches, logistics]
  CH --> LW[Wire Jockeys<br/>printing, wiring, power]
  MI --> R3[Rank 3 with all three]
  HA --> R3
  LW --> R3
  R3 --> A4[Act 4: Metal Printer, Charge Bench<br/>substation parts]
  A4 --> RN[Relight Night<br/>substation powers up]
  RN --> MR[MERIDIAN wakes<br/>shut down its core]
  MR --> NG[Ending → New Grid rebirth]
```

## 10. Open decisions for Luke
1. Numbers to tune in playtests: level caps (§3), raid frequency (§6b), rep needed per rank, act lengths.
~~End goal~~ · ~~Companions~~ · ~~Skill trees~~ · ~~Launch 9~~ · ~~Printer vs Assembly Bench~~ · ~~Plot raids + rules~~ · ~~Faction names~~ · ~~Drone name (Merv)~~ — all answered 2026-10-19.

## How this changes the roadmap (applied to the Roadmap 2026-10-19)
- Phase B3 (tutorial): the step list is built as a plain popup (B3, playtested OK 2026-10-19); **B3.1** puts Merv in charge of it; Act 1's story contracts ("First Cut", Merv's repair part, "Mk1 Receiver") replace today's intro contracts.
- Phase D (forklift) = Act 1 steps 4–7.
- Phase E becomes FDM Printer + Battery → Assembly Bench → first gun.
- Phase F (combat) starts with **plot raids** (weapon framework + drones at home), then the co-op arena reuses them.
- Old Phase J ("Progression") is replaced by this page: character level + machine cap + Trades + factions get their own phase after wave defense.

Related: [[AI & Game Workspace/Game Design/Game Direction]] · [[AI & Game Workspace/Game Design/Roadmap]] · [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]] · [[AI & Game Workspace/Game Design/Products Catalog]] · [[AI & Game Workspace/Game Design/Wave Defense & Test Range]]
