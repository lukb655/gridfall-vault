---
tags: [research, rework]
date: 2026-12-18
status: research, nothing decided
---
# Rework research: gun feel, gun building, attachments, first person, UI, tutorial

Asked by Luke (2026-12-18): the game is too complex and not fun enough yet. Research what the games he likes do (Weird Gun Game, My Gun Store, "build unique guns", "build and clean a gun") plus how to do first person, attachments, weapon models and modern UI on Roblox. **This page is research only. Nothing here is decided.** It feeds the rework design chats (list at the bottom).

How it was done: web search and page reads (no Studio, no playing the games, no YouTube, since I can't watch video). Fan guides for Weird Gun Game blocked automated reading, so some of its details come from search snippets only and are marked *(snippet)*.

---

## 1. The reference games

### My Gun Store [BETA] (Klimsin Entertainment) — the closest competitor
- **Loop (store page):** "Build toy guns from parts → Add attachments like scopes and grips → Paint them in cool colours → Sell them to customers for cash → Upgrade your store and unlock new guns." All guns are **toy foam blasters**.
- **It is new and hot:** launched 2026-10-23. On 2026-12-18: ~5.5M visits, **97 % rating (34K votes)**, peak 10,683 players (Dec 12), best chart rank #63. Server size 6.
- **Money:** 6 game passes (Auto Collect Cash R$24, Boss Salesman R$49, 1.5 Damage Boost R$59, 1.5× Luck R$69, 2× Money R$135, bundle R$219).
- **Badges show what players chase:** "Master Maker" (build the same gun 20×), attachment collection, collection book, "Fire Range Completed!".
- **Tutorial = make one gun, display it, sell it** (first badge).
- **What it tells us:** the "build → attach → paint → sell → upgrade shop" loop is proven *right now* on Roblox, with a very short path from join to first sale. It is also direct competition: we need our own hook (cutting the parts yourself, then using the gun), not a copy.

### Weird Gun Game (Redscape Interactive Projects)
- **What it is:** arena FPS (King of the Hill, Capture Zone, Free for All). "Forge chaotic creations by fusing gun parts from different weapons."
- **Building:** every gun has **6 swappable parts: Barrel, Core, Grip, Magazine, Sight, Stock**. "Click on any part and scroll your mouse wheel to swap" (store page). Clicking a part opens a stat box on the left (damage, recoil, spread) *(snippet)*.
- **Synergy:** parts from the same gun as the core cancel stat downsides (e.g. M16 core + M16 barrel) *(snippet)*. Mixing is allowed but costs something.
- **Currency:** Steel buys most parts; Coins buy exclusive parts and skins *(snippet)*.
- **What it tells us:** building is **one screen, one gesture** (click a part, scroll to swap), with stats visible as you swap. Building is fast so the fun can be shooting.

### "Build unique guns" / "Build and clean a gun"
- I could not find Roblox games with these exact names. If Luke has the links, I'll look again.
- **Closest PC references:**
  - **World of Guns: Gun Disassembly** — modes Field Strip, Operate, Disassembly, Assembly, timed Game / Hardcore; an **X-ray view** shows where parts sit; Operate mode lets you work the slide and reload in slow motion. Learning *how a gun works* is the fun.
  - **Gunsmith Simulator** — praised for the take-apart / rebuild / restore loop and **crisp, satisfying sounds** (cleaning, firing, disassembly). Criticised as tiring in long sessions and niche outside sim fans.
  - **Prison Simulator** — cleaning = take every piece off onto a table, apply a cleaning tool, a **percentage** shows how clean.
- **What it tells us:** taking apart / putting back / cleaning works as a **short, tactile minigame with great sound**, not a long sim. Good candidate for a *repair* or *maintenance* step on our rifles (wear already exists in our data).

---

## 2. Attachments: how other games structure them

| Game | Structure | Unlock |
|---|---|---|
| **Phantom Forces** (Roblox) | One **Optic**, one **Barrel** (suppressor, muzzle, length), one **Underbarrel** (grip, flashlight), plus "Other". Each is a stat trade (e.g. +range, −handling). | Kills with that gun: 0 → 45 → 108 … up to 10,000 for some optics. |
| **Weird Gun Game** | 6 part slots, mix any gun's parts, same-family synergy. | Currency (Steel / Coins). |
| **Escape from Tarkov** | **Slot tree**: every gun has slots, each slot lists what fits, many parts add their *own* slots (a rail adds sight slots). Stats update live. Main trade: **ergonomics vs recoil**. | Traders / loot. |
| **My Gun Store** | Parts + attachments (scopes, grips) + paint. | Shop upgrades. |

**What this suggests for us (proposal, not decided):**
- A **flat slot list** (like Phantom Forces / Weird Gun Game), not a Tarkov tree. Simple to read on a phone.
  Suggested slots: **Optic, Muzzle, Underbarrel, Magazine, Stock pad / Grip tape (cosmetic), Paint / Finish.** Receiver, barrel, stock and grip stay the *made* parts (our hook).
- **Every attachment is a data row** (id, slot, mount type, stat deltas, model id, price / unlock). Content grows by adding rows, which is exactly "simple but lots of content".
- **Stats as trades**, one line each ("+15 % range · −5 handling"), shown live as you swap.
- **Unlocks**: by Shop Rank and by kills or uses with that gun (Phantom Forces style), so using a gun matters.

**Roblox tech notes (from the DevForum):**
- Mount attachments with **Attachment objects on the gun model** (one per slot, e.g. `OpticMount`, `MuzzleMount`) and weld the attachment model's own mount Attachment to it. Our part models already build on stock mounts, so this fits.
- Animating attachments separately multiplies work ("20 guns × 10 sights = 200 animations"). Keep attachments **static** (welded) and animate only the gun + arms.
- Blender → Roblox: attachment models need their own mount bone / point to snap correctly on import.

---

## 3. First person only (and dropping third person)

**Dropping third person is a reasonable call:** one camera to tune, arms always visible, guns read better, and every reference shooter above is first person. Other players still see your third-person body and gun; that view just doesn't need to be *good* close-up.

**How Roblox FPS games do it (DevForum consensus):**
1. **Viewmodel** = a separate model (arms + a copy of the gun), parented to `workspace.CurrentCamera` (only the local player sees it). Each frame: `viewmodel root = camera.CFrame * offset`. CanCollide off, CastShadow off.
2. **Aim down sights** = tween a 0→1 value and lerp between an `idle` and an `aim` offset (example: 1 s in / 0.5 s out, Quart Out; we'd want faster, ~0.15–0.25 s). Hide the cursor while aiming.
3. **Sway** = a spring pushed by mouse movement (example push: mouseDelta / 200).
4. **Bob** = sine of time × walk speed (example: amplitude 0.05, ~4 rad/s), scaled by how fast you move; zero when standing.
5. **Recoil** = kick the **camera** with a spring (example push 0.03 rad up, then settle) plus a separate small kick on the viewmodel. Modern standard: a fixed base pattern + a little randomness, with recovery back to centre.
6. **Springs**: a small spring module (Quenty's NevermoreEngine `Spring`, or the "Physics Based Spring Module") drives sway, bob and recoil so everything feels smooth.
7. Multiply everything by **deltaTime** (FPS unlockers otherwise break it). Test with a centre dot; aim offsets are often subtly wrong.
8. **Wall clipping:** Roblox has no separate viewmodel render layer. Fix: raycast forward from the camera (example: start 5 studs behind, 8 studs long) and **slide the viewmodel back** when close to a wall (lerp ~12·dt in, ~9·dt out). Alternative: smaller viewmodel closer to the camera.
9. **Other players**: replicate only the third-person gun and effects (sound, muzzle flash); ammo, damage and fire rate stay on the server.
10. Drop-in option exists (**EasyFirstPerson**: real character arms on a camera-attached rig, with camera / walk / jump sway), but a small custom viewmodel fits our code-built gun models better.

**Our current state:** `WeaponConfig` already has recoil, handling, sway, aim time and equip time stats, and the held rifle is built by `PartModel`. The rework would add the viewmodel, arms and camera layer on top, not replace the stats.

**Game feel ("juice") checklist from the shooter sources:** every step must feel instant (input → flash → hit → feedback). Camera kick *and* gun kick. Strong, varied sounds (the most-praised thing in Gunsmith Simulator). Hit flash or marker, but don't rely only on markers.

---

## 4. Weapon models (look: "better than pure Roblox, not too realistic")
- No official Roblox triangle budget. Forum and marketplace reference points: **stylized guns ~300–1,000 triangles with one 1024 px texture**. Realistic guns go 7–11k (too heavy for our parts-of-parts guns).
- A **low-poly model with good texture or colour work beats a high-poly one**. Detail lives in the texture or flat colour, not in faces.
- Our guns are **assembled from parts** (made parts + attachments), so every part must be its own small mesh with clean mount points. Target per part ~100–400 triangles, one shared colour atlas. That keeps a full gun under ~2k.
- **Style suggestion:** clean, slightly chunky toy-tool look (My Gun Store goes full toy foam blaster; Weird Gun Game goes real-gun mash-up). Ours could be "**machined metal + colour-anodised parts**": flat colours, bevelled edges, no grime. It reads modern and fits the machining theme.

---

## 5. Modern UI
- Roblox's own guidance: **consistency** and **most important information first** (hierarchy).
- Community UI guide: **one font family** everywhere; a restrained base palette (greys) with **one friendlier accent** for buttons; strokes for definition; readable text on every background.
- **Motion:** tween every state change (hover, press, open). Roblox Studio now has **built-in styling transitions** (beta): Hover / Pressed states with duration and easing on the button itself, so no per-button scripts.
- **Sound:** a soft click / hover sound on every button (needs scripting on MouseEnter or Activated).
- "Calm and flashy" in practice: few elements on screen, big clear buttons, smooth short tweens (0.1–0.2 s), satisfying sounds, rewards with a pop (counters ticking up, particles).
- Note: our locked UI style is A+ "Stencil Plate" (square or cut corners, cream plates, condensed bold type). Whether that still fits "modern and calm" is a design-chat question.

---

## 6. Tutorial / first minutes (Roblox Creator docs)
- **Three rules:** teach the essentials, **get to the fun quickly** (players decide "within minutes"), leave them wanting more. **End onboarding on a designed moment of joy** (reward, animation, VFX).
- **Show, don't tell:** text pop-ups are easily overlooked. Use a **bouncing arrow**, a **glowing trail** to the destination, **spotlight the target and dim the rest**, an in-world sign at the spot it matters. Replace "Open your inventory by clicking the backpack button" with an arrow on the button.
- **Just-in-time tutorials:** teach a station only when the player first walks up to it. Delay everything non-essential to later sessions.
- **Timed hints:** only show help if the player is stuck (e.g. most players press it within 10 s → highlight it at 11 s), only the first time.
- **Clear feedback** on every action (flash, numbers, coins flying, counters updating).
- **Measure it:** our AN2 funnel (12 steps) plus Roblox Experiments can A/B test, e.g. "shorter dialogue vs guided arrow".

**Applied to Merv (proposal):** lines of **≤ 8 words**, typed fast (or appear instantly), tap to skip each, never more than one line before the player *does* something. The first 60 seconds: spawn → arrow → shoot something satisfying → "Now make your own." The skip problem mostly goes away when there's nothing long to skip.

---

## 7. What this means for GRIDFALL (my read, for the design chats)
1. **One game, fewer stations.** My Gun Store proves a short build loop works; Weird Gun Game proves one-screen swapping works. Our hook is **cutting the parts yourself** plus **using the gun in raids and trading it**. Keep machining as the fun minigame and make everything around it one tap.
2. **Two layers of customisation:** *made parts* (receiver, barrel, stock, grip: shape and weight, our existing CC work) + *attachments* (data rows on a flat slot list). Attachments give "lots of content" cheaply.
3. **First person only**, with a viewmodel, springs, bob, ADS and camera recoil. This is the biggest single "feels modern" win and is a well-trodden path on Roblox.
4. **Cleaning / maintenance** as an optional short tactile minigame (field strip → clean → reassemble with great sounds) that restores wear. Good for the "build and clean a gun" itch.
5. **UI:** fewer things on screen, smooth tweens, sounds, one accent colour. Revisit Stencil Plate.
6. **Tutorial:** arrows and highlights instead of text, short Merv lines, first fun in under a minute, end on a big moment (first own gun fired).

## 8. Design chats this feeds (proposed order)
1. **Cut the build path** — which stations stay in the first-gun path (target: first own gun < 10 min).
2. **Gun feel** — first person only? viewmodel, ADS, recoil, bob, sounds (§3).
3. **Attachments** — slot list, first 10–15 attachments, unlock rules (§2).
4. **UI look** — keep or replace Stencil Plate; pick 3–5 reference screenshots (§5).
5. **Tutorial** — Merv's first 2 minutes, beat by beat (§6).
6. **Cleaning / maintenance** — in or parked (§1).
7. **What waits for modeling** — which of the above need Blender models first.

## Gaps
- No gameplay video watched (can't). Luke: 2–3 screenshots or a short description of the moments you like in Weird Gun Game and My Gun Store would sharpen chats 2–4.
- "Build unique guns" and "Build and clean a gun" not found by name. Send links if you have them.
- Weird Gun Game details (synergy, currencies, stat box) are from search snippets of guides I couldn't open.

## Sources
- My Gun Store: [Roblox page](https://www.roblox.com/games/125425582099552/My-Gun-Store) · [newtoplay summary](https://newtoplay.com/games/my-gun-store) · [rotrends](https://www.rotrends.com/game/10772605468/My-Gun-Store-BETA)
- Weird Gun Game: [Roblox page](https://www.roblox.com/games/94590879393563) · [Sportskeeda guide](https://www.sportskeeda.com/roblox-news/weird-gun-game-a-beginner-s-guide) · [Deltia's guide](https://deltiasgaming.com/?p=326062)
- [World of Guns: Gun Disassembly (Steam)](https://store.steampowered.com/app/262410) · [Gunsmith Simulator (Steam)](https://store.steampowered.com/app/1101120) · [Thumb Culture review](https://www.thumbculture.co.uk/?p=63359) · [Prison Simulator cleaning](https://www.touchtapplay.com/how-to-clean-a-gun-in-prison-simulator/)
- Attachments: [Phantom Forces (IMFDB)](https://imfdb.org/wiki/Phantom_Forces) · [Tarkov weapon mods wiki](https://escapefromtarkov.fandom.com/wiki/Weapon_mods) · [DevForum: multi-part gun + Motor6D](https://devforum.roblox.com/t/how-to-make-a-multi-part-gun-follow-a-skinned-mesh-and-still-be-animatable-with-motor6ds/2132839) · [DevForum: rig a weapon](https://devforum.roblox.com/t/how-do-i-rig-a-weapon-correctly/2875547)
- First person: [Writing an FPS framework (2020)](https://devforum.roblox.com/t/503318/1) · [EasyFirstPerson](https://devforum.roblox.com/t/easyfirstperson-drag-and-drop-first-person-view-models/1198782) · [Viewmodel bobbing](https://devforum.roblox.com/t/how-would-i-make-viewmodel-bobbing/2127356) · [Fluent viewmodel arms](https://devforum.roblox.com/t/how-to-make-more-fluent-viewmodel-arms/2583924) · [Viewmodel clipping fix](https://devforum.roblox.com/t/tutorial-preventing-viewmodel-clipping-from-wall-by-moving-the-viewmodel-back/3601958) · [Physics Based Spring Module](https://devforum.roblox.com/t/physics-based-spring-module/1287742)
- Feel: [What makes an FPS feel good](https://www.strayspark.studio/blog/fps-game-design-fundamentals-ue5) · [Game feel (Wikipedia)](https://www.wikipedia.org/wiki/Game_feel) · [Juice survey (arXiv)](https://arxiv.org/pdf/2011.09201) · [Hit markers are a crutch (PC Gamer)](https://www.pcgamer.com/uk/games/fps/hit-markers-are-an-fps-crutch/)
- Models: [Optimal triangle count for weapons](https://devforum.roblox.com/t/optimal-triangle-count-for-weapons/2973011) · [Polygons in a gun](https://devforum.roblox.com/t/optimization-question-how-many-polygons-would-you-use-in-a-gun/242069) · [Low Poly Blocky Guns Pack](https://builtbybit.com/resources/low-poly-blocky-guns-pack.116435/)
- UI: [Roblox UI/UX design](https://create.roblox.com/docs/production/game-design/ui-ux-design) · [UI animation docs](https://create.roblox.com/docs/ui/animation) · [Styling transitions beta](https://devforum.roblox.com/t/studio-beta-styling-transitions/4646870) · [UI Design Guide](https://devforum.roblox.com/t/ui-design-guide/2975811)
- Tutorial: [Roblox onboarding](https://create.roblox.com/docs/production/game-design/onboarding) · [Onboarding techniques](https://create.roblox.com/docs/production/game-design/onboarding-techniques)
