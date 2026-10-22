---
title: First Gun Spec
date: 2026-10-21
tags: [design, phase-d, machines]
aliases: [Phase D spec, Mk1 rifle, Drill Press spec, Lathe spec, Printer spec, Assembly Bench spec]
---

# First Gun Spec (Phase D)

The design source for Roadmap Phase D: which parts make the **Mk1 rifle**, which machine makes each one, the saved ids, and the Act 1 contract chain. Locked by Luke (2026-10-20): weapons first, every machine makes a sellable part, every part goes into the rifle, the printer also makes a Merv part, story lives in the contracts. **Everything marked *proposal* waits for Luke**; ids are proposals until the chunk that adds them (then they're permanent).

ELI5: the first gun is a kit of four parts. Each new machine teaches you one part. When you have all four, the Assembly Bench puts them together.

> [!important] Safe abstraction
> The rifle and its parts are fictional game objects with abstract stats and snap points. No real dimensions, tolerances, mechanisms or build steps. Drawings are simple cell grids.

## The Mk1 rifle
| Part | Saved id (*proposal*) | Machine | Made from | Sells? |
|---|---|---|---|---|
| Drilled Mk1 Receiver | `DrilledMk1Receiver` | Drill Press | a Mk1 Receiver (Bench Mill) | yes, more than a blank |
| Mk1 Barrel | `Mk1Barrel` | Lathe | 1 Metal Billet | yes |
| Mk1 Stock (grip + stock in one printed part) | `Mk1Stock` | FDM Printer | Polymer | yes |
| Hardware Kit (pins, screws, spring — bought, not made) | `HardwareKit` | Market | Cells | — |
| **Mk1 Rifle** (product) | `Mk1Rifle` | Assembly Bench | the four above | big payout |
| Merv's Sensor Housing (not a gun part) | `MervSensorHousing` | FDM Printer | Polymer | no — it goes into Merv; his scanner comes online in Phase G |

*Proposal:* grip and stock are **one** printed part so the first rifle has three made parts + one bought kit. More parts (separate grip, optic, sling) arrive as data rows in Phase E.

**Rarity:** each part has its own rarity from how well it was made. The rifle's rarity = parts + assembly quality (D4b). Drilling can only keep or lower a receiver's rarity: worse-of(receiver, drill score) (*proposal*).

**Prices (*proposal*, tune in playtests):** a drilled receiver sells for at least 1.5× a blank; each made part sells for more than its materials; the rifle sells for more than its parts added up.

## Machines
| Machine | Saved id | Engine | Footprint | Power (TBD) | Built on |
|---|---|---|---|---|---|
| Drill Press | `DrillPress` (exists) | Cut — depth | 1 × 1 | 3 kW | `MachiningRules` + `MachiningService` (`handsOn.view = "drill"`) |
| Lathe | `Lathe` | Cut — round | 2 × 1 | 6 kW | same, `view = "lathe"` |
| FDM Printer | `Printer` (placeholder id, reused) | Process | 1 × 1 | 4 kW while printing | `MachineJobs` recipes + settings |
| Battery | `Battery` | Power storage | 1 × 1 | stores spare kW | `PowerService` |
| Assembly Bench | `AssemblyBench` | Bench | 2 × 1 | none | new `AssemblyRules` |

Every machine is code-built first (like the Drill Press), so nothing waits on Blender. A Blender model named the same as `handsOn.model` in `ServerStorage.Models` replaces it later.

### Drill Press (D1)
- Built (D1a, preview): camera on the vise; **left stick** slides the vise, **A** spindle on/off, **RT** feed — how far you squeeze is how deep; vise locks while the bit is down; laser cross; depth gauge in thirds; holes and chips drawn on your screen only.
- D1b–c: drawing **T-03** marks hole spots and a target depth (1–3 thirds) on the receiver. Score = how close each hole is to its spot + right depth − holes in the wrong place. Too far off or too deep → warning, then Scrapped Part (same rule as the mill's overcut).
- *Questions for Luke after the D1a playtest:* does the trigger-depth feel right? Should the vise move freely or snap to the drawing's hole spots (easier)?

### Lathe (D2) — to be specced in D2a
- Starting idea (*proposal*): the stock spins; you steer a cutting tool along the bar (**left stick**: along and in/out). The drawing is a side profile; you cut down to the line. Same accuracy / overcut / scrap rules as the mill, one dimension simpler.

### FDM Printer (D3) — to be specced in D3a
- Starting idea (*proposal*): choose **orientation** (3 options) and **infill** (low / medium / high) on a small panel, then a timed print you can watch (no other input). Best settings per part are a little puzzle; the wrong choice lowers quality, never fails outright. Prints are the only Phase D part with a timer (it's a Process machine).
- Its power draw is higher than a Generator can cover alongside the mill → introduces the **Battery** (charges only from spare grid power, locked 2026-10-15).

### Assembly Bench (D4) — to be specced in D4a
- Locked: hands-on all game — move parts into place, rotate, snap, drive fasteners; hand tools (screwdriver, hammer + punch, file); limited camera angles; right stick rotates.
- Starting idea (*proposal*): parts sit in trays; pick one, a glow shows its slot; snap it close enough; then each fastener is a short timed press. Quality = snap accuracy + fastener timing + right order.

## Act 1 contract chain (Wire Jockeys)
Blueprints come as **rewards** — finishing one step hands you the machine for the next.

| # | Contract | Deliver | Reward (*proposal*) | Status |
|---|---|---|---|---|
| 1 | First Cut | 1 Mk1 Receiver | 100 Cells | built |
| 2 | Rotor Mount | 1 Rotor Mount (repairs Merv) | Merv repaired | built |
| 3 | Mk1 Receiver | 2 Mk1 Receivers | 300 Cells **+ Drill Press blueprint** | built; blueprint reward added in D1d |
| 4 | Drilled Blanks | 1 Drilled Mk1 Receiver | Cells + **Lathe blueprint** | D1d |
| 5 | Barrel Run | 1 Mk1 Barrel | Cells + **Printer blueprint** + Battery blueprint | D2d |
| 6 | Merv's Housing | print 1 Sensor Housing (installed in Merv) | Merv line, small Cells | D3d |
| 7 | Printed Furniture | 1 Mk1 Stock | Cells + **Assembly Bench blueprint** | D3d |
| 8 | Hold the Line | 1 Mk1 Rifle | big Cells; **Act 1 ends** | D4e |

- Saves that already finished contract 3 get the Drill Press blueprint once, on load (D1d).
- Merv mentions the broken forklift once in this chain ("We'll get that running when you're moving real volume").

Related: [[AI & Game Workspace/Game Design/Roadmap]] · [[AI & Game Workspace/Game Design/Bench Mill Spec]] · [[AI & Game Workspace/Game Design/Progression & Campaign]] · [[AI & Game Workspace/Game Design/Products Catalog]]
