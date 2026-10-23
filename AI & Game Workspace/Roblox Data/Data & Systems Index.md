# Roblox Data & Systems Index

Where things live in the game code (`lukb655/ROBLOXGAME101226`, `main` = `daaa90f` PR #18, 2026-10-20). Folders map into Studio through Script Sync (table in the game repo's `CLAUDE.md`). Status per system: [[AI & Game Workspace/Game Design/Project Status]].

## Data (`src/Shared/Shared/Data/`)
| File | Holds |
|---|---|
| `Items.luau` | Every item: materials (Scrap Metal = `SalvagedMetal`, Metal Billet = `MachinedMetal`, Polymer, Electronics), components (`Mk1Receiver`; `FrameHousing`, `GripAssembly`, `SightingModule`, `ControlModule` for later), blueprints (E-Forge, Generator, Manual Mill, CNC), `ScrappedPart`; parked `RefinedMetal`; retired ids listed in `retired` |
| `Placeables.luau` | Machines and objects: Rugged Terminal, E-Forge (`Furnace`), Generator, CNC Mill (`CncMill`), placeholder Workbench / FDM Printer / Material Bin / Parts Shelf |
| `Recipes.luau` | Process recipes (E-Forge `ForgeBillet`, CNC `MillMk1Receiver`) |
| `Contracts.luau` | Act 1 story contracts (`story`, Merv's `merv` line), rewards, unlocks; retired intro ids listed |
| `Market.luau` | Market stock and prices (materials, blueprints, sell values) |
| `MachiningTools.luau` | Cutters (`EndMill3` = 3 cells) |
| `Templates.luau` | Drawing templates (T-01 Mk1 Receiver, T-02 Rotor Mount, 32 × 20) |
| `MachiningConfig.luau` | Feeds, score weights, rarity bands, overcut limits |
| `Sounds.luau` | Sound clips + beep tones per button |
| `Updates.luau` | Start screen UPDATES list |
| `Tutorial.luau` | Tutorial steps (saved step ids, objective, Merv's line, control tips per device, goals, where Merv hovers) |
| `Merv.luau` | Merv settings: scale, follow / guide distances, colours, voice (typing speed, chirps, glitch), `damaged`, `repairedBy` (Act 1 Rotor Mount contract) |
| `Settings.luau` | Player settings (saved ids, ranges, defaults); checks in `Shared/SettingsRules` |
| `HowTo.luau` | INFO tab how-to pages |

## Server (`src/Server/Server/`)
`Main.server` (wiring, join / slot-load / leave) · `PlayerData` (sessions, lock, slot read/write, autosave) + `SaveSchema` (one workshop's shape, migrations) + `SaveSlots` (the 3-slot file, pure) + `SaveService` (slot remotes) · `Inventory` / `InventoryCore` · `BuildService` / `BuildRules` · `PlotService` (plot ring, garage) · `PowerService` · `MachineService` / `MachineJobs` (process machines) · `EconomyRules` / `TerminalService` (contracts, Market) · `MachiningRules` (shared, pure) + `MachiningService` + `BenchMillRules` (Bench Mill) · `MachineVisuals` · `DevTools` · `TutorialRules` (pure) + `TutorialService` (also pushes the open story contract + `MervRepaired`) · `StatsRules` (pure, STATS tab). `SaveService` also serves `GetPlayerStats` / `GetSettings` / `SetSetting`. `Main` also copies `ServerStorage.Models.Merv` to `ReplicatedStorage.ClientModels` (client-drawn models).

## Client (`src/Client/Client/`)
`StartScreen` · `SaveMenu` + `SaveMenuController` · `SideBar` · `BuildController` · `InventoryController` · `TerminalController` · `ContractTracker` · `CncController` · `MachineController` · `GeneratorController` · `GarageController` · `BenchMillController` (+ `MillRig`, `MillUiKit`, `DrawingPicker`, `MillPauseMenu`, `MillReveal`, `BilletMesh`) · `Sfx` · `DevPanel` · `Theme` (UI kit: Steel Town colours; still rounded — the A+ restyle in Phase C2 sets radius 0 and adds plate / glyph tokens) · `ItemIcon` · `TutorialController` (Merv's speech panel + story card) · `Settings` (applies settings) + `SettingsPage` / `StatsPage` / `InfoPage` (player menu pages) · `Merv` (flight, follow, chirps) + `MervRig` (model / placeholder, rotor spin). Loading screen: `ReplicatedFirst/LoadingScreen`.

## Coming next (planned modules)
- HUD refresh on `feat/hud-refresh` (not merged): `HudBar`, `HudIcons`, `ControlTip`, reworked `SideBar` + `ContractTracker`; A+ restyle next (C2).
- Merv's scanner + supply crates (D1, then random drops with the map): *proposal* `Data/SupplyCrates`, `Server/CrateService` (server owns crates and contents).
- Forklift repair chain (Phase D, rest of Act 1).
- Faction affiliation + Merv re-flash (Phase I): *proposal* an `activeFaction` save field (default `WireJockeys`).
- Merv visible to other players (server-side) later.
- `AssemblyRules` + Assembly Bench controller; weapon framework + wave-defense services.

## Data rules
- Stable saved ids; change `displayName`, never the key; never reuse a retired id.
- Data-driven definitions; the server validates every inventory / economy / machining change.
- Test migrations and rejoin whenever a saved schema changes (save slots are a big one).
