# Development Quality Gates

## Status labels
- **Planned** — documented idea, not implemented.
- **Implemented** — code exists.
- **Offline-tested** — automated/scripted checks passed outside Roblox Studio.
- **Studio-tested** — verified in Roblox Studio.
- **Player-tested** — someone new played it cold.
- **Multiplayer-tested** — tested with multiple clients/server behavior.
- **Released** — shipped to players.

Never collapse these labels into a generic “done.”

## Change checklist
- [ ] Read existing implementation and system docs first.
- [ ] Define acceptance criteria.
- [ ] Keep scope small and reversible.
- [ ] Preserve server authority for economy, inventory, machining scores and combat hits.
- [ ] Works on gamepad, keyboard/mouse and touch.
- [ ] Validate malformed input, edge cases, and exploit attempts.
- [ ] Test save/load and reconnect behavior where persistence is involved.
- [ ] Run relevant automated checks.
- [ ] Verify in Roblox Studio for engine-dependent behavior.
- [ ] Commit with a plain-English subject (it lands in [[AI & Game Workspace/Changelog]] automatically); finished task → tick it in the Roadmap and update Project Status.
- [ ] Summarize exactly what remains unverified.

## Asset checklist
- [ ] Clear silhouette at gameplay distance.
- [ ] Low-cost geometry and materials.
- [ ] Sensible scale, pivot, collision, and hierarchy.
- [ ] Idle/active feedback is consistent and accessible.
- [ ] No fake text or accidental brand marks.
- [ ] UI matches the A+ reference image and rules ([[AI & Game Workspace/Game Design/UI & Screens]]): no rounded corners, cream plates, octagon glyphs.

Related: [[AI & Game Workspace/AI Instructions/Claude Code Instructions]] · [[AI & Game Workspace/Game Design/Test Plans]]
