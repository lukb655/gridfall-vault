---
title: Core Loop
date: 2026-11-11
tags: [design, loop, economy]
aliases: [Gameplay loop, The Order Loop, Loop audit]
---

# Core Loop

**What the player does over and over, and why.** Written 2026-11-11 by Claude (Fable design pass, whole vault + game repo read) because Luke's playtesters say the loop is lacking. §1–2 are findings from the code. §3–4 are the loop this plan builds. **Luke answered all six questions in §5 with yes on 2026-11-11 and added scavenging (§4g)**, so §3–4 are the plan; only numbers and lines still marked *proposal* are open. Build order: [[AI & Game Workspace/Game Design/Roadmap]].

ELI5: right now the game is a great set of machine lessons with no job at the end. This page gives the player a job (orders), a reason to do it well (quality pays), and something to spend the pay on (upgrades), with shooting as the proof that the work was good.

## 1. Why testers say it lacks (checked in the game repo, 2026-11-11)
| # | Finding | Evidence |
|---|---|---|
| 1 | **The loop has never been closed.** The game ends after 8 one-time story contracts; the last one pays an Assembly Bench blueprint that can't be placed. There is no rifle and nothing to do twice. | `Contracts.luau` (8 `ActOne…` rows, all one-shot); Roadmap D7 unbuilt |
| 2 | **Skill doesn't pay.** A Legendary receiver sells for the same 120 Cells as a Common one, and no contract asks for a quality bar. The whole identity (skill → quality → rarity) has no effect on the player's wallet. | `Market.luau` `sell` is one flat price per item; no contract row sets `minRarity` |
| 3 | **Cells have no job.** A new save starts with 1000 Cells, scrap costs 5, gas is free, and machine blueprints arrive free in Mail. The Market sells materials and three duplicate blueprints. The loop's last word is "upgrade" and there is nothing to upgrade. | `Market.luau` `buy`; `Placeables.luau` ("filling is free"); only chip in the game is the story Round Die Chip |
| 4 | **Nothing repeats.** The contracts that buy guns (L3) and economy tuning (L4) were filed under Phase 4 "polish". They are the loop, not polish. | old Roadmap Phase 4 |
| 5 | **Shooting was planned as a side toy.** Hits → score → XP → a level that is "just a number". Nothing from the range comes back to the shop. | Decisions Log → Combat |
| 6 | **Detail got built before function.** Since 2026-11-03: glyph + button kit (G1–G3), look-at prompts and chip boxes on every machine (LA1–LA3b), monitor lights, spinning 3D Market views, print models queued (D6f) — while the Assembly Bench, the rifle and any repeatable order are unbuilt. | Changelog 2026-11-03 → 11-08 |

None of this is a rewrite. The machines are the hard part and they work. What's missing is small: pay rules, an order generator, a few chips, a rank number.

## 2. What the theme already promises
From [[AI & Game Workspace/Game Design/Game Direction]]: *you are the machinist*, quality comes from your hands, power is scarce, survivors email you for what they need. The loop below uses only those four ideas, so it needs no new fiction.

## 3. The loop — "The Order Loop"
Three loops, one inside the next. Each must work before the next is built.

| Loop | Length | What the player does | Reward | Status |
|---|---|---|---|---|
| **The cut** | 1–3 min | Run one machine by hand; score → rarity | The finish reveal | Built, fun (Luke 2026-10-18) |
| **The order** | 10–20 min | Read a work order in Mail (who, what, quality bar, pay) → buy stock → make the parts → assemble → **proof-fire** → deliver | Cells that **scale with quality**, bonus for beating the bar | Missing: assembly, pay rules, repeatable orders, proof |
| **The shop** | a session | Spend Cells on things that change how your hands work (chips, harder drawings, a second machine); scavenge wrecks and crates for the ones money can't buy; rank up; better orders appear | Higher bars become reachable → better pay → next upgrade | Missing: sinks, rank |

Long goal (unchanged, Luke 2026-10-22): **the best Mk1 rifle you can machine.** A personal-best plate in the garage shows your best rifle's stats.

```mermaid
flowchart LR
  O[Work order in Mail<br/>part or rifle + quality bar] --> B[Buy stock]
  B --> M[Machine + print parts<br/>skill → rarity]
  M --> A[Assemble the rifle]
  A --> P[Proof-fire it<br/>stats show, proof stamp]
  P --> D[Deliver<br/>pay scales with quality]
  D --> U[Spend: chips, drawings, machines<br/>Shop Rank goes up]
  U --> O
```

## 3b. Core loop v2 — guns get a job (Luke 2026-12-23; details in Roadmap DS1)
**Luke's direction:** the player needs something to use their guns for.
- **Home raids** start after the factions unlock and slowly get harder with **Shop Rank and story completion**. Rules: [[AI & Game Workspace/Game Design/Progression & Campaign]] §6b.
- **Your own bots:** build drones, bots and mechs, **give them guns you made**, and they fight beside you.
- **Really hard areas** to fight through for good loot.
- **Special game-made guns or precut receivers / parts** with abilities. They **can't be copied** by the player.

**Loop test:** all four pass. Bots are the strongest: every bot needs a gun, so the player has a reason to keep making them.

*Proposals (Claude, not decided):*
- **The new loop:** make a gun → use it in a zone or a raid → win loot (bot parts, special parts) → build and arm a bot, or a better gun → go further.
- **Bots start small:** one drone type that holds one gun, one bot at a time, more slots with Shop Rank. Motor, Camera and Microchip from the scavenger drone (Z2a) are its parts. Its gun wears like yours. Mechs come after launch.
- **Bots support, you do most of the damage** (same rule as Merv), so shooting stays worth doing.
- **Special parts, not whole special guns:** a found receiver or barrel with one ability goes into a gun you build the rest of, one per gun. A found gun that beats your own would make machining pointless. Its plain stats sit below a well-cut part: you trade stats for the ability.

**Decided (Luke 2026-12-23):** raids and the first bot come **before the private alpha**.

**Open for Luke:** special parts only, or whole guns too? · what a bot loses when it goes down?

## 4. How each missing piece works
Numbers are starting values (*TBD*, tuned in the E5 playtest).

### 4a. Quality pays (chunk E1)
- Sell price and order pay = base × rarity: Common ×1 · Uncommon ×1.25 · Rare ×1.6 · Epic ×2.2 · Legendary ×3.
- An order pays its listed price for parts at the bar and the multiplier above it for parts over the bar.
- Only rolled rarities count (E1, 2026-11-13): a material has one fixed rarity (Round Stock is always Rare), so it sells at its listed price and is always exactly at an order's bar. An order's listed pay is split evenly across the parts it asks for, so one Legendary part in a batch of three lifts a third of the pay.
- A Scrapped Part costs you the stock. That is the only penalty.

### 4a2. Pawn pricing (R37c0, Luke 2026-12-21)
Research: [[AI & Game Workspace/AI Research & Training/Pawn Pricing Research (2026-12)]]. Pawn is the sell-anything shop; work orders stay the main income.
- **Offer = base × rarity (§4a) × 0.6 × demand.** 0.6 = Pawn pays about 60 % of what the same part earns on an order.
- **Demand per part type** (receiver, barrel, stock, grip, magazine, whole gun), **per player**, saved. Starts at 1.0; each sale of that type × 0.92 (−8 %), floor 0.6; climbs back to 1.0 in about **10 real minutes** (linear).
- **Wanted:** 2 NPC requests at a time, each one part type, sometimes a rarity bar (e.g. "Rare or better"), paying a bonus (e.g. +40 %) on top; rotate about every 20 min. A sale that fills one ignores demand's drop for that sale.
- **No haggling** (adds steps, not fun). The Pawn screen shows each type's demand as a simple arrow/bar and the Wanted cards on top.
- Numbers are first guesses; tune in a P chunk after playtests.

### 4b. Work orders (chunks E2–E3)
- **Repeatable orders generated from a data table**, next to the one-time story contracts. Same Chatter app, same deliver code, same `minRarity` field that already exists.
- **First two orders are fixed** (Luke 2026-12-22, Roadmap LP2b, built 2026-12-22): order 1 buys the rifle you just made (declinable) for 1500 Cells (TBD), alone on the board; order 2 asks for one Mk1 Receiver for 160 Cells + Red Dot Sight + Compensator, from Sable Ortiz, on top of the normal jobs. Both tracked by themselves, once per save; old saves past the tutorial get neither.
- Up to 3 open at a time (`maxActive` already is 3). Deliver or decline one → a new one arrives. **No timers** (locked: no machining timers).
- An order row: sender pool, item, count, quality bar by Shop Rank, base pay. Early orders ask for single parts (every machine stays useful); rifle orders pay the most.
- Built in E2 (2026-11-13, rules + data; Mail shows them in E3): the 3 slots are shared with the story contract, so 2 orders while a story contract is open and 3 after Act 1. Orders open after the tutorial, and a row is offered only if the player's placed machines, drawings and buyable inputs can make it (LP1, 2026-12-22). Pay is per item × count and always beats the Market. Decline is free; the row you just closed doesn't come straight back. Until Shop Rank (U2) the quality bar is fixed per row.
- ELI5: the story contracts are the lessons; work orders are the job you got after school.

### 4c. Rifle stats (chunk K1, used by D7b and F3)
Each part drives one or two stats, so players learn which machine to practise for which result. **This table must be locked before `AssemblyRules` (D7b) is written** — the old plan left it until F1, after the code that needs it.

| Part | Machine | Drives (locked K1, 2026-11-11; amounts tuned in playtests) |
|---|---|---|
| Barrel | Lathe | Accuracy (spread), surface finish → spread growth under sustained fire |
| Drilled receiver | Bench Mill + Drill Press | Reliability (wear rate, jams when Damaged) |
| Stock | FDM Printer | Stability (recoil) |
| Grip | FDM Printer | Handling (aim speed, sway) |
| Magazine | FDM Printer | Reload speed (quality); magazine size and look (which Print File; F1 2026-11-15). Never wears |
| Assembly | Assembly Bench | Puts the six parts together (no score since 2026-12-15); the parts set rarity and stats |

### 4d. Proof-firing (chunks F3–F8)
> **Changed (Luke 2026-12-15):** proof-firing is removed (RW4). Stats are fixed by the machined parts; the proving yard is a **firing range for testing a rifle, no reward for now** (Wave Defense & Test Range §6). Shop Rank comes from deliveries only. Assembly no longer scores (First Gun Spec, Assembly Bench rework).
- Shooting stays "anywhere you have ammo" (locked). The **proving yard** adds one thing: fire one magazine at the proof plate → a **proof score** is stamped on the rifle's stat card (a new step in the existing `ItemHistory`).
- A proofed rifle pays a bonus on rifle orders. So the fire step feeds the shop instead of ending in a number nobody uses.
- The score comes mostly from the rifle's stats (the build), a little from aim. A great machinist with average aim still gets a good stamp.

### 4e. Things to buy (chunks U1–U4)
- **Upgrade Chips sold in the Market, unlocked by Shop Rank — and found in wrecks and supply crates (§4g).** One slot per machine (locked) makes each a real choice. They make you better or faster, never play for you (same rule as the Trades perks). Starting list (*proposal*):

| Chip | Machine | Effect |
|---|---|---|
| Laser Guide | Bench Mill | Shows where the cutter will land a moment ahead |
| Steady Feed | Bench Mill | Clean-feed speed limit a little higher |
| Chatter Damper | Lathe | Wider jerk limit before chatter |
| Hint Lens | FDM Printer | Narrower hint bands on orientation and infill |
| Fault Sensor | FDM Printer | 8 s to catch a fault instead of 5 |
| Twin Crucible | E-Forge | Smelts two at once |
| Economiser | Generator | A tank lasts longer |

- **Harder Part Drawings** for the same part (a second receiver style with a higher stat ceiling) — the start of Luke's modular-parts idea (2026-10-23), as data rows.
- A second machine of a type; ammo. (The Fire-Control Module was retired 2026-12-16.)

### 4f. Shop Rank (chunk U2)
- One number, 1–10 at launch, earned from delivered work weighted by quality (and proof stamps). It unlocks order tiers, chips and drawings in the Market.
- It gives the planned "personal level" a job from day one.

### 4g. Scavenging: wrecks and supply crates (Luke 2026-11-11; chunks X1–X4)
- **Wreckage and supply crates sit randomly around the map.** Search one → a find: **Upgrade Chips**, **materials**, **parts**, sometimes Cells.
- This changes a locked rule (was: everything is bought, crates never hold materials). Buying stays the dependable way to stock up; scavenging is the lucky extra and the reason to leave the garage.
- Rules that keep it from breaking the loop (*proposal*, settled in X1):
  - Loot is rolled **by the server, per player** (your crate is yours; nobody can empty the map before you), with a refill timer.
  - **Materials** come in small amounts — a trip saves you a few Cells, it doesn't replace the Market.
  - **Found parts** are pre-made at a random rarity, mostly Common / Uncommon. Your own hands still make the best parts, so the machines stay the point.
  - **Chips:** every chip can be found; a few are **found-only** (never in the Market). U1 picks which, so chips are designed once.
  - No scanner needed at launch. Merv's scanner (after launch) later pings them.
- ELI5: the Market is the hardware store. The wrecks are the scrapyard — you never know what's in the pile, and sometimes it's the good stuff.

## 5. Luke's answers (2026-11-11)
**All six: yes.** Plus: chips, materials and parts can be found in wreckage and supply crates around the map (§4g).

| # | Question | Answer | Changes a locked decision? |
|---|---|---|---|
| 1 | Sell price and order pay scale with rarity (§4a)? | **Yes** | No — new rule |
| 2 | Repeatable work orders with quality bars, right after the first rifle (§4b)? | **Yes** | No — moves L3 earlier |
| 3 | Part → stat table as in §4c? | **Yes**, tune later | No — decides an open item |
| 4 | **Shop Rank** from deliveries (and proof stamps) replaces "personal level from shooting XP, just a number" (§4f)? | **Yes** — one number, two ways to earn it | **Yes** (Combat, 2026-10-22) — logged |
| 5 | Proof stamp from the proving yard that raises a rifle's order pay (§4d)? | **Yes** | No — adds to "shoot anywhere" |
| 6 | Chips sold in the Market by rank, with the starting list in §4e? | **Yes**, and chips are also found (§4g); U1 picks which 4–6 ship | No — chips "can't be sold *by players* in Phase 1" still holds |

Also Luke's call, flagged in the Roadmap rather than decided here: whether **drones + player health**, **opt-in PvP** and **a hotbar that holds every item** ship at launch or right after. They are locked for the launch game today; the Roadmap only moves them behind the "is the loop fun" gate so they can't delay it.

*Not proposed:* gas costing Cells. It fits "power is scarce", but a running cost can feel like a punishment to new players. Revisit after the E5 economy playtest if Cells still pile up.

## 6. Gate questions (ask real testers, not Claude)
1. **After the first rifle:** "Do you want to build a second one? Why?" If the answer isn't about making it *better* or getting *paid more*, the loop still isn't working.
2. **After proof-firing:** "Could you feel the difference between your good rifle and your bad one?"
3. **After 45 minutes, nobody helping:** "What were you saving up for?"

Related: [[AI & Game Workspace/Game Design/Roadmap]] · [[AI & Game Workspace/Game Design/First Gun Spec]] · [[AI & Game Workspace/Game Design/Game Direction]] · [[AI & Game Workspace/AI Instructions/Fable Design Brief]]
