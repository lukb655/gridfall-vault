# Bench & UI Refs 2026-12-20 — what Luke likes, and how GRIDFALL takes it

Luke sent 7 Roblox screenshots (2026-12-20) after the R33 playtests. Files: `Assets/Bench & UI Refs 2026-12-20/`. Not everything in a shot is wanted; the notes say which part. **Our own take, never a copy** of any game's layout, art or names.

## What was sent, and the part Luke wants
| File | From | Take this | Feeds |
|---|---|---|---|
| 01 gun cleaning | a gun-cleaning game | Gun **big in the middle**, parts laid out on a mat, tools in a row along the bottom with labels (rag, brushes, oil, spray), a "next step" line top-left, progress bars top-centre, a small "Hold to scrub" tag on the part. **Each part plays a short brush animation** while you scrub. Keep **our quick snap-back** of parts. | R33i (cleaning screen), R33h (cleaning station) |
| 02 army base HUD | a base-defence game | **Neat and minimal**: thin dark panels, small caps labels, one accent colour, a slim step card ("STEP 1 OF 7" + one line), hotbar slots with numbers, bottom-right menu tiles with small icons. | R33i, R33j, HUD |
| 03 golf button shine | a golf game | **Only the shine**: a soft glossy highlight on buttons (top sheen, slight bevel). **Not** the loud rainbow colours. | UI style (buttons in MillUiKit / HudKit) |
| 04 breaker panel | Build an AI | A real **breaker panel** in the garage: each breaker a switch you aim at and flip (X); a red light when off; a big alert "BREAKER 1 IS OFF — reset it at the panel"; a power readout per circuit (bench wall / shelf wall). | R33d (power beat) |
| 05 garage door outside | Build an AI | Clean roll-up door in a trimmed frame, objective card "Open the garage door · aim at it, then X", a distance marker above the door. | R16f (Blender garage) |
| 06 garage door inside | Build an AI | Inside: door frame trim, the opener rail and motor on the ceiling, props along the walls (recycling bin, boxes). No gap round the door. | R16f |
| 07 bench | Build an AI | Long warm-wood bench at eye height seen **straight on from the front**, pegboard with tools behind, drawers and a red tool chest under it, a monitor on the bench. This is the **camera angle** we want for every bench station. | R33h, R16f |

## Rules we take from them
1. **Bench views look at the bench from the front at eye level**, not from above (07, 01).
2. **The part you're working on fills the middle of the screen**; tools / parts sit in a labelled row below (01).
3. **One short step line** always says what to do next (01, 02, 04).
4. **Minimal dark panels, one accent, small caps** (02) — matches R4. **Add a soft gloss** on buttons (03), still one accent colour.
5. Hands-on world objects (breakers, doors) are **aim + X** with a small tag, like R30.
