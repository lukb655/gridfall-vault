---
title: UI & Screens
date: 2026-10-19
tags: [design, ui]
aliases: [UI, HUD, Main menu, Save slots, Tutorial, Electricity screen, Multi-bar, Figma UI Workflow]
---

# UI & Screens

Every screen the player sees, in the order they meet them. Luke, 2026-10-18. Locked items are his; the rest are *proposals*. Replaces the old Figma UI Workflow page — UI is designed on the **Claude Design** canvas, then built in Roblox with the kit in `Client/Theme.luau`.

## Look — style A+ "Stencil Plate" (locked 2026-10-19)
Luke picked option **A** from three directions on the Claude Design canvas (**GRIDFALL UI Directions**) and asked for some of option C's flash on top: that is board **A+**. It replaces the earlier "modern and cartoony" style (chunky rounded icons, soft bubbles), which didn't fit the industrial theme. The board is a **reference for later**, not a pixel spec.

ELI5: the HUD should look like labelled steel plates bolted to a dark control panel in the same shop that built your machines — clean and modern, easy to read from the couch, no cartoon bubbles.

- **Panels:** charcoal (`#1C1D1F`–`#2B2D2F`) with **cut (chamfered) corners**, never rounded corners or bubbles.
- **Cream plates** (`#E8DFC8`) for the things that matter: power and Cells numbers, button labels, rewards. Dark text on cream.
- **Type:** tall, condensed, bold, uppercase labels with wide letter spacing; **big numbers**. (Mockup font: Barlow Condensed. *Proposal for Roblox:* the closest built-in condensed bold face, e.g. Oswald — test on a TV.)
- **Accent:** safety orange `#FF7A1A` for the power bar, the selected-button edge and section headers; **hazard stripes** as trim only (top edge of the multi-bar, beside a panel header).
- **Controller glyphs:** polished coloured **octagon** buttons with a letter — A green, B red, X blue, Y yellow — next to a cream label plate. Key caps on keyboard, touch icons on mobile; swapped by the last input used.
- **Side buttons (Inventory, Build):** the **same** look — charcoal frame, glyph, cream label plate, orange edge (Luke: both cream).
- **Merv's speech panel:** charcoal panel with a blue **MERV** name plate; his line in cream text.
- **Polish, not matte (*proposal*, reference on the A+ board):** a light top-to-bottom sheen on plates, a 1-pixel highlight along top edges, a small bevel on the glyphs, a soft drop shadow under panels, a faint glow on the orange power bar. Subtle — readability first.
- **Terminal and machine screens** keep an in-world screen look (the Terminal's green screen stays for now); scanline-type effects never go on manufacturing screens.
- **Colours:** palette Steel Town — [[AI & Game Workspace/Game Design/Art Direction & World]] §4.
- Rules kept from before: no item ids on screen; never show state by colour alone (icon + text too); works on PC, console and mobile; touch targets big enough for thumbs.

## 1. Loading screen (locked: needed)
Shown while the game loads. *Proposal:* GRIDFALL logo, a slow pan of a workshop at dusk, a rotating tip line ("Cut slow near the line for a clean finish"), a progress bar. Skips to the main screen as soon as assets are ready.

## 2. Main opening screen (locked: needed)
The first real screen. *Proposal:* big logo over a live 3D background of the garage; buttons **Play**, **Settings**, **Updates**, and later **Shop** / **Credits**. Controller-first focus order.

## 3. Save-slot menu — "load / delete / save on command" (locked, Lumber Tycoon style)
Opens from **Play** on the main screen and from the **gear icon** on the top-center bar in game.
- **Load** a plot from a slot onto your plot; **Delete** a slot (big red CONFIRM box — the only confirm in the menu; Play / Load / New never ask, Luke 2026-10-19); **Save** your current plot into the slot whenever you choose.
- Each slot card shows: slot name, Cells, play time, last saved, a small snapshot.
- Later in the same menu: **Stats** (items made, best rarity, waves survived), **Information** (how-tos), **Settings** (audio, camera sensitivity, UI scale, control hints).
- **3 save slots** (locked 2026-10-18).
- **Safety autosave** on top of Save-on-command (locked): every **5 minutes** and whenever a **machine is placed**, plus on leaving. A crash never loses more than a few minutes.
- The **Shop** (Robux) lives in this menu as a tab (locked 2026-10-18), next to Stats / Information / Settings.
- *Proposal:* existing players' current save becomes **slot 1**.
- ELI5: like save files in a console game. Your workshop lives in a slot; you can keep several workshops and pick which one to play.

## 4. Tutorial — led by Merv (locked: replaces contracts as the starting direction)
- Teaches **controls and the basic idea**, then hands over to contracts — **contracts appear only after the tutorial is finished** (or skipped).
- **Merv runs it from the first second** (Luke, 2026-10-19) — see [[AI & Game Workspace/Game Design/Progression & Campaign]] §5.

**Built (B3, PR #12, merged 2026-10-19, Luke playtested) — plain popup version:**
- 11 steps: Welcome → look around (walk ~12 studs) → place Generator → fuel it → place E-Forge → place Terminal → buy Scrap → make a Billet → place Bench Mill → cut a part (a Scrapped Part counts) → "Contracts are open" (FINISH).
- A card at the top left (step x / 11, title, text, control tip for the device in use); an orange arrow bobs over the target machine; a green "✓ DONE" flash when a step ticks.
- The **server** ticks each step from the save (Generator placed, tank filled, 2 Scrap held…); the client can only press Next on talk-only cards, report "walked", or Skip. Steps already done tick straight through.
- **Skip:** SKIP button; B / Backspace on the first card; hold View on a controller (1 s) on any card.
- Saves from before B3 count as finished (old players keep their contracts). Dev panel: "Restart the popup tutorial".
- Code: `Shared/Data/Tutorial` (steps), `Server/TutorialRules` (pure, offline tests), `Server/TutorialService`, `Client/TutorialController`.

**Built (B3.1, PR #13, merged 2026-10-19, Luke playtested) — Merv runs it:**
- Speech panel (top left): MERV + a live mini-Merv portrait, his line typed out with chirps (first press shows the whole line), the objective (▸ title), the control tip.
- Merv (Luke's Blender model, 0.6 scale) floats behind your right shoulder; for steps with a target he flies over and hovers above that machine, or leads the way when it's 40+ studs off; he faces you while talking; he hides while a machine view, the Terminal or the start screen has the camera.
- Damaged look (*proposal*, `Data/Merv.damaged`): he lists, the front-right rotor sputters, a line rarely glitches (letters scramble, eye flickers blue).
- After the tutorial he keeps following you. Local only for now (other players don't see your Merv).

**Next (B3.2 / B3.3, locked 2026-10-19):** the last step hands over to Act 1's first story contract instead of today's intro chain; **"Merv's Bracket"** repairs him and turns on his **scanner** (scan button, a ping in the world and on screen, Merv flies to the find). Later, with the map (Phase E): players spawn in the centre and **Merv flies up and guides them to their plot** before the tutorial starts. Full Merv plan: [[AI & Game Workspace/Game Design/Progression & Campaign]] §5b.

## 5. HUD (always on screen) — layout locked 2026-10-18
```
+----------------------------------------------------------+
|              [ ⚡ power bar | other | ⚙ ]                  |
|                (top-center multi-bar)       [contract]    |
| [Inv]                                        (upper right,|
| [Build]                                       not corner) |
|                                                           |
+----------------------------------------------------------+
```
- **Left:** only **Inventory** and **Build** remain, each with its **control tip** (button icon) on the left. Both in the **A+ plate style** (same colour, cream label plates).
- **Removed from the side bar:** the **Contracts** tab (contracts live in the Terminal) and the **Shop** box (moved into the settings menu).
- **Top center — the multi-bar:** the **Electricity** readout lives here, plus small slots for other things — first the **settings gear** (opens the player menu: save slots, Shop, stats, info, settings). Cells sits next to it on its own cream plate (shown on the A+ board). *Proposal* for later slots: time of day, a notification bell, a Merv scan button.
- **Upper right, not the corner:** **one tracked contract** at most (pick which in the Terminal Mail): an orange CONTRACT header with a hazard stripe, the part name, progress and the reward on a cream tag.

## 6. Electricity (locked 2026-10-18: lives on the HUD)
- **Always visible in the top-center multi-bar:** a simple **supply vs demand** bar on a cream plate (green = enough, amber = close, red = over) with the kW numbers.
- Tap / select it to open a bigger panel in the same plate style: each generator with its gas level, each machine using power (running or idle).
- The Terminal may show the same info later, but the HUD is home.

## 7. Terminal (keep for now)
Luke 2026-10-18: the Terminal UI is good for now; refine later. Mail (contracts, history), Market (Buy: materials, blueprints; Sell).

## 8. Machine views
3D close-ups with a thin HUD, never panels — see [[AI & Game Workspace/Game Design/Bench Mill Spec]]. The E-Forge and CNC tabbed screens stay until each machine gets its 3D view.

## Design workflow
1. Mock up on the Claude Design canvas (one screen at a time, reusable components).
2. Luke picks a version.
3. Build with `Theme.luau`; new icons as images (Blender renders or drawn), uploaded once and referenced by id.
4. Luke playtests on PC and controller.

## Build order
Loading screen + main screen + save-slot menu (3 slots, autosave, Shop tab) → tutorial (popup B3, then Merv B3.1) → HUD refresh (left Inventory + Build with control tips, top-center multi-bar with power + gear, one tracked contract upper right). See [[AI & Game Workspace/Game Design/Roadmap]].

Related: [[AI & Game Workspace/Game Design/Game Direction]] · [[AI & Game Workspace/References/Reference Library]] · [[AI & Game Workspace/Game Design/Roadmap]]
