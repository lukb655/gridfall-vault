---
title: Drill Press Spec
date: 2026-10-21
tags: [machines, machining, phase-d]
aliases: [Drill Press, D1]
---

# Drill Press Spec

Written 2026-10-21 (Claude) for roadmap task **D1** ([[AI & Game Workspace/Game Design/Roadmap]], Phase D "First Gun"). Second hands-on machine. It reuses the Bench Mill's Cut engine (`MachiningRules`) and adds **depth**. Read [[AI & Game Workspace/Game Design/Bench Mill Spec]] for everything this page doesn't change.

> [!success] Status: direction approved (Luke, 2026-10-21) with the changes below. Numbers TBD until the D1 playtest.
> - Blueprint comes **attached to the email**: claim it once in Mail, then place it. Not sold in the Market.
> - **Drilling can raise rarity** (no cap at the blank's rarity). Later every item gets a **stat card** showing what each process added (see Roadmap "Item stat cards").
> - **The table locks while the bit is down.**
> - Contact renamed **Rosie Hale** (names players half-recognise).
> D1 is split into three chats (Luke, 2026-10-21): **D1a** this spec + data + rules + server (no UI) · **D1b** the 3D drill view and controls · **D1c** the Blender model, Merv line polish and playtest.

> [!abstract] One line
> Clamp a milled Mk1 Receiver in the vise. Slide it under the bit, set the depth stop, and pull the handle down. Line each hole up, don't plunge too hard, and don't go deeper than the drawing says. Clean holes make a better drilled receiver.

ELI5: the Bench Mill cuts the shape out. The Drill Press pokes the holes in it. You line up the X on the paper under the drill bit and push down. Push down slowly and the hole comes out clean. Ram it and the hole is ragged. Go too deep on a screw hole and you've wrecked it.

---

## 1. What you see (3D, built in D1b)
- **Operate** → the camera moves to a close view of the vise from the front and above, about 60° down. Same limited look as the Bench Mill (yaw ±35°, pitch 35°–75°, R3 resets).
- The receiver sits in the vise. Its hole marks are painted on it (blue layout dye, like the billet), with a **depth tag** next to each mark: **THRU** (pin hole) or **½** (screw hole).
- **The table moves, the bit stays put**, which is how a real drill press works. The camera rides with the table, so the part stays still on screen and the bit appears to glide over it (same trick as the Bench Mill).
- A **depth stop collar** on the quill shows 1 · 2 · 3. The bit can't go below the stop.

## 2. Controls (D1b)
Simple on purpose. The new verbs are **pull the handle** and **set the depth stop**. LB / RB were kept free for this.

### Gamepad (first)
| Input | Action |
|---|---|
| Left stick | Move the table (only while the bit is up) |
| **RT (analog)** | Pull the quill handle down. Light press = slow clean plunge, full press = fast (rough). Let go = it springs back up |
| LB / RB | Depth stop down / up (1 · 2 · 3) |
| LT hold | Fine table feed (line up a mark) |
| D-pad | Nudge the table 1 cell |
| Right stick · R3 | Look · reset view |
| X hold 1 s | Finish |
| B | Pause: Resume / Finish / Abandon |

### Keyboard + mouse
| Input | Action |
|---|---|
| WASD (+ Ctrl fine) | Move the table |
| Space / left mouse hold | Plunge at the clean rate · **+ Shift** = fast plunge |
| 1 / 2 / 3 | Depth stop (E stays the spindle switch from D1a; 2026-10-22, D1c) |
| Arrows | Nudge 1 cell |
| F hold 1 s · Backspace | Finish · Pause |

*As built in D1c (2026-10-22):* the D1a trigger feel stays — how far you squeeze RT = how deep, capped by the depth stop; in the metal the quill always moves at the clean plunge rate on gamepad and touch (only keyboard **Shift** plunges fast). **A / E** toggle the spindle. Revisit after Luke's playtest.

### Touch
- Left: floating stick (table). Right: big **DRILL** hold button (clean rate). A small **FAST** toggle above it. **− / +** buttons for the depth stop.

**Table lock (Luke, 2026-10-21):** the client doesn't move the table while the bit is below the surface (a real bit would snap). The server still treats any sideways drag with the bit down as a cut, so a hacked client only ruins its own part.

### HUD (thin, A+ Stencil Plate)
- Top left: **DRILL PRESS · DRILLED MK1 RECEIVER · T-03**. Top right: power lamp + kW, timer vs par.
- Bottom left: overcut pips, **holes done x / 5**. Bottom centre: **plunge bar** (green clean / amber rough) + **depth stop** readout. Bottom right: **On pace: RARE**.

## 3. Rules (D1a, built)
It's the same graph paper as the Bench Mill (32 × 20 cells, depth 0–3 per cell). Only three things are new.

1. **Depth (`z`).** Each cutter sample from the client can carry `z` = how far the bit is down (0 = at the surface, 3 = through). The bit cuts every cell under it **down to `floor(z)`**. That's `MachiningRules` depth levels, which existed but weren't used yet.
2. **Plunge rate.** How fast `z` goes down decides clean vs rough, just like sideways feed does on the mill. At or under the **clean plunge rate** = clean hole. Faster = rough. **A slow second plunge into a rough hole cleans it up** (reaming). This uses the same rule as the mill's finishing pass.
3. **Too deep = overcut.** A screw hole drawn as depth 2 and drilled to 3 counts as overcuts. The depth stop (client) is how you avoid it.

Sideways moves with the bit down cut like a mill pass at the bit's level, so they nick the receiver (overcuts) and are rough. Anti-cheat adds a cap on how far `z` may change per sample (plunge down / retract up). Samples with `z` are refused for tools without a plunge row (the Bench Mill).

Scoring, rarity bands, Scrapped Part, power gate, abandon-on-leave: **unchanged** (Bench Mill Spec §3).

**Rarity (Luke, 2026-10-21):** drilling **can raise** rarity: the drilled receiver's rarity comes from the drilling score, like the mill. The cap code stays behind a data flag (`capAtInputRarity`, off on T-03) until the item stat cards replace it with rarity points that add up per process. The machine loads your **lowest-rarity** blank first; *later (D1b): pick which blank to load.*

### Drill bit (`MachiningTools.Drill24`, all TBD)
| | Value | Meaning |
|---|---|---|
| diameter | 2.4 cells | one plunge centred on a mark clears the 2 × 2 hole |
| table feed (bit up) | 10 rapid / 2.5 fine | |
| sideways while down | max 3, clean ≤ 0.5 | you shouldn't, but it's legal |
| plunge | max **3** levels/s, clean ≤ **1.2** levels/s | a clean through-hole takes ~2.5 s |
| retract | max 6 levels/s | springs back up |

**Lining up:** centring within about half a cell of the mark gets the whole hole. More than ~0.7 cells off bites the receiver.

## 4. Drawing T-03 — Drilled Mk1 Receiver (fictional, abstract)
The T-01 receiver outline, now as the workpiece: `#` = receiver body (don't drill), `.` = air (free), digits = holes.

- **3 pin holes, THRU (depth 3):** rear upper, rear lower, front lug.
- **2 screw holes, depth 2:** top rail, front and rear.
- 20 hole cells. Overcut limit 8 · min cleared 90% · par 40 s (TBD).
- Input: 1 Mk1 Receiver (any rarity). Output: **Drilled Mk1 Receiver**.

## 5. Unlock + economy (D1a, built)
| | |
|---|---|
| Contract **"Drill Press"** (story, Wire Jockeys — sender **Rosie Hale**) | After Sable's "Mk1 Receiver". The email has the **Drill Press Blueprint attached**: **CLAIM ATTACHMENT** in Mail puts it in the backpack, **once per save** (`data.claimed`). Deliver **2 Drilled Mk1 Receivers** → **400 Cells**. |
| Drawing T-03 | Unlocked once "Mk1 Receiver" is done, so it's ready when the press is placed |
| Drill Press | 1 × 1 cell, **3 kW** while the bit spins, blueprint only — **never in the Market** |
| Market sell | Mk1 Receiver 120 → **Drilled Mk1 Receiver 200** (TBD) |

Email attachments: `attach = { { itemId, count } }` on a contract; claim is refused with "Backpack full" (nothing changes) if it won't fit, works on open or finished letters, and never twice (even after a dev contract reset). Contracts can also still pay items on delivery (`reward.items`), unused for now.

## 6. Model (D1c)
Benchtop drill press, same futuristic-industrial style as the Bench Mill. Named parts the client animates: `Drill_Quill` (Y slide), `Drill_Handle` (rotate), `Drill_Bit` (spin), `Drill_DepthStop`, `Drill_Table` (X/Z slide), `Vise_Jaws`, `Lamp`. Model name `DrillPress` in ServerStorage › Models. Until then the grey box shows (the server warns once).

## Answered (Luke, 2026-10-21)
1. Blueprint attached to the email, claim once, then place. Not in the shop.
2. No cap: drilling can raise rarity — **but at most 2 ranks per step** (2026-11-03: a Common blank drills to Rare at best; Epic+ needs finishing). Add rarity points / per-item stat cards so players see what each process added.
3. Table locks while the bit is down.
4. Names should be a little recognisable → **Rosie Hale**.
Also raised: machine placement should be limited by **level or something like it (maybe not XP)** — see Roadmap.

Related: [[AI & Game Workspace/Game Design/Bench Mill Spec]] · [[AI & Game Workspace/Game Design/Progression & Campaign]] §2 · [[AI & Game Workspace/Game Design/Roadmap]]
