# Style Refs 2026-12-19 — what the references share, and how GRIDFALL gets it

Luke sent 8 screenshots, 3 Xbox clips and 2 free asset packs (2026-12-19). Files: `Assets/Style Refs 2026-12-19/` (Screenshots, Clips = stills + contact sheets). Chunks this page fed: [[AI & Game Workspace/Game Design/Roadmap]] Phase R, R22–R29.

## What was sent
| Ref | What it shows |
|---|---|
| Mallard Creek loading screen | Muted dark map photo, one centred serif title, thin gold rule, small caps subtitle, thin progress bar, one tip line. Calm and premium. |
| Weird Gun Game (screenshot + clip 1) | In-world gunsmith room; part picker on the right (Barrel / Core / Stock / Sight / Grip / Magazine), stat deltas with green / red arrows on the left, the gun big in the middle, unlock cards along the bottom. In play: detailed but **correctly proportioned** guns, clean HUD, controller hints bottom-centre. |
| Build an AI (2 screenshots + clip 2) | First person at a garage desk. The computer UI is **on the in-world monitor** (home grid of big rounded icons, a shop with spec chips and locked cards). Parts arrive as boxes, you **pick them up by hand and seat them** in the tower; a sticky note tells you the next step. The camera never cuts to a separate screen. |
| 4 icon sheets (TikTok, louis_vids1) | Chunky toon icons: thick dark outline, saturated fill, top highlight / glint, soft drop shadow, burst backgrounds for passes, icon + count + "+" pill for currencies. |
| Cartoon Warehouse Pack (free) | 16 low-poly yard props on one shared atlas; every asset also ships with a built-in black outline (`_Outline`). |
| Cartoon Weapon Pack (free) | Pistol, rifle, shotgun, knife, grenade, ammo, medkit, crate, cover; one palette texture, 4.5 studs / m, grip at the origin. |

**Asset packs are local only.** Their license allows use in Roblox games (commercial too) but forbids sharing the files, and this vault is public, so the zips are not committed. Luke has them on his PC.

## What they all have in common
1. **Proportions first.** Every gun reads as a gun at a glance: receiver about a third of the length, a long thin barrel, a stock as long as the receiver, a grip and magazine big enough to hold. Detail is secondary; silhouette does the work.
2. **One small palette, one texture.** Both packs colour everything from one tiny palette / atlas. Few colours, flat fills, one light direction.
3. **Soft edges.** Nothing is a raw box: edges are chamfered or rounded, so light catches a highlight on every edge. This is the single biggest "finished vs placeholder" difference.
4. **Dark outline + glint** (icons, warehouse pack): one outline weight, one highlight per shape.
5. **The world is the UI.** Build an AI's screen is a monitor in the room; Weird Gun Game's builder sits in a decorated room. Menus feel like objects you stand at.
6. **Hands-on assembly.** Parts are physical things you lift and seat, with a short next-step note.
7. **Calm, readable UI chrome.** Dark panels, one bright accent, big bold numbers, icon + number pills, controller hints bottom-centre. GRIDFALL's R4 look already matches this.

## Can custom-cut parts look this good? Yes — with four rules
Luke's worry: the references have detailed modelled guns; ours are cut by the player. The cut only has to own the **silhouette**. Everything that reads as "detail" can be fixed hardware the code adds on top, exactly like the trigger today.

1. **Fixed envelopes, one scale.** Each part type gets a fixed box in rifle space (receiver, barrel, stock, grip, magazine). The drawing maps into that box at **one shared studs-per-cell scale** for the whole rifle, fitted inside (never stretched). A sloppy cut can make a part uglier, never 3× too big.
2. **Edges finished.** Chamfer or round the outline (R26), so blocks become shaped metal / wood.
3. **Hardware on top.** Sights, muzzle, bolt handle, screws, mag-well lip, sling loop, trigger + guard — fixed models placed at mount points the drawing defines. They carry the "detail" the references have.
4. **Material honesty.** Hardwood = warm brown with grain, polymer = matte dark, steel = blued grey with a bright edge highlight. Same palette rules as the packs.

## Why the current rifle looks wrong (found in code, 2026-12-19)
`Shared/PartModel.luau` scales each milled part so its **core's length equals the stock part's length** (`k = s.size.X / coreWidth`, grips by height). Each drawing has its own aspect ratio, so the receiver comes out far too tall and the stock / grip / magazine shrink. The mill shows the carved billet at billet size, and the bench rebuilds it with this other scale, which is why the bench and the mill don't match. The lathe looks right because a barrel is scaled by length *and* by a fixed radius. Fix: R22.

## What the clip of our game showed (2026-12-19)
- Receiver block much bigger than the barrel; stock, grip and magazine tiny.
- Inspect: the arms rotate the whole viewmodel and flip over the camera (big pink slab across the screen). Should twirl the gun in the hands instead.
- Firing and holding feel good; base accuracy a little low.

## What to borrow, by place
- **Bench** → Build an AI: walk to it, sit, camera stays on the character and tilts down at the bench top; parts lie on the bench, pick up, attach. Weird Gun Game: part list + stat arrows panel. (R27)
- **Loading screen** → Mallard Creek layout with a GRIDFALL title, orange rule, tip line. (Parking lot)
- **Icons** → toon icon style for Cells, kW, parts, attachments, passes. (Parking lot)
- **Props** → the warehouse pack fits the yard (pallets, crates, drums, cones, jersey barriers); outline version matches the icon style. (Parking lot)
