---
title: Claude Code Instructions
date: 2026-10-21
tags: [agents, workflow]
aliases: [Agent brief, AI instructions]
---

# Claude Code Instructions

**Claude's rules live in one place: the game repo's `CLAUDE.md`** (`lukb655/ROBLOXGAME101226`). This page explains the setup for Luke and any other AI; it is not a second rule list, so it can't contradict it.

## How a change flows (since 2026-10-21)
1. Claude Code (desktop or phone) edits scripts in the game repo and commits straight to `main`.
2. That commit automatically adds a line to [[AI & Game Workspace/Changelog]] and pushes this vault.
3. On the PC, `git pull` in `C:\Dev\gridfall` → Studio's **Script Sync** loads the new scripts. If Studio was closed and asks, choose **Keep Disk**.
4. Luke playtests in Studio.

ELI5: the repo is the recipe book, GitHub is the shared shelf, Script Sync is the cook who copies recipes from the book into Studio. Rojo was a second cook doing the same job, so they bumped into each other — it's gone.

## Where things live (one home each)
| What | Where |
|---|---|
| Rules for Claude | game repo `CLAUDE.md` |
| What changed, every commit | [[AI & Game Workspace/Changelog]] (automatic) |
| The plan + next task (ticked boxes) | [[AI & Game Workspace/Game Design/Roadmap]] |
| What's tested | [[AI & Game Workspace/Game Design/Project Status]] |
| Decisions | [[AI & Game Workspace/Game Design/Decisions Log]] + the topic page |

## Any AI editing this vault
- Write only in `AI & Game Workspace/`. `Human Workspace/` is Luke's.
- Read one topic page for the task, never the whole vault.
- Design change → topic page + one Decisions Log line. Finished task → tick it in the Roadmap.

Related: [[AI & Game Workspace/Rules & Standards/Development Quality Gates]]
