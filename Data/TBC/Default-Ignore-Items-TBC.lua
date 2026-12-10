local _, ns = ...

-- { [itemId] = reasonKey }
ns.DEFAULT_IGNORE_ITEMS = {
	[34846] = "RAID", -- Black Sack of Gems (Magtheridon)
	[191060] = "RAID", -- Black Sack of Gems (Magtheridon, same name)
	[8366] = "GEAR", -- Bloated Trout (Pendant of Myzrael)
	[17962] = "RAID", -- Blue Sack of Gems (Azuregos, Kazzak, the dragons, Nefarian)
	[34548] = "RECIPE", -- Cache of the Shattered Sun (11 Designs, Patterns and Plans)
	[9265] = "UNIQUE", -- Cuergo's Hidden Treasure (Cuergo's Gold, Cuergo's Gold with Worm)
	[27513] = "RECIPE", -- Curious Crate (Weather-Beaten Journal)
	[11937] = "GEAR", -- Fat Sack of Coins (Fire Opal Necklace)
	[21979] = "HOLIDAY", -- Gift of Adoration: Darnassus (Love is in the Air gifts)
	[21980] = "HOLIDAY", -- Gift of Adoration: Ironforge (Love is in the Air gifts)
	[22164] = "HOLIDAY", -- Gift of Adoration: Orgrimmar (Love is in the Air gifts)
	[21981] = "HOLIDAY", -- Gift of Adoration: Stormwind (Love is in the Air gifts)
	[22165] = "HOLIDAY", -- Gift of Adoration: Thunder Bluff (Love is in the Air gifts)
	[22166] = "HOLIDAY", -- Gift of Adoration: Undercity (Love is in the Air gifts)
	[8049] = "QUEST", -- Gnarlpine Necklace (hand-added: Tallonkai's Jewel)
	[17964] = "RAID", -- Gray Sack of Gems (Azuregos, Kazzak, the dragons, Nefarian)
	[17963] = "RAID", -- Green Sack of Gems (Azuregos, Kazzak, the dragons, Nefarian)
	[27481] = "RECIPE", -- Heavy Supply Crate (Weather-Beaten Journal)
	[21150] = "RECIPE", -- Iron Bound Trunk (Weather-Beaten Journal)
	[21228] = "RECIPE", -- Mithril Bound Trunk (Weather-Beaten Journal)
	[20768] = "UNIQUE", -- Oozing Bag (Disgusting Oozeling)
	[9276] = "QUEST", -- Pirate's Footlocker (hand-added: Ship Schedule, map fragments)
	[22155] = "HOLIDAY", -- Pledge of Adoration: Darnassus (Love is in the Air gifts)
	[22154] = "HOLIDAY", -- Pledge of Adoration: Ironforge (Love is in the Air gifts)
	[22156] = "HOLIDAY", -- Pledge of Adoration: Orgrimmar (Love is in the Air gifts)
	[21975] = "HOLIDAY", -- Pledge of Adoration: Stormwind (Love is in the Air gifts)
	[22158] = "HOLIDAY", -- Pledge of Adoration: Thunder Bluff (Love is in the Air gifts)
	[22157] = "HOLIDAY", -- Pledge of Adoration: Undercity (Love is in the Air gifts)
	[17969] = "RAID", -- Red Sack of Gems (Azuregos, Kazzak, the dragons, Nefarian)
	[20767] = "RECIPE", -- Scum Covered Bag (Plans: Wicked Mithril Blade)
	[20708] = "RECIPE", -- Tightly Sealed Trunk (Weather-Beaten Journal)
	[6352] = "GEAR", -- Waterlogged Crate (Hammer of the Vesper)
	[21113] = "RECIPE", -- Watertight Trunk (Weather-Beaten Journal)
	[17965] = "RAID", -- Yellow Sack of Gems (Azuregos, Kazzak, the dragons, Nefarian)
}

--[[
How We Got the Data

Last Validated
	2026-12-09, wago.tools, TBC Anniversary 2.5.6.71321

Notes
	- The containers a fresh Ignore List starts with, and Restore Defaults rebuilds it from (Features/Ignore-List.lua): ones whose loot is worth more left in the box, so Open Sesame never opens them on its own. The value is the reason key the row's tooltip note reads, one of RAID, QUEST, UNIQUE, RECIPE, GEAR, HOLIDAY or ITEM.
	- Hand-picked by the maintainer: raid and world boss gem sacks (RAID), containers holding a unique quest item (QUEST; Gnarlpine Necklace and Pirate's Footlocker are hand-added), Bind on Pickup recipes, gear and holiday items in tradeable containers (RECIPE, GEAR, HOLIDAY).
	- Only tradeable containers are listed: one that is itself Bind on Pickup or a quest item can't be sold sealed, so it opens (maintainer, 2026-11-03). Containers holding a unique item that isn't gear are UNIQUE. Matched to GogoLoot's Data/TBC/Openable-Items-TBC.lua defaults of 2026-11-27.
	- Each row is kept only in the folders whose ns.ALLOWED_ITEMS carries the item as true, so the list never seeds an item this client lacks.
	- The table is only a seed: shipping a new row never changes an existing player's list, so note additions in the release notes.
	- Rechecked against this client's tables at build 2.5.6.71321: every row is still on this client, a true row of ns.ALLOWED_ITEMS, and named as the client names it. GogoLoot's current Data/TBC/Openable-Items-TBC.lua (https://github.com/Gogo1951/GogoLoot, main, read 2026-12-09) puts the same items on Ignore.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/Item?build=2.5.6.71321
	https://wago.tools/db2/ItemSparse?build=2.5.6.71321

QuestieDB
	None.
]]
