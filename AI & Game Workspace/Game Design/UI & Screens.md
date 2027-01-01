---
title: UI & Screens
date: 2026-10-20
tags: [design, ui]
aliases: [UI, HUD, Main menu, Save slots, Tutorial, Electricity screen, Multi-bar, A+ style, Stencil Plate]
---

# UI & Screens

Every screen the player sees, and **the UI style every screen must follow**. Locked items are Luke's; the rest are *proposals*. UI is mocked up on the Claude Design canvas, then built in Roblox from `Client/Theme.luau`.

## Look — clean dark + safety orange (current, Luke 2026-12-18, R4)
- Dark translucent panels, soft rounded corners (`UICorner` allowed), white text, **Montserrat** everywhere.
- **One accent:** safety orange, for actions and highlights. Soft gloss on buttons, no loud colours.
- Calm tweens (0.1–0.2 s) with hover and press sounds.
- Round Xbox-style controller glyphs, all drawn by one module (`ControlTip`).
- Build with `UiKit` and `Theme.UI`. A screen still on `HudKit` / `MillUiKit` keeps it until a chunk restyles that screen.
- Every screen works on controller, keyboard / mouse and touch.

## Old look — A+ "Stencil Plate" (retired 2026-12-18; only for screens not restyled yet)

> [!warning] Superseded (Luke 2026-12-18, R4)
> New look: **clean dark + one accent** — dark translucent panels, soft rounded corners, white text, **safety orange** accent, **Montserrat** everywhere, calm tweens and sounds. Mill / Lathe pickers go Format → Part → Material on big centred cards; Terminal = tabs + big item cards; HUD standard with a minimap. See [[AI & Game Workspace/Game Design/Rework Plan]] chat 4. The Stencil Plate rules below stay only until each screen is restyled in Phase R.
Luke picked direction A from three options (canvas *GRIDFALL UI Directions*) and asked for some of option C's flash on top: modern and sleek in the retro-industrial look, simple, easy to read on a TV with a controller, polished coloured buttons, big numbers.

ELI5: the HUD looks like labelled steel plates bolted to a dark control panel in the same shop that built your machines. No cartoon bubbles.

### Rules
| Thing | Do | Don't |
|---|---|---|
| Panels | Charcoal, **square or cut (chamfered) corners** | `UICorner` / rounded corners, bubbles, pills |
| Key info | **Cream plates** with dark text: power and Cells numbers, button labels, rewards | Light text floating on dark for the important numbers |
| Type | Condensed, bold, **UPPERCASE** labels with wide letter spacing; **big numbers** | Monospace for HUD labels (keep RobotoMono for in-world screens only) |
| Accent | Safety orange `#FF7A1A`: power bar fill, the orange edge on buttons, section headers | Orange everywhere |
| Hazard stripes | Thin trim only: top edge of the multi-bar, beside the CONTRACT header | Big striped areas |
| Controller glyphs | **Round, Xbox-style** (Luke 2026-11-07, replaces octagons): glossy circle with the letter — A green, B red, X blue, Y yellow; D-pad = drawn cross, pressed arm lit orange; LB/RB/LT/RT/View/Menu = dark pill with the name; key caps on keyboard; hidden on touch; swap by last input. **One module draws every glyph (`ControlTip`)** | Plain text "[X]", arrows like "↓" |
| Polish | Light top-to-bottom sheen, a 1 px highlight on top edges, a soft shadow under panels, faint glow on the power bar | Heavy gradients, glossy plastic, neon |
| Side buttons | **Inventory and Build look identical** — charcoal frame, glyph, cream label plate, orange left edge | One cream, one dark |

### Values (`Theme.luau`)
| Token | Value | Use |
|---|---|---|
| Panel | `#1C1D1F` → `#26272A` (top) | HUD panels, button frames |
| Panel raised | `#2C2D2F` | gear button, idle tiles |
| Plate | `#F1EADB` → `#FAF5EA` (top) | cream plates |
| Plate text | `#1C1D1F` | text on plates |
| Muted on plate | `#6A655A` | units ("/ 60 kW") |
| Accent | `#FF7A1A` (locked) | |
| Merv | `#6FA8C9` | Merv's name plate |
| Glyphs | A `#3FA34D` · B `#D23C34` · X `#2F7FD8` · Y `#E8B923` | round (G1) |
| Track | `#34352F` | empty part of bars on dark |
| Corner cut | 12–16 px panels, 8 px plates/glyphs | |
| Text sizes (at 1080p) | labels 15–16 px wide-spaced · button labels 26 px · numbers 32 px · contract title 28 px | scale with screen |

### How to build it in Roblox
Roblox has no CSS `clip-path`, so:
- **Remove rounding:** set `Theme.RADIUS` and `Theme.RADIUS_PANEL` to `0` and don't add `UICorner` to HUD panels.
- **Cut corners:** use the 9-slice sprite `ui_chamfer_9slice.png` (white, 64 × 64, 12 px cuts) as an `ImageLabel` with `ScaleType = Slice`, `SliceCenter = Rect.new(16,16,48,48)`, tinted with `ImageColor3`. One sprite gives both charcoal panels and cream plates. Until Luke uploads it, plain square corners are fine. **Never round.**
- **Glyphs (G1, 2026-11-07):** no sprite — `ControlTip.glyph` draws them from frames (round gloss face buttons, D-pad cross, pills, key caps). Hint lines write `{A} select  {UpDown} choose` and `ControlTip.setText` swaps the tokens for glyphs.
- **Buttons (G2, 2026-11-07):** one kit, `HudKit.button(parent, text, props, opts)`: face = the button colour, a soft white shine on the top half, 1 px light rim on top, dark lip at the bottom; hover brightens the shine, press turns it off and sinks the label 2 px, selected (controller focus or `HudKit.setSelected`) = orange outline + orange left edge. `opts.glyph = { key, pad }` puts the `ControlTip` glyph on the left. Text is drawn by a `Label` child above the shine. `opts.padding` = text inset (never a UIPadding: it pulls the shine in); `HudKit.setGlyph(b, glyph)` swaps the glyph; `KitIdleLine` / `KitLine` attributes recolour the outline (Terminal green, Abandon red). Child names Label / Gloss / Rim / Lip / Shade / Edge are the kit's — callers name their own children something else.
- **Stripes:** `ui_hazard_stripe_tile.png` (32 × 32) with `ScaleType = Tile`.
- **Sheen:** a `UIGradient` (rotation 90, white → slightly darker) on plates and panels. **Shadow:** a black frame offset 4 px down at 60–70% transparency behind the panel. **Glow:** a `UIStroke` in orange at high transparency on the power bar.
- **Font:** the mockup uses Barlow Condensed. In Roblox use a built-in condensed bold face, e.g. `Font.fromEnum(Enum.Font.Oswald)` with `Enum.FontWeight.Bold`. Check it on a TV-size screen.
- Sprites live in the game repo's `assets/ui/` (the vault keeps only the reference image). Luke uploads them once (Asset Manager); their ids go in `Theme.SPRITES` (Roadmap L6).

### What stays different
- **Terminal and machine displays** are in-world screens: they keep their screen look (RobotoMono, the Terminal's green screen) for now.
- No scanline / VHS effects on any manufacturing screen.
- Rules kept from before: no item ids on screen; never show state by colour alone (icon or word too); works on PC, console and mobile; tap targets ≥ 44 px.

## 1. Loading screen — built (B1, PR #10)
Logo, tip line, progress bar; skips to the main screen when assets are ready.

## 2. Main opening screen — built (B1, PR #10)
PLAY / SETTINGS / UPDATES over a live background. Restyle to A+: Roadmap L7.

## 2b. Choose your garage — built (TUT7, 2026-12-27)
Luke 2026-12-27: like Oaklands, after picking a save. The camera hangs high in front of one garage; left / right flies to the next of the six and wraps round. It starts at the free one nearest the metal supplier. "GARAGE 3 OF 6", then OPEN or whose workshop it is; an outline round it, orange when free, grey when taken. CLAIM puts you in it, BACK goes to the save list. Switching saves in the middle of a game keeps the garage you have.

## 3. Player menu — built (B2 PR #11, B4 PR #17)
Opens from PLAY and from the **gear** in game. Tabs **SAVES · SETTINGS · HELP · LIFETIME STATS** (Luke 2026-12-31; rank is in the shop menu) (Q / E or LB / RB).
- **3 save slots**: Load / New / Save / Delete; big red CONFIRM on Delete only; autosave every 5 min, on machine placement and on leaving; old single save became slot 1.
- **Back to the main opening screen (MENU1, Luke 2026-12-27):** SETTINGS has a MAIN SCREEN row in game. It asks first, saves your workshop, gives up your garage and opens the main screen; PLAY starts again from the save list. Not in the middle of a mill cut or while you are down.
- STATS: per-workshop tallies. INFO: how-to pages. SETTINGS: master volume, menu beeps, Merv's voice, look speed, control tips. SHOP: placeholder for the Robux shop.
- Not yet: UI scale, waves survived.

## 4. Tutorial — led by Merv (built: B3 PR #12, B3.1 PR #13)
- 11 server-checked steps (Generator → fuel → E-Forge → Terminal → buy Scrap → billet → Bench Mill → first cut); contracts appear only after FINISH or Skip. Code: `Data/Tutorial`, `TutorialRules`, `TutorialService`, `Client/TutorialController`.
- Merv (Luke's Blender model) talks in **bigger, readable subtitles low on the screen** (GUIDE1, 2026-12-30: bigger text on a dark backing; TUT2, 2026-12-24: one short line, fades by itself, no button; the goal stays on the HUD card; **Skip tutorial is in the pause menu's header**), flies to each target, follows you after; hides in machine views and the Terminal. Only you see your Merv for now.
- *Replaced by the subtitles, 2026-12-24:* ~~**Speech panel pops up in the screen centre, larger** (Luke 2026-11-07). A / Select / Enter / click presses its button: talk-only lines go to the next card; on a goal step it's **OK**, which puts the card away. The step's objective + controls then sit on the **HUD contract card** ("TUTORIAL n / total") until it's done, and the next card pops up. Skip: SKIP button; first card B / Backspace; later cards hold **X** on a controller (Select now means OK).~~
- Then Act 1 story contracts (B3.2, PR #16): First Cut → **Rotor Mount** (repairs Merv) → Mk1 Receiver. Story cards use the same panel.
- **Later (after launch):** Merv's **scanner** (pings supply crates) and, once the hub map exists, players spawn in the centre and **Merv guides them to their plot** — [[AI & Game Workspace/Game Design/Progression & Campaign]] §5b.

## 4b. Tutorial rework — teach through play (Luke 2026-12-24)
**Locked by Luke (2026-12-24)**
- Less invasive and annoying, more fun and rewarding. Focus on interaction, not instructions. Teach through gameplay.
- **A failed first cut gets another billet** (changed 2026-12-28).
- **No shooting before gun 1.** You build it, shoot it, **sell it, then build another from scratch**.
- **Merv talks much less, in subtitles you can read at a glance** (the "small" part was replaced 2026-12-30, GUIDE1: bigger, readable). He should still feel helpful.
- **Merv is the one who connects you to the factions** ([[AI & Game Workspace/Game Design/Progression & Campaign]] § 5b).

**What's wrong today (counted in the code):** before gun 1 a new player must press OK on **9 cards in the centre of the screen**, then read **7 stat explanations in a row at the Mill** (PROGRESS, OVERCUTS, SURFACE, FEED, ON PACE, DRO, a tip) and **the same 7 again at the Lathe**, plus a few at the Terminal and the Bench. That is about 28 presses that only close text. The guides can't be skipped, and leaving a machine starts its guide over.

**What the sources say**
- **Do, don't read.** At most about 8 words on screen, never pause play, and only show a tip to someone doing it wrong (George Fan, Plants vs. Zombies; experience, not data): https://gamedeveloper.com/design/gdc-2012-10-tutorial-tips-from-i-plants-vs-zombies-i-creator-george-fan
- **Point with the world, teach a thing when it is first met, and give timed hints only to players who are stuck.** Roblox's example: most players press the button within 10 s, so highlight it at 11 s: https://create.roblox.com/docs/production/game-design/onboarding-techniques
- **Get to the fun fast and end on a moment of joy:** https://create.roblox.com/docs/production/game-design/onboarding
- **Don't delete teaching altogether.** In a test with 45,000+ players, tutorials raised play time by up to 29 % in the most complex of three games and did nothing clear in the two simpler ones. Our machines are the complex part, so help belongs there: https://grail.cs.washington.edu/projects/game-abtesting/chi2012/

**How it works (Claude's design from Luke's answers; numbers TBD)**
1. **Merv = subtitles.** One short line (8 words at most) low on the screen that fades by itself: no box, no button, never pauses or blocks anything. Only at the start of a step, when you're stuck, and when you did something good. The goal stays on the small HUD card. He helps by **doing**: flies ahead, lights the thing up, waits for you.
2. **The world points the way:** Merv flies ahead, the next machine's lamp comes on, the crate rattles. Orange outline only when needed.
3. **A failed first cut can be retried** (changed 2026-12-28; before that it couldn't fail). The Mill opens with the receiver drawing and metal already picked: just cut. The first receiver of a save fails like any other, but the billet comes back instead of a Scrapped Part, so the player can try again. Everything after it follows the normal rules.
4. **Numbers appear when they matter.** Start with only PROGRESS. SURFACE shows up the first time you rush, OVERCUTS the first time you touch the part, each with one short line. The Lathe adds only what is new (spin first).
5. **Help only when stuck.** No useful action for about 10 s: outline the next thing. About 10 s more: one line of text. Each hint once per task.
6. **A reward every step:** sparks, a stamp on the part, a few CELL$, Merv being impressed. Biggest one for the finished rifle.
7. **End on shooting, then selling:** scarecrows and bottles outside your door burst and pay CELL$, CHATT3R pings with the first buyer, you sell gun 1 and start gun 2 from nothing. *(Changed 2026-12-27: what comes after the sale is in § 4c; the factions come after the first raid.)*
8. **Help stays available** in the pause menu for anyone who wants the full guide.

**Start (Luke 2026-12-27):** after picking a save you **choose your garage from the air, like Oaklands** (§ 2b), then you stand in it; the claim step ticks itself, so the first goal is the supply crate. The starter truck is **not** the first thing: it is free and comes after gun 1 is sold (Luke 2026-12-27; was: with the faction pick). Full order: § 4c.

**Build order:** Roadmap TUT2 to TUT5.

**How we know it worked:** the funnel, before and after: share of new saves reaching the receiver, gun 1 and gun 2, and time to gun 1.

## 4c. The tutorial's order (Luke 2026-12-27, not built)
> [!important] Will change (Luke 2026-12-27, later the same day)
> Metal is gathered from wrecks now, not bought, and the CNC is parked (Luke 2026-12-28). The new first hour is a *proposal* in [[AI & Game Workspace/Game Design/Core Loop]] §0. Where the raid and the faction pick go is decided after TY29. Built as TUT8, near the end.

**This replaces the order in § 4b** (step 7's ending and the truck coming with the faction). How it teaches (subtitles, a free retry on the first cut, help only when stuck) stays.

**Locked by Luke**
1. **Pick your slot** and start at your base. *(Choosing the garage from the air, § 2b, stays as built.)*
2. **Turn round and take the supplies out of the crate,** as today. The crate then goes inside.
3. **Build the starter gun** with the free grip and stock.
4. **Sell it.**
5. **Spawn your first vehicle:** the grey starter truck, **free for everyone**.
6. **Drive to Kessler Supply** (the metal supplier) and get metal.
7. **Come back and build your first real gun. You keep this one.**
8. **The first raid on your base.**
9. **Raid done: the factions message you** and ask which one you choose. The pick no longer gives you a truck. **The tutorial ends here, once you've picked.**

**No solar fix anywhere in the tutorial** (Luke 2026-12-27). The only power repair is the raid's tripped breaker: coloured cables dragged into their sockets in the roof power box (real objects, no menu, Luke 2026-12-27).

**If you skip the tutorial (Luke 2026-12-27):** you still get the **storage crate**, the **free grey truck** and the **faction pick**, but **no attachments** with it. The factions message you right after you skip. **Your first base raid still comes, after you build your first gun,** so you get the vest too.

ELI5: make one, sell it, go shopping in your truck, make one for yourself, defend your shop with it, and then the factions notice you.

**Proposals (Claude, not decided)**
- **You can't run out of money before gun 2.** Gun 1's sale has to cover all of gun 2's metal, magazine and rounds, and the tutorial's buyer can't be turned down. Other shopping waits until gun 2 is built, or Merv helps out if you're short.
- **Gun 2 can't be sold until the raid is over.**
- *Decided 2026-12-27, now in [[AI & Game Workspace/Game Design/Progression & Campaign]] §6b:* the raid starts when gun 2 is finished and loaded, with a 60 second warning; go down and the whole raid starts over.
- **The second work order (Mk1 Receiver) waits until after the raid,** so it doesn't pull you away from gun 2.
- **Old saves** past the tutorial keep their truck and get the faction messages and, since RAID4 (2026-12-27), the raid once too.

**Has to exist first**
- A **metal supplier you can buy from in person** (today it is a Terminal tab; R41, Phase Z).
- The **first home raid** (designed 2026-12-27, built in RAID1-RAID4).
- The **faction pick** (FP2).

**What the first raiders come for (Luke 2026-12-27):** your new gun and whatever lies around. Nothing is lost for good. Your first Ruby comes from faction mission 1 or your first raider camp, whichever you do first.

## 5. HUD — layout locked 2026-10-18, style A+
```
+----------------------------------------------------------+
|      [ POWER 42/60 kW ▬▬▬ | CELLS 1,250 | 🎒 | ⚙ ]         |
|                                              [CONTRACT ]   |
|                                              (upper right, |
|                                               not corner)  |
|                 [MERV | speech line ...]   [A SELECT][B BACK]|
+----------------------------------------------------------+
```
- **Left:** empty (Luke 2026-11-07). Inventory moved to the top bar; Build opens from the Inventory. Only the Studio Dev button uses the side column.
- **Removed:** the Contracts tab (contracts live in the Terminal) and the Shop box (it's a menu tab).
- **Top centre — the multi-bar** (flush with the top of the screen): a compact vertical power gauge + free kW, Cells, **backpack** (Inventory, I / D-pad Up, orange outline while open — flat cream icon like the gear, Luke 2026-11-07), settings gear (Luke's HUD pass, 2026-10-20). *Proposal* later: a Merv scan button, notification bell.
- **Map (MAP6, Luke 2026-12-26):** a top-down picture of the real land, never a drawn diagram. **The map is a square that slides freely at every zoom**, with title, buttons and legend beside it (under it on an upright phone). **You are a big orange badge with a pointed nose and a beam of light** the way you look, on both maps (Luke 2026-12-26, MAP10). Drag, zoom, click anywhere for a waypoint. Legend: letter + colour badges for your / open / taken garage, supplier, faction, danger, place; each can be hidden. Raider camps and caves are left off: players find those. The minimap uses the same picture, north up.
- **Under the minimap (top-left):** **one tracked contract** (pick it in the Terminal's CHATT3R; story contracts always pinned) in the new UI look: dark rounded panel, small orange CONTRACT label, title, progress, orange reward, rounded bar. The separate objective pill under the map is gone (it repeated the card). After gun 1 the card also lists gun 2's five parts with their sources, and on screens under 560 px it moves beside the minimap (LP2c). Settings → *Contract card* hides it (Luke 2026-12-22; was top-right since 2026-10-20).
- **Bottom right:** control tips for the current context.

## 5b. Backpack (Inventory) — direction (Luke 2026-12-21, not built)
**Built 2026-12-27 (Luke):** a card on the far right with your health, one line on how you're doing, a helmet slot (empty until there are helmets) and the vest slot. On a small screen it takes turns with the item details; beside a storage crate it hides.
**Look (Luke 2026-12-31): cream Stencil Plate all over** (window, slots, details, crate panel, health / vest card, hotbar), replacing the R4 dark look for the inventory. Mood images were made with ForgeGUI (not a spec, not committed); icons and rarity cards get fine detail and rework.

**Playing hotbar (Luke 2026-12-31, later):** dark cards stacked bottom right (Destiny + ARC Raiders style), the held one big with name and rounds, the others small underneath. A gun is a flat white side view of that very rifle. The cream row stays in the backpack.
- **No tabs** (2026-12-31; was All · Weapons · Parts · Materials · Tools). Capacity shown top right.
- **No Destroy button.** Slots are freed by using, selling or storing.
- **Buttons show the control that presses them** (glyph follows the last input; none on touch).
- **Grid:** item cards with a rarity strip; Epic and Legendary get sheen + glint (matches the stat-card rule of 2026-12-20). Hotbar row below the grid.
- **Detail card depends on the item:**
  - **Weapons only:** a flashy rarity card (big rarity banner, gloss growing with rarity, glint on Epic / Legendary), a **durability bar**, and **Compare with held gun** (stat rows with up / down arrows).
  - **Materials:** an info card: name, rarity tag, one line on what it's good for, then facts (weight, hardness, machinability, used for). **No quality bar, no durability, no compare.**
- Control tips: {A} Select · {B} Back · {X} Compare (weapons) · {Y} Hotbar.
- **Shop menu (2026-12-31):** tabs in this order: **Shop Rank** (opens first), **Blueprints**, **Layout** (Reorganize Shop + expansion). Reorganize Shop lives here, not in the inventory. Roadmap SHOPUI2.

## 6. Electricity (locked: lives on the HUD)
- In the multi-bar: a compact vertical **supply vs demand** gauge on a cream plate with the free kW (orange fill; amber when close, red when over — plus the word).
- Select it to open a bigger panel in the same style: each generator with its gas, each machine drawing power.

## 7. Terminal — Market layout specced (D3a, 2026-11-03)
Apps: **Mail** and **Market**. **Mail** (Luke 2026-11-07: simpler, bigger type): full screen; left = **INBOX / OLD MAIL** tabs (LB / RB) and the letters (big subject, sender, READY/DONE/ATTACHMENT tag); right = the letter (large subject, From, body, **BRING / PAYS / ATTACHED** headings) with DELIVER and CLAIM side by side at the bottom, inside the glass. A **Library** (owned drawings, files, chips) later if needed. The logged-in UI is drawn on the terminal's own screen (a SurfaceGui; the camera zooms until it fills the view, Luke 2026-12-22). The Terminal keeps its in-world green-screen look; D3d builds the layout with the existing kit, A+ styling comes in Phase 4 (L chunks).

### Market layout (three columns, fills the Terminal screen)
```
[ BUY | SELL ]                                            Cells 1,240
┌ Categories ┐┌ Items ─────────────────┐┌ Details ───────────────┐
│ Raw Mat.   ││ ▣ Scrap Metal   5      ││  [ spinning 3D view ]   │
│ Blueprints ││ ▣ Metal Billet 25      ││  Metal Billet  COMMON   │
│ Weapon Pts ││ ▣ Round Stock 🔒       ││  Used by: Bench Mill    │
│ Drawings   ││   Unlocks from: …      ││  What it does: …        │
│            ││                        ││  [qty − 1 +]  [ BUY 25 ]│
│            ││                        ││                         │
│            ││                        ││                         │
└────────────┘└────────────────────────┘└─────────────────────────┘
```
- **Top bar:** Buy / Sell toggle (same categories in both), your Cells, a small < BACK. Nothing else up there (D1 playtest: drop duplicate buttons; filter removed 2026-11-07).
- **Categories (left, ~20% width):** **Raw Materials and Machine Blueprints pinned on top**, then Weapon Parts · Ammo · Part Drawings · Print Files · Upgrade Chips. A category stays **hidden until it holds something that isn't locked** (Luke 2026-11-07, replaces "dimmed, not hidden"). New item type later = one more row.
- **Item list (middle, ~40%):** one row per offer: icon (type icon, or a still snapshot of the 3D model for materials/parts), name, rarity colour stripe, price (Buy) or "you get N each" + how many you hold (Sell). **Sell: one row per rarity you hold** for parts and rifles ("MK1 RECEIVER - RARE", lowest first, its own price); materials one row (Luke 2026-11-13). **Locked rows** (part drawings only) stay in the list, greyed, with 🔒 **"Unlocks from: <contract name>"** under the name. Blueprints, chips and print files that arrive by Mail are **not listed** (2026-11-13). Owned-for-good items (drawings, files) show **OWNED** instead of a price.
- **Details (right, ~40%):** **slowly spinning 3D view (ViewportFrame) for raw materials and components only**; blueprints, drawings, print files and chips show their big icon. Then name + rarity, **Used by: <machine>**, one or two lines of what it does, and a **stat card** for hand-made parts (Sell side, from D2a). Bottom: quantity stepper (Buy and Sell) and one big action button with the total (BUY 25 / SELL 3 FOR 36). Locked → button replaced by the unlock reason.
- **Text never spills:** names wrap to 2 lines then truncate with "…"; prices are right-aligned in a fixed column; every label uses `TextScaled` off with fixed sizes and room to spare (D1 playtest fix).
- ~~For my machines filter~~ — removed after D3d (Luke 2026-11-07). The server still marks rows `forMine` if it comes back.
- **What's in each category (Phase 1):** Raw Materials = Scrap, Billet, Round Stock, Nylon Filament; Weapon Parts = parts you made (Sell; old fire-control modules sell back); Machine Blueprints = starter ones for sale (Mill, Generator, E-Forge), story ones shown locked with "Unlocks from: <contract>" (they arrive in Mail, never sold); Part Drawings / Print Files = locked or OWNED (come from contracts); Upgrade Chips = locked, "Unlocks from: Drill Press"; chips and blueprints have no Sell rows.
- **Sell side** lists only what you hold, grouped the same way; categories with nothing to sell are dimmed.
- **Controller:** LB/RB switch Buy/Sell, D-pad up/down moves in the focused column, left/right moves between columns, A = buy/sell, B = back to the Terminal home. Keyboard/mouse: click anything, scroll wheel on lists. Touch: tap, lists scroll by drag; buttons ≥ 44 px.
- **Server:** same as today — every Buy/Sell request is checked (offer exists, unlocked, price, count bounds, Cells, backpack room, cooldown). Locks come from the server's view of finished contracts, not the client.

## 7b. Terminal desktop — MACHINIST OS (was GRIDFALL OS; R36, locked 2026-12-20)
> Replaces §7's two apps and the "Terminal as a phone" idea. Mocked with Luke over 6 rounds (2026-12-20).
- **A computer desktop, not a phone.** R4 look (dark, rounded, Montserrat, orange accent). Icons on a 6-wide grid, wide spacing (~22 px gaps at 84 px tiles), **empty desktop space below the icons**; free slots show nothing (no outlines). New apps take the next free slot as they unlock. Apps open as **windows** with a title bar.
- **Taskbar** along the bottom: MACHINIST OS, power %, CELL$, clock, control tips (A open · B close · X move icon).
- **CHATT3R widget** = 2 × 2 tiles, top-left, orange outline: the **CHATT3R** logo only (no "Chatter" subtext), unread count, the latest two faction messages, faction progress bar. Selecting it opens the Chatter app (contracts, work orders, faction progress, the R38 pick).
- **Apps (in order):** Black Market (BUY, tabs in this order: **Ammo + Mags · Attachments · Paints** — no Orders, Sell or Upgrades; icon = a gun) · Printshop (BUY: prints for drones and turrets, **upgrade chips**, the Edge Tool; a **VEHICLES** tab with truck upgrades, Luke 2026-12-26; no owned machines or drawings, Luke 2026-12-24; icon = a half-unrolled print) · ~~Hardware store~~ (dropped 2026-12-27: storage is sold at Kessler Supply) · Pawn (SELL: guns and parts to NPC buyers, prices from supply and demand — spec in [[AI & Game Workspace/Game Design/Core Loop]] §4a2; player trading later; icon = money) · Mail · Power · Stats · Library (scanned blueprints, R39c) · Settings. Power / Stats / Library show only once their chunks exist.
- **Each app has its own coloured icon tile.** Buy vs sell: a green **BUY** or blue **SELL** badge in the tile corner, and the same colour on that app's action buttons. Markets are **separate apps**, never one combined screen.
- **Buying (Luke 2026-12-21):** keep the R14a theme and spinning 3D item previews; **LT / RT** lower / raise the quantity, **A** buys (keyboard Q / E and Enter, touch −/+ and BUY). Work orders live in Chatter, not a market.
- **Black Market cart (Luke 2026-12-24):** A = **ADD TO CART**, X / C = **CHECKOUT** (count and total always on the button) → the cart view (change, remove, **PAY**). One payment = one delivery box. The line beside the tabs says "On the way" / "At your door". The Printshop keeps one-press BUY.
- **Vehicles app (Luke 2026-12-26):** icon = a simple car seen head-on. It opens on **a grid where you pick a vehicle,** with empty cells that show there is more to get but never say what. A vehicle's page shows it **turning in 3D,** where it is, CALL IT / BRING IT HOME, **PAINT** (seven colours), and which upgrades are FITTED or NOT FITTED. Upgrades are bought in the Printshop, and so is the **print** of the drive shaft (Luke 2026-12-27); one you made shows a **FIT DRIVE SHAFT** button here (VEH4b). B goes back to the grid, then closes.
- **No Supplier app**: metal is bought in person (R40). Today's Materials tab leaves the Terminal when R41 lands.
- **Settings app (Terminal only — never recolours the HUD or world):** accent colour (orange / teal / blue / red), screen style (Clean or Retro green console, R31e), wallpaper, text size, CRT scanlines, notification sound, 12 / 24 h clock, arrange icons (X to move).
- Icons are our own art (rifle silhouette, unrolled print, cash), drawn in the Phase 5 icon pass; stand-ins until then.

## 8. Machine views — 3D work first, machine-mounted terminal for controls
**Direction locked by Luke, 2026-12-28.** The machine's existing built-in screen is the actual operator terminal. Do not replace it with a full-screen overlay or invent a separate floating setup menu. Both the Bench Mill and Lathe already have built-in screens in their models; tune those screens as needed so they read clearly and work as usable SurfaceGui terminals. Keep the player in the machine's 3D operating view, looking at the real model and workpiece.

### Machine terminal: setup and active operation
- **Setup is a compact job sheet on the built-in screen:** drawing / part preview and drawing number; stock selection; operation only when more than one is available; tool only when more than one is available; fixture / setup only when relevant; one clear START JOB action.
- **Progressive disclosure:** hide any category that has only one valid choice or no meaningful decision. Don't make the player click through redundant steps. The drawing defines the part geometry; the operation defines how the machine makes it.
- **During machining, keep the 3D workpiece dominant.** The built-in screen shows only the information useful to operate the current job: progress, current tool / operation when relevant, key measurements or depth when applicable, and warnings only when they matter. Avoid turning the screen into a dashboard of equally prominent stats.
- Reveal information as it becomes relevant: e.g. don't show an overcut counter before an overcut exists; show depth controls / readouts only for multi-level work; don't repeat a DRO on the terminal if the physical machine DRO already shows the same values.
- Use the existing physical SurfaceGui / screen parts as the display surface. Tune size, angle, contrast, font scale, layout, bezel and interaction target to make it legible at the operating camera distance and on controller, keyboard / mouse and touch. Do not add decorative microtext or fake readouts.
- Results should be a compact finish/reveal state, not a second statistics dashboard. Let the part itself be the reward.

### Machine progression: operations, tooling and fixtures
Keep the existing Bench Mill and Lathe as the base machines and deepen their capabilities before introducing another mill tier. New machines should represent a genuinely different process or interaction, not merely a stronger version of the same machine.

Keep three concepts separate:
- **Drawing / template:** the geometry and requirements of the finished part.
- **Operation:** the machining process available to produce it (e.g. profile, depth-level work, pocketing, facing, grooving).
- **Tooling / fixtures:** the cutter, tool holder or workholding used to perform the operation.

**Bench Mill progression (proposed order; build one capability at a time):**
1. Starter: existing profile milling, one general-purpose cutter, one-level cut.
2. First capability: controlled depth / multiple depth levels. Existing template `passes` data and depth controls provide a starting point; reveal depth controls only for drawings that need them. Add a drawing that makes the new capability meaningful.
3. Next: roughing and finishing cutters. Roughing clears material quickly; finishing makes slower, cleaner passes and reaches tighter areas. Make tool choice meaningful, not a rarity/stat boost.
4. Later: pocket operations and more involved internal features; then advanced workholding / multi-orientation fixtures if gameplay needs them.

**Lathe progression (proposed order; build one capability at a time):**
1. Starter: existing profile turning, including stepped / tapered profiles.
2. First tooling unlock: a roughing / finishing tool pair, using the existing finish and chatter mechanics where possible.
3. Next: quick-change tool holder to make tool changes a tangible setup improvement.
4. Later: facing, grooving and more advanced profile work when there are drawings that need them.

- Tool data stays data-driven in the existing tool tables; avoid hard-coding tool choices into machine controllers.
- Tooling is separate from upgrade chips. Chips remain machine modifiers; cutters, holders and fixtures are physical process equipment.
- Avoid durability chores and upgrades that only inflate numbers. Each unlock should change what the player can do, how they set up, or the trade-off they make.
- Don't build every operation at once. Prove one useful new operation / tooling choice with a drawing and a clear UI before expanding the system.

### Implementation order
1. Inspect and tune the existing built-in screens on both models; establish legibility and interaction scale before designing new screen layouts.
   - *Built 2026-12-28 (MS1): both screens are fixed to the machine where the operating camera sees them and show the cutting layout; the top readout tiles are gone on both. The setup sheet is not built yet.*
2. Mock up the compact setup sheet, active terminal and result state using the existing machine screen dimensions.
   - *Built 2026-12-28 (MS2): the job sheet, cutting and result layouts, as mocked up and approved. The job sheet replaces the card picker on both machines.*
3. Separate operation selection from drawing/template data without breaking the job sheet.
   - *Built 2026-12-28 (MS3): `Data/Operations` + `OperationRules`; the drawing no longer carries the cutter's width. Each job has one operation today, so the job sheet shows none and the player picks nothing. The choice gets its screen line with the first job that can be made two ways.*
4. Implement one Mill progression capability (controlled depth) with a drawing that requires it.
   - *Designed 2026-12-29, built 2026-12-29 (MS4, offline-tested):* depth is a bought tool (the Depth Stop), not a drawing that requires it. One tool slot; a small tag on the job sheet; a dashed pocket outline on the receiver's metal, optional to cut, for a lighter gun. *Replaced 2026-12-29 (MS8):* the tool is now the Slot Cutter, which cuts through-slots on T-05 receivers (see Bench Mill Spec §8). No second screen. *After playing MS4 (Luke):* the preset pocket is to be replaced by a picked depth cut anywhere on the part (MS5 design, MS6 build); the stop is bought at the supply shop (Kessler Supply; a Black Market stand-in until it exists) and mounted on the Mill.
5. Implement the Lathe roughing / finishing tool pair and its setup choice.
6. Playtest the complete flow on controller and mouse / keyboard; only then plan the next operation or machine.

## 9. Simple machines — E-Forge & Generator (reference picked 2026-11-04, not built)
Luke picked this UI for the **E-Forge and Generator rework**; models get improved later (this is about prompts and panels). **Use it as the reference when reworking either machine.** Canvas: *E-Forge & Generator Concepts* (Claude Design). Exports in `References/Assets/UI/`:

| Export | Shows |
|---|---|
| `GRIDFALL_EForge_prompt_panel.png` / `GRIDFALL_EForge_prompt_chips.png` | Look-at prompts on the E-Forge |
| `GRIDFALL_Generator_prompt_panel.png` / `GRIDFALL_Generator_prompt_fuel.png` | Look-at prompts on the Generator |
| `GRIDFALL_EForge_panels_operation.png` / `GRIDFALL_EForge_panels_chips.png` | E-Forge slide-open panels |

> **Replaced (Luke 2026-12-15) — RW9:** look-at prompts are removed on every machine. Back to the **machine's name floating above it** (with its status line under the name) and Roblox **proximity prompts when you walk up**: **Open** = E / controller **X**, **Chips** = F / controller **Y** (chip machines only), Generator **Hold to Refuel**, Terminal **Log in**, Printer **Fix fault** only while faulted. Chips also stay in each machine's pause menu (LA3b). Default prompt look for now; a custom-styled prompt plate is parked for Phase 5. Name decals on models can stay as decoration. Generator Start / Stop is gone (RW8).

**Look-at prompts (replace the floating title + stacked prompts):**
- No floating title. The machine's name is a **stencil decal on the model** (e.g. "E-FORGE" on the cabinet, "GENERATOR" on the tank).
- Each action lives on **one part** of the model, and its prompt shows **only while the player aims at that part**, in range. One prompt on screen at a time; aim away = nothing.
  - E-Forge: **interface panel** → Use / Operate; **chip slot** (side) → Chips.
  - Generator: **control panel** → Start / Stop; **fuel cap** → Hold to Refuel (progress bar in the prompt plate). No chip slot.
- The aimed part gets an orange outline with corner brackets. Prompt = cream A+ plate, round controller glyph, big verb, small status line under it (e.g. "INTERFACE PANEL · IDLE", "RUNNING · 5 kW OUT").
- Built-in readouts on the model (chamber temp, fuel gauge, time left) carry state, so the prompt stays short.

**E-Forge panels (slide open like the Terminal, but smaller):**
- Slide in from the right; the 3D scene stays visible, dimmed. B closes.
- **Two separate panels side by side:** **Operation** (tabs Smelt / Heat Treat, recipe rows, chamber temp + power draw, progress, batch stepper, START) and **Chips**.
- Opening from the interface panel focuses Operation; opening from the chip slot focuses Chips (orange header + outline). D-pad left/right switches panel.
- **Material icons are required:** every recipe row shows the input and output **material icons** (the same icons / still 3D snapshots the Market uses, §7) beside names and counts; the Chips panel shows chip icons. The mockup draws text only — add the icons when building.

**When building, follow the vault over the mockup** (it was drawn before these were checked):
- Chips panel = **one slot** per machine (D3a), not the three drawn.
- E-Forge recipes = the real ones (Scrap → Billet; Round Stock with its chip; later Wire, Sheet), not "Alumiscrap".
- Colours from `Theme.luau` (cream `#E8DFC8`, charcoal `#2B2D2F`), glyph colours per the Rules table (A green, B red, X blue, Y yellow), and the keys in §9a (one key for every look-at action).
- Chip names and bonuses in the mockup are placeholders.

### 9a. Look-at interactions for every machine (LA1, Luke 2026-11-08)
> **Replaced 2026-12-15** — see the note above §9's look-at prompts (RW9).
The §9 rule (no floating title, name decal on the model, aim at a part → one prompt, orange outline + corner brackets, cream plate with glyph + verb + status line) covers **every machine**. Built in LA2 (Printer, E-Forge, Generator) and LA3 (Bench Mill, Drill Press, Lathe, Terminal).

**Keys — one key for everything.** Only one prompt is ever on screen, so the part you aim at picks the action. Every look-at action = **E** (keyboard) / **X** (gamepad, blue glyph) / **tap the plate** (touch). **Refuel is a hold** (hold while filling, progress bar in the plate); everything else is a press — Chips too (Luke 2026-11-08) (Operate keeps its 0.4 s hold so walking past doesn't start it). Touch: the plate shows for the part in the screen centre / last tapped part. Replaces the old split keys (Chips = F / Y, Fix fault = A).

**Chips — a chip box on the front of every chip machine** (redesigned, Luke 2026-11-08). Every chip machine (Printer, E-Forge, Bench Mill, Drill Press, Lathe) has the same bigger **chip box** on its operator-side front: a steel housing with a **card slot along the top** (orange LED beside it, lit with a chip in) and a **screen below**. Empty screen: "CHIP SLOT / ▲ INSERT CHIP". With a chip: a **floppy-disk icon in the chip's rarity colour** (cut corner, metal shutter, cream label) with a **feature glyph** on the label (Round Die Chip = ◎ round die; glyph per chip in `Items.chipIcon`, drawn by `Shared/ChipLook`), plus the rarity and short chip name. Aiming at it → **Chips** opens the Chips panel **on its own** (slides in from the right, scene dimmed, B closes). Hands-on machines (Bench Mill, Drill Press, Lathe) **also** get a **Chips** button inside the hands-on view that opens the same panel over it (B returns to the cut). E-Forge: Chips panel sits beside Operation as §9 says.

| Machine | Name decal (stencil, on…) | Part → action | Status line |
|---|---|---|---|
| **FDM Printer** | "FDM PRINTER" on the cabinet front | **Screen** (bezel) → **Use** (opens the slicer panel, D6c-2) | IDLE · READY / PRINTING · 42% · 0:38 LEFT / PAUSED / DONE · COLLECT |
| | | **Drawer** (front cabinet) → **Chips** | CHIP SLOT · EMPTY / CHIP SLOT · ‹chip name› |
| | | **Nozzle / print head** → **Fix fault** (only while a fault is open; status lamp flashes orange to point at it) | FAULT · ‹fault name› · 4 s |
| **E-Forge** | "E-FORGE" above the door | Control strip (right of the door) → **Use**; chip box under the gauge → **Chips** | as §9 (INTERFACE PANEL · IDLE / SMELTING · 0:12) |
| **Generator** | "GENERATOR" on the tank | Control panel → **Start / Stop** (LA2c); whole gas tank → **Hold to Refuel** | RUNNING · 5 kW OUT / STOPPED / OUT OF GAS · FUEL 0% |
| **Bench Mill** | "BENCH MILL" on the column | **Control pendant / handwheel** → **Operate** (hands-on view) | READY · BILLET LOADED / NO STOCK / NO POWER / CUTTING |
| | | **Chip box** on the base front (or a base cabinet door if the model has one) → **Chips** | CHIP SLOT · EMPTY / ‹chip name› |
| **Drill Press** | "DRILL PRESS" on the head | **Feed handle** (feed hub + spokes) → **Operate** | READY / NO STOCK / NO POWER / DRILLING |
| | | **Chip box** on the base front → **Chips** | CHIP SLOT · EMPTY / ‹chip name› |
| **Lathe** | "LATHE" on the headstock | **Apron / saddle** (carriage) → **Operate** | READY · BAR LOADED / NO STOCK / NO POWER / TURNING |
| | | **Chip box** on the bed-stand front (or a stand cabinet door) → **Chips** | CHIP SLOT · EMPTY / ‹chip name› |
| **Terminal** | "TERMINAL" on the case | **Screen** → **Log in** | ONLINE · 2 CONTRACTS / ONLINE · NEW MAIL |

- Another player's machine: no outline, no prompt (as now — only the plot owner gets prompts).
- Built-in readouts on the model (Printer's monitor + status lamp, Mill/Drill/Lathe lamps, fuel gauge) carry the detail; the status line stays one short line, CAPS, ` · ` between parts.
- Code-built models (Printer, Drill Press, Lathe) get a tagged part per action (e.g. `LookAt = "Use" / "Chips" / "Fix"`) and the chip box part; the Bench Mill's place-file model gets its chip box added from code until its Blender chunk.

## Design workflow
1. Mock up on the Claude Design canvas; Luke picks.
2. **Export a PNG of the picked board into `References/Assets/UI/`** — agents can't open the canvas, only files.
3. Build from `Theme.luau`; Luke playtests on PC and controller.

Polish techniques to try inside the Stencil Plate kit (depth trick, edge highlight, shine mask, SVG icons, exports just under 1024 px, shop layout with the main item first): [[AI & Game Workspace/AI Research & Training/Video Research - Game Design]] §1 UI and §2 proposal 11 (*proposal*, 2026-12-16).

Related: [[AI & Game Workspace/Game Design/Game Direction]] · [[AI & Game Workspace/References/Reference Library]] · [[AI & Game Workspace/Game Design/Roadmap]]
