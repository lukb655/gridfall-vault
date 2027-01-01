---
title: Rework Plan
date: 2026-12-18
tags: [plan, rework]
---
# Rework Plan — make it playable

Luke (2026-12-18): the game is "severely unplayable", too complex, old-looking, and the tutorial gets skipped. Goal: **super simple to play, lots of content, modern look and feel.** Keep machining (it's the fun part) and cut everything around it. One game, not two.

Research behind this: [[AI & Game Workspace/AI Research & Training/Rework Research — Gun Feel, Building, UI (2026-12)]]. Roadmap: Phase R.

## Chat 1 — the build path (locked, Luke 2026-12-18)
1. **Three stations to a first gun: Mill → Lathe → Bench.**
   - **Mill** cuts the receiver, stock and grip. **Drilling is part of the receiver drawing** (the mill's output is the finished, drilled receiver). The Drill Press leaves the first-gun path.
   - **Lathe** turns the barrel.
   - **Bench** assembles, fits attachments and paints.
   - **Raw blanks are bought ready to cut** (Metal Billet, Round Stock, Polymer / Hardwood). No smelting needed.
2. **Machines leaving the path become later shop upgrades:** Generator / power, E-Forge (cheaper blanks from scrap), FDM Printer (print your own magazines / attachments), upgrade chips (machine perks), Drill Press. Built code is kept and returns as shop expansion.
3. **Starter parts:** a new player gets a ready-made stock, grip and magazine. **The first own gun needs only a cut receiver + a turned barrel (~5 min).** Cutting your own stock and grip is the next goal.
4. **Pre-placed machines:** a new player's garage already has the Mill, Lathe and Bench. Buying and placing machines comes back with shop expansion.

**Follow-ups (Luke 2026-12-18):**
5. **The Terminal stays a station** you walk to for buying (Market, blanks, attachments). Its screens get reworked to be easier to use and find things (chat 4, UI).
6. **Power stays and is part of the opening:** the garage has **solar panels on the roof**, broken at the start. One of the first things a player does is **fix them** to get a little power for the machines.
   - ~~Order: fix solar first, break again after the first gun~~ — **changed in chat 5:** one fix only, after the first receiver (see chat 5).
   - **Fixing is a short hands-on minigame** (20–40 s on the roof: swap a cracked panel, reconnect wires) with good sounds, the same feel as the cleaning idea. No purchase needed.
   - The Generator stays a later upgrade for more power.

## Chat 2 — gun feel (locked, Luke 2026-12-18)
1. **First person always**: walking, in the shop and in fights. Third person is gone for the local player; others still see your body and third-person gun. Machines keep their own close-up camera views.
2. **Realism "in between"**: **one-press animated reload** (replaces the staged mag out → in → bolt), **jams only on worn guns**, **keep Siege-style lean**, keep flying bullets with drop, AUTO / SEMI switch stays. Not a sim, better than plain Roblox.
3. **Arms**: fixed shop gloves, **flat grey gloves and sleeves** (was sleeves tinted to the shirt colour; changed 2027-01-01, FIX3).
4. **Feel features (all four in):**
   - **Bob, sway and tilt**: bob when walking / running (stronger running, none standing), sway on turning, slight tilt on strafing. Springs, scaled by deltaTime.
   - **Punchy recoil + sounds**: camera kick plus a separate gun kick with recovery to centre (fixed base pattern + a little randomness), layered shot sounds, shell casings, a hit tick.
   - **Inspect + idle**: an inspect key turns the gun to show off your custom parts; small idle fidgets.
   - **Movement**: gun-down sprint, a short slide, crouch.
5. Tech direction (research §3): a viewmodel (arms + gun copy) under the camera, aim-down-sights as a fast lerp between idle and aim offsets (~0.15–0.25 s), wall-clip fix by sliding the viewmodel back, server keeps ammo, damage and fire rate. Gun stats (recoil, handling, sway, aim time, weight) keep driving the numbers.

## Chat 3 — attachments (locked, Luke 2026-12-18)
1. **Made parts stay made:** receiver, barrel, stock and grip are cut on the machines (the hook). Attachments are the second layer.
2. **Slots on every gun:** **Optic** (top of the receiver), **Muzzle**, **Magazine** (Mk1 / Fast / Extended), **Paint / finish** (free cosmetic), plus **rail spots** from the handguard.
3. **One Bottom rail spot (Luke change, 2026-12-18):** no handguard part for now. Every gun has a **Bottom** spot for grips, bipod, laser or flashlight. **Side spots** (side lights, canted optics…) come later as upgrades or unlocks. The earlier handguard / rail-type idea is parked.
4. **Stats: tiers with trade-offs.** Every attachment has a plus and a minus; its rarity tier (Common → Legendary) makes the plus bigger, but the minus stays. No single best build.
5. **Sources:** **bought at the Terminal** (unlocked by Shop Rank), **made yourself** (the Printer upgrade prints some, e.g. muzzles and grips), **raid drops / crates** (rare and found-only ones; tradable).
6. **Fitting: any fits any.** If the gun has the slot, the attachment fits. No mount sizes.
7. **First Bottom set:** **grips** (vertical, angled, stubby: recoil control vs handling), **laser** (hip-fire spread down), **flashlight** (lights dark raids), **bipod** (big recoil cut when crouched, slower handling). Side spots and canted sights later.
8. Data shape (proposal for the build chunk): one row per attachment — id, slot, tier, stat plus / minus, weight, model id, price, unlock rank, sources.

## Chat 4 — UI look, Mill picker, weapon classes (locked, Luke 2026-12-18)
1. **Look: clean dark + one accent** (replaces A+ "Stencil Plate"): dark translucent panels, **soft rounded corners** (UICorner allowed), white text, **safety orange** accent for actions and highlights, **Montserrat** everywhere (one family; weights for hierarchy). Round Xbox-style controller glyphs stay (`ControlTip`). Calm motion: every state change tweens (0.1–0.2 s), hover / press sounds, reward pops.
2. **Mill picker = Format → Part → Material**: first pick the weapon format (Rifle now; Handgun, SMG, Long rifle, Shotgun later), then the part (Receiver, Grip, Stock), then the material from what you own (Metal Billet, Polymer Block, Hardwood Blank…). **Big centred cards** (3–5, icon or 3D preview), a **step bar** on top (FORMAT › PART › MATERIAL), locked cards greyed with the reason, **one big START** at the end. The Lathe uses the same picker (Format → Barrel → Material).
3. **Weapon classes are data:** each class has its own part list (a handgun has no stock; a shotgun has a smoothbore barrel), its own drawings per part on the Mill and Lathe, and its own base stats. New classes add rows and drawings, not machines. **Rifle first, Handgun next** (planning only).
4. **Terminal: tabs + big item cards.** Tabs: Materials, Attachments, Upgrades, Orders, Sell. Big cards with a 3D preview, price and BUY. A **"needed for your next step"** card is pinned first.
5. **HUD: standard.** Always-visible hotbar, ammo + fire mode, Cells, objective line, and a minimap.

## Chat 5 — tutorial, Merv's first minutes (locked, Luke 2026-12-18)
**Rules for Merv:** lines of **8 words or fewer**, appear **instantly** (type-on ≤ 0.3 s), **one line at a time**, auto-hide when the player acts. Never more than one line before the player does something.

**Guidance:** **Merv's drone flies to the next spot**, a **bouncing arrow over his head**, and a **glowing orange trail** on the floor to follow him. The HUD objective line repeats the step.

**Beat by beat (target: first own gun ≈ 5 min):**
| # | Beat | Merv (example lines) |
|---|---|---|
| 1 | The **loaner** lies on the ground; pick it up. 3 bottles nearby. Shoot them. | "Loaner's on the ground. Grab it. Gently." |
| 2 | Drone flies to the **Mill**; trail on the floor. | "Nice. Now build your own." |
| 3 | Mill picker: Format **Rifle** → **Receiver** → **Metal Billet** → START. Machines run on **leftover charge**. | "Rifle. Receiver. Metal. Go." |
| 4 | Cut the receiver (the cut is the fun; hints only if stuck, timed). | "Stay on the line." |
| 5 | Receiver done → the **charge dies**, lights flicker off. Drone flies to the roof ladder. | "Out of juice. Roof. Now." |
| 6 | **Solar fix** minigame (20–40 s: swap the cracked panel, reconnect wires). Machines hum back on. | "Swap the cracked one." |
| 7 | Drone to the **Lathe**: Format Rifle → Barrel → Round Stock → turn it. | "Barrel next. Lathe." |
| 8 | Drone to the **Bench**: starter stock, grip, magazine already there; attach all → ASSEMBLE. | "Put it together." |
| 9 | **Big moment:** reveal spin, stat card "YOUR FIRST GUN", sparks + a sting; the gun lands in your hands; targets pop up; each hit flashes. Onboarding ends here. | "That's yours. Show me." |

- **One power fix only** (after the receiver). No second break; the **Generator** upgrade later adds more power.
- The **proving yard** stays as the place to test guns; the old bottles-and-plate yard step and the long Merv intro are replaced by beat 1.
- After beat 9, contextual (just-in-time) hints teach the rest: cutting your own stock and grip, the Terminal, orders, attachments — each the first time the player meets it.
- The AN2 funnel steps get re-mapped to these beats in the build chunk.

## Chat 6 — cleaning (locked, Luke 2026-12-18)
1. **In for launch, both uses:** clean **your own guns** to restore wear, and take **cleaning jobs** for Cells.
2. **Short and tactile (30–60 s), at the Bench** (no new station): pull 3–4 big parts off in order → **scrub each** (drag, or hold on controller) until it shines, with a **% bar** → snap them back on. Strong sounds for every step.
3. **A clean gun gives:** **wear restored** (so no jams, since jams only happen on worn guns), and **shine on the model** (worn = dull and dirty, clean = fresh).
4. **Cleaning jobs:** customers' dirty guns arrive as **work orders** (Terminal › Orders). Clean at the Bench, deliver, get paid. A second money loop beside cutting parts.
5. Swapping parts at the Bench stays for customising. Cleaning replaces "swap a worn part" as the normal way to fix wear.
6. Taught with a just-in-time hint the first time a gun gets dirty or a cleaning job is taken.

## Chat 7 — build order (locked, Luke 2026-12-18)
1. **Code first** with grey-box placeholder models; Blender models swap in afterwards by id, with no code change.
2. **Models are built by Claude through the Blender connection** while Luke is at the laptop to review and import, one model per chunk.
3. **First up:** the 3-station path + starter (R8), then the first-person viewmodel (R9). Full chunk list: Roadmap Phase R (R8–R21).
