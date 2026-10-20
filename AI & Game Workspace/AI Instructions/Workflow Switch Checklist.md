---
title: Workflow Switch Checklist
date: 2026-10-20
tags: [agents, workflow]
aliases: [Back to Script Sync, Rojo to Script Sync]
---

# Workflow Switch Checklist — Rojo → Script Sync (2026-10-20)

Luke's steps for moving GRIDFALL back to **Claude chat + Studio connection + Script Sync**. Claude already did its part: `CLAUDE.md`, `STATUS.md` and `docs/CHANGES.md` on game branch `feat/back-to-script-sync`, this vault page, and the agent brief. Why: [[AI & Game Workspace/Game Design/Decisions Log]] → Workflow.

ELI5: right now the scripts live in a folder and Rojo carries them into Studio. We're flipping it: Studio holds the master copy, and Script Sync carries it out to the folder so git can keep the history.

## A. Before turning Rojo off
- [ ] (Optional) Test `feat/hud-layout-fix` while Rojo still works, and merge it if it passes.
- [ ] Switch to `main` with Rojo connected and let it sync, so Studio has the newest code.
- [ ] **Back up the place:** File → Save to File As → `gridfall-backup-2026-10-20.rbxl`.
- [ ] Make the escape-hatch tag. Claude's push of it was cut off, so run this in PowerShell:
  `cd C:\Dev\gridfall` → `git tag last-rojo origin/main` → `git push origin last-rojo`

## B. Turn Rojo off
- [ ] In Studio, Rojo plugin → **Disconnect**. Close the PowerShell window running `rojo serve`.
- [ ] Plugins → Manage Plugins → disable Rojo, so it can't reconnect and overwrite Studio.

## C. Turn Script Sync back on
- [ ] `git fetch` → `git switch feat/back-to-script-sync` (docs only; no script changes).
- [ ] In Studio, link Script Sync the same way you had it before 2026-10-18:

| Studio | Folder |
|---|---|
| StarterPlayer › StarterPlayerScripts › **Client** | `C:\Dev\gridfall\src\Client\Client` |
| ServerScriptService › **Server** | `C:\Dev\gridfall\src\Server\Server` |
| ReplicatedStorage › **Shared** | `C:\Dev\gridfall\src\Shared\Shared` |
| ReplicatedFirst › **LoadingScreen** | `C:\Dev\gridfall\src\First` |

  If Studio asks which copy to keep, choose **Studio's**.
- [ ] Check with `git status`. Expected result:
  - ModuleScripts (`.luau`) and Server scripts (`.server.luau`): no changes.
  - LocalScripts: new `.local.luau` files next to the old `.client.luau` ones. Script Sync uses `.local`; Rojo used `.client`.
- [ ] Spot-check that one pair is identical (no output = good):
  `git diff --no-index src\Client\Client\HudBar.client.luau src\Client\Client\HudBar.local.luau`
- [ ] Remove the old Rojo names, then commit:
  `Get-ChildItem -Recurse src -Filter *.client.luau | Remove-Item`
  `git add -A` → `git commit -m "Script Sync file names"` → `git push`
- [ ] **If `git status` shows anything else changed, stop** and paste the output to Claude.
- [ ] Merge `feat/back-to-script-sync` (or tell Claude to).

## D. Claude app setup
- [ ] Work in the **Claude desktop app**, in Project **ROBLOXGAME101226**, with Roblox Studio open and its connection enabled.
- [ ] In each new chat, connect `C:\Dev\gridfall` and `C:\Dev\gridfall-vault` (**+ → Add folder**). Then Claude reads `STATUS.md` and the vault from your disk instead of GitHub.
- [ ] Paste the short block from the Project doc *GRIDFALL — chat instructions* into the Project's **instructions** field. Claude can't edit that field.

## E. Habits that save usage
- **Save a `.rbxl` backup at the start of each task** — Claude edits Studio live.
- **One task per chat.** Start a fresh chat for each task and say what it is: "UI task: …" or "Logic task: …".
- UI tasks: Claude takes **one** screenshot per change to check layout. Logic tasks: none.
- After each task you commit: `git switch -c feat/<name>` → `git add -A` → `git commit -m "<what>"` → `git push -u origin feat/<name>`. Merge after you playtest.
- **Claude Code** is optional, only for big logic-only jobs. Never let it and a Studio chat edit the same scripts at the same time. After it pushes, pull and check in Studio that the script actually changed before you play.
- **Other AIs (e.g. GPT-6 Astra):** one isolated job on its own branch, reading the same agent brief. Never on scripts Claude is working on.

Related: [[AI & Game Workspace/AI Instructions/Claude Code Instructions]] · [[AI & Game Workspace/Game Design/Test Plans]] · [[AI & Game Workspace/Game Design/Project Status]]
