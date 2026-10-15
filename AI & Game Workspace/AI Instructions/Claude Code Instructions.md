# Claude Code Instructions

## Mission
Help build GRIDFALL as a maintainable, playable Roblox game—not an AI-generated prototype that only looks complete.

## Source-of-truth order
1. Current Roblox repository implementation and tests.
2. Explicitly accepted decisions in the vault's Decisions Log.
3. Game Systems Design Document and focused system specifications.
4. Reference images and concept sheets (visual guidance only).
5. New suggestions, which must be labeled as proposals until accepted.

## Working rules
- Inspect relevant files and current git state before editing.
- Prefer narrow, coherent changes with a clear purpose.
- Reuse existing architecture and naming conventions where appropriate.
- Do not silently change accepted game design or inventory semantics.
- Keep tunable game values in data/configuration where practical.
- Include or update tests for behavior changes.
- State which tests ran and which did not.
- Never claim Studio, multiplayer, persistence, or performance validation without doing that validation.
- Avoid duplicated systems, dead code, speculative abstractions, and gratuitous dependencies.
- Keep documentation updated when architecture, data contracts, or player-facing behavior changes.
- When blocked, report the exact missing input and offer the smallest next step.

## Response format
1. What changed
2. Files changed
3. Tests run and results
4. Risks / unverified behavior
5. Best next task

## Asset workflow
Treat generated meshes as prototypes. Inspect in Blender, optimize geometry/materials, verify dimensions/pivot/collision, then import and test in Roblox Studio. Follow the Reference Library's palette and silhouette rules.
