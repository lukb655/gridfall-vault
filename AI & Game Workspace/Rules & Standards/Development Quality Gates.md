# Development Quality Gates

## Status labels
- **Planned** — documented idea, not implemented.
- **Implemented** — code exists.
- **Offline-tested** — automated/scripted checks passed outside Roblox Studio.
- **Studio-tested** — verified in Roblox Studio.
- **Multiplayer-tested** — tested with multiple clients/server behavior.
- **Released** — shipped to players.

Never collapse these labels into a generic “done.”

## Change checklist
- [ ] Read existing implementation and system docs first.
- [ ] Define acceptance criteria.
- [ ] Keep scope small and reversible.
- [ ] Preserve server authority for important economy/inventory operations.
- [ ] Validate malformed input, edge cases, and exploit attempts.
- [ ] Test save/load and reconnect behavior where persistence is involved.
- [ ] Run relevant automated checks.
- [ ] Verify in Roblox Studio for engine-dependent behavior.
- [ ] Update docs and the human handoff page.
- [ ] Summarize exactly what remains unverified.

## Asset checklist
- [ ] Clear silhouette at gameplay distance.
- [ ] Low-cost geometry and materials.
- [ ] Sensible scale, pivot, collision, and hierarchy.
- [ ] Idle/active feedback is consistent and accessible.
- [ ] No fake text or accidental brand marks.
