---
title: Claude Code Instructions
date: 2026-10-21
tags: [agents, workflow]
aliases: [Agent brief, AI instructions]
---

# Claude Code Instructions

**Claude's rules live in one place: the game repo's `CLAUDE.md`** (`lukb655/ROBLOXGAME101226`). This page explains the setup for Luke and any other AI; it is not a second rule list, so it can't contradict it.

## How a change flows (since 2026-10-21)
1. Claude Code (desktop or phone) does one **Roadmap chunk**, runs `bash tools/test.sh` when it touched logic or data, and commits straight to `main`.
2. That commit automatically adds a line to [[AI & Game Workspace/Changelog]] and pushes this vault.
3. On the PC, `git pull` in `C:\Dev\gridfall` → Studio's **Script Sync** loads the new scripts. If Studio asks, choose **Keep Disk**.
4. Luke playtests with the outline from the reply ([[AI & Game Workspace/Game Design/Test Plans]]).

ELI5: the repo is the recipe book, GitHub is the shared shelf, Script Sync is the cook who copies recipes from the book into Studio. Rojo was a second cook doing the same job, so they bumped into each other — it's gone.

## Which tool for which job
| Job | Use | Why |
|---|---|---|
| Building a Roadmap chunk (R, V, C, P) | **Claude Code** — "Do the next Roadmap chunk." | Reads only `CLAUDE.md` + one page, runs the offline tests, commits itself. Cheapest per line of code. |
| Design answers (S chunks) for one machine, mockups | **The Claude app (chat)** with both repos attached, or Claude Design for visuals | Needs back-and-forth with Luke; no code. |
| New systems, re-plans, audits (performance, security, saves, graphics), "why isn't this fun" | **Fable in the Claude app**, with [[AI & Game Workspace/AI Instructions/Fable Design Brief]] pasted in | Reads everything, checks the docs against the code, ends with chunks Opus can build. Keep these rare. |
| Live Studio debugging | Studio connection, only when Luke asks | Every Studio tool call is expensive. |
| Models | Blender connection, its own chunk | Gameplay chunks use code-built models. |

Model: **Opus** for new engines, views and specs; **Sonnet** for content rows, tuning numbers and small fixes. `/clear` between chunks.

## Where things live (one home each)
| What | Where |
|---|---|
| Rules for Claude | game repo `CLAUDE.md` |
| What changed, every commit | [[AI & Game Workspace/Changelog]] (automatic) |
| The plan + next chunk (ticked boxes) | [[AI & Game Workspace/Game Design/Roadmap]] (current phase only); Luke's plain-language version: [[Human Workspace/GRIDFALL Roadmap]] |
| Prototype direction + vertical-slice gate | [[AI & Game Workspace/Game Design/Exploration & Combat Prototype]] (prototype authority only until Luke validates and canonicalizes) |
| The gameplay loop, pay rules, work orders, Shop Rank, proof stamp | [[AI & Game Workspace/Game Design/Core Loop]] |
| What's built and tested | [[AI & Game Workspace/Game Design/Project Status]] |
| Phase 1 design (Mk1 parts, E-Forge outputs, item types, upgrade chips, Act 1 chain) | [[AI & Game Workspace/Game Design/First Gun Spec]] |
| Decisions | [[AI & Game Workspace/Game Design/Decisions Log]] + the topic page |
| E-Forge or Generator rework (prompts, panels, slide-open UI) | [[AI & Game Workspace/Game Design/UI & Screens]] §9 **and open** `References/Assets/UI/GRIDFALL_EForge_panels_operation.png` + `GRIDFALL_Generator_prompt_panel.png` |
| Any UI, HUD, menu, icon | [[AI & Game Workspace/Game Design/UI & Screens]] (Look section) **and open the image** `AI & Game Workspace/References/Assets/UI/GRIDFALL_HUD_Aplus_reference.png` |
| Merv, story contracts, factions, crates, raids | [[AI & Game Workspace/Game Design/Progression & Campaign]] (the § you need, e.g. §5b Merv) |
| Bench Mill / machining | [[AI & Game Workspace/Game Design/Bench Mill Spec]] |
| Custom-cut parts (two lines, saved shapes, weight, `PartShape` / `PartModel`) | [[AI & Game Workspace/Game Design/Custom-Cut Parts]] |
| Drill Press / drilling | [[AI & Game Workspace/Game Design/Drill Press Spec]] (+ Bench Mill Spec for what it reuses) |
| Models, Blender | [[AI & Game Workspace/AI Research & Training/Asset Generation Workflow]] + [[AI & Game Workspace/References/Reference Library]] |
| Rooms, forklift, trucks | [[AI & Game Workspace/Game Design/Facility Rooms & Logistics]] |
| Combat | [[AI & Game Workspace/Game Design/Wave Defense & Test Range]] |
| Products | [[AI & Game Workspace/Game Design/Products Catalog]] |

## Any AI editing this vault
- Write only in `AI & Game Workspace/`. `Human Workspace/` is Luke's (Claude updates it only when Luke asks).
- Read one topic page for the task, never the whole vault.
- For prototype/slice tasks, read [[AI & Game Workspace/Game Design/Exploration & Combat Prototype]] first. It governs prototype work, but does not silently supersede locked legacy decisions or canonical pages. Compare existing systems against it and classify retain/adapt/park only after Luke's slice playtest.
- Design change → topic page + one Decisions Log line. Finished chunk → tick it in the Roadmap, update its Project Status row.

Related: [[AI & Game Workspace/Rules & Standards/Development Quality Gates]]
