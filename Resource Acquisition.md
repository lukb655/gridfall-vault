# Resource Acquisition

## Recommendation: salvage points first, resource veins later
Use a small, readable salvage yard or a few interactable salvage points near the starter workshop. This fits the setting and is cheaper to implement than a full mining system, while giving the player a reason to move around.

## MVP interaction
- Use a ProximityPrompt or the project's existing interaction pattern.
- On a valid server interaction, grant individual resource instances; each instance has its own stable ID and quantity is always 1.
- Each source has server-owned cooldown/depletion state. Clients cannot grant themselves items.
- Show the item gained and when the source can be used again.
- Place the first source close enough for a new player to reach immediately.

## Candidate nodes
| Node | First-pass reward | Rarity | Status |
|---|---|---|---|
| Scrap pile | Salvaged Metal | Common | Proposed |
| Ore cart / exposed vein | Iron Ore | Common | Proposed |
| Wrecked electrical cabinet | Electronic Components | Uncommon | Later |

Implement only one node type first. Recommendation: grant Iron Ore directly for the shortest path to the Forge/Refinery. Add scrap processing and mixed resources later.

## Constraints
- Rewards are server-authoritative and validated.
- Every resource is an individual inventory item, not a quantity stack.
- Avoid random rarity rolls in the first pass unless explicitly approved.
- Do not add a large map, tool durability, combat encounters, or a complex mining minigame for this milestone.
