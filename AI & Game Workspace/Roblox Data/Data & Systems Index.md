# Roblox Data & Systems Index

Where things live in the game code (`lukb655/ROBLOXGAME101226`, `main` = `9909a48`, 2026-10-18). Status per system: [[AI & Game Workspace/Game Design/Project Status]].

## Data (`src/Shared/Shared/Data/`)
| File | Holds |
|---|---|
| `Items.luau` | Every item: materials (Scrap Metal = `SalvagedMetal`, Metal Billet = `MachinedMetal`, Polymer, Electronics), components (`Mk1Receiver`; `FrameHousing`, `GripAssembly`, `SightingModule`, `ControlModule` for later), blueprints (E-Forge, Generator, Manual Mill, CNC), `ScrappedPart`; parked `RefinedMetal`; retired ids listed in `retired` |
| `Placeables.luau` | Machines and objects: Rugged Terminal, E-Forge (`Furnace`), Generator, CNC Mill (`CncMill`), placeholder Workbench / FDM Printer / Material Bin / Parts Shelf |
| `Recipes.luau` | Process recipes (E-Forge `ForgeBillet`, CNC `MillMk1Receiver`) |
| `Contracts.luau` | Intro contracts, rewards, unlocks |
| `Market.luau` | Market stock and prices (materials, blueprints, sell values) |
| `MachiningTools.luau` | Cutters (`EndMill3` = 3 cells) |
| `Templates.luau` | Drawing templates (T-01 Mk1 Receiver, 32 × 20) |
| `MachiningConfig.luau` | Feeds, score weights, rarity bands, overcut limits |

## Server (`src/Server/Server/`)
`PlayerData` + `SaveSchema` (sessions, saves, migrations) · `Inventory` / `InventoryCore` · `BuildService` / `BuildRules` · `PlotService` (plot ring, garage) · `PowerService` · `MachineService` / `MachineJobs` (process machines) · `EconomyRules` / `TerminalService` (contracts, Market) · `MachiningRules` (hands-on cutting, logic only) · `MachineVisuals` · `DevTools`.

## Client (`src/Client/Client/`)
`SideBar` · `BuildController` · `InventoryController` · `TerminalController` · `ContractTracker` · `CncController` · `MachineController` · `GeneratorController` · `GarageController` · `DevPanel` · `Theme` (Field Unit UI kit) · `ItemIcon`.

## Coming next (planned modules)
- `MachiningService` + `ManualMillController` (tasks 5b / 5c).
- Front door: loading / main screen, save-slot service (slots per player; migrate the current save to slot 1), tutorial controller.
- `PowerScreen` (Electricity screen), HUD refresh.
- `AssemblyRules` + Assembly Bench controller; weapon framework + wave-defense services.

## Data rules
- Stable saved ids; change `displayName`, never the key; never reuse a retired id.
- Data-driven definitions; the server validates every inventory / economy / machining change.
- Test migrations and rejoin whenever a saved schema changes (save slots are a big one).
