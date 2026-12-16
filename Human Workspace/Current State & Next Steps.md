# Current State & Next Steps

> [!tip] Update 2026-12-15 — launch, marketing, first five minutes
> The loop is closed and the rifle fires (proof run, ammo and repair landed today). New page: [[AI & Game Workspace/Game Design/Launch & Growth]] — concept check, marketing plan, and two new things you approved:
> - **Loaner rifle** (Roadmap O1–O3): Merv hands new players a beat-up Mk1 so they shoot within 2 minutes, then build a better one.
> - **Analytics** (Roadmap AN1–AN2): a funnel that shows exactly where players quit, read at the alpha.
>
> **Your next steps:** (1) run Gates 1 + 2 together with 3 testers and write their exact words in the Session Log; (2) decide whether custom-cut parts (Phase 2b) stay before launch; (3) start posting 15–30 s "machined it → shot it" clips and open a Discord. Claude Code order: F8c → O1 → O2 → O3 → AN1 → AN2.

Updated 2026-11-11 (Claude, Fable design pass you asked for: whole vault and game repo read, roadmap re-ordered, gameplay loop defined).

> [!summary] The short version
> The machines are good. The game around them is missing. Five machines work, but there is no rifle, nothing to do twice, quality doesn't change what you're paid, and Cells buy nothing. That is why testers say it lacks. The new order fixes those four things first and pushes every bit of detail work behind them.

## What I found
1. **The loop was never closed.** The game ends after 8 one-time contracts. The last one pays an Assembly Bench you can't place yet.
2. **Skill doesn't pay.** A Legendary receiver sells for 120 Cells. So does a Common one. No contract asks for quality.
3. **Cells have no job.** You start with 1000, scrap costs 5, gas is free, blueprints arrive free. There is nothing to save for.
4. **Detail got ahead of function.** Since Nov 3: glyphs, the button kit, look-at prompts, chip boxes, monitor lights and spinning Market views were built while the Assembly Bench and the rifle weren't.
5. **One real ordering bug:** the old plan wrote the code that turns parts into rifle stats (D7b) before deciding which part drives which stat (F1). That would have been written twice.

Full write-up with the evidence: [[AI & Game Workspace/Game Design/Core Loop]].

ELI5: you built a shop full of great tools and taught the player to use each one once. Nobody has hired them yet. The plan below gives them customers, pays more for good work, and puts things in the store worth buying.

## The loop we're building
**Take an order → buy stock → machine and print the parts → assemble → proof-fire → deliver → upgrade → better orders.**
You approved all six loop questions on 2026-11-11 and added **scavenging**: wrecks and supply crates around the map with chips, materials and parts. It's built in Phase 4, once the map blockout and the chips exist, so it's built once. Say "do it now" if you want it sooner.
Three loops, one inside the next: the cut (built, fun), the order (10–20 minutes), the shop (a session).

## Priority order
| # | Phase | What you get | You're done when testers say… |
|---|---|---|---|
| 1 | **Close the loop** | Assembly Bench, Mk1 rifle, pay that scales with quality, repeatable work orders | "I want to build a second rifle" |
| 2 | **Fire it** (minimum) | Shoot your rifle, proving yard, proof stamp, ammo, repair | "I could feel my good rifle from my bad one" |
| 3 | **Give Cells a job** | Shop Rank, chips that really change machines, order tiers | "I was saving up for…" |
| 4 | **Teach it + lay out the world** | Tutorial on the finished loop, garage size, map blockout, the extras you keep | A new player finishes alone |
| 5 | **Character and detail** | Sounds, A+ restyles, Blender machines with chip boxes, print models, map art | Nothing looks like a placeholder |
| 6 | 🚩 **Publish** | GRIDFALL: WEAPONSMITH | Alpha passes |

Chunk-by-chunk version Opus works from: [[AI & Game Workspace/Game Design/Roadmap]].

## Your next steps — in order
1. ~~Answer the six questions~~ — done 2026-11-11, all yes.
2. **Re-test the printer** (buy filament → print all three parts → deliver "Printed Furniture"). Function only; ignore how it looks.
3. In Claude Code with Opus: **"Do the next Roadmap chunk."** Keep saying it. The order is R0 → D7a (design chat, you present) → D7b → D7c-1 → D7c-2 → D7d → E1 → E2 → E3.
4. **Gate 1:** two or three testers play to their first rifle and one work order. Ask "do you want to build a second one, and why?" Write down their exact words.

## New rules for Opus (in the Roadmap)
- **Needs:** a chunk that depends on something unfinished or unanswered stops and tells you, instead of guessing.
- **Parking lot:** if you ask for a detail (a model, an icon, a prompt, a restyle) before Phase 5, Opus adds it to the list and says so. Say "do it now" to override. It's your game; this just makes the trade visible.

## Three things only you can decide (Phase 4, no rush)
Drones with player health, opt-in PvP, and a hotbar that holds every item with its own model are all locked for launch today. None is needed for the loop. Keep them for launch or move them to the first update — the Roadmap has a box for it.

## When to use Fable instead of Opus
New systems that touch server, client and saves; re-plans; audits (performance, security, saves, graphics); "why isn't this fun". The paste-in prompt: [[AI & Game Workspace/AI Instructions/Fable Design Brief]]. Everything else stays with Opus in Claude Code.

## What I couldn't check
- I haven't seen your testers' actual words. The diagnosis comes from the code and the vault. If they said something different, tell me and the plan gets adjusted.
- Nothing was run in Studio. Performance and feel claims need your numbers.

## Status language
**Planned**, **Implemented**, **Offline-tested**, **Studio-tested**, **Player-tested** are different things. A passing offline test is not a Studio test.
