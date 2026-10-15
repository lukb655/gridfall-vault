# Phase 1 — Audit and Design Pack

Made 2026-10-15 (Claude, docs only — no game code changed, **nothing Studio-verified**). Covers [[Long-Term Roadmap]] Phase 1 ("Close the core loop"). Decisions here are **proposals** until Luke confirms them in [[Decisions Log]].

> [!tip] Five-minute version
> 1. The vault was 5 commits behind the game. `main` is **`6717523`**, not `b94bb92`; the Rugged Terminal exists in code but not in the vault. Fixed in [[Project Status]].
> 2. Workflow conflict resolved in favour of the newest rule: **Luke commits and pushes; Claude never pushes or loads into Studio.**
> 3. Interface: **no order board, no separate shop.** The Terminal is the hub — **Mail = contracts, Market = Buy + Sell.**
> 4. Loop: Scrap → E-Forge → **Kestrel VM-1 CNC** → Machined Metal I → **Mk1 Frame** (reuses the existing `FrameHousing` id). 3 fixed Mail contracts. First purchase = **CNC Schematic** (unlocks building the second machine).
> 5. **Next step:** Luke runs the backlog of Studio tests and answers the 6 questions in [[#Decisions needed from Luke]]. Then Claude builds **Task 1: contract/market rules + tests, no UI**.

---

## 1. Verified current state

Checked 2026-10-15 against GitHub, not memory.

| Item | Verified |
|---|---|
| Game code | `lukb655/ROBLOXGAME101226`, `main` = `6717523` (2026-10-13 22:50 ET). Last 5 commits by Luke: `37ebfd1` Terminal v1 → `9f8378c` login freeze fix → `4161ae7` / `9243144` Field Unit look + Theme kit + machine detail parts → `6717523` icon art. |
| Offline tests | `tests/logic.spec.luau`: **58 passed, 0 failed** on `6717523` (re-run today with Luau CLI). None cover the Terminal. |
| Old branches | `milestone/forge-power`, `milestone/salvage`, `milestone/forge-v2` are merged. `fix/shutdown-save` (`2c074b7`) and `feature/inventory-economy` (`df3f929`) are **stale**: their work reached `main` another way (`b898962`; `PlayerData.releaseAll` on `main` waits for in-flight saves). Merging them would revert ~6,600 lines. Leave them; delete later if you like. |
| Terminal | Placeable `Terminal` (limit 1, free), desk/monitor visuals, login zoom, Mail = client-side welcome note, Market = "offline". Remotes: `OpenTerminal`, `GetTerminalInfo` only. **No contracts, selling or buying exist.** |
| Contracts / shop / unlocks | None. No save fields for them. `cells = 100` start, `Inventory.grantCells` / `spendCells` exist but nothing calls them except DevTools. |
| Items already in the catalog | Materials: `SalvagedMetal` (Scrap Metal), `RefinedMetal`, `PolymerComposite`, `ElectronicComponents`. Components: `FrameHousing`, `GripAssembly`, `SightingModule`, `ControlModule`. **No Machined Metal item** (only an icon PNG in `assets/icons/`). |
| Machines | `Furnace` (E-Forge, recipe `RefineScrap`), `Generator` (15 kW, gas `runTime = 900` s — Luke's Studio edit), `Printer` (FDM, visuals only, no recipes). |
| Studio verification | Not done for: Forge v2/hotbar/grid inventory; 24 slots/E-Forge/build costs/gas; side bar shortcuts; **Terminal + Field Unit look + machine detail parts + icons** (no checklist existed — added to [[Test Plans]]). |

## 2. Discrepancies found

| # | Where | Said | Reality | Fixed? |
|---|---|---|---|---|
| D1 | [[Project Status]] | `main = b94bb92`, "identical to Studio" | `main = 6717523`; Terminal commits not mentioned | Yes |
| D2 | [[Claude Code Instructions]], [[Decisions Log]], Project Status | Claude pushes and loads into Studio; Luke never runs git | Repo `CLAUDE.md` (2026-10-14) and Luke's latest instruction: **Luke commits/pushes, Claude doesn't push or load Studio**; Script Sync picks up files from `C:\Dev\gridfall` | Yes — newest rule wins |
| D3 | Repo `CLAUDE.md` vs [[Decisions Log]] | `CLAUDE.md`: log decisions in `docs/GSD.md`. Vault: vault is the source of truth, GSD keeps technical notes | Two places to log decisions | Yes — vault = decisions/status/tests; GSD = technical change notes + progress log (CLAUDE.md line updated) |
| D4 | [[Roadmap]], [[Long-Term Roadmap]], [[Core Loop - MVP]] | Order board + Shop (side bar, H / D-pad Right) | Code direction is Terminal Mail + Market | Yes — see §3 |
| D5 | [[Decisions Log]] "Locked" | "rarity stored per instance", "First machine: 1 Iron Ore → 1 Refined Metal" | Superseded by fixed material rarity and Iron Ore removal | Marked superseded (not deleted) |
| D6 | Decisions Log / Test Plans | Gas tank 300 s (5 min) | `Placeables.luau`: `runTime = 900` | Yes (value stays TBD) |
| D7 | `docs/GSD.md` Terminal note | "Machined Stock" + "MK1 Receiver" | Locked rule: Machined Metal tier names/IDs are created at the machining milestone; catalog already has `FrameHousing` | Resolved by proposal §4 |
| D8 | Project Status "Done" table | Iron Ore "re-added 2026-10-14" and "retired" in the same table | Retired is current | Yes |

## 3. Interface architecture — one hub, not three systems

**Recommendation: the Rugged Terminal is the only economy interface in Phase 1.**

- **Mail** = contracts. Each contract is an email from a survivor. It replaces the order board everywhere in the plan.
- **Market** = one app, two tabs: **Buy** (schematics now; materials/kits later) and **Sell** (instant sell at base price — the GSD terminal decision).
- **No separate Shop mode on the side bar.** The "Shop reserved H / D-pad Right" slot is released (open question Q5 for what, if anything, takes it).
- Delivery happens **at the desk from the backpack** — no physical drop-off point.

Why: the Terminal already has placement, the 1-per-plot rule, login/zoom, controller-safe overlay, power status and the Field Unit UI kit. A board or shop would duplicate all of that. It also gives the plot a reason to have a "front office".

Server rule: every economy remote checks the player owns a placed Terminal **and is standing within ~12 studs of it** (same pattern as `nearGenerator` refuel). Today `GetTerminalInfo` checks ownership only — fine for reading, not for spending.

## 4. Phase 1 loop

```
Scrap Pile ─Multitool─▶ Scrap Metal ─E-Forge─▶ Refined Metal ─CNC─▶ Machined Metal I ─CNC─▶ Mk1 Frame
                                                    │                                         │
                                         builds machines (4 each)                 Mail contract → Cells
                                                                                  Market Sell → Cells
                                                    Cells ─Market Buy─▶ CNC Schematic (unlock)
```

### Second machine: Kestrel VM-1 (CNC) — evaluated, recommended
- **Fits the gameplay:** the machine fantasy for a firearms shop; Luke already wants a CNC with multiple recipes and upgrades.
- **Fits the code:** the machine framework is data-driven. A new `Placeables` row with `machine = { recipes, powerDemand, deckSize }` gets deck, power, gas, jobs, offline completion and panel for free. Only new code: a `MachineVisuals` entry.
- **Alternative rejected for now:** the FDM Printer needs a polymer source (new node type) — more content before the loop is proven.
- **Power lesson:** proposed 10 kW (TBD). With the E-Forge (10 kW) on one 15 kW Generator, both can't run at once → the player learns to build a second Generator (4 Refined Metal). Existing blocked-reason text covers it.
- Saved id proposal: **`CncMill`**, display name "Kestrel VM-1". The display name can change freely; the id can't.

### First component: Mk1 Frame (reuse `FrameHousing`) — instead of "MK1 Receiver"
- `FrameHousing` is already a fictional component id in the catalog with per-item rarity. Reusing it avoids a new permanent id.
- Gameplay: a frame is the piece the later parts (grip, sighting, control) attach to, so it naturally becomes part one of the first fictional pistol — the same role the GSD gave the receiver.
- Abstract name, no real-world spec; easier for Roblox's maturity questionnaire than a real regulated-part term.
- Display name proposal "Mk1 Frame" (TBD).

### Recipes (proposed; all numbers TBD)
| Id | Machine | In → Out | Time | Note |
|---|---|---|---|---|
| `RefineScrap` (exists) | E-Forge | 1 Scrap Metal → 1 Refined Metal | 20 s | unchanged |
| `MillStock` | CNC | 1 Refined Metal → 1 Machined Metal I | 30 s | new item id proposal `MachinedMetal1`, fixed rarity Rare (Luke's example) |
| `MillFrame` | CNC | 2 Machined Metal I → 1 Mk1 Frame | 45 s | output Common for Phase 1 (no rolls) |

CNC deck 3 (TBD). Build cost 6 Refined Metal (TBD) + requires the CNC Schematic unlock.

**Code limit found:** the machine panel only shows a recipe's first input and no count (`MachineService.buildInfo` → `recipe.inputs[1]`). `MillFrame` uses 2 of one input, which works on the server but the panel must show "2 ×". Keep Phase 1 recipes single-input-type.

### Three introductory contracts (fixed, sequential, Mail)
| | **C1 "Lights On"** (`IntroRefined`) | **C2 "Bar Stock"** (`IntroStock`) | **C3 "First Frame"** (`IntroFrame`) |
|---|---|---|---|
| Purpose | Prove the first chain end to end and get paid | Introduce the second machine and power budget | First real firearm component |
| Prerequisite | Terminal placed (arrives at first login) | C1 done | C2 done |
| Deliver | 4 Refined Metal | 2 Machined Metal I | 1 Mk1 Frame (any rarity) |
| Completion | Deliver at Terminal; items consumed once; marked done | same | same |
| Reward (TBD) | **175 Cells** → with the starting 100 the player can afford the CNC Schematic (250) | **150 Cells** — covers a second Generator's worth of work plus spare | **300 Cells** — biggest payday; Sell becomes the repeatable income until Phase 2 contracts |
| Teaches | Multitool gathering, E-Forge deck of 3, gas refuel, Terminal + Mail, delivery | Market Buy, unlock gating in the build bar, building with Refined Metal, a second Generator (power) | Multi-input recipe on the same machine, component rarity display, full chain planning |

The email body tells the player what to do next (e.g. C1: "you'll need a mill for the next job — check Market").

**Starter grant (open decision since Phase 0):** recommend **keep 8 Refined Metal, drop the 5 Scrap Metal** — with the scrap, C1 can be finished without ever using the Multitool.

### First purchase: CNC Schematic (`SchematicCnc`, 250 Cells TBD)
- **Capability:** unlocks building the Kestrel VM-1 (still costs Refined Metal to place). Without it there's no second machine, so the first Cells a player earns visibly open the next stage of the factory.
- One-time unlock → buying twice is impossible by design (idempotent).
- Alternative considered: machine **kits** (an item in the backpack that placement consumes). More code (BuildService placement from inventory) and a backpack slot; better saved for Phase 2 if machines get bought repeatedly.
- After C3 the real choice (spend vs. sell, what to buy second) arrives with Phase 2 content. Phase 1 only needs Sell as the repeatable sink/source.

### Market Sell (base prices TBD)
Scrap 2 · Refined 6 · Machined Metal I 15 · Mk1 Frame 45 Cells. Intro contracts pay far above Sell on purpose (tutorial bonus). Sell takes the lowest rarity first, max 24 items per request.

## 5. Reusable interfaces (smallest set)

Follow the existing pattern: **data in `Shared/Data`, rules in a pure server module (offline-testable, mutates `data` directly like `MachineJobs`), thin remote layer, `Inventory.notify` after.**

| New / changed | What |
|---|---|
| `Shared/Data/Contracts.luau` (new) | `order`, `byId[id] = { title, sender, body, requires = {contractIds}, deliver = {{itemId, count, minRarity?}}, reward = { cells, unlock? } }` |
| `Shared/Data/Market.luau` (new) | `buy[id] = { displayName, price, unlock = "CncMill", requires = {contractIds}? }`, `sell[itemId] = basePrice` |
| `Server/EconomyRules.luau` (new, pure) | `contractState(data, id)`, `deliver(data, id, ctx)`, `buy(data, id, ctx)`, `sell(data, itemId, count, ctx)`. Each: **all checks first, then all changes, no yields**, return `ok, message, receipt`. |
| `SaveSchema.TEMPLATE` + `sanitize` | `contracts = {}` (`contracts[id] = { doneAt }`), `unlocks = {}` (`unlocks[id] = true`). String keys. No schema bump (same pattern as `salvageReadyAt`). |
| `Placeables` | `unlock = "CncMill"` field → `BuildService.place` refuses until `data.unlocks.CncMill`; build bar shows "Locked — Market". |
| `TerminalService` | Remotes `GetMail`, `DeliverContract(id)`, `GetMarket`, `BuyMarket(id)`, `SellItems(itemId, count)`: types, ownership, terminal proximity, 0.2 s cooldown. |
| `Items`, `Recipes`, `Placeables`, `MachineVisuals` | `MachinedMetal1`, `MillStock`, `MillFrame`, `CncMill` rows + one visuals entry. |
| `MachineController` | Show input count ("2 ×"). |

Not touched: save/session lock, InventoryCore slot rules, placement validation, MachineJobs, PowerService.

**Duplicate-request protection.** Luau handlers that don't yield run to completion, so check-then-change can't interleave on one server; the session lock stops two servers owning a save. Repeat `DeliverContract` → "Already completed", nothing moves. Unlocks are one-time. Sell is per-request and naturally bounded by what you own. A consumable Buy (later) should add a client request id remembered for a few seconds.

Small doc fix to make in Task 1: `Inventory.luau` claims to be "the ONLY place that changes items or Cells", but `MachineJobs` already changes `data.inventory` directly. Update the comment to "only Inventory or a pure rules module, followed by `Inventory.notify`".

## 6. Implementation sequence (one chat each)

0. **Luke:** run the Studio backlog in [[Test Plans]] (24-slot/gas, Forge v2/hotbar, side bar shortcuts, Terminal v1). Fix anything broken first. Answer the questions below.
1. **Task 1 — Economy rules core (no UI, offline-verifiable):** `Contracts.luau`, `Market.luau`, `EconomyRules.luau`, save fields, ~12 tests (deliver once, repeat refused, prerequisites, missing items change nothing, minRarity, lowest-rarity-first, buy unlock once, insufficient Cells, sell caps, garbage saved fields cleaned, Cells cap). ← **highest-priority next task**
2. **Task 2 — CNC:** `CncMill` + recipes + `MachinedMetal1` + unlock gating in BuildService/build bar + panel input count + visuals. Tests for gating.
3. **Task 3 — Terminal remotes:** wire `EconomyRules` into `TerminalService` with proximity checks; Cells refresh on the desktop status bar.
4. **Task 4 — Mail + Market UI** in the Field Unit kit (contract list, requirement checklist with have/need, Deliver; Buy/Sell tabs).
5. **Task 5 — Studio playtest** (checklist below) + first cold playtest by someone new.

## 7. Decisions — proposed vs. needed

### Proposed by this pack (confirm or change)
- Terminal is the only economy UI (Mail = contracts, Market = Buy/Sell); no order board, no Shop side-bar mode.
- Second machine = Kestrel VM-1 CNC, id `CncMill`, 10 kW, deck 3, cost 6 Refined Metal + schematic.
- First component = existing `FrameHousing`, display "Mk1 Frame", Common output.
- Machined Metal tier I id `MachinedMetal1`, display "Machined Metal I", fixed rarity Rare.
- 3 fixed contracts as in §4; first purchase = CNC Schematic (unlock, not a kit).
- Economy remotes require standing at your Terminal.

### Decisions needed from Luke
1. **IDs:** OK with `CncMill`, `MachinedMetal1`, reusing `FrameHousing`? (Must be settled before anything ships — saved ids are permanent.)
2. **Machined Metal rarity:** all three tiers Rare, or I = Uncommon/Rare/Epic by tier? (Refined Metal is already Uncommon.)
3. **Starter grant:** keep 8 Refined, drop 5 Scrap?
4. **Unlock vs. kit** for the CNC purchase.
5. **Side bar H / D-pad Right:** release it, or make it something else (e.g. contract tracker)?
6. **Sell in Phase 1:** keep (my recommendation, so the loop doesn't dead-end after C3) or defer?

Numbers (prices, rewards, times, kW) stay TBD until the first playtest.

## 8. Acceptance criteria (Phase 1 done when…)
- New player, no help: gathers scrap, refines, finishes C1 at the Terminal within ~5 min.
- Each contract consumes exactly the listed items and pays exactly once; repeat/spam delivery changes nothing.
- A refused delivery/buy/sell (missing items, not enough Cells, not at the Terminal, prerequisite missing) changes nothing and says why.
- CNC can't be placed before the schematic; can after; schematic can't be bought twice.
- CNC jobs behave like the E-Forge (deck, power, gas, offline finish, collect partial when full).
- Contracts done, unlocks, Cells, items, machines and running jobs survive leave/rejoin and server shutdown.
- Offline tests pass and cover every economy rule. Studio checklist below passes (Luke).

## 9. Future Studio checklist (run after Task 5 — **not runnable yet**)
Will be moved into [[Test Plans]] when the code exists.
- [ ] Fresh player (or reset save): Mail shows C1 only; Market Buy shows CNC Schematic, unaffordable until C1.
- [ ] Deliver C1 with 3 Refined Metal → refused, nothing removed. With 4 → 4 removed, +175 Cells, C2 arrives.
- [ ] Spam Deliver on C1 (click fast / hold A) → paid once.
- [ ] Walk away from the desk and trigger delivery via command bar → refused ("Go to your Terminal").
- [ ] Build bar: Kestrel VM-1 shows Locked before purchase; buy → Cells drop by 250 once; second buy refused; now placeable for 6 Refined Metal.
- [ ] CNC + E-Forge on one Generator: second machine refuses to start with a clear power reason; second Generator fixes it.
- [ ] MillStock and MillFrame run on the CNC deck; panel shows "2 ×" for the frame; collect when backpack full takes only what fits.
- [ ] Deliver C2, C3; Market Sell sells lowest rarity first; Cells correct.
- [ ] Leave mid-CNC job and rejoin: job finished offline; contracts, unlocks, Cells intact. Stop Play right after a delivery → no double pay, no lost reward on rejoin.
- [ ] Controller: the whole flow works without a mouse. Output: no red errors.

## 10. Risks
- **Stacking on untested work:** four Studio test plans are still unrun. Phase 1 builds on all of them.
- **ID lock-in:** `MachinedMetal1` / `CncMill` become permanent the moment a save holds them.
- **Panel assumptions:** first-input-only display; any future 2-material recipe needs a panel change.
- **Terminal proximity:** the server has no idea a player is "logged in" (camera is client-side) — proximity is the real check.
- **Instructions drift:** the vault and repo `CLAUDE.md` disagreed for a day. Keep workflow rules in one place ([[Claude Code Instructions]] links to `CLAUDE.md`).
