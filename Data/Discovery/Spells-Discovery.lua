local _, ns = ...

if not ns.IS_DISCOVERY then
	return
end

-- { [key] = spellId }
ns.SPELLS = {
	PICK_LOCK = 1804,
	PICK_POCKET = 921,
	SHADOWMELD = 20580,
}

--[[
How We Got the Data

Last Validated
	2026-12-09, wago.tools, Classic Era 1.15.9.71313

Notes
	- The spells Open Sesame listens for or reads, hand-picked, each under the key the code uses.
	- PICK_LOCK is the Rogue's Pick Lock. A successful cast makes Auto-Opening look through the bags again, so a box opens as soon as it is unlocked (Features/Core.lua, Features/Auto-Opening.lua).
	- PICK_POCKET is the Rogue's Pick Pocket. A successful cast arms the pick-pocket sound for the loot window that follows (Features/Loot-Sounds.lua).
	- SHADOWMELD is the Night Elf racial. Auto-Opening waits while its aura is up, as it does in stealth (Features/Auto-Opening.lua).
	- Copied from GogoLoot's Data/Discovery/Spells-Discovery.lua.
	- Rechecked against this client's tables at build 1.15.9.71313: every spell is on this client under the name its key gives. GogoLoot's current Data/Discovery/Spells-Discovery.lua (https://github.com/Gogo1951/GogoLoot, main, read 2026-12-09) has the same spells.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/SpellName?build=1.15.9.71313

QuestieDB
	None.
]]
