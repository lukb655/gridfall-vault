# Roblox Data & Systems Index

Where things live in the game code (`lukb655/ROBLOXGAME101226`, `main`). Rewritten 2026-10-21 from the repo. Folder → Studio mapping is in the repo's `CLAUDE.md`. Status per system: [[AI & Game Workspace/Game Design/Project Status]].

## Data (`src/Shared/Shared/Data/`)
| File | Holds |
|---|---|
| `Items.luau` | Every item and its saved id: materials (Scrap Metal = `SalvagedMetal`, Metal Billet = `MachinedMetal`, `ScrappedPart`), components (`Mk1Receiver`, `RotorMount`), blueprints (`EForgeBlueprint`, `GeneratorBlueprint`, `ManualMillBlueprint`, `DrillPressBlueprint`, `CncBlueprint`); parked ids (`RefinedMetal`, `PolymerComposite`, `ElectronicComponents`, `FrameHousing`, `GripAssembly`, `SightingModule`, `ControlModule`); `retired` ids are purged from saves |
| `Placeables.luau` | Machines and objects + the build-menu `order`: Rugged Terminal, E-Forge (`Furnace`), Generator, Bench Mill (`ManualMill`), Drill Press (`DrillPress`, `handsOn.view = "drill"`), CNC (`CncMill`); parked placeholders `Workbench`, `Printer` (→ FDM Printer in D3), `MaterialBin`, `Shelf` |
| `Recipes.luau` | Process recipes (E-Forge `ForgeBillet`, CNC `MillMk1Receiver`) |
| `Contracts.luau` | Act 1 story contracts `ActOneFirstCut` → `ActOneRotorMount` → `ActOneMk1` (Merv lines, rewards, unlocks) |
| `Market.luau` | Market stock, prices, sell values |
| `Templates.luau` | Drawings: T-01 Mk1 Receiver, T-02 Rotor Mount (32 × 20 cells) |
| `MachiningTools.luau` | Cutters (`EndMill3`) |
| `MachiningConfig.luau` | Feeds, score weights, rarity bands, overcut limits; `drill` block for the Drill Press view |
| `Tutorial.luau` | Tutorial steps (saved step ids, objective, Merv's line, tips per device) |
| `Merv.luau` | Merv: scale, follow / guide distances, colours, voice, `damaged`, `repairedBy` |
| `Settings.luau` | Player settings (master, beeps, merv, lookSpeed, hints, contractCard); checks in `Shared/SettingsRules` |
| `HowTo.luau` · `Updates.luau` · `Sounds.luau` | INFO pages · start-screen UPDATES · sound ids + beep tones |

## Shared (`src/Shared/Shared/`)
`MachiningRules` (pure: grid, cuts, scoring — the server's copy counts; the client uses it to draw) · `BenchMillUi` (pure text/number logic for mill screens) · `Grid` (cell size, plot size, object limit) · `SettingsRules`.

## Server (`src/Server/Server/`)
- **Entry:** `Main.legacy` — wires everything; join / slot-load / leave; copies `ServerStorage.Models.Merv` to `ReplicatedStorage.ClientModels`.
- **Saves:** `PlayerData` (sessions, lock, autosave) · `SaveSchema` (one workshop's shape, migrations) · `SaveSlots` (3-slot file, pure) · `SaveService` (slot remotes, stats, settings).
- **Inventory / economy:** `Inventory` + `InventoryCore` (pure) · `EconomyRules` (pure) + `TerminalService` (Mail, Market, contracts).
- **Building:** `BuildRules` (pure) + `BuildService` · `PlotService` (plot ring, garage).
- **Machines:** `PowerService` · `MachineJobs` (pure, process machines) + `MachineService` · `MachineVisuals` (greybox detail) · `MachiningService` (hands-on machines: Bench Mill sessions; opens the Drill Press view) + `BenchMillRules` (pure) · `MachiningRules` (shim → Shared) · `DrillPressModel` (code-built model).
- **Tutorial / stats:** `TutorialRules` (pure) + `TutorialService` · `StatsRules` (pure).
- **Studio only:** `DevTools`.

## Client (`src/Client/Client/`)
- **Front door:** `ReplicatedFirst/LoadingScreen` · `StartScreen` · `SaveMenu` (player menu) + `SettingsPage` / `StatsPage` / `InfoPage` · `Settings` (applies settings).
- **HUD (A+):** `Theme` (colours, fonts, `SPRITES` ids TBD) · `HudKit` (panel / plate / stripes / glyph) · `SideBar` + `HudIcons` · `HudBar` (multi-bar) · `ContractTracker` · `ControlTip`.
- **Play:** `BuildController` · `InventoryController` + `ItemIcon` · `TerminalController` · `MachineController` (E-Forge panel) · `CncController` · `GeneratorController` · `GarageController` (roof fade).
- **Bench Mill:** `BenchMillController` + `MillRig`, `BilletMesh`, `MillUiKit`, `DrawingPicker`, `MillPauseMenu`, `MillReveal`.
- **Drill Press:** `DrillPressController` + `DrillRig` (preview, D1a).
- **Merv / tutorial:** `Merv` + `MervRig` · `TutorialController`.
- **Other:** `Sfx` · `DevPanel` (Studio only).

## Tests and tools
- `tests/logic.spec.luau` (huge — grep it, don't read it) + `tests/bundle.py`; run with `bash tools/test.sh`.
- `tools/sync.sh` (start of session) · `.githooks/post-commit` (logs every commit to the vault Changelog and pushes the vault).
- `assets/`: `blender/` build scripts (Bench Mill, Merv), `gridfall_parts.blend`, `icons/`, `sounds/` (+ build scripts), `ui/` (A+ reference + 3 sprites to upload).

## Coming next (Phase D) — [[AI & Game Workspace/Game Design/First Gun Spec]]
*(Updated 2026-11-11; the tables above still date from 2026-10-21 and miss the Lathe, Printer, chips, look-at and Market modules — see [[AI & Game Workspace/Game Design/Project Status]].)* `AssemblyRules` + Assembly Bench (D7) · pay by rarity in `EconomyRules` (E1) · `Orders.luau` + generator (E2) · `WeaponRules` (F3). Order: [[AI & Game Workspace/Game Design/Roadmap]].

## Data rules
- Stable saved ids: change `displayName`, never the key; never reuse a parked or retired id for something new.
- Data-driven definitions; the server validates every inventory / economy / machining change.
- New saved field or reward → migrate existing saves in the same chunk, and test rejoin.
