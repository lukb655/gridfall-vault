# Test Plans

Manual Roblox Studio playtests for Luke. Each line: **do** → **expect**. Tick when it passes; note anything odd underneath, then record the result in [[Project Status]]. Newest first.

---

## Multitool, Scrap Piles, plot ring (2026-10-13) — not yet run

Setup: in your local game repo `git fetch` then `git checkout milestone/salvage` (commit `ddacdda`) so Script Sync loads the scripts. Then Play. Expected values (TBD): 1 Scrap Metal per collect, 20 s refill per pile, 8 piles.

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
