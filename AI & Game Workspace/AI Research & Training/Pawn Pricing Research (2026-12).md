# Pawn pricing research (R37c0, 2026-12-21)

Goal: the Pawn app (SELL) pays by supply and demand instead of a flat price. Today `EconomyRules.sellPrice` = base × rarity (Core Loop §4a, E1).

ELI5: a pawn shop pays less for things it already has a pile of and more for things people are asking for. We copy that so the game stays simple.

## What real pawn shops do
- Offer ≈ **25–60 % of resale value**, never the retail price. They check what it actually sells for (eBay sold listings, price guides). (Chron, The Hustle, Pawn America)
- The percentage moves with **condition, demand, and how fast it will sell**. A shop already full of one thing offers less. (Chron, The Hustle)
- Sentimental value or what you paid doesn't count. Only what it will resell for.

## What games do
- **Rolling window:** recent sales push a price down, then it **drifts back to base** over time, with a **floor and ceiling**. This is the common pattern. (Gurto/Ryan/Blair 2011, *Crafty*; Unreal forum economy post)
- **Floors stop flooding:** a minimum sale price keeps "sell 500 of the cheapest thing" from paying off. (TV Tropes, "buy low, sell high")
- **Recettear:** a shown standard price, plus **categories that are "in demand"** for a while and pay more. Gouging customers backfires. Fan sources, so details may be off.
- **Tarkov Fence:** the "sell anything" trader pays much less than the market (e.g. 24k vs 61k on one item) and pays more as your loyalty rises. (Tarkov Market, guides)
- **Valve CS:S (2006):** weapon prices updated weekly from global demand. Coarse, server-wide.
- **Pitfalls:** server-wide prices are odd when few people play (early game: extreme prices). Naive models drift to one best item. (Roblox DevForum, gamedev.net)

## What fits GRIDFALL (proposal)
- **Pawn is the "sell anything" shop:** pays below work orders, so orders stay the main income (Core Loop). The offer = base × rarity (E1, unchanged) × **demand**.
- **Demand per part type** (receiver, barrel, stock, grip, magazine, whole gun), between a floor and a ceiling. Each sale of a type lowers it a little; it recovers on its own over real minutes.
- **"Wanted" requests:** a couple of NPC buyers at a time want one part type, sometimes with a quality bar, and pay above base. They rotate. This rewards making good parts, the same way orders do.
- **No haggling:** it adds steps without adding to the machining fun (design check).
- Per-player demand avoids the empty-server pitfall and can't be gamed by other players (to decide with Luke).

## Sources
- [How Do Pawn Shops Determine Value? (Chron)](https://smallbusiness.chron.com/pawn-shops-determine-value-65950.html)
- [The unpredictable economics of pawn shops (The Hustle)](https://thehustle.co/the-unpredictable-economics-of-pawn-shops)
- [How do pawn shops determine value (Pawn America)](https://www.pawnamerica.com/Blog/how-do-pawn-shops-determine-value)
- [Crafty: dynamic pricing in games (UNSW, 2011)](https://cgi.cse.unsw.edu.au/~blair/pubs/2011GurtoRyanBlairFDG.pdf)
- [Simulating a dynamic economy in UE5 (Unreal forum)](https://forums.unrealengine.com/t/simulating-a-dynamic-economy-in-unreal-engine-5-blueprints-only/2695799)
- [Globally fluctuating marketplace (Roblox DevForum)](https://devforum.roblox.com/t/globally-fluctuating-marketplace-using-memorystore/1568760)
- [Price of goods simulation for a shop (gamedev.net)](https://www.gamedev.net/forums/topic/450214-price-of-goods-simulation-for-a-shop/?page=0)
- [Buy low, sell high trope (TV Tropes)](https://TVTropes.org/pmwiki/pmwiki.php/Main/KarlMarxHatesYourGuts)
- [Recettear pricing strategies (fan wiki)](https://recettear.fandom.com/wiki/Pricing_Strategies)
- [Tarkov Market price tool](https://tarkov-market.com/)
- [Tarkov trader loyalty guide (GameSkinny)](https://www.gameskinny.com/tips/escape-from-tarkov-how-to-increase-trader-loyalty-levels/)
