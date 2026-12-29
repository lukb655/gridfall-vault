---
title: Core Loop
date: 2026-11-11
tags: [design, loop, economy]
aliases: [Gameplay loop, The Order Loop, Loop audit]
---

# Core Loop

**What the player does over and over, and why.** Written 2026-11-11 by Claude (Fable design pass, whole vault + game repo read) because Luke's playtesters say the loop is lacking. §1–2 are findings from the code. §3–4 are the loop this plan builds. **Luke answered all six questions in §5 with yes on 2026-11-11 and added scavenging (§4g)**, so §3–4 are the plan; only numbers and lines still marked *proposal* are open. Build order: [[AI & Game Workspace/Game Design/Roadmap]].

ELI5: right now the game is a great set of machine lessons with no job at the end. This page gives the player a job (orders), a reason to do it well (quality pays), and something to spend the pay on (upgrades), with shooting as the proof that the work was good.

## 0. The loop since 2026-12-27: make an original, copy it, sell it, grow
> [!important] On hold
> **The CNC is parked (Luke 2026-12-28), and he isn't sure it comes back.** Copies, the assembler, bulk selling and the assembly line below wait for his answer. Being tried now: find drawings out in the world and make what they unlock, [[AI & Game Workspace/Game Design/Exploration & Combat Prototype]] §15. Gathering metal, prices per metal and cut, and handmade originals still count.

**This section wins over everything below it.** Designed with Luke on 2026-12-27, because the game had a good crafting half and a good adventure half but no tycoon: everything in the shops together cost about 5,700 CELL$, about four rifle jobs. Built so far: the price rules (TY2), the first wreck (TY3) and the copy rules (TY5).

**The goal (Luke):** make the rifle that sells for the most money. The money builds a huge base. Story is a side thing you can skip.

```mermaid
flowchart LR
  G[Cut up wrecks<br/>rarer metal further out] --> O[Hand-make an ORIGINAL<br/>metal + skill + attachments = its price]
  O --> C[The CNC copies its parts<br/>uses more material]
  C --> A[Put the copies together<br/>by hand or in an assembler]
  A --> H[Haul the guns in your truck<br/>sell them]
  H --> B[Buy: torch, truck,<br/>machines, rooms]
  B --> G
```

**Why it keeps going:** a better original makes **every copy** worth more, so going back to the mill is the biggest raise you can give yourself.

**Decided by Luke (2026-12-27)**
- **You gather your own metal,** and rarer materials lie in different, harder areas. Brings back what was cut on 2026-10-17. Reason: it gives the mill steady work, because you can't just make a rifle any time you want.
- **You gather by cutting up old trains, machines and factories with a torch** and loading the pieces.
- **A good gun can be copied on the CNC and sold in bulk** with trucks and forklifts. **A copy sells for about half** of the original.
- **The first CNC comes after about an hour;** tuned once it works.
- **Selling the same rifle over and over lowers its price,** and you can follow that in the Terminal. New materials open up new guns.
- **You can get rich without shooting, but shooting makes it easier:** camps give attachments that make rifles worth more.
- **An assembly line** that puts the whole gun together (below).
- **Showing off:** a display wall in your shop, friends trying your gun, and a server board for the priciest gun sold.
- **Base building, gathering, the CNC, the missions and the factory boss all come before launch.**

- **One CNC copies any part you cut (Luke 2026-12-28):** a receiver, barrel, stock or grip. The original stays inside while it is copied, **and you can't use it until you take it out.** Selling it pays the big price once, and no new copies are made. *Replaces "only the receiver, every other part in its own machine" (2026-12-27).*
- **What raises a gun's price, in this order:** metal, then how well you cut it, then attachments.

**What a gun is worth (table OK'd by Luke 2026-12-27; the base of 1,000 is an example)**
Price = base x metal x cutting. Metal: x1, x2, x4 and so on. Cutting: x1 to x3, the rarity table the game already has.

| Metal | Sloppy | Perfect |
|---|---|---|
| Basic | 1,000 | 3,000 |
| Middle | 2,000 | 6,000 |
| Rare | 4,000 | 12,000 |

- **A perfect gun beats a sloppy one that is one metal better, never two.** So skill always counts, and rare metal is still worth 4 times as much for the same cutting.
- **More than three metals (Luke).** Each is worth twice the one before it, so the rule above holds for any number. *Proposal:* three first, six at launch (x1 to x32).
- **The receiver marks the gun (Luke):** once it's cut it can't be cut again, and its score is set.

**The price of a style (Luke 2026-12-27)**
- Every crate you sell lowers that style's price by **10 %, down to 10 %,** where it stops. Spam one gun and you have to make a new one.
- **10 minutes after your last sale it starts to come back, 33 % an hour,** up to 100 %.
- What that does: 10 crates in a row pay like 5.5 crates, and from the bottom it takes just under 3 hours to be full again. One crate about every 28 minutes never drops the price at all. So one CNC can live off one gun, and **every extra CNC wants its own original** (TY8 sets the CNC's speed with this in mind).
- **A style is a receiver blueprint in one metal (Luke).** A fresh cut of the same one gets a new score, not a new price.
- **Prices also come back while you're offline (Luke).**
- **The same rule counts for every part,** each with its own percentage (see the assembly line).
- Replaces the 8 % per gun of §4a2 for guns.

**One machine, one job (Luke 2026-12-28; wins over the rest of this section)**
- **The CNC only makes finished gun parts.** Put in a receiver, stock, grip or barrel you cut, press **Cut** on its screen (the HMI), and it keeps copying as long as there is material in its **feed container**.
- **It never makes a gun.** Its parts go into an **assembler**, or you build them into a gun by hand on the Bench.
- **Every other job is its own machine:** assembling, painting, crating and more.
- **You can stop the chain anywhere** and do the next step yourself. Automation is only forced on the cheap copies; your best guns stay handmade.

*What follows from it (Claude, proposal)*
- A copy is a **real part you can hold**, marked as a copy. It pays half, on any gun you put it on, and can never be an original itself.
- **Material fits the part:** Metal Billet for a receiver, Round Stock for a barrel, Polymer Block for a stock or grip (walnut for a wooden one), the same as cutting it by hand.
- **The magazine** is the one part no CNC makes. You buy it, and the assembler gets it as a supply.
- **One CNC does one part at a time,** so a whole gun takes four turns, or more CNCs. That is the reason to buy a second one. TY8 sets the speed so ten guns don't take 40 minutes.
- **The assembler should be the first machine after the CNC,** before paint: ten guns by hand is 50 parts to snap on, and that gets old fast.

**How material and parts move: tubes, plus a belt for guns (Luke 2026-12-28)**
- **Clear tubes overhead** carry the small things: material and parts.
- **One straight belt** carries whole guns, from the assembler past paint to the crating machine.
- *How it works (proposal):* every machine has one **IN container** and one **OUT container** that you can always fill and empty by hand. A tube or the belt only links an OUT to an IN, with the same rules behind both. You drag a tube from machine to machine like the power cables. By hand comes first, so the CNC and the assembler don't wait for tubes.

What we compared:

| | Good | Bad |
|---|---|---|
| **Clear tubes overhead** | Drag one from OUT to IN, like the power cables; takes no floor; goes through walls and rooms; light on phones | A whole gun doesn't fit |
| **Belts on the floor** | You see your guns ride by, the most "factory" look | Fill a small garage, corners and crossings are a puzzle, heavier on phones |
| **Only by hand** | Nothing to build | Gets old after a few crates |

ELI5: tubes are the straws that feed the machines, the belt is the catwalk your finished guns ride on.

**The assembly line (Luke 2026-12-27)**
The CNC is the start of a line. After the assembler the gun travels on, and every machine adds one thing: optic, muzzle, paint. It takes room, work and supplies to set up; once it runs, your job is to **make the best possible cuts** and keep changing what you build.
- **Machines that fit something need supplies:** the optic machine wants crates of optics. **Buy them wholesale at the Black Market, or find them in camps and around the map.**
- **A rare paint you find goes in the paint booth,** and the whole line gets it. *Read as:* a paint you own never runs out.
- **Collecting is a main goal of the game:** lots and lots of paints, and a huge number of attachments and materials.
- **Every part has its own value and its own demand.** Sell too many 4x scopes and scopes get cheap, whatever gun they're on. So you can't stock up on one attachment or keep selling one paint.
- Replaces Claude's idea that copies stay plain.

*How it works (proposal)*
- **Each machine does one job:** the CNC copies parts **you** cut by hand, so the Mill, the Lathe and every cut keep their use. The assembler puts parts together. *Fit* machines (optic, muzzle, underbarrel, paint) put on what you supply. The crater packs.
- **The line can stop anywhere,** and you do the rest by hand. Loose parts are not sold by the crate: they have to become a gun first (Luke 2026-12-28).
- **Price = receiver value x (receiver's demand + each part's bonus x that part's demand).** A part's bonus is a share of the receiver's value, so a great scope is worth more on a great gun, and cutting always counts. Example bonuses: 4x scope 0.5, suppressor 0.4, rare paint 2.0.

| Luke's example (one gun, all perfect cuts) | Price |
|---|---|
| Iron Mk1 + 4x + suppressor + purple rain, all fresh | 11,700 |
| The same, everything sold down to 10 % | 1,170 |
| Titanium Mk2, fresh, with those same worn-out parts | 15,480 |
| Titanium Mk2 with fresh parts | 46,800 |

- **Checked with a small simulation:** 12 crates, one every 10 minutes. The same gun each time pays 1.33 million, three receivers with the same parts 1.71, three completely different builds 2.64. One crate every 30 minutes never drops anything.
- **Wholesale has a real price,** so putting scopes on when scopes are down can lose you money.
- **More kinds of parts are needed:** 4 optics, 3 muzzles, 6 underbarrel parts and 14 paints exist today, and really only one gun: both receiver drawings make the same Mk1 receiver.
- **The line only runs while you're in the game (Luke).**

**First prices (Claude, TBD, tuned in TY8)**

| | CELL$ | Why |
|---|---|---|
| Basic torch | free, with the truck | Nobody can get stuck |
| CNC | 3,000 | Together about 4,000. Jobs pay up to about 6,000 an hour (the pace Shop Rank is built on), and gun 1 pays 1,500, so this lands around an hour in |
| E-Forge | 1,000 | |
| A plain Common receiver | 400, copies 200 | A whole Common gun is 1,000, as in the table |

*Older sum, from before 2026-12-28:* a crate of 10 copied receivers with a Rare cut pays 3,200. Receivers alone aren't sold any more; a crate of 10 whole Common copies pays about 5,000 fresh, minus the magazines. TY8 does the sums again.

**Built in TY2 (2026-12-27):** `ValueRules` and `Data/ValueConfig`. Parts you cut count with their **own** cut, so a sloppy barrel lowers the price even on a perfect receiver; parts you fit are a share of the receiver's value. Attachments count more at higher rarity. Even plain paints add a little (10 %), so the first paint booth is useful. Nothing sells with it until crates do (TY7); Pawn keeps today's prices.

**Built in TY5 and TY5b (2026-12-28):** `CopyRules` and `Data/CopyConfig`.
- Only a part you cut by hand can be the original (Mill, or Lathe for a barrel). Printed, bought and starter parts can't, and a copy never can.
- One copy takes what cutting it by hand takes, and 60 seconds. The feed container and the out container hold 20 each. *Claude's first numbers, tuned in TY8.*
- **Cut** is a switch. Out of material or out of room, it waits and goes on by itself. Taking the original out switches it off.
- The out container can hold copies of several originals, so you can swap without emptying it. You can't remove the machine while something is inside.
- **Where copies count (Claude's call, *proposal*):** Pawn pays half for each copied part, also inside a gun. **Jobs and orders refuse copies** and guns with a copied part, or the CNC would do your jobs for full pay. Copies give no Shop Rank points.

**Cutting up a wreck (built in TY3, 2026-12-27)**
- **Luke:** not too challenging, with Oaklands and Lumber Tycoon in mind, and something cool. So the skill stays at the mill; here it's about choosing what to cut.
- *How it works (Claude, tuned after Luke plays it):* **cut anywhere.** Empty hands, point at a beam or sheet, press once, and a glowing cut burns across it in 0.5 to 2 seconds. No timing, no aiming skill.
- **What nothing holds any more falls.** Cut the six posts above the walls and the whole roof slides off and bursts into beams and sheets.
- **You choose the length.** The tag shows the metal on each side of the cut. The longest piece you can lift is worth 3, one full slot in the backpack. Longer pieces are worth more and need the truck (TY4).
- Beams give Metal Billets, sheets give Scrap Metal. A whole car: 59 billets and 84 scrap in about 70 cuts, worth about 876 CELL$ at Pawn, so it's no way round making guns.
- What you cut off is yours until you leave. The car stands whole again 10 minutes after the last cut, once nobody is near.
- **Small scrap first, big wrecks later** (Luke 2026-12-27, after playing it): one wreck gave a new player way too much. New players cut barrels, road signs, thin metal and other small things lying around at random; rail cars and the like come later, as metal for the automation.
- *Built (TY3b, numbers are Claude's first guess):* 30 small finds by the roads, 12 of them near the garages, 2 to 6 metal each. Barrels, signs and sheets give Scrap Metal; now and then a girder (Metal Billets) or an old axle (Round Stock). The rail car says "Needs a bigger torch".
- The torch needs no slot yet: everyone has it. Buying and upgrading torches comes with TY10; "Too thick for this torch" already shows on the underframe.

**Claude's answers to what was open (*proposals*)**
- **The original** is a part you cut by hand: receiver, barrel, stock or grip. You can take it out at any time; finished copies stay. The CNC has a window, so people still see your best part while it works. *Side effect we want:* you need a second gun to go out with.
- **Guns are sold in crates of 10,** packed by hand first and by a crating machine later. *(Until 2026-12-28 the CNC filled the crate itself.)*
- **One refining step, and never in front of a handmade gun.** Clean pieces go straight to the machines: an axle is round stock, an engine block is a billet, a barn beam is wood, a dashboard is polymer. Everything else is **mixed scrap**. The **E-Forge** comes back only for that: tip in a load, walk away, and bars for the CNC come out. It was cut before because you had to wait for it before gun 1; now you never do.
- **Kessler Supply sells no gun metal** (Luke leans this way too). It sells torches, machines, storage and rooms, and it **buys your crates at the dock**. Nobody can get stuck, because cutting wrecks is free. Packs of 3 stay the size in your backpack; bundles of 10 and pallets of 20 become what you **haul**, not what you buy. Checked in the playtest of Step 1.
- **Home raids stay as they are** until there are copies to steal (Luke isn't sure about removing them). Then he plays one and decides: keep, optional or gone. *Proposal for then:* they only come when you have finished crates standing around, and never take more than one crate.
- **Two extra ways to show off:** the top guns of the server stand in **Kessler Supply's showroom**, where you can look at them and see who made them; and **the Daily Cut**: everyone gets the same drawing, and the board shows who cut it best. The Daily Cut shows machining skill itself, which nothing else does.

**From a fresh start to money (*proposal*, times tuned later)**

| | You do | You get |
|---|---|---|
| 1 | Pick a garage, take the supplies out of the crate (metal for gun 1 is in it) | |
| 2 | Cut the receiver, turn the barrel, put gun 1 together, shoot it | You fired a gun before you ever gathered |
| 3 | Sell it | Money, the free grey truck and a basic torch |
| 4 | Drive to a wreck close by, cut it up, load the truck | Metal for gun 2 and a pile of scrap |
| 5 | Make gun 2, better than the first | **Your first original** |
| 6 | A few jobs, sales or a camp | Enough for the CNC and the E-Forge, about an hour in |
| 7 | Scrap in the forge, bars in the CNC, build the copies into guns, crate on the truck, sell | **Money from copies: the snowball starts** |
| 8 | First machine behind the CNC, better torch, first new room | Every crate worth more, rarer metal |

ELI5: you're the inventor and the CNC is your factory. You make one great gun by hand, the factory copies it for money, and the money helps you invent a better one.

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
| **The shop** | a session | Spend Cells on things that change how your hands work (chips, harder drawings, prints for drones and turrets); scavenge wrecks and crates for the ones money can't buy; rank up; better orders appear | Higher bars become reachable → better pay → next upgrade | Missing: sinks, rank |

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

## 3b. Core loop v2 — guns get a job (DS1, designed with Luke 2026-12-23)
**The loop:** make a gun → take it into a fight → win loot → build a better gun → go further (bots after launch, Luke 2026-12-25). Work orders stay the steady income beside it. Nothing here is built yet.

| Fight | When | Main reward | If you lose |
|---|---|---|---|
| **Work orders** (no fight) | Right after gun 1 | Cells | — |
| **Home raids** (drones and human raiders together, Luke 2026-12-24) | From the tutorial, after gun 2 (Luke 2026-12-27); harder with Shop Rank and story | **Attachments** and some CELL$ (2026-12-25; was bot parts) | Raiders can carry off **Rubies** from your safe (§3c); things on the floor and in open crates (2026-12-25); hit machines go offline and you fix them by hand for free. A thief who gets away takes it to a raider camp and you go get it back (§3c) |
| **Normal areas** | Phase Z | Small drops, as the scavenger drone today | Respawn at your garage with everything |
| **Red death areas** (the really hard ones) | Phase Z | **Special parts** | **You drop everything you carry, guns too**, and get one run to fetch it |

**Locked by Luke (2026-12-23)**
- **First raid:** small and scripted, in the tutorial after you build gun 2 and **before** the faction pick (Luke 2026-12-27; was: after a faction's first job). [[AI & Game Workspace/Game Design/UI & Screens]] § 4c.
- **Red death areas:** a **red vignette** (like Destiny) warns you that you're in one. Go down there and everything you carry drops where you fell. You get **one try to fetch it**: go down again first, or run out of time, and it's gone. Everywhere else you keep everything.
- **Special finds are parts only, never whole guns:** a precut part with an ability, one per gun; you make the rest. Players can't copy them.
- **Bots are built by hand, from a print you buy at the Printshop** (print added by Luke 2026-12-24)**:** cut the frame on the Mill, add a Motor, Camera and Microchip from drones, put it together at the Bench, give it a gun you made.
- **Each bot either guards the garage or follows you.** Mechs and bigger bots are part of the plan too.
- **A knocked-out bot is never deleted:** it goes home broken, needs a part or some Cells to fix, and its gun takes extra wear.
- **Raids come before launch; bots come after it** (Luke 2026-12-25; was: raids and the first bot before the alpha).

*Proposals (Claude, not decided):*
- One bot at first, more slots with Shop Rank; mechs after launch (DS9).
- Bots support and you do most of the damage, as with Merv (DS9).
- A special part's plain stats sit below a well-cut part: you trade stats for the ability.

**Left for later sessions**
- DS3 is done: red areas, the boss, fetching your things and special parts are in [[AI & Game Workspace/Game Design/Wave Defense & Test Range]] § Red death areas.
- DS9: does a bot that follows you into a red area drop its gun there too?

ELI5: guns now have a use. Raids come to you and give robot parts. Red areas are the scary places with the best parts, and the screen turns red so you know you can lose what you carry.

## 3c. Rubies, the safe, wiring and faction places (designed with Luke 2026-12-23)
Nothing here is built yet.

**⏸ Rubies and the safe are parked (Luke 2026-12-27).** Nothing below about them gets built until he picks them up again; the first home raid is designed without them.

**Rubies — locked by Luke**
- A **rare second currency**, not used often but very important: **finding and protecting Rubies is the main goal.** Raiders want them to make more of their AI.
- **They live in your safe.** Raiders also take **things on the ground and from open crates** (Luke 2026-12-25; was: Rubies are the only thing they steal). CELL$ stay as they are: no pocket limit, never stolen. (The 5,000 limit idea is dropped.)
- **Chase the thief:** each raider takes **one thing only**, a Ruby or an item, and carries it off, glowing. Take the raider down and you get it back.
- **The safe takes raiders a while to break into** (Luke 2026-12-25), so you have time to stop them.
- **If the thief gets away (Luke 2026-12-25):** your map marks the raider camp they took it to. Drive out, clear the camp, take it back. **Materials and small stuff can be gone for good; guns and parts can always be found again.**
- **Carry it home:** a Ruby you find is only safe once it's in the safe. In a red death area it drops with everything else, with one try to fetch it. In normal areas you keep it.
- **They pay for the big things (Luke 2026-12-25), together with CELL$:** the top vest (4 hotbar slots), rare metal for a receiver, barrel or armor plate, and one-off receiver drawings. Some cost one Ruby, others several. The scatter gun, pistol and long-range rifle stay on CELL$ and rank. CELL$ alone pay for everyday things. (Automation and mechs join after launch.)
- **Losing a raid costs Rubies, not CELL$.** You fix hit machines by hand for free. (Replaces the CELL$ repair cost decided earlier the same day.)

**Wiring — locked by Luke**
- **The full system comes after launch** (Luke 2026-12-25; was before the private alpha): cables, switches, sensors and logic.
- **It runs turrets and alarms** (sensors spot raiders, then turrets, lights and sirens switch on) **and machines** (start and stop by signal).
- Not chosen for now: wired doors and room lights, and arms that move items. *(Tubes and a gun belt were chosen on 2026-12-28, §0.)*

**Faction places — wanted by Luke, details in DS5 and DS7:** each faction has a real place on the map with small stores for attachments and other things.

*Proposals (Claude, not decided):*
- **Story:** Rubies are red crystals MERIDIAN stores robot minds in.
- **Your first Ruby comes from your first faction job,** just before the first raid, so the raiders have something to come for (2026-12-25). *Since 2026-12-27 the first raid comes before any faction, so they come for your new gun and loose things, and nothing is lost for good. That job still pays a Ruby, and so does your first camp.*
- **A closed crate is safe, and so are sealed delivery boxes.** Merv's warning is your time to tidy up.
- **Raids only start while you're home,** so exploring is never punished.
- **When a camp packs up** before you get there (about 30 minutes of play), materials and Rubies are lost, and guns, gun parts, armor and attachments move on to the next camp with a new marker.
- **The very first raider camp you clear always pays Rubies, whatever its danger; after that, camps drop them at random (Luke 2026-12-27).** **Faction mission 1 pays a Ruby too,** so whichever you do first gives you your first one. Not a Lucky Bullet, which stays a rare find. *Open:* how many, and the chance after the first. *Proposal (Claude):* one Ruby the first time, then a small chance that grows with danger. The safe has to exist first.
- **Where Rubies come from:** raider camps (above), red death areas, big raids and faction story steps. Never sold for Robux or CELL$ (DS6).
- **Build the wiring in steps, each playable alone:** (1) cables and power, (2) sensors, turrets and alarms, (3) switches and logic, (4) machines.
- **Machines by signal only fits self-running ones**, because the Mill and Lathe are cut by hand. So the **CNC comes back with wiring, after launch** (Luke 2026-12-25).
- **Turrets work like the drones (Luke 2026-12-24: "maybe"):** buy the print at the Printshop, make the parts, put it together. Not sold at Kessler Supply.
- **A turret holds a gun you made**, like a bot that can't walk, and could be built before the walking bot (DS9, DS10).
- **Faction stores** sell that faction's own attachments, so the factions could be the made-up companies of CO1.

ELI5: Rubies are your treasure. You find them in scary places, carry them home and lock them up. Raiders break in to steal them, and your guns stop them.

## 3d. Playing with friends (Luke 2026-12-25) — not built yet
**At launch: a crew of up to 4.**

| | |
|---|---|
| **Crew** | Invite someone, see each other on the map and through walls |
| **Raids** | Your crew gets the warning too and can come and defend your garage |
| **Camps, missions, boss** | Done together, with more enemies for bigger crews |
| **Loot** | Everyone gets their own drop |
| **Driving** | Friends ride in your truck |
| **Try my gun** | Hand a friend your gun to shoot. It stays yours and comes back when they're done |

- **"Try my gun" leads the marketing** (Luke).
- **No trading at launch.** Maybe later.
- **PvP comes after launch,** still only for players who both switch it on.
- *Proposals (Claude):* a lent gun can't be sold, stored, taken apart or lost, and comes back if either player leaves. Its wear counts as normal.

ELI5: team up, defend each other's shops and try each other's guns.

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
- Ammo. **No second manual machine of a type** (Luke 2026-12-24: no point), so the Generator, E-Forge and Bench Mill are off sale. (The Fire-Control Module was retired 2026-12-16.)

### 4e2. Where the shops are (Luke 2026-12-24)
**Decided by Luke:** every shop starts as a Terminal app. Only super important places become physical, like the metal supplier. **Changed 2026-12-27 (Luke): storage is sold at Kessler Supply** (the metal supplier's name), so the hardware store app is no longer needed. What you buy at the Black Market arrives in a box at your door: §4e3.

| Shop | Where | Sells |
|---|---|---|
| Black Market | Terminal | Ammo, magazines, paints, a few basic attachments (Luke 2026-12-25) |
| Printshop | Terminal | Prints for **drones** and **turrets**, upgrade chips, the Edge Tool, **truck upgrades** (Luke 2026-12-26) and the drive shaft's print (Luke 2026-12-27). No machines you already have, no drawings you already own |
| ~~Hardware store~~ | *Dropped 2026-12-27* | Storage moved to Kessler Supply (Luke). *Claude's reading:* Electrical and Automation go there too, after launch |
| Pawn | Terminal | Buys your parts and guns |
| **Kessler Supply** (was metal supplier) | **Physical**, map centre | Torches, machines, storage and rooms; **buys your crates of copies.** *Proposal:* no gun metal (§0). The Materials tab stays until gathering works. [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]] § Kessler Supply |
| Vehicle app (new) | Terminal | Pick a vehicle, call it to your garage, paint it, see its upgrades (Luke 2026-12-26) |
| Vehicle supplier | **Physical**, south-west of the rail depot | New vehicles (Luke 2026-12-26) |
| Faction places | **Physical**, one each | Story, jobs and that faction's own attachments |

**Attachments are mostly found, not bought (Luke 2026-12-25).** It gives players a reason to go out.
- **The shop keeps a few Common basics:** one sight, one muzzle, one grip.
- **Each place has its own known list,** so players can go looking for something.
- **Spare ones are still worth something:** another gun, or Pawn.
- **Switch the shop over only when the first raider camp is in.** Today nothing in the world drops an attachment.

| Where | What you find (rarities TBD) |
|---|---|
| Black Market | Common basics, paint, ammo, magazines |
| Your faction | Your first two, then its own special ones at its store |
| Wrecks | Common to Uncommon: grips and lights |
| Raider camps and home raids | Uncommon to Rare: muzzles and sights |
| Factory boss | Epic to Legendary, any type |

*Proposals (Claude, not decided):*
- **The rule:** a shop is physical only if going there is part of the fun: you haul something home, drive something away, or meet someone.
- **Electrical** and **Automation** come after launch with wiring (Luke 2026-12-25), so the tabs stay hidden until then.
- **A print is bought once and kept**, like a drawing: you can build the same drone or turret again without paying for the print.

ELI5: small things come from the computer. You only drive somewhere when the trip itself is worth it.

### 4e3. Deliveries: boxes at your door (Luke 2026-12-24)
Reference: Luke's Build an AI unboxing clip (seconds 2-10). "A feature I absolutely loved."

**Wanted by Luke**
- **Everything from the Black Market comes in a box** (storage and materials are hauled from Kessler Supply since 2026-12-27) to your door, ammo and magazines too. You carry it in, open it, pull the things out by hand, break the box down and throw it away.
- A **drone drops the box** in front of the garage door.
- **Instant ammo = an ammo box.** You buy one, set it on the floor and draw rounds out of it. It holds a set amount; when it's empty it disappears.
- **The Printshop stays digital.**

**What the clip shows (why it feels good)**
- An empty box offers two things: **Flatten** or **Pick up**, and with more than one a single hold **flattens them all**.
- It folds flat in under half a second. All the flat boxes are picked up **as one stack**, in your hand, and turn see-through while they block your view.
- A **blue recycling bin by the door** under a RECYCLING sign: aim, one press, gone. Two boxes took about 7 seconds. Boxes carry a shop name and printed arrows.

*Built 2026-12-24 (DL1-DL3, DL5) from Claude's proposals; all numbers TBD until Luke has played it:*
- **Ammo box:** 200 rounds for 180 CELL$ (a 20-pack is 20). One press fills your gun's magazine (no gun in hand: 20 rounds to the backpack), a hold tops the backpack up to 100. The number left shows on the can. Saved with the garage, only on your own floor, as many out as you like (Luke 2026-12-28). The 20-pack stays, for a new player's first magazine.
- **One order = one box**, so three attachments are one box, not three. Bigger orders get a bigger box.
- **One cart for everything:** every item says ADD TO CART, one CHECKOUT sends the drone. No second kind of buying to learn. Metal ships too, until the metal supplier exists.
- **The drone** has its own friendly look (blue lights, a beep), so nobody mistakes it for a raider drone, and can't be shot. It arrives about 10 seconds after checkout.
- **Nothing can be lost:** a paid order is saved until every item is out. Leave the game and the box is back at your door. Backpack full: the item stays in the box. Only you can open yours.
- **Never a chore:** opening takes seconds, one hold takes everything out, one hold flattens every empty box nearby, and empty boxes never block anything. The recycling bin stands **outside, beside the garage door** (no floor space used) and pays 1 CELL$ per box; it could take Scrapped Parts later.
- **The first box is in the tutorial:** the magazine and rounds for gun 1 arrive together in one box, so buying your first magazine teaches unpacking. That drone comes in about 5 seconds.
- **Factions use the same boxes:** the package from the faction you pick (Luke 2026-12-24) arrives this way, with its logo on the side.

ELI5: you order online, a drone drops the parcel, and you get to unpack it.

### 4f. Shop Rank (chunk U2; ladder redesigned with Luke 2026-12-25, was 10 ranks in 8 hours, DS4)
**Locked by Luke**
- **One number, 1–20**, saved per slot. About **20 hours** from rank 1 to 20 for a normal player.
- **Everything you do earns rank:** jobs, raider camps, home raids, the boss, and making something great for the first time. (Was: almost only delivered jobs.)
- **Rank opens, money buys:** a rank puts new things in the shop. CELL$ buy the normal ones, Rubies plus CELL$ buy the few big ones.
- **More space between new pieces:** a big new thing about every second rank, a small reward in between.

**Built 2026-12-27 (U2), Claude's numbers, TBD:**
- 12,000 points from rank 1 to 20: gaps of 240 growing to 1,200, about 600 points an hour.
- A job pays a tenth of its CELL$ as points, 20 to 150.
- A camp pays 40 / 70 / 120 for LOW / MEDIUM / HIGH.
- The first Rare / Epic / Legendary of each item pays 40 / 80 / 160, a rifle double.
- Old saves got 40 per job already done.
- The Edge Tool keeps its own gate (gun 1 sold).
- Not built: repeating the same thing paying less (still a proposal, wait for a playtest); points from home raids and the boss come with them; drones give none.

| Rank | Big new thing | Rank | Small reward |
|---|---|---|---|
| 1 *(you sell gun 1)* | **Edge Tool**, so gun 2 is the first fancy one | 2 | New paint colours |
| 3 | **Barrel length slider** | 4 | Laser Guide chip |
| 5 | **Long-range rifle + Heavy rounds** | 6 | Better-paying jobs |
| 7 | **3-slot vest** | 8 | Steady Feed chip |
| 9 | **Pistol** | 10 | Chatter Damper chip, harder jobs |
| 11 | **Scatter gun** | 12 | New wood and grip looks |
| 13 | **New receiver shapes** | 14 | Rough-Cut chip |
| 15 | **Rare metal** (CELL$ + Rubies) | 16 | Top-paying jobs |
| 18 | **4-slot vest** (CELL$ + Rubies) | 17, 19 | Rare paints |
| 20 | **One-off receivers** (CELL$ + Rubies) | | |

*Luke said yes to 20 ranks with this table on 2026-12-25; swapping single rows stays easy until Shop Rank is built.*

- **Shop Rank unlocks the factory (Luke 2026-12-26; was: open to everyone, with a sign).** Its **outer yard is open to everyone from the start:** only drones and robots, and maybe a few common crates. *Proposal:* the factory opens at **rank 7**, together with the 3-slot vest (the sign said about 11 before). Details: [[AI & Game Workspace/Game Design/Wave Defense & Test Range]] § Red death areas.
- **Raids get harder with rank, and every step also gives better raid loot.** The game says so when you rank up.
- **Skill trees wait until after launch.**

**Upgrade chips, one per machine, so you choose.** They are hidden today, and the only one in the code is for the parked E-Forge.

| Chip | Machine | What it does |
|---|---|---|
| Laser Guide | Mill | Shows where the cutter is about to go |
| Steady Feed | Mill | Cut faster and still get a clean wall |
| Chatter Damper | Lathe | Forgives shaky hands: fewer dark rings |
| Rough-Cut *(new, Claude)* | Mill | The machine clears the boring middle, you cut the outline |

*Proposals (Claude, not decided, numbers TBD)*
- **Repeating the same thing pays less rank each time,** so mixing activities is the fastest way up.
- **The first three ranks come within the first hour,** then the gaps grow to about two hours near the top.
- **Jobs by rank (built 2026-12-27):** easy jobs stay for everyone; the extra rows ask Uncommon from rank 6, Rare from 10, Epic from 16. One easy job always stays on the board, so nobody gets stuck.
- **Raids stay small before about rank 7** (the 3-slot vest).
- **The Edge Tool already opens this way in the game** (500 CELL$, 2026-12-24): once gun 1's buyer has it, or you turn the buyer down, or the gun went to Pawn. It becomes the rank 1 unlock when Shop Rank is built; anyone who owns it keeps it.
- **Old saves** get rank points for the jobs they already delivered. What things cost is DS6.

ELI5: whatever you enjoy doing levels you up, with a big prize every couple of steps and a small treat in between.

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
