# Stat Card Research (2026-12-20) — flashier, cleaner item cards

Luke: the inventory stat cards are "terrible" — words all over the place, a "Beat this" line that shouldn't be there, and they should be **flashier, almost like the golf game's buttons** (shine, not loud colours). Refs: [[AI & Game Workspace/References/Bench & UI Refs 2026-12-20]] (03 golf shine, 02 minimal HUD). Feeds R33j.

## What the sources agree on
- **Rarity readable at a glance**, from several cues at once: frame colour, name colour, icon tint, a soft glow. Keep the glow and particles **restrained**, or every item looks equally loud and the tiers stop meaning anything. Use a **separate** highlight for "selected". ([studyraid: rarity and visual tiers](https://app.studyraid.com/en/read/100671/4507956/handling-item-rarity-and-visual-tiers))
- **Use the colours players already know** (grey, green, blue, purple, gold), Borderlands-style. ([indieklem: WoW UI lessons](https://indieklem.substack.com/p/12-what-you-can-learn-from-the-ui), [GameSpot: colour-coded loot](https://gamespot.com/articles/how-color-coded-loot-conquered-gaming/1100-6473027/))
- **Stats as bars with the number right beside them**: bars for a quick read, numbers for exactness. ([Tooltip Bars mod](https://www.curseforge.com/minecraft/mc-mods/tooltip-bars))
- **Compare against what you hold.** Show a green or red change (or ▲ / ▼) next to each stat versus your current gun. Show **only the stats that matter**: ten is too many. ([roguelike weapon-select thread](https://cal1.lr.ggtyler.dev/r/IndieDev/comments/1hy4vdw/weapon_selection_interface_from_my_roguelike), [Stat Delta addon](https://www.curseforge.com/projects/1778444))
- **Be honest about missing data**: leave a row out, never show a fake 0. ([gear comparison write-up](https://peerlist.io/ethanjamescolez/articles/what-building-a-gear-comparison-tool-taught-me-about-auditable-ui))
- **Shine in Roblox**: a `UIGradient` (dark, white, dark), with its Offset tweened across the card, gives a sweeping glint. Run it **once when the card opens**, and loop it only for Epic and Legendary. Add a static top-light gradient for the glossy base. ([DevForum: GUI shine module](https://devforum.roblox.com/t/open-source-gui-shine-module/4816664), [DevForum: UIGradient animations](https://devforum.roblox.com/t/4-uigradient-animations-including-rainbow/557922), [Creator Hub: appearance modifiers](https://create.roblox.com/docs/ui/appearance-modifiers))

## What's wrong with today's card (Luke's screenshot, 2026-12-20)
- The header crams PROCESS LOG · WEIGHT · BEAT THIS · BEATEN into one line. "Beat this" is removed as of 2026-12-20.
- The popup sits **on top of** the inventory grid and overlaps the side panel.
- The tooltip and the side panel repeat the same name and rarity.
- Text sizes and alignments are mixed, so the eye has nowhere to land.

## Proposed GRIDFALL stat card (our own take)
1. **Top band in the rarity colour**, with a soft gloss gradient. The rarity word (RARE) is big, and the item name sits small above it.
2. **The item itself, big**: a 3D viewport of the part or gun, slowly turning, on a faint rarity-coloured glow.
3. **Stat rows**: ACCURACY / RELIABILITY / HANDLING / RECOIL / RELOAD / SPREAD. Each row has a label on the left, a bar and the number on the right, plus a ▲ / ▼ change versus your held gun when one exists.
4. **One info line** in small caps: weight · source machine · condition (Pristine / Worn).
5. **Parts list** (guns only): five rows of part · rarity colour · where it was made. It folds away by default.
6. **Glint**: one shine sweep when the card opens; Epic and Legendary repeat it slowly. One safety-orange accent for buttons, in Montserrat.
7. **The card takes over the screen**: the inventory hides, the card is big and centred over a dark vignette (Luke 2026-12-20). On a phone it's a full-screen sheet.

## Open questions for Luke
- Should every rarity get the gloss, or only Rare and up?
- Show ▲ / ▼ versus the held gun? It needs a held gun to compare against.

## Luke's answers (2026-12-20)
- Gloss on **every** rarity, stronger as rarity rises; the moving glint only on Epic and Legendary.
- **Yes** to ▲ / ▼ versus the held gun.
- Opening a card **hides the inventory**; the card is bigger, with a vignette.
- Mark hotbar items in the inventory (orange band / outline / check).
