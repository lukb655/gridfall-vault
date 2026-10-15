# Phase 1 — Audit and Design Pack

Made 2026-10-15 (Claude, docs only — no game code changed, **nothing Studio-verified**). Covers [[Long-Term Roadmap]] Phase 1 ("Close the core loop"). **Revised the same day with Luke's answers** — those are now locked in [[Decisions Log]]; the rest are proposals.

> [!tip] Five-minute version
> 1. The vault was 5 commits behind the game. `main` is **`6717523`**, not `b94bb92`; the Rugged Terminal exists in code but wasn't in the vault. Fixed in [[Project Status]].
> 2. Workflow: **Luke commits and pushes; Claude never pushes to `main` or loads into Studio.**
> 3. Two places for the economy: the **Terminal** (Mail = contracts, Market = buy blueprints + sell) and the **side bar** (Build with control hints, Inventory, Contract tracker ≤ 3, Robux Shop later).
> 4. Loop: Scrap → E-Forge → Refined Metal → **CNC Mill** → **Machined Metal** (one type, Rare) → **Mk1 Receiver / Mk1 Frame** (name pending). First purchase = a **CNC Blueprint** item: one blueprint builds one CNC.
> 5. ⚠️ **Removing the starter grant creates a dead end** — the E-Forge and Generator cost Refined Metal, which only the E-Forge makes. Fix proposed in §4 (build them from Scrap Metal).
> 6. **Next:** Luke picks the component name + the 3 small items in [[#Still open]], runs the Studio backlog in [[Test Plans]]. Then Claude builds **Task 1: economy rules core** (no UI).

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
| Studio verification | Not done for: Forge v2/hotbar/inventory; 24 slots/gas; side bar shortcuts; Terminal + Field Unit + detail parts + icons (checklist added to [[Test Plans]]). |

## 2. Discrepancies found (all fixed in the vault)

| # | Where | Said | Reality |
|---|---|---|---|
| D1 | [[Project Status]] | `main = b94bb92` | `main = 6717523`, Terminal missing |
| D2 | [[Claude Code Instructions]], [[Decisions Log]] | Claude pushes + loads Studio | Luke commits/pushes (repo `CLAUDE.md`, 2026-10-14) |
| D3 | Repo `CLAUDE.md` vs vault | Decisions logged in `docs/GSD.md` | Vault = decisions/status/tests; GSD = technical notes + progress log |
| D4 | Roadmaps, [[Core Loop - MVP]] | Order board + Cells shop on the side bar | Terminal Mail + Market; side bar Shop is now Robux (Luke) |
| D5 | Decisions Log "Locked" | Rarity per instance; Iron Ore Forge recipe; 3+ machined tiers | Superseded (marked, not deleted) |
| D6 | Decisions Log / Test Plans | Gas tank 300 s | `runTime = 900` |
| D7 | `docs/GSD.md` | "Machined Stock" + "MK1 Receiver" | Now Machined Metal (one type); component name pending |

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

### ⚠️ Starter grant removed → the first machines need a new cost
Luke: no starter grant; the player gets going with the Multitool and Scrap Piles. Today the E-Forge and Generator cost **4 Refined Metal** each, and Refined Metal only comes from the E-Forge — so a brand-new player could never build anything.

**Proposal:** E-Forge and Generator cost **Scrap Metal** (6 each, TBD). Refined Metal becomes the CNC's build material. ELI5: you build your first furnace out of junk; you need the furnace's metal to build the fancier machine. Data-only change in `Placeables.luau`; objects already placed still refund what they were paid (Refined Metal), so nobody loses anything. Players who already got the old grant keep it.

### Second machine: CNC Mill (id `CncMill`) — locked
Display name "Kestrel VM-1" (TBD). Data-driven like the E-Forge: deck, power, gas, offline jobs and panel for free. Power 10 kW (TBD) → with the E-Forge on one 15 kW Generator they can't both run; the player learns to build a second Generator.

### Machined Metal — locked
**One type, `MachinedMetal`, always Rare. No tiers.** Supersedes "every base resource gets at least 3 machined tiers". Later material families follow the same 3 steps, e.g. **Exotic Metal → Refined Exotic Metal → Machined Exotic Metal** (fictional, or a real metal like titanium/aluminum — open).

### First component — name pending
"Mk1 Receiver" or "Mk1 Frame" (Luke to pick). Either way, **don't reuse `FrameHousing`**: make a new id that matches the chosen name (`Mk1Receiver` or `Mk1Frame`) and leave `FrameHousing` for a later part. Output Common for Phase 1 (no rarity rolls).

### Recipes (numbers TBD)
| Id | Machine | In → Out | Time |
|---|---|---|---|
| `RefineScrap` (exists) | E-Forge | 1 Scrap Metal → 1 Refined Metal | 20 s |
| `MillMetal` | CNC Mill | 1 Refined Metal → 1 Machined Metal | 30 s |
| `MillMk1` | CNC Mill | 2 Machined Metal → 1 Mk1 | 45 s |

**Code limit:** the machine panel only shows a recipe's first input and no count (`MachineService.buildInfo` → `recipe.inputs[1]`). `MillMk1` needs a "2 ×" display.

### First purchase: CNC Blueprint (`CncBlueprint`) — locked
- Bought in the Terminal **Market** with Cells; lands **in the backpack** as an item (category Blueprint, 1 per slot, no rarity).
- **One blueprint builds one CNC.** Placing a CNC costs: 1 CNC Blueprint + 6 Refined Metal (TBD). A second CNC needs a second blueprint.
- This is the existing build-cost system: the blueprint is just another cost line, taken when placed.
- **Picking the CNC back up** returns what was paid — blueprint included — so moving a machine never destroys it (proposal; see [[#Still open]]).
- Price 200 Cells (TBD) = exactly what contract 1 pays, so "your first job pays for your first blueprint".

### Three introductory contracts (fixed, sequential, numbers TBD)
| | **C1 "Lights On"** (`IntroRefined`) | **C2 "Bar Stock"** (`IntroMachined`) | **C3 "First Mk1"** (`IntroMk1`) |
|---|---|---|---|
| Purpose | First chain end to end, first pay | Second machine + power budget | First firearm component |
| Prerequisite | Terminal placed (arrives on first login) | C1 done | C2 done |
| Deliver | 4 Refined Metal | 2 Machined Metal | 1 Mk1 |
| Reward | **200 Cells** (= CNC Blueprint) | **150 Cells** | **300 Cells** |
| Teaches | Multitool, building from scrap, gas, E-Forge deck, Terminal, Mail, tracker | Market Buy, blueprint in backpack, CNC build cost, second Generator | Two-step recipe on one machine, component rarity, planning the full chain |

Contracts appear in the tracker automatically (max 3 at once; Phase 1 only ever has one active). Starting Cells: proposal **0** (today 100) so contract 1 is the first money.

### Sell (Luke: allowed, not encouraged before the CNC)
Base prices (TBD): Scrap 1 · Refined 4 · Machined 10 · Mk1 40 Cells. Selling metal *can* buy the blueprint (50 Refined Metal ≈ a long grind), but contract 1 is far faster. After the CNC, an Mk1 sells for 10× the metal in it. Sell takes lowest rarity first, max 24 items per request.

## 5. Reusable interfaces (smallest set)

Pattern already in the repo: **data in `Shared/Data`, rules in a pure server module (offline-testable, changes `data` directly like `MachineJobs`), thin remote layer, `Inventory.notify` after.**

| New / changed | What |
|---|---|
| `Shared/Data/Contracts.luau` (new) | `order`, `byId[id] = { title, sender, body, requires = {ids}, deliver = {{itemId, count, minRarity?}}, reward = { cells } }`, `maxActive = 3` |
| `Shared/Data/Market.luau` (new) | `buy[id] = { itemId = "CncBlueprint", price }`, `sell[itemId] = basePrice` |
| `Server/EconomyRules.luau` (new, pure) | `active(data)`, `deliver(data, id, ctx)`, `buy(data, offerId, requestId, ctx)`, `sell(data, itemId, count, ctx)`. Each: **every check first, then every change, no yields**; returns `ok, message, receipt`. |
| `SaveSchema` TEMPLATE + sanitize | `contracts = {}` (`[id] = { doneAt }`), `purchases = {}` (recent request ids for duplicate protection). String keys, no schema bump (same as `salvageReadyAt`). |
| `Items` | `MachinedMetal` (Material, Rare), `CncBlueprint` (category Blueprint), Mk1 component |
| `Placeables` | `CncMill` with `cost = { CncBlueprint ×1, RefinedMetal ×6 }`; E-Forge / Generator cost → Scrap Metal |
| `Recipes` | `MillMetal`, `MillMk1` |
| `MachineService` | Remove the starter grant (keep the `starterGranted` flag so nobody is re-granted) |
| `TerminalService` | `GetMail`, `DeliverContract(id)`, `GetMarket`, `BuyMarket(offerId, requestId)`, `SellItems(itemId, count)` — types, ownership, terminal proximity, 0.2 s cooldown |
| Client | Contract tracker panel + side bar Contracts button; Shop button placeholder; panel "2 ×" input count |

Not touched: save session lock, slot rules, placement validation, MachineJobs, PowerService, BuildService cost/refund logic.

**Duplicate-request protection.**
- Delivering: a contract is marked done in the same step as paying, so a repeat says "Already completed".
- **Buying blueprints is now a repeatable purchase**, so a double-click could buy two. The client sends a fresh `requestId` per press; the server remembers recent ids (saved, last ~20) and answers a repeat with the original result. Plus the 0.2 s cooldown.
- Selling is bounded by what you own.
- Future Robux store: Roblox `ProcessReceipt` must be idempotent the same way (record the `PurchaseId` before granting).

Doc fix to include in Task 1: `Inventory.luau` says it's "the ONLY place that changes items or Cells", but `MachineJobs` already changes `data.inventory`. Update the comment.

## 6. Implementation sequence (one chat each)

0. **Luke:** run the Studio backlog in [[Test Plans]]; answer [[#Still open]].
1. **Task 1 — Economy rules core (no UI, offline-verifiable)** ← **highest priority.** `Contracts.luau`, `Market.luau`, `EconomyRules.luau`, save fields, items (`MachinedMetal`, `CncBlueprint`, Mk1), ~14 tests: deliver once, repeat refused, prerequisites, missing items change nothing, max 3 active, buy + same `requestId` twice = one blueprint, insufficient Cells, backpack full refuses buy, sell caps/lowest rarity first, garbage save fields cleaned.
2. **Task 2 — Starter + CNC:** remove starter grant, E-Forge/Generator Scrap costs, `CncMill` + recipes, panel "2 ×", CNC visuals. Tests: blueprint consumed on place, returned on pick-up, no blueprint = refused.
3. **Task 3 — Terminal remotes** with proximity checks; Cells on the desktop status bar.
4. **Task 4 — UI:** Mail + Market apps (Field Unit kit), side bar Contracts tracker + Shop placeholder, build-mode control hints.
5. **Task 5 — Studio playtest** + a cold playtest by someone new.

## 7. Decisions

### Locked by Luke (2026-10-15)
- Ids `CncMill` and `MachinedMetal`.
- Machined Metal is one resource, Rare only, no tiers. Later families: Exotic Metal → Refined Exotic → Machined Exotic.
- No starter grant; the Multitool and Scrap Piles are enough to start.
- CNC is a **blueprint item** bought in the shop, kept in the backpack, used up by placing **one** CNC.
- Side bar: Robux Shop, Contract tracker (max 3 on screen), Build button with control hints.
- Sell exists but stays low-value until the CNC; Mk1s are worth far more than metal.

### Proposed by Claude (confirm or change)
- E-Forge + Generator cost Scrap Metal (6 each) instead of Refined Metal.
- Terminal = Cells economy (Mail + Market); side bar Shop = Robux only.
- 3 fixed contracts + rewards as in §4; blueprint 200 Cells; starting Cells 0.
- Picking up a CNC returns its blueprint.
- Contracts shortcut C / D-pad Down.

### Still open
1. **Component name:** Mk1 Receiver or Mk1 Frame? (New id to match.)
2. **Starting machines:** OK to build the E-Forge + Generator from Scrap Metal? (Without some fix, new players are stuck.)
3. **Blueprint on pick-up:** returned (my recommendation) or lost?
4. **Exotic metal:** fictional or real (titanium/aluminum)? Not needed until after Phase 1.

## 8. Acceptance criteria (Phase 1 done when…)
- A brand-new player with nothing builds an E-Forge + Generator from scrap, finishes C1 at the Terminal within ~6 min, no help.
- Each contract consumes exactly its items and pays exactly once; spam changes nothing; the tracker matches.
- A double-pressed Buy gives exactly one blueprint; a refused delivery/buy/sell changes nothing and says why.
- No blueprint → can't place a CNC; one blueprint → exactly one CNC.
- CNC jobs behave like the E-Forge (deck, power, gas, offline finish, partial collect).
- Contracts, Cells, blueprints, machines and jobs survive leave/rejoin and server shutdown.
- Offline tests cover every economy rule; the Studio checklist below passes (Luke).

## 9. Future Studio checklist (run after Task 5 — **not runnable yet**)
Moves into [[Test Plans]] when the code exists.
- [ ] Fresh save: no starter items; build E-Forge + Generator from scrap; Mail shows C1; tracker shows C1 with "0 / 4 Refined Metal".
- [ ] Deliver C1 with 3 Refined Metal → refused, nothing removed. With 4 → removed once, +200 Cells, C2 arrives in Mail + tracker.
- [ ] Spam Deliver → paid once. Away from the desk (command bar) → refused.
- [ ] Market: buy CNC Blueprint (double-click / hold A) → exactly 1 in the backpack, −200 Cells once.
- [ ] Build bar: CNC needs blueprint + 6 Refined Metal; place → both used up; pick up → both returned; a second CNC needs another blueprint.
- [ ] CNC + E-Forge on one Generator: second machine refuses with a clear power reason; a second Generator fixes it.
- [ ] Machined Metal shows Rare; Mk1 recipe panel shows "2 ×"; collect with a full backpack takes only what fits.
- [ ] Deliver C2, C3. Sell: metal pays little, Mk1 pays much more, lowest rarity sold first.
- [ ] Leave mid-job and rejoin; stop Play right after a delivery or purchase → no double pay, nothing lost.
- [ ] Side bar: Contracts (C / D-pad Down) opens the tracker; Shop shows its placeholder; Build shows control hints. Whole flow works on controller. No red errors.

## 10. Risks
- **Stacking on untested work:** four Studio test plans are still unrun.
- **New-player dead end** if the starter grant is removed before build costs change — ship both in the same task.
- **Id lock-in:** `MachinedMetal`, `CncMill`, `CncBlueprint` and the Mk1 id are permanent once saved.
- **Repeatable purchases** need the request-id guard, not just a cooldown.
- **Backpack pressure:** blueprints take a slot in a 24-slot backpack.
- **Robux store** needs Roblox's receipt rules and the maturity questionnaire — keep it out of Phase 1 beyond a placeholder button.
