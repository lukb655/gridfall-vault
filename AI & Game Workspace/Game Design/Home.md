---
title: GRIDFALL — Project Home
date: 2026-10-20
tags: [index]
aliases: [home, Master outline]
---

# GRIDFALL — Project Home

The master outline. Every page in the vault is one click from here.

> [!abstract] In one line
> **Make it. Machine it. Assemble it. Fire it.** A Roblox hands-on manufacturing game: you run every machine yourself, build fictional weapons, ammo, armor, accessories and explosives in a workshop that grows room by room, then test them in PvE wave defense and on a range. No PvP.

## Start here
- [[Human Workspace/Current State & Next Steps]] — where things stand and what's next (short, for Luke).
- [[Human Workspace/Session Log]] — latest handoffs.

## Design (what the game is)
- [[AI & Game Workspace/Game Design/Game Direction]] — **the current direction**: pitch, pillars, loop, machines, setting, safe-abstraction rule.
- [[AI & Game Workspace/Game Design/Progression & Campaign]] — **locked v2:** end goal (Relight + MERIDIAN), 4 acts, machine unlock order, factions (start with the Wire Jockeys), **Merv** (§5b: scanner, supply crates, weapons, re-flash), skill trees, plot raids.
- [[AI & Game Workspace/Game Design/Products Catalog]] — weapons, ammo, armor, accessories, explosives.
- [[AI & Game Workspace/Game Design/Bench Mill Spec]] — the first hands-on machine (3D view, controls, scoring, models).
- [[AI & Game Workspace/Game Design/UI & Screens]] — **the UI style (A+ "Stencil Plate") with reference image**, menus, Merv's tutorial, HUD, Electricity bar.
- [[AI & Game Workspace/Game Design/Wave Defense & Test Range]] — PvE combat.
- [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]] — premade rooms, crates, forklift, trucks, rebirth.
- [[AI & Game Workspace/Game Design/Decisions Log]] — every current decision + what changed.

## Plan and status
- [[AI & Game Workspace/Game Design/Roadmap]] — phases and tasks, current task marked.
- [[AI & Game Workspace/Game Design/Project Status]] — what's on `main` and how it was tested.
- [[AI & Game Workspace/Game Design/Test Plans]] — Luke's Studio checklists.
- [[AI & Game Workspace/Roblox Data/Data & Systems Index]] — code modules, data files, saved ids.

## How we work
- [[AI & Game Workspace/AI Instructions/Claude Code Instructions]] — **the agent brief**: what to read for each task, keeping usage low, git + Studio workflow.
- [[AI & Game Workspace/Rules & Standards/Development Quality Gates]] — status labels and checklists.
- [[AI & Game Workspace/AI Research & Training/Asset Generation Workflow]] — Blender model pipeline.
- [[AI & Game Workspace/References/Reference Library]] — visual direction, palette, design canvases and their PNG exports.

## Repos
- Game code: `lukb655/ROBLOXGAME101226` (local `C:\Dev\gridfall`); short status in its `STATUS.md`, technical notes in `docs/CHANGES.md` (the old design doc is archived in `docs/archive/` — not for agents).
- This vault: `lukb655/gridfall-vault` — the single source of truth for decisions, status, plan and tests. Pull with Obsidian Git after Claude or ChatGPT push.

## Shared-source rule
Before proposing or building anything, read [[AI & Game Workspace/Game Design/Game Direction]], [[AI & Game Workspace/Game Design/Project Status]] and [[AI & Game Workspace/Game Design/Decisions Log]]. Record what was actually tested; offline tests are never Studio verification.
