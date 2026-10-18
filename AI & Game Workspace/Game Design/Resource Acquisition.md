> [!warning] Superseded 2026-10-17
> Luke removed resource gathering: all materials are bought at the Terminal Market. See [[AI & Game Workspace/Game Design/Direction v2 - Hands-on Manufacturing]]. Kept for history.

# Resource Acquisition

## Current design (locked 2026-10-13)
- Players carry a **Multitool** and physically collect at resource nodes in the **central yard** (the open area inside the ring of plots, around the spawn).
- First node type: **Scrap Pile** → **Scrap Metal** (Common, 1 per collect, 20 s per-player refill per pile — values TBD). 8 piles to start.
- Scrap Metal refines into Refined Metal at the Forge; machining into Machined Metal (3+ tiers) comes later.
- Implemented on `milestone/salvage`; see [[AI & Game Workspace/Game Design/Project Status]] and [[AI & Game Workspace/Game Design/Test Plans]].

## How a collect works
- Equip the Multitool (side bar button, 1, or D-pad Left), stand at a pile, use the tool (click / R2 / tap).
- The server checks the tool is really equipped, finds the nearest pile within reach (11 studs), checks this player's refill timer for that pile and their inventory room, then grants the item and starts the timer in one step.
- Clients never send a pile id, item or amount. Each player has their own timer per pile, so players can't grief each other.

## Original MVP notes (pre-Multitool)
- Use a ProximityPrompt or the project's existing interaction pattern.
- On a valid server interaction, grant individual resource instances; each instance has its own stable ID and quantity is always 1.
- Each source has server-owned cooldown/depletion state. Clients cannot grant themselves items.
- Show the item gained and when the source can be used again.
- Place the first source close enough for a new player to reach immediately.

## Candidate nodes
| Node | First-pass reward | Rarity | Status |
|---|---|---|---|
| Scrap pile | Scrap Metal | Common | **Implemented** |
| Ore cart / exposed vein | Iron Ore | Common | Replaced by Scrap Pile |
| Wrecked electrical cabinet | Electronic Components | Uncommon | Later |

Implement only one node type first. ~~Recommendation: grant Iron Ore directly~~ — superseded: Scrap Pile → Scrap Metal is the first node; **Iron Ore was removed from the game on 2026-10-14** (Luke: not a needed resource).

## Constraints
- Rewards are server-authoritative and validated.
- Every resource is an individual inventory item, not a quantity stack.
- Avoid random rarity rolls in the first pass unless explicitly approved.
- Do not add a large map, tool durability, combat encounters, or a complex mining minigame for this milestone.
