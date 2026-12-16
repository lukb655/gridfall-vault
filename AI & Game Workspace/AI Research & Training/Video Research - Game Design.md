---
title: Video Research - Game Design
date: 2026-12-16
tags: [research, retention, monetization, ui, launch]
aliases: [Video research, YouTube research, Make Claude Learn Game Design]
---

# Video Research — Game Design (2026-12-16)

Written 2026-12-16 by Claude. Luke asked Claude to follow a TikTok method ("Make Claude Learn Game Design", @momentumcash): have an agent find the best GitHub repos for studying YouTube, then study the top videos on **game design → player retention → gameplay loops → UI design → monetization → what makes the game fun**, identify the best techniques and work out how to apply them to GRIDFALL. **Nothing here is decided.** Lines marked *proposal* wait for Luke; anything Luke approves moves to its topic page + one [[AI & Game Workspace/Game Design/Decisions Log]] line.

ELI5: six videos, read word for word, boiled down to what GRIDFALL already does right, what's new, and what would break a rule we already locked.

## Sources (full transcripts read)
| # | Topic | Video | Channel | Date |
|---|---|---|---|---|
| 1 | Retention | [What are retention metrics on Roblox?](https://www.youtube.com/watch?v=LpAU6TheAZ4) | Roblox Creators | 2023-09 |
| 2 | Gameplay loops | [Core Loop Essentials](https://www.youtube.com/watch?v=bROouMt1b3g) | Roblox Creators (Level Up) | 2022-01 |
| 3 | Retention + discovery | [Roblox Changed the Algorithm.. Here's How to Get Players Now](https://www.youtube.com/watch?v=KtWaBC-bW7E) | MoseyTube77 | 2026-11-14 |
| 4 | Fun | [The Secret To Making Your Roblox Game FUN!](https://www.youtube.com/watch?v=gc7K98RlOik) | SmartyRBX | 2023-06 |
| 5 | Monetization | [My Roblox Game Made $43,292](https://www.youtube.com/watch?v=-PoyiiGhoNo) | MoseyTube77 | 2026-07-14 |
| 6 | UI design | [Make Your Roblox UI Look 10x Better](https://www.youtube.com/watch?v=F6AtQKo3uIY) | Develuper | 2026-08-21 |

Video 3's algorithm details are a creator's summary of Roblox posts, not Roblox's own words. **Check them in Creator Hub before relying on them.**

## 1. What the videos say
### Retention (1, 3)
- Three numbers matter most: **D1, D7 and D30**. Each points to a different fix: low D1 means weak **onboarding**, low D7 means a weak **progression system**, and low D30 means missing **endgame content** (1).
- **Fixing D1–7:** Can players "jump into the fun right away"? Do they know how to have a fun session? (1)
- **Fixing D7–30:** Look for what players have in common right before they quit (actions, wins, losses). Measure how much content they use up first. Check that you give players a clear reason to return every day and that you reward them for sticking with it (1).
- **D30 and beyond:** Is there a lofty goal with permanent rewards, or status worth chasing? (1)
- **Players can't read your design doc.** Tell new players what to expect, and show them a glimpse of later progression so they have something to aim for (1).
- **Algorithm (since June 15, per 3):** Roblox judges a game's first 28 days in three windows: day 1, days 2–7 and days 8–28. It weighs return days, playtime, spending and playing with friends, and it **only counts players who arrived from Recommended for You.**
  - Example: a game that peaked at 3,000 players at once had 12% on day 1 but 2% on day 7, and that now hurts it.
  - His fixes: a free spin on a 1-hour cooldown, and daily challenges (3 random from a pool of 10, reset every 24 hours).
  - **Plan a week-2 update or event before launch.**
- **First-play bounce replaces "qualified playthrough rate"** and is measured for players who leave in under 60 seconds and those who leave in 1–3 minutes. **The thumbnail is a promise:** what it shows has to happen in the first minute (3).
- **Intentional co-play days** (joins, invites, private servers) are a second-tier signal. Roblox also added a friends chat that follows players across games. His fix: a cash bonus for playing with a friend plus an invite button (3).
- **Gameplay video on the experience page:** approved videos autoplay in the Recommended tile. In Roblox's early tests, two games got +31% and +39% playtime from recommendations. Rules: real gameplay only, no voiceover, no music with lyrics, no cinematic trailer. It takes about 20 minutes and is free, so do it first (3).
- **Under-16 visibility:** players under 16 only see games in "Roblox Kids and Select". Getting in takes a number of highly engaged players within 60 days, reported as dropping from 250 to 100. A highly engaged player has an older account and recently spent Robux anywhere on Roblox. An expedited review costs 50,000 Robux (3).
- **Ads:** ad players get a game considered faster, but their engagement doesn't count toward ranking. He spends about $10/day only to get a game tested. Roblox hand-picks "Standout" games on Home, and **there's a nomination form** (3).

### Gameplay loops and fun (2, 4)
- **What a core loop is:** the most-repeated, minute-to-minute set of actions. It's the same loop on day 1 and on day 30, and if it isn't fun, the game isn't fun (2).
- **Systems serve the loop:** Robloxian High School has many systems, but **every one ties back to the core loop**. The test for any new feature: *"how does this interact with my core loop?"* (2)
- **Keeping a live game fresh:** add activities and goals inside the loop, update the map, and add things that reward players for repeating the loop (a season pass, attendance rewards) (2).
- **Recipe:** pick the main action, decide the payoff, give a reason to repeat. "Action → reward → repeat" (4).

### Monetization (5)
- **Game passes vs. developer products:** a game pass sells once, so income depends on new players. Developer products can be bought again and again ("toothpaste, not luxury"). Build mostly around repeat purchases.
- **His top 3 sellers:** a speed boost, 5x cash and auto-collect. Each removes a pain players already feel. Price them as a no-brainer that doesn't wreck the economy.
- **Finding pain points:** follow one player for 5 minutes and note where they get frustrated or slow down.
- **Purchase pathways:**
  - a shop button on the HUD
  - a **"+" next to the money counter**
  - **product spots in the world where players spend the most time** ("walk past it 20 times a session")

  A shop hidden in a menu rarely sells.
- **Game passes** still fit truly permanent value: VIP, permanent 2x, exclusive cosmetics.
- **Process:** launch with basic monetization, add one product at a time, and keep it only if it sells **without hurting session time or retention.**

### UI (6)
- Roblox's UI editor makes flat UI, so design in **Figma** (free) and import the images.
- **Two goals:** identity (colours, shapes, type, texture) and **depth**.
  - **Depth trick:** duplicate the shape, move it down, darken it, flatten the two, add an outside stroke.
  - **Extras:** shine through a masked frame with blend modes, edge highlighting from an inside stroke, the same depth trick on text and icons. Icons should be SVG so you can recolour them.
- **Shop screens:**
  - Use a top bar that stands out.
  - Use a white or semi-transparent black background.
  - Make the **main item largest and first**.
  - Give every item a name, a short description and a big image.
  - Use **green price buttons with a currency icon**.
- **Export:** export each image just under **1024 px** (Roblox downscales larger ones), upload through the Asset Manager, and rebuild with ImageLabels and ImageButtons.

## 2. Checked against the vault
### Already in the vault (the videos back it up)
| Video says | Vault already has |
|---|---|
| First-play bounce <60 s and 1–3 min; 28-day windows | [[AI & Game Workspace/Game Design/Launch & Growth]] §2, §5 |
| Get to the fun right away | Loaner rifle, Roadmap O1–O3 (Launch & Growth §3) |
| Co-play days count | Launch & Growth §2.4 (friends proposal) |
| Every system must feed the core loop | [[AI & Game Workspace/Game Design/Core Loop]] §1 finding 6 and the Order Loop |
| Low D1 means onboarding problems | Analytics funnel AN1–AN2 (Launch & Growth §4) |
| Thumbnail must match real gameplay | Launch & Growth §5 |
| Ads amplify, they don't fix | Launch & Growth §5 (ads only after healthy D1/D7) |
| Find pain by watching players | Gates 1–3, tester words in the Session Log |

### New — *proposals* for Luke
1. **First shot within 60 seconds, not 2 minutes.** Roblox measures bounce at under 60 s (3). *Proposal:* the O1 target becomes "loaner fired within 60 s of spawning"; Merv's greeting gets shorter if needed.
2. **Show the endgame on day 1** (1). *Proposal:* Merv's garage shows a Legendary Mk1 on a rack with its stat card ("this is what good hands make"), next to the personal-best plate. That's one line in the tutorial, not a new system.
3. **A reason to come back every day, without machining timers** (3). Machining timers stay banned; these are calendar rewards, not waits.
   - *Proposal (Luke picks one):*
     - a **daily featured work order** with bonus pay, using the existing order generator plus one flag
     - **daily supply-crate respawns** for scavenging (X1–X4)
   - The video's free spin is closest to the "no random loot boxes" rule, so it's left out unless Luke wants it.
4. **Plan the week-2 update before launch** (3). *Proposal:* a Phase 6 box. Choose and half-build the first post-launch drop (e.g. Phase 2b custom-cut parts, a new Print File or a raid) so it ships 7–10 days after launch.
5. **Gameplay video on the experience page** (3). *Proposal:* a Phase 6 box. 15–30 s of real play (a rifle being cut on the Bench Mill, then fired at the proving yard), no voiceover, no music with lyrics. The same clip can go to TikTok and Shorts.
6. **Co-play option C** (3). *Proposal:* alongside "visit a friend's garage" and "best proof score board", a small **Cells bonus on deliveries while a friend is in the server**, plus an **invite button** in the player menu.
7. **Standout nomination + the under-16 threshold** (3). *Proposal:* Phase 6 boxes. Submit the Standout nomination form at launch, and count highly engaged players toward the Kids and Select threshold (reported as 100 within 60 days). **Check both in Creator Hub first.** This fits the 16+ core in §5, since the threshold only affects the 9–15 audience.
8. **Read D1/D7/D30 the Roblox way** (1). *Proposal:* add to AN1. Low D1 → fix onboarding, low D7 → fix the Shop Rank and chip progression, low D30 → endgame (Acts 2–4, raids, Relight).
9. **Test each Robux product on its own** (5). *Proposal:* a Phase 7 rule. Add one product at a time and keep it only if sales go up while session time and D7 hold.
10. **Purchase pathways for the Robux shop** (5). Today the shop is a tab in the settings menu, which is the "hidden in a menu" problem. *Proposal:* a "+" next to the Cells counter on the HUD opens the shop, and the Finish Booth (Parking lot) doubles as the in-world place to buy finishes.
11. **UI polish techniques for the Stencil Plate kit** (6). *Proposal:* when a UI polish chunk comes up, try the depth trick, edge highlight and shine-mask in Figma or Claude Design **inside the locked Stencil Plate palette and font**. Fredoka One and the video's yellow-orange look are not our style. Keep its asset rules: SVG icons, exports just under 1024 px, uploads through the Asset Manager. In the Robux shop only, the main item goes first and biggest, with a green price button and a Robux icon.

### Conflicts with locked rules (don't build without Luke changing the rule)
| Video says | Locked rule | Where it could still fit |
|---|---|---|
| Sell speed boosts / 5x cash / auto-collect as Robux consumables | "**Never sell quality, stats or rarity**" (Launch & Growth §5); "no paying Robux to skip machining" (Progression & Campaign) | Consumables that don't touch skill: **finish applications** (a paint or finish used up per rifle), extra range ammo packs, a work-order **re-roll**. *Proposal*, Phase 7. Selling Cells for Robux is a grey area: it skips the order grind, not the machining. **Luke decides.** |
| Spin wheel with a cooldown | "Random loot boxes" deliberately skipped (Progression & Campaign) | Only as a free daily reward with no Robux attached, if Luke wants it |
| Daily challenge resets | No machining timers (locked) | Fine as calendar rewards (proposal 3), never as machine waits |
| Fredoka One font, bright yellow-orange gradients | A+ Stencil Plate (UI & Screens) | Techniques only, not the look (proposal 11) |

## 3. How to re-run this research
- **Tool:** the kimtaeyoon83 YouTube transcript MCP ([repo](https://github.com/kimtaeyoon83/mcp-server-youtube-transcript)). On the PC: `claude mcp add --scope user youtube-transcript -- npx -y @kimtaeyoon83/mcp-server-youtube-transcript`.
  - Use the **GitHub version** if the npm one says "Could not find captions" (npm 0.1.1 uses an old caption scraper). To build it: `git clone`, `npm install`, `npm run build`, then point Claude Code at `dist/index.js`.
- **Cloud and phone Claude Code sessions:** YouTube blocks cloud servers (it redirects to Google's "unusual traffic" page), so fetch transcripts from the PC. The 2026-12-16 run read transcripts from YouTube's own "Show transcript" panel in a browser instead.
- **Prompt:** "Use a subagent with the youtube-transcript MCP. Find and study 2–3 top YouTube videos each on Roblox: player retention, gameplay loops, UI design, monetization, and what makes a game fun. Return only techniques, not transcripts. Compare them against `AI & Game Workspace/Game Design/Launch & Growth.md` and `Core Loop.md` and add new findings to this page."
- **Next videos to read:**
  - "Retention Maxxing: Why Roblox Games Die in a Month" (Masty, 40 min)
  - "First Minute Maxxing: Why Players Leave Your Roblox Game in 60 Seconds" (Masty, 38 min)
  - "Designing Unique Games & Fun Core Loops (feat. Gavineo)" (Roblox Inspire 2026, 54 min)
  - "Why 90% of Roblox Games Never Get Players" (MoseyTube77, 8 min)

Related: [[AI & Game Workspace/Game Design/Launch & Growth]] · [[AI & Game Workspace/Game Design/Core Loop]] · [[AI & Game Workspace/Game Design/UI & Screens]] · [[AI & Game Workspace/Game Design/Roadmap]]
