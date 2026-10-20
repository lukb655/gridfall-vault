---
title: UI & Screens
date: 2026-10-19
tags: [design, ui]
aliases: [UI, HUD, Main menu, Save slots, Tutorial, Electricity screen, Multi-bar, Figma UI Workflow]
---

# UI & Screens

Every screen the player sees, in the order they meet them. Luke, 2026-10-18. Locked items are his; the rest are *proposals*. Replaces the old Figma UI Workflow page — UI is designed on the **Claude Design** canvas, then built in Roblox with the Field Unit kit (`Client/Theme.luau`).

## Look
- **Art direction (2026-10-19):** [[AI & Game Workspace/Game Design/Art Direction & World]] §4 UI — **neo-brutalist layout** (thick borders, blocky panels, strong hierarchy, high contrast) for inventory, pickers, contract/mission dashboards, catalogs and menus; **cassette-futurist CRT look** for in-world screens (Terminal, machine displays); **retro technical-publishing** callouts, templates and exploded views in machine and assembly views. Effects (scanlines, VHS) never on manufacturing screens.
- **Colour scheme stays Field Unit:** olive, graphite, safety orange (locked 2026-10-14) — until Luke picks palette A, B or C on the Art Direction page; **safety orange `#FF7A1A` stays** in all of them. UI must match the shared house style (§2b) used by models and the map.
- **Style:** more modern and **cartoony** — chunky rounded icons, thick outlines, soft shadows, big readable numbers. *Proposal:* the cartoony style applies to the HUD, menus and Electricity screen; the Terminal keeps its rugged green-screen look as an in-world computer.
- **Controller glyphs:** control tips show the actual **button icons** (A / B / X / Y, LB / RB, LT / RT, sticks, D-pad) for gamepad, key caps for keyboard, and touch icons on mobile — swapped automatically by the last input used.
- Rules kept from before: no item ids on screen; never show state by colour alone (icon + text too); works on PC, console and mobile.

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

**Next (B3.2):** the last step hands over to Act 1's first story contract instead of today's intro chain.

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
- **Left:** only **Inventory** and **Build** remain, each with its **control tip** (button icon) on the left. Fresh **cartoony icons, same Field Unit colours**.
- **Removed from the side bar:** the **Contracts** tab (contracts live in the Terminal) and the **Shop** box (moved into the settings menu).
- **Top center — the multi-bar:** the **Electricity** readout lives here, plus small slots for other things — first the **settings gear** (opens the player menu: save slots, Shop, stats, info, settings). *Proposal* for later slots: Cells, time of day, a notification bell.
- **Upper right, not the corner:** **one tracked contract** at most (pick which in the Terminal Mail). Cells counter can sit in the multi-bar instead (*proposal*).

## 6. Electricity (locked 2026-10-18: lives on the HUD)
- **Always visible in the top-center multi-bar:** a simple, cartoony **supply vs demand** bar (green = enough, amber = close, red = over) with the kW numbers.
- Tap / select it to open a bigger cartoony panel: each generator with its gas level, each machine using power (running or idle).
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
