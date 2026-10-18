---
title: UI & Screens
date: 2026-10-18
tags: [design, ui]
aliases: [UI, HUD, Main menu, Save slots, Tutorial, Electricity screen, Figma UI Workflow]
---

# UI & Screens

Every screen the player sees, in the order they meet them. Luke, 2026-10-18. Locked items are his; the rest are *proposals*. Replaces the old Figma UI Workflow page — UI is designed on the **Claude Design** canvas, then built in Roblox with the Field Unit kit (`Client/Theme.luau`).

## Look
- **Colour scheme stays Field Unit:** olive, graphite, safety orange (locked 2026-10-14).
- **Style:** more modern and **cartoony** — chunky rounded icons, thick outlines, soft shadows, big readable numbers. *Proposal:* the cartoony style applies to the HUD, menus and Electricity screen; the Terminal keeps its rugged green-screen look as an in-world computer.
- **Controller glyphs:** control tips show the actual **button icons** (A / B / X / Y, LB / RB, LT / RT, sticks, D-pad) for gamepad, key caps for keyboard, and touch icons on mobile — swapped automatically by the last input used.
- Rules kept from before: no item ids on screen; never show state by colour alone (icon + text too); works on PC, console and mobile.

## 1. Loading screen (locked: needed)
Shown while the game loads. *Proposal:* GRIDFALL logo, a slow pan of a workshop at dusk, a rotating tip line ("Cut slow near the line for a clean finish"), a progress bar. Skips to the main screen as soon as assets are ready.

## 2. Main opening screen (locked: needed)
The first real screen. *Proposal:* big logo over a live 3D background of the garage; buttons **Play**, **Settings**, **Updates**, and later **Shop** / **Credits**. Controller-first focus order.

## 3. Save-slot menu — "load / delete / save on command" (locked, Lumber Tycoon style)
Opens from **Play** and from the in-game side bar.
- **Load** a plot from a slot onto your plot; **Delete** a slot (press twice / hold to confirm); **Save** your current plot into the slot whenever you choose.
- Each slot card shows: slot name, Cells, play time, last saved, a small snapshot.
- Later in the same menu: **Stats** (items made, best rarity, waves survived), **Information** (how-tos), **Settings** (audio, camera sensitivity, UI scale, control hints).
- *Proposals:* 3 free slots (more could be a game pass later); keep an **automatic safety save** when you leave or every few minutes so a crash never loses progress, plus the manual Save button; existing players' current save becomes **slot 1**.
- ELI5: like save files in a console game. Your workshop lives in a slot; you can keep several workshops and pick which one to play.

## 4. Popup tutorial (locked: replaces contracts as the starting direction)
- Popups that teach **controls and the basic idea**, then hand over to contracts — **contracts appear only after the tutorial is finished**.
- *Proposal, steps:* move / camera → open the side bar → place the Generator and refuel it → place the E-Forge → buy Scrap at the Terminal → make a Billet → place the Bench Mill and cut your first receiver → read Mail → first contract unlocks. Each step: short popup with the button icon, an arrow at the target, a Skip option for returning players.

## 5. HUD (always on screen)
- **Left side bar:** keep the layout; **fresh, more cartoony icons** in the same colours (locked). Control tips on the bar use **button icons** (locked).
- **Contracts tracker moves to the top right** (locked; was a card on the right side). Max 3, collapsible.
- *Proposal:* a small **power pill** (supply vs demand) near the contracts, which opens the Electricity screen.
- Cells counter top right above contracts.

## 6. Electricity screen (locked: needed, simple and cartoony)
- Easy-to-read **supply vs demand**: two big bars or a gauge (green = enough, amber = close, red = over), with numbers in kW.
- List of what makes power (each generator with its gas level) and what uses it (each machine, running or idle).
- **Open decision:** on the HUD (open from the power pill) or as a Terminal app. *Proposal:* HUD — you need it while working, not only at the desk; the Terminal can show the same info later.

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
Loading screen + main screen + save-slot menu → popup tutorial → HUD refresh (icons, glyph control tips, contracts top right) → Electricity screen. See [[AI & Game Workspace/Game Design/Roadmap]].

Related: [[AI & Game Workspace/Game Design/Game Direction]] · [[AI & Game Workspace/References/Reference Library]] · [[AI & Game Workspace/Game Design/Roadmap]]
