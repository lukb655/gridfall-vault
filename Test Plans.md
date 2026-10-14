# Test Plans

Manual Roblox Studio playtests for Luke. Each line: **do** → **expect**. Tick when it passes; note anything odd underneath, then record the result in [[Project Status]]. Newest first.

---

## Forge v2, hotbar, grid inventory (2026-10-14) — not yet run

Setup: already loaded into Studio by Claude (all scripts identical to GitHub `main` `5f9c4a2`). Just press Play. You need a Generator and a Forge on your plot, and some Scrap Metal (Scrap Piles) — for Iron Ore: `game.ServerStorage.GridfallDev:Invoke("give", "IronOre", 3)` in the command bar (Test → Server view).

**Fixed rarity**
- [ ] Inventory shows every Scrap Metal and Iron Ore as **Common**, every Refined Metal as **Uncommon** — including ones that used to be Epic.
- [ ] Control Modules (components) keep their own rarity.

**Hotbar / Multitool**
- [ ] A bar at the bottom centre shows the Multitool (yellow "MT" tile). Roblox's own tool bar is gone.
- [ ] Key **1** / **D-pad ←** / tap → Multitool in hand (slot lights up, name shows above it); again → put away.
- [ ] Salvage still works with it (click / R2 / tap at a Scrap Pile).
- [ ] Build mode hides the hotbar and puts the tool away; leaving build mode brings the bar back.

**Inventory grid**
- [ ] Inventory (button / I / D-pad ↑) opens a centred box with 24 slots (6×4); identical items share one slot with "x10"-style counts; coloured tile + 3-letter code + rarity strip.
- [ ] Clicking a slot (or moving the controller cursor onto it) shows name, rarity and count on the right. **No #id anywhere.**
- [ ] **Destroy 1** → turns red "Confirm?" → press again within 3 s → one item gone. Waiting 3 s instead cancels it.
- [ ] **Destroy all N** works the same for the whole stack. Controller: **X** = destroy one (twice). B closes.

**Forge panel** (walk to the Forge, press its prompt)
- [ ] One type display: Scrap Metal icon → Refined Metal icon, "you have N". **◀ ▶ / LB RB** switch to Iron Ore → Refined Metal.
- [ ] **Load** (button / **X**) moves one item into the next of 3 deck slots; a 4th load is refused ("Deck is full"). Inventory count drops by one each time.
- [ ] With something loaded, the arrows are dimmed ("Unload to switch type"). **Unload** (button / **Y**) puts everything back.
- [ ] **Hold** the green Start button (mouse) or **hold RT**: a small bar fills over ~1 s with a quiet charging sound; letting go early cancels and nothing starts. Holding to the end starts it.
- [ ] Without a Generator: Start refused with "No power".
- [ ] Units finish one after another (20 s each): the current slot's bar fills, a ✓ appears when done, the button turns into **Collect N**. Collecting early takes only finished ones while the rest keep going.
- [ ] Refined Metal arrives as **Uncommon**. No #id shown anywhere in the panel.
- [ ] Load 3, start, stop Play mid-run, Play again → the deck is still running (or finished while you were away); collect gives exactly what was loaded.
- [ ] Opening the Forge puts the Multitool away; B / ✕ / walking away closes the panel.

**No regressions**
- [ ] Build mode (button / B / Y) place, rotate, remove still work.
- [ ] Output window: no red errors from GRIDFALL scripts.

---

## Multitool, Scrap Piles, plot ring (2026-10-13) — passed (Luke: "it works")

Setup: already loaded into Studio by Claude (scripts verified identical to GitHub `main` `2c7487e`). Just press Play. Expected values (TBD): 1 Scrap Metal per collect, 20 s refill per pile, 8 piles.

**World layout**
- [ ] Six plots sit in a ring around the center spawn, well apart; the middle is open ground with 8 **Scrap Piles** around the spawn.
- [ ] You spawn on the edge of **your** plot that faces the center, looking into the plot; the plot sign floats over that edge.
- [ ] Build mode still works normally on your plot (grid, place, rotate, remove).
- [ ] Old Ore Cart is gone.

**Multitool**
- [ ] Side bar has a third button, **Multitool** (badge **1** on keyboard, **D-pad ←** on controller). Roblox's tool hotbar is not shown.
- [ ] Button / 1 / D-pad ← equips the yellow bar; again puts it away; button lights up while held.
- [ ] Respawn (reset character) → you still have exactly one Multitool.
- [ ] Open build mode while holding it → it's put away. Equip it while in build mode → build mode closes.

**Collecting**
- [ ] Walk to a pile without the tool → its label says "Equip Multitool".
- [ ] Equip, stand at the pile, click (R2 / tap) → toast **"+1 Scrap Metal"**; Inventory shows exactly **one** new Scrap Metal · Common row with its own #id.
- [ ] That pile's loose scrap disappears and its label counts down "Refills in 20s … 1s"; other piles still say Ready.
- [ ] Use the tool away from any pile → red toast "Nothing to salvage here - find a Scrap Pile"; nothing added.

**Rapid / repeated use**
- [ ] On a refilling pile → red toast "Scrap Pile is picked clean - refills in Ns"; nothing added.
- [ ] Spam-click a Ready pile → exactly **one** Scrap Metal per refill.
- [ ] Run between two Ready piles collecting from each → one from each (separate timers).

**Inventory full** (command bar, Test → Server view)
- [ ] `game.ServerStorage.GridfallDev:Invoke("show")` → note item count N; `Invoke("give", "IronOre", 5000 - N)`; `Invoke("resetsalvage")`.
- [ ] Collect → red toast **"Inventory full"**; pile still says Ready (timer not started).
- [ ] `Invoke("take", "IronOre", 10)` → collect works.

**Leave / rejoin**
- [ ] Collect, stop Play within ~5 s, Play again → the Scrap Metal is still there and that pile still shows its remaining refill time.

**Forge (now Scrap Metal)**
- [ ] Forge panel recipe reads "Refine Scrap: 1 Scrap Metal → 1 Refined Metal (20 s)" and lists your Scrap Metal to pick from.
- [ ] Start → Collect → one Refined Metal with the picked scrap's rarity.
- [ ] Your existing Iron Ore stays in the inventory (no longer a Forge input).

**No regressions**
- [ ] Side bar Build / Inventory and their shortcuts still work.
- [ ] Output window: no red errors from GRIDFALL scripts.

---

## Side bar shortcuts + controller (2026-10-13) — not yet run

Setup: Studio → Play, controller plugged in, plus keyboard and mouse.

**Badges follow the device you're using**
- [ ] Mouse / key → Build shows **B**, Inventory shows **I**.
- [ ] Touch any controller button or stick → badges switch to **Y** and **D-pad ↑**.
- [ ] Device emulator on a phone (Test → Device) → no badges.

**Controller**
- [ ] **Y** → build mode opens, Build button lights up, hint line ends "Y exit".
- [ ] In build mode: R2 place, X rotate, L1/R1 change item, B remove still work.
- [ ] **Y** again → build mode closes.
- [ ] **D-pad ↑** → inventory opens; again → closes; button lights up while open.
- [ ] At the Forge, prompt (X) → panel opens with the cursor on Start.
- [ ] D-pad ↑/↓ moves through the ore list and does **not** toggle the inventory. A picks a row.
- [ ] B closes the Forge panel.
- [ ] Select/View → cursor can reach the side bar; A activates a button.

**Keyboard**
- [ ] **B** toggles build mode ("B exit"); **I** toggles inventory.
- [ ] Typing "b" / "i" in chat opens nothing.

**Mouse / touch**
- [ ] Clicking Build / Inventory still works; clicking Build in build mode doesn't place anything.

---

## Forge ore picker (2026-10-13) — passed (Claude, mouse)

Setup: Forge + Generator placed. Command bar (Test → Server view):
`game.ServerStorage.GridfallDev:Invoke("giver", "IronOre", 1, "Epic")`

- [x] Forge lists one row per Iron Ore, rarity colours, most common highlighted.
- [x] Pick Epic → "Selected: Epic Iron Ore".
- [x] Start → Processing, "In the forge: Iron Ore (Epic)"; Commons still in list and inventory.
- [x] After 20 s → Collect → **Refined Metal · Epic**.
- [ ] With no ore → "You have no Iron Ore", Start refused.

---

## Items, power, Forge basics (2026-10-13) — passed (Claude; Luke reported working)

- [x] No Generator → **No Power**, Start refused.
- [x] Place Generator → **Ready**.
- [x] Start → one ore removed, power 10 / 15 kW.
- [x] Removing Forge or Generator while running → refused.
- [x] Stop mid-job, Play again → job kept (Complete if 20 s passed); one Collect gives one Refined Metal; second Collect → "Nothing to collect".
- [x] No red errors from GRIDFALL scripts (Roblox CoreGui/TopBar timeouts can be ignored).
