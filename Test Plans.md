# Test Plans

Manual Roblox Studio playtests for Luke. Each line: **do** → **expect**. Tick when it passes; note anything odd underneath, then record the result in [[Project Status]]. Newest first.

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
