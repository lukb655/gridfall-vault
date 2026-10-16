# Phase 1 — Audit and Design Pack

Made 2026-10-15 (Claude, docs only — no game code changed, **nothing Studio-verified**). Covers [[AI & Game Workspace/Game Design/Long-Term Roadmap]] Phase 1 ("Close the core loop"). **Revised twice the same day with Luke's answers** — those are locked in [[AI & Game Workspace/Game Design/Decisions Log]]; the rest are proposals.

> [!tip] Five-minute version
> 1. The vault was 5 commits behind the game. `main` is **`6717523`**, not `b94bb92`; the Rugged Terminal exists in code but wasn't in the vault. Fixed in [[AI & Game Workspace/Game Design/Project Status]].
> 2. Workflow: **Luke commits and pushes; Claude never pushes to `main` or loads into Studio.**
> 3. Two places for the economy: the **Terminal** (Mail = contracts, Market = buy blueprints + sell) and the **side bar** (Build with control hints, Inventory, Contract tracker ≤ 3, Robux Shop later).
> 4. Loop: Scrap → E-Forge → Refined Metal → **CNC Mill** → **Machined Metal** (one type, Rare) → **Mk1 Receiver**.
> 5. **Every machine is placed with a blueprint.** New players get 1 E-Forge + 1 Generator blueprint (built from Scrap Metal). First purchase = **CNC Blueprint**. Machines can be **moved** freely; **destroying** one refunds materials only — the blueprint is gone.
> 6. **Next:** Luke runs the Studio backlog in [[AI & Game Workspace/Game Design/Test Plans]]. Then Claude builds **Task 1: economy rules core** (no UI).

---

## 1. Verified current state

Checked 2026-10-15 against GitHub, not memory.

| Item | Verified |
|---|---|
| Game code | `lukb655/ROBLOXGAME101226`, `main` = `6717523` (2026-10-13 22:50 ET). Last 5 commits by Luke: `37ebfd1` Terminal v1 → `9f8378c` login freeze fix → `4161ae7` / `9243144` Field Unit look + Theme kit + machine detail parts → `6717523` icon art. |
| Offline tests | `tests/logic.spec.luau`: **58 passed, 0 failed** on `6717523` (re-run with Luau CLI). None cover the Terminal. |
| Old branches | `milestone/forge-power`, `milestone/salvage`, `milestone/forge-v2` merged. `fix/shutdown-save` (`2c074b7`) and `feature/inventory-economy` (`df3f929`) are **stale**: their work reached `main` another way (`b898962`). Merging them would revert ~6,600 lines. Don't merge. |
| Terminal | Placeable `Terminal` (limit 1, free), login zoom, Mail = client-side welcome note, Market = "offline". Remotes: `OpenTerminal`, `GetTerminalInfo` only. **No contracts, selling or buying exist.** |
| Economy | `cells = 100` at start; `Inventory.grantCells` / `spendCells` exist but only DevTools calls them. No contract or purchase save fields. |
| Catalog | Materials `SalvagedMetal` (Scrap Metal), `RefinedMetal`, `PolymerComposite`, `ElectronicComponents`; components `FrameHousing`, `GripAssembly`, `SightingModule`, `ControlModule`. **No Machined Metal item** (only `assets/icons/MachinedMetal.png`). |
| Machines | `Furnace` (E-Forge, `RefineScrap`), `Generator` (15 kW, gas `runTime = 900` s), `Printer` (visuals only). E-Forge + Generator cost 4 Refined Metal each; starter grant 8 Refined + 5 Scrap. |
| Build costs | `BuildService` cost lines accept **any item** and refund exactly what was paid (`record.paid`). A blueprint can be a cost line with no new placement code. |
| Studio verification | Not done for: Forge v2/hotbar/inventory; 24 slots/gas; side bar shortcuts; Terminal + Field Unit + detail parts + icons (checklist added to [[AI & Game Workspace/Game Design/Test Plans]]). |

## 2. Discrepancies found (all fixed in the vault)

| # | Where | Said | Reality |
|---|---|---|---|
| D1 | [[AI & Game Workspace/Game Design/Project Status]] | `main = b94bb92` | `main = 6717523`, Terminal missing |
| D2 | [[AI & Game Workspace/AI Instructions/Claude Code Instructions]], [[AI & Game Workspace/Game Design/Decisions Log]] | Claude pushes + loads Studio | Luke commits/pushes (repo `CLAUDE.md`, 2026-10-14) |
| D3 | Repo `CLAUDE.md` vs vault | Decisions logged in `docs/GSD.md` | Vault = decisions/status/tests; GSD = technical notes + progress log |
| D4 | Roadmaps, [[AI & Game Workspace/Game Design/Core Loop - MVP]] | Order board + Cells shop on the side bar | Terminal Mail + Market; side bar Shop is now Robux (Luke) |
| D5 | Decisions Log "Locked" | Rarity per instance; Iron Ore Forge recipe; 3+ machined tiers | Superseded (marked, not deleted) |
| D6 | Decisions Log / Test Plans | Gas tank 300 s | `runTime = 900` |
| D7 | `docs/GSD.md` | "Machined Stock" + "MK1 Receiver" | Now Machined Metal (one type) + `Mk1Receiver` |

## 3. Interface architecture

**Terminal (at your desk) = the Cells economy.**
- **Mail** — contracts arrive as emails from survivors. Replaces the order board. Deliver from your backpack at the desk.
- **Market** — **Buy** (blueprints now; more later) and **Sell** (instant, low base price).

**Side bar (anywhere) = navigation + tracking** (Luke, 2026-10-15)
| Button | Shortcut (proposal) | What |
|---|---|---|
| Build | B / Y (exists) | Build mode; **control hints shown on screen** for the device in use |
| Inventory | I / D-pad Up (exists) | Backpack |
| Contracts | C / D-pad Down | **Tracker: up to 3 active contracts on screen**, each with have/need progress |
| Shop | H / D-pad Right (already reserved) | **Robux store** (developer products / passes). Button can show "Coming soon" in Phase 1; real store comes with monetization |

Why split it this way: earning and spending Cells is tied to a place (your desk), which gives the plot a front office. Tracking and Robux are things you want from anywhere.

Server rule: every Terminal economy remote checks the player owns a placed Terminal **and stands within ~12 studs of it** (same pattern as Generator refuel). The tracker is read-only.

## 4. Phase 1 loop

```
Scrap Pile ─Multitool─▶ Scrap Metal ─E-Forge─▶ Refined Metal ─CNC Mill─▶ Machined Metal ─CNC Mill─▶ Mk1 (component)
     │                                              │                                                   │
 builds E-Forge + Generator                    builds CNC (+ blueprint)                    Mail contract / Sell → Cells
                                                                       Cells ─Market─▶ CNC Blueprint (item, 1 per machine)
```

### Blueprints for every machine — locked (Luke)
- **Starter grant = 1 E-Forge Blueprint + 1 Generator Blueprint** (nothing else). Placing costs that blueprint + **Scrap Metal** (6 each, TBD). So a new player builds exactly one of each from scrap they gathered. ELI5: you start with two instruction sheets; each one lets you build one machine out of junk.
- More E-Forges / Generators / CNCs = buy another blueprint in the Market.
- **Move** a placed machine any time (no blueprint needed; its deck, job and gas stay with it).
- **Destroy** a machine → its **materials** come back, the **blueprint does not**. Rebuilding needs a new blueprint.
- The Rugged Terminal stays free and blueprint-less (1 per plot, move only).
- Existing saves: machines already placed are kept and refund what they were paid if destroyed. Players who already got the old grant keep it; the new grant only goes to saves that never got a grant (`starterGranted` stays the flag).

**Code impact (verified 2026-10-15):** build costs already accept any item and refund `record.paid` — the refund just needs to skip Blueprint lines. **Moving doesn't exist yet** (BuildService has place + remove only; removal is refused while a job is loaded). Needs a new `BuildService.move(placedId, gx, gz, rot)` that reuses place validation, ignores the machine's own cells, and keeps the same placed id so jobs and gas carry over, plus a Move control in build mode.

### Second machine: CNC Mill (id `CncMill`) — locked
Display name "Kestrel VM-1" (TBD). Data-driven like the E-Forge: deck, power, gas, offline jobs and panel for free. Power 10 kW (TBD) → with the E-Forge on one 15 kW Generator they can't both run; the player learns to build a second Generator.

### Machined Metal — locked
> **Renamed for players: "Metal Billet"** (Luke, 2026-10-15). Id stays `MachinedMetal`; next family's last step becomes **Aluminum Billet**. Older lines below keep the old name.

**One type, `MachinedMetal`, always Rare. No tiers.** Supersedes "every base resource gets at least 3 machined tiers". Next material family (after Phase 1): **Alumiscrap → Refined Aluminum → Machined Aluminum** (Luke). Ids are created at that milestone.

### First component: Mk1 Receiver — locked
New id **`Mk1Receiver`** (spelled "Receiver"), fictional and abstract. `FrameHousing` stays for a later part. Output Common for Phase 1 (no rarity rolls).

### Recipes (numbers TBD)
| Id | Machine | In → Out | Time |
|---|---|---|---|
| `RefineScrap` (exists) | E-Forge | 1 Scrap Metal → 1 Refined Metal | 20 s |
| `MillMetal` | CNC Mill | 1 Refined Metal → 1 Machined Metal | 30 s |
| `MillMk1Receiver` | CNC Mill | 2 Machined Metal → 1 Mk1 Receiver | 45 s |

**Code limit:** the machine panel only shows a recipe's first input and no count (`MachineService.buildInfo` → `recipe.inputs[1]`). `MillMk1Receiver` needs a "2 ×" display.

### First purchase: CNC Blueprint (`CncBlueprint`) — locked
- Bought in the Terminal **Market** with Cells; lands **in the backpack** as an item (category Blueprint, 1 per slot, no rarity).
- **One blueprint builds one CNC.** Placing a CNC costs: 1 CNC Blueprint + 6 Refined Metal (TBD). A second CNC needs a second blueprint.
- This is the existing build-cost system: the blueprint is just another cost line, taken when placed.
- Moving it is free; destroying it refunds the 6 Refined Metal but not the blueprint.
- Price 200 Cells (TBD) = exactly what contract 1 pays, so "your first job pays for your first blueprint".

### Three introductory contracts (fixed, sequential, numbers TBD)
| | **C1 "Lights On"** (`IntroRefined`) | **C2 "Bar Stock"** (`IntroMachined`) | **C3 "First Mk1"** (`IntroMk1`) |
|---|---|---|---|
| Purpose | First chain end to end, first pay | Second machine + power budget | First firearm component |
| Prerequisite | Terminal placed (arrives on first login) | C1 done | C2 done |
| Deliver | 4 Refined Metal | 2 Machined Metal | 1 Mk1 |
| Reward | **200 Cells** (= CNC Blueprint) | **150 Cells** | **300 Cells** |
| Teaches | Multitool, blueprints + building from scrap, gas, E-Forge deck, Terminal, Mail, tracker | Market Buy, CNC blueprint + Refined Metal cost, **power budget**: one Generator can't run E-Forge + CNC together | Two-step recipe on one machine, component rarity, planning the full chain |

**Power, without forcing a purchase:** CNC 10 kW + E-Forge 10 kW > one 15 kW Generator. The player can simply run them one after the other (refine first, then mill). A **Generator Blueprint** (100 Cells, TBD) is the first real *choice* after C2: buy a second Generator to run both at once, save for a second E-Forge, or sell.

Contracts appear in the tracker automatically (max 3 at once; Phase 1 only ever has one active). Starting Cells: proposal **0** (today 100) so contract 1 is the first money.

### Sell (Luke: allowed, not encouraged before the CNC)
Base prices (TBD): Scrap 1 · Refined 4 · Machined 10 · Mk1 Receiver 40 Cells. Selling metal *can* buy the blueprint (50 Refined Metal ≈ a long grind), but contract 1 is far faster. After the CNC, a Mk1 Receiver sells for 10× the metal in it. Sell takes lowest rarity first, max 24 items per request.

## 5. Reusable interfaces (smallest set)

Pattern already in the repo: **data in `Shared/Data`, rules in a pure server module (offline-testable, changes `data` directly like `MachineJobs`), thin remote layer, `Inventory.notify` after.**

| New / changed | What |
|---|---|
| `Shared/Data/Contracts.luau` (new) | `order`, `byId[id] = { title, sender, body, requires = {ids}, deliver = {{itemId, count, minRarity?}}, reward = { cells } }`, `maxActive = 3` |
| `Shared/Data/Market.luau` (new) | `buy[id] = { itemId = "CncBlueprint", price }` (also E-Forge / Generator blueprints), `sell[itemId] = basePrice` (blueprints not sellable) |
| `Server/EconomyRules.luau` (new, pure) | `active(data)`, `deliver(data, id, ctx)`, `buy(data, offerId, requestId, ctx)`, `sell(data, itemId, count, ctx)`. Each: **every check first, then every change, no yields**; returns `ok, message, receipt`. |
| `SaveSchema` TEMPLATE + sanitize | `contracts = {}` (`[id] = { doneAt }`), `purchases = {}` (recent request ids for duplicate protection). String keys, no schema bump (same as `salvageReadyAt`). |
| `Items` | `MachinedMetal` (Material, Rare), `Mk1Receiver` (Component), `EForgeBlueprint`, `GeneratorBlueprint`, `CncBlueprint` (category Blueprint, 1 per slot, no rarity) |
| `Placeables` | Costs: E-Forge = EForgeBlueprint + 6 Scrap; Generator = GeneratorBlueprint + 6 Scrap; `CncMill` = CncBlueprint + 6 Refined Metal |
| `Recipes` | `MillMetal`, `MillMk1Receiver` |
| `BuildService` | Destroy refunds non-blueprint lines only; new `move(placedId, gx, gz, rot)` keeping the placed id |
| `MachineService` | Starter grant becomes 1 E-Forge Blueprint + 1 Generator Blueprint (same `starterGranted` flag, so nobody is granted twice) |
| `TerminalService` | `GetMail`, `DeliverContract(id)`, `GetMarket`, `BuyMarket(offerId, requestId)`, `SellItems(itemId, count)` — types, ownership, terminal proximity, 0.2 s cooldown |
| Client | Contract tracker panel + side bar Contracts button; Shop button placeholder; panel "2 ×" input count |

Not touched: save session lock, slot rules, MachineJobs, PowerService. BuildService changes are small (refund filter + move).

**Duplicate-request protection.**
- Delivering: a contract is marked done in the same step as paying, so a repeat says "Already completed".
- **Buying blueprints is now a repeatable purchase**, so a double-click could buy two. The client sends a fresh `requestId` per press; the server remembers recent ids (saved, last ~20) and answers a repeat with the original result. Plus the 0.2 s cooldown.
- Selling is bounded by what you own.
- Future Robux store: Roblox `ProcessReceipt` must be idempotent the same way (record the `PurchaseId` before granting).

Doc fix to include in Task 1: `Inventory.luau` says it's "the ONLY place that changes items or Cells", but `MachineJobs` already changes `data.inventory`. Update the comment.

## 6. Implementation sequence (one chat each)

0. **Luke:** run the Studio backlog in [[AI & Game Workspace/Game Design/Test Plans]]; answer [[#Still open]].
1. **Task 1 — Economy rules core (no UI, offline-verifiable)** — ✅ done 2026-10-15 on review branch `feature/economy-core` (`044df96`, 73/73 offline tests; merge pending Luke). `Contracts.luau`, `Market.luau`, `EconomyRules.luau`, save fields, items (`MachinedMetal`, `Mk1Receiver`, the 3 blueprints), ~14 tests: deliver once, repeat refused, prerequisites, missing items change nothing, max 3 active, buy + same `requestId` twice = one blueprint, insufficient Cells, backpack full refuses buy, sell caps/lowest rarity first, garbage save fields cleaned.
2. **Task 2 — Blueprints + Move** — ✅ done 2026-10-15 (Studio-tested by Luke, merged): blueprint items, new starter grant, blueprint + Scrap costs, destroy refunds materials only, `BuildService.move` + Move control in build mode. Tests: blueprint consumed on place, not returned on destroy, move keeps job/gas, no blueprint = refused. **Ship these together** — changing the grant without the costs strands new players.
3. **Task 3 — CNC** — ✅ done 2026-10-15 (Luke tested: each Mk1 load takes 2 Machined Metal; the deck slot just doesn't show "×2" — fixed in Task 5b). Merged to `main` with the generator look, Refined Metal icon and Dev panel: `CncMill` + recipes, panel "2 ×", CNC visuals.
4. **Task 4 — Terminal remotes** — ✅ done 2026-10-15 (Studio-tested, on `main`), combined with Tasks 5 + 5b on branch `feature/phase1-ui` (101/101 offline tests); was `feature/terminal-remotes` (97/97 offline tests), awaiting Studio test: `GetEconomy` / `DeliverContract` / `BuyOffer` / `SellItem`, stand at your own Terminal (14 studs), cooldown, screen shows waiting contracts. Cells were already live on the desktop status bar.
5. **Task 5 — UI** — ✅ done 2026-10-15 (Studio-tested, on `main`): Mail + Market apps (Field Unit kit), side bar Contracts tracker + Shop placeholder, build-mode control hints.
5b. **Task 5b — CNC screen** — ✅ done 2026-10-15 (Studio-tested, on `main`). Unlocks read `data.contracts` (no new save field). (Luke 2026-10-15): Terminal-style full screen for the CNC Mill, same Field Unit kit. **Materials** tab (all machinable metals, locked ones shown with a lock icon) + **Parts** tab (Mk1 Receiver, later components, locked ones shown). Recipe cards with real input counts, time, "enough for N"; deck slots with "×N" badges; load / unload / hold-to-start / collect, controller-first. Unlock state comes from contracts (finishing a contract unlocks a resource node + machining it) — needs a small `unlocks` save field + data saying which contract unlocks what. E-Forge keeps its simple panel. Built after Task 4, alongside Task 5 (shared UI kit).
6. **Task 6 — Studio playtest** + a cold playtest by someone new.
- *Later, maybe:* resource / material / component **catalog** screen (everything unlockable, tracked). Restructure item data only if the catalog needs it.

## 7. Decisions

### Locked by Luke (2026-10-15)
- Ids `CncMill` and `MachinedMetal`.
- Machined Metal is one resource, Rare only, no tiers. Next family: Alumiscrap → Refined Aluminum → Machined Aluminum.
- No starter grant; the Multitool and Scrap Piles are enough to start.
- CNC is a **blueprint item** bought in the shop, kept in the backpack, used up by placing **one** CNC. Same rule for every machine.
- Component id `Mk1Receiver`.
- E-Forge + Generator built from Scrap Metal; starter grant = 1 E-Forge Blueprint + 1 Generator Blueprint, so one of each at start.
- Machines can be **moved**; **destroying** returns materials only, never the blueprint.
- Next material family: **Alumiscrap → Refined Aluminum → Machined Aluminum**.
- Side bar: Robux Shop, Contract tracker (max 3 on screen), Build button with control hints.
- Sell exists but stays low-value until the CNC; Mk1s are worth far more than metal.

### Proposed by Claude (confirm or change)
- Terminal = Cells economy (Mail + Market); side bar Shop = Robux only.
- 3 fixed contracts + rewards as in §4; blueprint 200 Cells; starting Cells 0.
- Amounts: 6 Scrap per E-Forge/Generator, 6 Refined Metal per CNC; Generator Blueprint 100 Cells; moving allowed while a job runs.
- Contracts shortcut C / D-pad Down.

### Still open
Nothing blocking Task 1. Numbers (prices, rewards, times, kW, scrap costs) stay TBD until the first playtest.

## 8. Acceptance criteria (Phase 1 done when…)
- A brand-new player with only the 2 starter blueprints builds an E-Forge + Generator from scrap, finishes C1 at the Terminal within ~6 min, no help.
- Each contract consumes exactly its items and pays exactly once; spam changes nothing; the tracker matches.
- A double-pressed Buy gives exactly one blueprint; a refused delivery/buy/sell changes nothing and says why.
- No blueprint → can't place; one blueprint → exactly one machine. Moving keeps the machine and its job/gas; destroying returns materials but not the blueprint.
- CNC jobs behave like the E-Forge (deck, power, gas, offline finish, partial collect).
- Contracts, Cells, blueprints, machines and jobs survive leave/rejoin and server shutdown.
- Offline tests cover every economy rule; the Studio checklist below passes (Luke).

## 9. Future Studio checklist (run after Task 5 — **not runnable yet**)
Moves into [[AI & Game Workspace/Game Design/Test Plans]] when the code exists.
- [ ] Fresh save: backpack holds 1 E-Forge Blueprint + 1 Generator Blueprint only; build both from scrap; a second E-Forge is refused (no blueprint); Mail shows C1; tracker shows C1 with "0 / 4 Refined Metal".
- [ ] Deliver C1 with 3 Refined Metal → refused, nothing removed. With 4 → removed once, +200 Cells, C2 arrives in Mail + tracker.
- [ ] Spam Deliver → paid once. Away from the desk (command bar) → refused.
- [ ] Market: buy CNC Blueprint (double-click / hold A) → exactly 1 in the backpack, −200 Cells once.
- [ ] Build bar: CNC needs blueprint + 6 Refined Metal; place → both used up. **Move** it (with a job loaded) → same machine, job and gas intact. **Destroy** it → 6 Refined Metal back, no blueprint; placing again is refused.
- [ ] CNC + E-Forge on one Generator: second machine refuses with a clear power reason; a second Generator fixes it.
- [ ] Machined Metal shows Rare; Mk1 Receiver recipe panel shows "2 ×"; collect with a full backpack takes only what fits.
- [ ] Deliver C2, C3. Sell: metal pays little, Mk1 Receiver much more, lowest rarity first; blueprints can't be sold.
- [ ] Leave mid-job and rejoin; stop Play right after a delivery or purchase → no double pay, nothing lost.
- [ ] Side bar: Contracts (C / D-pad Down) opens the tracker; Shop shows its placeholder; Build shows control hints. Whole flow works on controller. No red errors.

## 10. Risks
- **Stacking on untested work:** four Studio test plans are still unrun.
- **New-player dead end** if the starter grant is removed before build costs change — ship both in the same task.
- **Id lock-in:** `MachinedMetal`, `CncMill`, `Mk1Receiver` and the blueprint ids are permanent once saved.
- **Destroy is now costly:** make the confirm prompt say the blueprint will be lost, so nobody destroys when they meant to move.
- **Repeatable purchases** need the request-id guard, not just a cooldown.
- **Backpack pressure:** blueprints take a slot each in a 24-slot backpack (new players start with 2 used).
- **Robux store** needs Roblox's receipt rules and the maturity questionnaire — keep it out of Phase 1 beyond a placeholder button.
