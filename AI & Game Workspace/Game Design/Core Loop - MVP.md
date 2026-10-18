> [!warning] Superseded 2026-10-17
> New loop: buy stock → machine it by hand → assemble → deliver → reinvest. See [[AI & Game Workspace/Game Design/Direction v2 - Hands-on Manufacturing]].

# Core Loop — MVP

## Player journey
1. **Acquire** individual raw resources from a salvage source.
2. **Process** raw ore in an electric Forge/Refinery.
3. **Manufacture** one fictional component at a second machine.
4. **Deliver** the component through a Mail contract at the Rugged Terminal.
5. **Earn** Cells exactly once.
6. **Reinvest** at the Terminal's Market (first purchase: a CNC Blueprint — one per machine).
7. **Save and return** with inventory, placed machines, currency, and job state intact.

## First-pass chain
- Scrap Pile + Multitool → Scrap Metal (individual item)
- Powered Forge/Refinery → Refined Metal (individual item)
- CNC Mill → Machined Metal (one type, Rare)
- CNC Mill → Mk1 Receiver (fictional component)
- Terminal Mail contract / Market Sell → Cells
- Details: [[AI & Game Workspace/Game Design/Phase 1 - Audit and Design Pack]] (proposals until Luke confirms)

Keep component definitions fictional and data-driven. Do not encode real-world firearm dimensions, tolerances, or construction instructions.

## Definition of done
- New player can identify what to collect and where.
- Resource interaction grants items only through server validation and has a legible cooldown/depletion state.
- Forge refuses to start without inputs or power and does not consume items on rejection.
- Successful job consumes inputs once and creates outputs once.
- Order consumes eligible output and pays Cells once.
- Build/remove, save/rejoin, and inventory UI continue working.
- Roblox Studio test confirms the above.
