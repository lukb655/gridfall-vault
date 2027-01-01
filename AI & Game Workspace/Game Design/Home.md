---
title: Apocalypse Machinist — Project Home
date: 2026-10-21
tags: [index]
aliases: [home, Master outline]
---

# Apocalypse Machinist — Project Home (was GRIDFALL)

The master outline. Every page in the vault is one click from here.

> [!abstract] In one line
> **Make it. Machine it. Assemble it. Fire it.** A Roblox hands-on manufacturing game: you run every machine yourself, build fictional weapons, ammo, armor, accessories and explosives in a workshop that grows room by room, then fill work orders with them and shoot them. PvP only if both players opt in.

## Start here
- [[Human Workspace/Current State & Next Steps]] — where things stand and what's next (short, for Luke).
- [[Human Workspace/Session Log]] — latest handoffs.

## Design (what the game is)
- [[AI & Game Workspace/Game Design/Launch Plan]] — **the whole launch game on one page** (2026-12-25). Start here.
- [[AI & Game Workspace/Game Design/Core Loop]] — **the gameplay loop** (cut → order → shop), why testers said it lacked, and the six proposals waiting for Luke (2026-11-11).
- [[AI & Game Workspace/Game Design/Game Direction]] — **the current direction**: pitch, pillars, loop, machines, setting, safe-abstraction rule.
- [[AI & Game Workspace/Game Design/Progression & Campaign]] — **locked v2:** end goal (Relight + MERIDIAN), 4 acts, machine unlock order, factions (start with the Wire Jockeys), **Merv** (§5b: scanner, supply crates, weapons, re-flash), skill trees, plot raids.
- [[AI & Game Workspace/Game Design/Story & Lore]] — **who the player is and why they're here**: the lost family, the shady company, lore in the valley (2026-12-31, early draft).
- [[AI & Game Workspace/Game Design/First Gun Spec]] — **Phase D:** the Mk1 rifle's parts, the four new machines, saved ids, the Act 1 contract chain.
- [[AI & Game Workspace/Game Design/Products Catalog]] — weapons, ammo, armor, accessories, explosives.
- [[AI & Game Workspace/Game Design/Bench Mill Spec]] — the first hands-on machine (3D view, controls, scoring, models).
- [[AI & Game Workspace/Game Design/Custom-Cut Parts]] — **player-shaped parts (2026-11-12):** two lines, free band, weight, saved shapes built from merged blocks; stock and grip move to the mill; built in Roadmap Phase 2b.
- [[AI & Game Workspace/Game Design/UI & Screens]] — **the UI style (clean dark + safety orange)**, menus, Merv's tutorial, HUD, Electricity bar.
- [[AI & Game Workspace/Game Design/Wave Defense & Test Range]] — PvE combat.
- [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]] — premade rooms, crates, forklift, trucks, rebirth.
- [[AI & Game Workspace/Game Design/Decisions Log]] — every current decision + what changed.
- [[AI & Game Workspace/Game Design/Launch & Growth]] — **is it a good concept, first five minutes (loaner rifle), analytics, marketing and launch** (2026-12-15).

## Plan and status
- [[AI & Game Workspace/Game Design/Roadmap]] — the current phase in **chunks** (one per session), later phases as goals. Finished work and old detail: [[AI & Game Workspace/Game Design/Roadmap Archive]].
- [[AI & Game Workspace/Game Design/Asset Creation Roadmap]] — every sound, animation and model still to make, and who makes it.
- [[AI & Game Workspace/Changelog]] — every game commit, added automatically.
- [[AI & Game Workspace/Game Design/Project Status]] — what's on `main` and how it was tested.
- [[AI & Game Workspace/Game Design/Test Plans]] — Luke's Studio checklists.
- [[AI & Game Workspace/Roblox Data/Data & Systems Index]] — code modules, data files, saved ids.

## How we work
- [[AI & Game Workspace/AI Instructions/Fable Design Brief]] — the paste-in brief for Fable design, re-plan and audit sessions (Fable plans, Opus builds).
- [[AI & Game Workspace/AI Instructions/Claude Code Instructions]] — how a change flows, which tool for which job, where things live (the rules themselves are the game repo's `CLAUDE.md`).
- [[AI & Game Workspace/Rules & Standards/Development Quality Gates]] — status labels and checklists.
- [[AI & Game Workspace/AI Research & Training/Asset Generation Workflow]] — Blender model pipeline.
- [[AI & Game Workspace/AI Research & Training/Video Research - Game Design]] — **six YouTube transcripts on retention, loops, UI, monetization and fun**, checked against the vault: what's confirmed, new proposals, conflicts with locked rules, how to re-run it (2026-12-16).
- [[AI & Game Workspace/References/Reference Library]] — visual direction, palette, design canvases and their PNG exports.

## Repos
- Game code: `lukb655/ROBLOXGAME101226` (local `C:\Dev\gridfall`, loaded into Studio by Script Sync). Every commit is logged in [[AI & Game Workspace/Changelog]].
- This vault: `lukb655/gridfall-vault` — the single source of truth for decisions, status, plan and tests. Pull with Obsidian Git after Claude or ChatGPT push.

## Shared-source rule
Read only the topic page a task needs (search [[AI & Game Workspace/Game Design/Decisions Log]] for past decisions). Record what was actually tested; offline tests are never Studio verification.
