# Test Plans

Manual Roblox Studio playtests for Luke. Each line: **do** → **expect**. Tick when it passes; note anything odd underneath, then record the result in [[Project Status]]. Newest first.

---

## Ore Cart salvage (2026-10-13) — not yet run

Setup: in your local game repo, `git fetch` then `git checkout milestone/salvage` so Script Sync loads the new scripts into Studio (new: `SalvageService`, `SalvageRules`, `SalvageController`, `Data/SalvageSources`). Then Play. Values to expect: 1 Iron Ore per collect, 20 s refill (both TBD).

**Finding it**
- [ ] A rusty **Ore Cart** with an ore heap sits on a small pad just outside the front edge of your plot, right of where you spawn. Label: "Ore Cart / Ready".
- [ ] You can still place objects anywhere on your plot (the cart is outside the grid).

**Successful collection**
- [ ] Hold the prompt (E / controller X / touch hold) → toast **"+1 Iron Ore"**; Inventory shows exactly **one** new Iron Ore · Common row with its own #id.
- [ ] Ore heap disappears, label counts down "Refills in 20s … 1s", then "Ready" and the heap returns.

**Rapid / repeated presses**
- [ ] During the countdown, press again → red toast "Ore Cart is empty - ready in Ns"; no ore added.
- [ ] Mash the prompt as fast as possible right when it turns Ready → exactly **one** Iron Ore per refill.

**Simultaneous requests** (command bar, Test → Server view, while the cart is Ready):
```lua
local p = game.Players:GetPlayers()[1]
local cart = workspace.Plots:FindFirstChild("Salvage", true):FindFirstChild("IronOreCart")
for i = 1, 10 do task.spawn(function() fireproximityprompt(cart.SalvagePrompt) end) end
```
If `fireproximityprompt` isn't available in your Studio, skip this one; mashing the prompt covers the same path.
- [ ] `game.ServerStorage.GridfallDev:Invoke("show")` → Iron Ore went up by exactly 1.

**Inventory full**
- [ ] Fill up: `game.ServerStorage.GridfallDev:Invoke("give", "SalvagedMetal", 5000)` (keep giving smaller amounts until it refuses), then refill the cart: `game.ServerStorage.GridfallDev:Invoke("resetsalvage")`.
- [ ] Collect → red toast **"Inventory full"**; label still says Ready (the cooldown did **not** start).
- [ ] Remove some: `Invoke("take", "SalvagedMetal", 10)` → collect works.

**Leave / rejoin**
- [ ] Collect, then stop Play within ~5 s and Play again → the new Iron Ore is still in the inventory, and the cart still shows the remaining refill time (not Ready).
- [ ] Wait out the timer → collect works again.

**Not your cart**
- [ ] (Two-player test: Test → Clients and Servers, 2 players) Player 2 walks to Player 1's cart → no prompt appears.

**No regressions**
- [ ] Forge: pick ore, Start, Collect still works (use ore from the cart).
- [ ] Build mode (button / B / Y): place, rotate, remove still work; the prompt is hidden while building.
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
