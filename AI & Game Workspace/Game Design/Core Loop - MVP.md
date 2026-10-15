# Core Loop — MVP

## Player journey
1. **Acquire** individual raw resources from a salvage source.
2. **Process** raw ore in an electric Forge/Refinery.
3. **Manufacture** one fictional component at a second machine.
4. **Deliver** the component to a simple order board.
5. **Earn** Cells exactly once.
6. **Reinvest** in another resource batch or a useful machine upgrade/kit.
7. **Save and return** with inventory, placed machines, currency, and job state intact.

## First-pass chain
- Scrap Pile + Multitool → Scrap Metal (individual item)
- Powered Forge/Refinery → Refined Metal (individual item)
- (Later) machining → Machined Metal, 3+ tiers
- Existing Printer or suitable greybox machine → one fictional component
- Order board → Cells

Keep component definitions fictional and data-driven. Do not encode real-world firearm dimensions, tolerances, or construction instructions.

## Definition of done
- New player can identify what to collect and where.
- Resource interaction grants items only through server validation and has a legible cooldown/depletion state.
- Forge refuses to start without inputs or power and does not consume items on rejection.
- Successful job consumes inputs once and creates outputs once.
- Order consumes eligible output and pays Cells once.
- Build/remove, save/rejoin, and inventory UI continue working.
- Roblox Studio test confirms the above.
