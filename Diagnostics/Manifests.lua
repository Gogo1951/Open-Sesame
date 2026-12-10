local _, ns = ...

local GetClientHeader = ns.GetDiagnosticClientHeader

--------------------------------------------------------------------------------
-- API Endpoints
--------------------------------------------------------------------------------

--[[
    Existence and shape checks only: read-only, no side effects, no protected
    calls. One row per API the add-on actually calls - Data/Flavor.lua,
    Data/Data.lua, Features/Utilities.lua, Features/Core.lua,
    Features/Auto-Opening.lua, Features/Speedy-Loot.lua,
    Features/Lockbox-Tooltips.lua, Options/Options-Utilities.lua and
    Options/Options.lua - plus the handful of client values they read. Every API
    reached through an availability guard carries a row here, so a FAIL names
    the guard that is about to take the fallback path rather than leaving it
    silent. Validate Data adds a row for each reader it uses.
]]
ns.DIAGNOSTIC_API_CHECKS = {
	-- { label, testFunction }
	{
		"C_AddOns.GetAddOnMetadata",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.GetAddOnMetadata) == "function"
		end,
	},
	{
		"C_AddOns.GetAddOnInfo",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.GetAddOnInfo) == "function"
		end,
	},
	{
		"C_AddOns.GetNumAddOns",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.GetNumAddOns) == "function"
		end,
	},
	{
		"C_AddOns.IsAddOnLoaded",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.IsAddOnLoaded) == "function"
		end,
	},
	{
		"C_Container.GetContainerNumSlots",
		function()
			return type(C_Container) == "table" and type(C_Container.GetContainerNumSlots) == "function"
		end,
	},
	{
		"C_Container.GetContainerNumFreeSlots",
		function()
			return type(C_Container) == "table" and type(C_Container.GetContainerNumFreeSlots) == "function"
		end,
	},
	{
		"C_Container.GetContainerItemID",
		function()
			return type(C_Container) == "table" and type(C_Container.GetContainerItemID) == "function"
		end,
	},
	{
		"C_Container.GetContainerItemLink",
		function()
			return type(C_Container) == "table" and type(C_Container.GetContainerItemLink) == "function"
		end,
	},
	{
		"C_Container.UseContainerItem",
		function()
			return type(C_Container) == "table" and type(C_Container.UseContainerItem) == "function"
		end,
	},
	-- The stack count that proves an open used its container (Features/Auto-Opening.lua).
	{
		"C_Container.GetContainerItemInfo",
		function()
			return type(C_Container) == "table" and type(C_Container.GetContainerItemInfo) == "function"
		end,
	},
	-- Picks the Discovery data folder on a Classic Era realm (Data/Flavor.lua).
	{
		"C_Seasons.GetActiveSeason",
		function()
			return type(C_Seasons) == "table" and type(C_Seasons.GetActiveSeason) == "function"
		end,
	},
	{
		"GetNumSkillLines",
		function()
			return type(GetNumSkillLines) == "function"
		end,
	},
	{
		"GetSkillLineInfo",
		function()
			return type(GetSkillLineInfo) == "function"
		end,
	},
	--[[
        The Lockpicking skill line's localized name is the only handle
        Features/Lockbox-Tooltips.lua has for finding the player's rank. A FAIL
        here means the requirement line goes neutral instead of green or red.
    ]]
	{
		"C_TradeSkillUI.GetTradeSkillDisplayName (skill line 633)",
		function()
			return type(C_TradeSkillUI) == "table"
				and type(C_TradeSkillUI.GetTradeSkillDisplayName) == "function"
				and type(C_TradeSkillUI.GetTradeSkillDisplayName(ns.SKILL_LINE_IDS.LOCKPICKING)) == "string"
		end,
	},
	{
		"C_Item.GetItemInfo",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemInfo) == "function"
		end,
	},
	{
		"C_Item.GetItemInfoInstant",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemInfoInstant) == "function"
		end,
	},
	{
		"C_Item.GetItemInfoInstant icon (5th return)",
		function()
			return type(select(5, C_Item.GetItemInfoInstant(ns.ITEM_IDS.ICON_PROBE))) == "number"
		end,
	},
	-- Read by Validate Data.
	{
		"C_Item.DoesItemExistByID",
		function()
			return type(C_Item) == "table" and type(C_Item.DoesItemExistByID) == "function"
		end,
	},
	{
		"C_Item.RequestLoadItemDataByID",
		function()
			return type(C_Item) == "table" and type(C_Item.RequestLoadItemDataByID) == "function"
		end,
	},
	-- Shows the Pick Pocket Sound row only to a character who knows Pick Pocket.
	{
		"IsPlayerSpell",
		function()
			return type(IsPlayerSpell) == "function"
		end,
	},
	--[[
        Both halves of the tooltip route ns.GetTooltipLines picks between
        (Features/Utilities.lua): the C_TooltipInfo getters where the client
        ships both, else the scan tooltip. FAIL here means Validate Data reads
        tooltips off the scan tooltip.
    ]]
	{
		"C_TooltipInfo.GetItemByID / GetSpellByID",
		function()
			return type(C_TooltipInfo) == "table"
				and type(C_TooltipInfo.GetItemByID) == "function"
				and type(C_TooltipInfo.GetSpellByID) == "function"
		end,
	},
	-- The pair ns.GetItemStats picks between; one half FAILs on every client.
	{
		"C_Item.GetItemStats",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemStats) == "function"
		end,
	},
	{
		"GetItemStats",
		function()
			return type(GetItemStats) == "function"
		end,
	},
	-- Guarded in CHAT_MSG_LOOT: on WoW Forever a secret loot line is skipped instead of matched.
	{
		"issecretvalue",
		function()
			return type(issecretvalue) == "function"
		end,
	},
	--[[
        Client strings the add-on reads rather than translates. ITEM_MIN_SKILL
        becomes the pattern that decides whether the client already states a
        lockbox's requirement, and the text before %s in the two LOOT_ITEM formats
        becomes the prefixes that identify the player's own loot. For these a FAIL means the feature
        goes quiet rather than errors: an unmatched pattern simply never matches.
        LOCKED below is the exception and says so.
    ]]
	{
		"ITEM_MIN_SKILL (global string)",
		function()
			return type(ITEM_MIN_SKILL) == "string"
		end,
	},
	-- A FAIL silences the loot sound: it cannot identify the player's own loot without these.
	{
		"LOOT_ITEM_SELF / LOOT_ITEM_PUSHED_SELF (global strings with %s)",
		function()
			return type(LOOT_ITEM_SELF) == "string"
				and type(LOOT_ITEM_PUSHED_SELF) == "string"
				and LOOT_ITEM_SELF:find("%s", 1, true) ~= nil
				and LOOT_ITEM_PUSHED_SELF:find("%s", 1, true) ~= nil
		end,
	},
	-- The one row whose FAIL is not silence: with no LOCKED, every box reads as unlocked and the queue tries to open boxes it cannot.
	{
		"LOCKED (global string)",
		function()
			return type(LOCKED) == "string"
		end,
	},
	{
		"GetNumLootItems",
		function()
			return type(GetNumLootItems) == "function"
		end,
	},
	{
		"GetLootSourceInfo",
		function()
			return type(GetLootSourceInfo) == "function"
		end,
	},
	{
		"GetLootSlotType",
		function()
			return type(GetLootSlotType) == "function"
		end,
	},
	{
		"securecallfunction",
		function()
			return type(securecallfunction) == "function"
		end,
	},
	{
		"GetLootSlotInfo",
		function()
			return type(GetLootSlotInfo) == "function"
		end,
	},
	{
		"GetLootSlotLink",
		function()
			return type(GetLootSlotLink) == "function"
		end,
	},
	{
		"GetLootThreshold",
		function()
			return type(GetLootThreshold) == "function"
		end,
	},
	{
		"LootSlot",
		function()
			return type(LootSlot) == "function"
		end,
	},
	{
		"IsModifiedClick",
		function()
			return type(IsModifiedClick) == "function"
		end,
	},
	{
		"C_PartyInfo.GetLootMethod",
		function()
			return type(C_PartyInfo) == "table" and type(C_PartyInfo.GetLootMethod) == "function"
		end,
	},
	{
		"C_CVar.GetCVar",
		function()
			return type(C_CVar) == "table" and type(C_CVar.GetCVar) == "function"
		end,
	},
	{
		"C_CVar.GetCVarBool",
		function()
			return type(C_CVar) == "table" and type(C_CVar.GetCVarBool) == "function"
		end,
	},
	{
		"C_CVar.SetCVar",
		function()
			return type(C_CVar) == "table" and type(C_CVar.SetCVar) == "function"
		end,
	},
	{
		"UnitCastingInfo",
		function()
			return type(UnitCastingInfo) == "function"
		end,
	},
	{
		"UnitChannelInfo",
		function()
			return type(UnitChannelInfo) == "function"
		end,
	},
	{
		"IsStealthed",
		function()
			return type(IsStealthed) == "function"
		end,
	},
	{
		"C_UnitAuras.GetBuffDataByIndex",
		function()
			return type(C_UnitAuras) == "table" and type(C_UnitAuras.GetBuffDataByIndex) == "function"
		end,
	},
	{
		"C_Secrets.ShouldAurasBeSecret",
		function()
			return type(C_Secrets) == "table" and type(C_Secrets.ShouldAurasBeSecret) == "function"
		end,
	},
	{
		"C_Secrets.ShouldUnitSpellCastingBeSecret",
		function()
			return type(C_Secrets) == "table" and type(C_Secrets.ShouldUnitSpellCastingBeSecret) == "function"
		end,
	},
	{
		"C_EventUtils.IsEventValid",
		function()
			return type(C_EventUtils) == "table" and type(C_EventUtils.IsEventValid) == "function"
		end,
	},
	{
		"C_Timer.After",
		function()
			return type(C_Timer) == "table" and type(C_Timer.After) == "function"
		end,
	},
	--[[
        One of three availability guards, alongside the skill-line API and the
        loot-slot item value; this one sits in ns:OpenOptionsPanel. A FAIL means
        the options panel falls through to AceConfigDialog:Open and opens as a
        floating window instead of docking into the Settings tree.
    ]]
	{
		"Settings.OpenToCategory",
		function()
			return type(Settings) == "table" and type(Settings.OpenToCategory) == "function"
		end,
	},
	--[[
        Both halves of the loot-slot pair Features/Utilities.lua picks between,
        then the value it settled on. One half FAILs on every client; the pair
        shows which branch this one took.
    ]]
	{
		"Enum.LootSlotType.Item",
		function()
			return type(Enum) == "table" and type(Enum.LootSlotType) == "table" and Enum.LootSlotType.Item ~= nil
		end,
	},
	{
		"LOOT_SLOT_ITEM",
		function()
			return LOOT_SLOT_ITEM ~= nil
		end,
	},
	{
		"Loot slot item type (resolved)",
		function()
			return type(ns.LOOT_SLOT_TYPE_ITEM) == "number"
		end,
	},
	--[[
        The Bind on Pickup value Speedy Loot keeps the loot window up for
        (Data/Data.lua). FAIL means it uses 1, the value every client shares.
    ]]
	{
		"Enum.ItemBind.OnAcquire",
		function()
			return type(Enum) == "table" and type(Enum.ItemBind) == "table" and Enum.ItemBind.OnAcquire ~= nil
		end,
	},
	--[[
        Which way Speedy Loot hides the loot window (Features/Speedy-Loot.lua):
        PASS is WoW Forever's loot mixin, hidden after Open returns; FAIL is the
        OnShow hide every other client takes.
    ]]
	{
		"LootFrame.Open (loot mixin)",
		function()
			return type(LootFrame) == "table" and type(rawget(LootFrame, "Open")) == "function"
		end,
	},
	{
		"LE_GAME_ERR_INV_FULL",
		function()
			return LE_GAME_ERR_INV_FULL ~= nil
		end,
	},
	--[[
        Both drive the Notifications panel's quality dropdown at file scope. The
        color table is probed for its `hex` field rather than mere existence: a shape
        change is what would actually break the panel, and an existence check
        would pass straight through it.
    ]]
	{
		"ITEM_QUALITY_COLORS",
		function()
			return type(ITEM_QUALITY_COLORS) == "table"
				and type(ITEM_QUALITY_COLORS[4]) == "table"
				and type(ITEM_QUALITY_COLORS[4].hex) == "string"
		end,
	},
	{
		"ITEM_QUALITY0_DESC .. ITEM_QUALITY4_DESC (global strings)",
		function()
			return type(ITEM_QUALITY0_DESC) == "string"
				and type(ITEM_QUALITY1_DESC) == "string"
				and type(ITEM_QUALITY2_DESC) == "string"
				and type(ITEM_QUALITY3_DESC) == "string"
				and type(ITEM_QUALITY4_DESC) == "string"
		end,
	},
}

--------------------------------------------------------------------------------
-- Open Sesame Context
--------------------------------------------------------------------------------

-- The add-on's own example reports, appended to the shared Event Log intro.
ns.DiagnosticsStrings.EVENT_LOG_EXAMPLES = "Best for 'a box never opens' or 'the loot window still shows' reports."

--[[
    The state behind most "nothing happens" reports, in one read-only probe:
    who the player is and what Lockpicking rank the add-on reads, every switch
    and hold-off that can stop an open, the loot method and loot window Speedy
    Loot depends on, the Auto Loot CVar both features need, the loot sounds'
    state, and every openable container in the bags with the verdict the
    opening queue would reach on it.
]]

-- The master-loot value Speedy Loot compares C_PartyInfo.GetLootMethod's number against.
local LOOT_METHOD_MASTER = 2

--[[
    The windows Auto-Opening waits out (IsInteractionActive in
    Features/Auto-Opening.lua), by global name. The ElvUI and Tukui loot
    windows it also waits out come from ns.LOOT_WINDOW_REPLACEMENTS.
]]
local INTERACTION_FRAMES = {
	"MerchantFrame",
	"MailFrame",
	"TradeFrame",
	"BankFrame",
	"GuildBankFrame",
	"AuctionFrame",
	"AuctionHouseFrame",
	"GossipFrame",
	"QuestFrame",
	"LootFrame",
}

local function PackReturns(...)
	return select("#", ...), { ... }
end

-- One TSV cell: tabs and newlines would break the row, and a raw pipe would render a link.
local function CellText(value)
	if value == nil then
		return ""
	end
	local text = tostring(value):gsub("[\t\r\n]", " ")
	return (text:gsub("|", "||"))
end

local function FrameShown(name)
	local frame = _G[name]
	return type(frame) == "table" and frame.IsShown and frame:IsShown() and true or false
end

local function AppendPlayer(lines)
	local className, classToken = UnitClass("player")
	lines[#lines + 1] = string.format(
		"Class: %s (%s) // Level: %s",
		tostring(className),
		tostring(classToken),
		tostring(UnitLevel("player"))
	)
	for _, key in ipairs({ "PICK_LOCK", "PICK_POCKET", "SHADOWMELD" }) do
		local spellId = ns.SPELLS[key]
		lines[#lines + 1] = string.format(
			"%s %s: name=%s IsPlayerSpell=%s",
			key,
			tostring(spellId),
			tostring(spellId and C_Spell.GetSpellName(spellId)),
			tostring(spellId and IsPlayerSpell(spellId))
		)
	end
	lines[#lines + 1] = string.format(
		"Lockpicking skill line name: %s",
		tostring(C_TradeSkillUI.GetTradeSkillDisplayName(ns.SKILL_LINE_IDS.LOCKPICKING))
	)
	local rank = ns.GetPlayerLockpickingSkill()
	lines[#lines + 1] = "Lockpicking rank as the add-on reads it: "
		.. (rank and tostring(rank) or "unavailable on this client (or not trained)")
end

-- Every saved switch a feature reads before it acts.
local function AppendSwitches(lines)
	local profile = ns.db and ns.db.profile
	if not profile then
		lines[#lines + 1] = "Database not open yet."
		return
	end
	lines[#lines + 1] = string.format(
		"Auto-Opening: %s // Where: %s (in instance: %s) // Group: %s (in group: %s)",
		tostring(profile.autoOpen),
		tostring(profile.autoOpenWhere),
		tostring(IsInInstance() and true or false),
		tostring(profile.autoOpenGroup),
		tostring(IsInGroup() and true or false)
	)
	lines[#lines + 1] = string.format("Speedy Loot: %s", tostring(profile.speedyLoot))
	lines[#lines + 1] = string.format(
		"Lockbox Tooltips: %s, scope %s -> shows for this character: %s",
		tostring(profile.lockboxTooltips),
		tostring(profile.lockboxTooltipsScope),
		tostring(ns.LockboxScopeAllows(profile.lockboxTooltipsScope))
	)
	lines[#lines + 1] = string.format(
		"Lockbox Notifications: %s, scope %s -> shows for this character: %s // Ignore List Notifications: %s",
		tostring(profile.lockboxNotifications),
		tostring(profile.lockboxNotificationsScope),
		tostring(ns.LockboxScopeAllows(profile.lockboxNotificationsScope)),
		tostring(profile.ignoreListNotifications)
	)
	lines[#lines + 1] = string.format(
		"Loot Sounds: %s, threshold quality %s // Pick Pocket Sound: %s // Welcome message: %s",
		tostring(profile.lootSounds),
		tostring(profile.lootSoundThreshold),
		tostring(profile.pickPocketSound),
		tostring(profile.showWelcome)
	)
end

--[[
    Each hold-off the open tick checks before it uses a container, read raw.
    A secret aura or cast read on WoW Forever counts as "not safe", so those
    two answers are printed before the reads they guard.
]]
local function AppendHoldOffs(lines)
	lines[#lines + 1] = string.format(
		"Auto-Opening enabled: %s // paused: %s // free bag slots: %s (pauses below %s)",
		tostring(ns.isEnabled),
		tostring(ns.isPaused),
		tostring(ns.GetFreeSlots()),
		tostring(ns.MIN_FREE_SLOTS)
	)
	lines[#lines + 1] = string.format(
		"In combat: %s // IsStealthed: %s",
		tostring(UnitAffectingCombat("player") and true or false),
		tostring(IsStealthed() and true or false)
	)
	local aurasSecret = C_Secrets.ShouldAurasBeSecret()
	local shadowmeld = "not read (auras secret)"
	if not aurasSecret then
		shadowmeld = "no"
		for index = 1, 40 do
			local data = C_UnitAuras.GetBuffDataByIndex("player", index)
			if not data then
				break
			end
			if data.spellId == ns.SPELLS.SHADOWMELD then
				shadowmeld = "yes"
				break
			end
		end
	end
	lines[#lines + 1] = string.format("Auras secret: %s // Shadowmeld buff: %s", tostring(aurasSecret), shadowmeld)
	local castsSecret = C_Secrets.ShouldUnitSpellCastingBeSecret("player")
	local casting = "not read (casts secret)"
	if not castsSecret then
		casting = tostring(UnitCastingInfo("player") or UnitChannelInfo("player") or "no")
	end
	lines[#lines + 1] = string.format("Casts secret: %s // Casting: %s", tostring(castsSecret), casting)
	local open = {}
	for _, name in ipairs(INTERACTION_FRAMES) do
		if FrameShown(name) then
			open[#open + 1] = name
		end
	end
	for _, name in ipairs(ns.LOOT_WINDOW_REPLACEMENTS) do
		if FrameShown(name) then
			open[#open + 1] = name
		end
	end
	lines[#lines + 1] = "Interaction windows open: " .. (open[1] and table.concat(open, ", ") or "none")
	local hasItem, itemLink = false, nil
	if GameTooltip:IsShown() then
		hasItem, itemLink = GameTooltip:GetItem()
	end
	lines[#lines + 1] = string.format(
		"Waiting on player: confirmation pop-up %s // item tooltip %s",
		tostring(FrameShown("StaticPopup1")),
		tostring((hasItem or itemLink) and true or false)
	)
	local now = GetTime()
	local state = ns.state
	lines[#lines + 1] = string.format(
		"Open tick live: %s // scan pending: %s // status prints quiet for %.1fs",
		tostring(state.openTimerLive),
		tostring(state.scanPending),
		math.max(0, state.quietUntil - now)
	)
	local setAside = {}
	for itemId in pairs(ns.GetSetAsideItems()) do
		setAside[#setAside + 1] = tostring(itemId)
	end
	table.sort(setAside)
	lines[#lines + 1] = "Set aside until the next level-up or login: "
		.. (setAside[1] and table.concat(setAside, ", ") or "none")
end

local function AppendLootMethod(lines)
	local count, values = PackReturns(C_PartyInfo.GetLootMethod())
	lines[#lines + 1] = string.format("C_PartyInfo.GetLootMethod() -> %d value(s):", count)
	for index = 1, count do
		lines[#lines + 1] = string.format("  [%d] (%s) %s", index, type(values[index]), tostring(values[index]))
	end
	local method, masterLooterPartyID = values[1], values[2]
	lines[#lines + 1] = string.format(
		"Speedy Loot reads lootMethod=%s, masterLooterPartyID=%s -> isMasterLooter=%s",
		tostring(method),
		tostring(masterLooterPartyID),
		tostring(method == LOOT_METHOD_MASTER and masterLooterPartyID == 0)
	)
	lines[#lines + 1] = string.format("GetLootThreshold() = %s", tostring(GetLootThreshold()))
end

-- The Auto Loot CVar, the loot window Speedy Loot hides and how, and the loot sounds' state.
local function AppendLoot(lines)
	lines[#lines + 1] = string.format(
		"autoLootDefault = %s (GetCVarBool: %s) // Speedy Loot running: %s",
		tostring(C_CVar.GetCVar("autoLootDefault")),
		tostring(C_CVar.GetCVarBool("autoLootDefault")),
		tostring(ns.isSpeedyLoot)
	)
	local replacements = {}
	for _, name in ipairs(ns.LOOT_WINDOW_REPLACEMENTS) do
		if _G[name] then
			replacements[#replacements + 1] = name
		end
	end
	lines[#lines + 1] = "Loot window replacements found: "
		.. (replacements[1] and table.concat(replacements, ", ") or "none (the game's LootFrame)")
	lines[#lines + 1] = string.format(
		"LootFrame hidden through: %s",
		(type(LootFrame) == "table" and type(rawget(LootFrame, "Open")) == "function") and "Open hook (loot mixin)"
			or "OnShow hook"
	)
	local state = ns.state
	local now = GetTime()
	lines[#lines + 1] = string.format(
		"World loot window open: %s // seconds since it closed: %s // Pick Pocket sound armed: %s",
		tostring(state.worldLootOpen),
		state.worldLootClosedAt > 0 and string.format("%.1f", now - state.worldLootClosedAt) or "never",
		tostring(state.pickPocketAt > 0 and (now - state.pickPocketAt) < ns.PICK_POCKET_LOOT_WINDOW)
	)
	lines[#lines + 1] =
		string.format("Lockbox requirement pattern built: %s", tostring(ns.BuildFormatPattern(ITEM_MIN_SKILL) ~= nil))
end

--[[
    The tooltip line count is what separates a genuinely unlocked box from a
    scan tooltip that read nothing at all: both answer "not locked". WOULD_OPEN
    is the opening queue's own verdict on the slot.
]]
local function AppendContainers(lines)
	lines[#lines + 1] =
		"BAG\tSLOT\tITEM_ID\tLINK\tOPENS_WITHOUT_UNLOCK\tIGNORED\tSET_ASIDE\tREQUIRED_LEVEL\tREQUIRED_SKILL\tLOCKED\tTOOLTIP_LINES\tWOULD_OPEN"
	local setAside = ns.GetSetAsideItems()
	local found = 0
	for bag = 0, 4 do
		for slot = 1, ns.GetContainerNumSlots(bag) or 0 do
			local itemId = ns.GetContainerItemID(bag, slot)
			local allowed = itemId and ns.ALLOWED_ITEMS[itemId]
			if allowed ~= nil then
				found = found + 1
				local locked, lineCount = ns.IsItemLocked(bag, slot)
				lines[#lines + 1] = table.concat({
					bag,
					slot,
					itemId,
					CellText(ns.GetContainerItemLink(bag, slot)),
					tostring(allowed),
					tostring(ns:IsIgnored(itemId)),
					tostring(setAside[itemId] == true),
					tostring(ns.OPENABLE_ITEM_LEVELS[itemId] or select(5, C_Item.GetItemInfo(itemId))),
					tostring(ns.LOCKBOX_SKILL_LEVELS[itemId]),
					tostring(locked),
					tostring(lineCount),
					tostring(ns.GetOpenVerdict(bag, slot, itemId) and true or false),
				}, "\t")
			end
		end
	end
	if found == 0 then
		lines[#lines + 1] = "(no openable containers in bags 0 to 4)"
	end
end

function ns:BuildOpenSesameContextReport()
	local lines = { GetClientHeader(), "" }
	AppendPlayer(lines)
	lines[#lines + 1] = ""
	AppendSwitches(lines)
	lines[#lines + 1] = ""
	AppendHoldOffs(lines)
	lines[#lines + 1] = ""
	AppendLootMethod(lines)
	lines[#lines + 1] = ""
	AppendLoot(lines)
	lines[#lines + 1] = ""
	AppendContainers(lines)
	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Name Lookups
--------------------------------------------------------------------------------

--[[
    Every record Open Sesame shows or matches by the name this client gives it,
    for the Localization tab's Game Names report. Each row reads the name
    exactly as the features do. The client strings are Blizzard UI labels, so
    each one's id is its own constant name. LOCKED is matched whole against a
    bag slot's tooltip: NIL there means every box reads as unlocked.
    ITEM_MIN_SKILL is the client's own requirement line, and LOOT_ITEM_SELF and
    LOOT_ITEM_PUSHED_SELF give the prefixes that pick out the player's own loot:
    NIL on either prefix means no loot sound and no locked-box notice.
    LOCKPICKING is the skill line whose name finds the player's rank. The two
    example items are the ones the Lockboxes and Ignore List panels show,
    read with the same C_Item.GetItemInfo call (their ids are file-locals in
    those panels). A row whose name loads late adds request, which the report
    calls and polls.
]]
local function UiLabel(constant)
	return {
		constant = constant,
		kind = "uiLabel",
		id = constant,
		lookup = function()
			return _G[constant]
		end,
	}
end

local function ExampleItem(constant, itemId)
	return {
		constant = constant,
		kind = "item",
		id = itemId,
		lookup = function()
			return (C_Item.GetItemInfo(itemId))
		end,
		request = function()
			C_Item.RequestLoadItemDataByID(itemId)
		end,
	}
end

ns.DIAGNOSTIC_NAME_LOOKUPS = {
	-- { constant, kind, id, lookup, request }
	UiLabel("LOCKED"),
	UiLabel("ITEM_MIN_SKILL"),
	UiLabel("LOOT_ITEM_SELF"),
	UiLabel("LOOT_ITEM_PUSHED_SELF"),
	UiLabel("ERR_INV_FULL"),
	UiLabel("ITEM_QUALITY0_DESC"),
	UiLabel("ITEM_QUALITY1_DESC"),
	UiLabel("ITEM_QUALITY2_DESC"),
	UiLabel("ITEM_QUALITY3_DESC"),
	UiLabel("ITEM_QUALITY4_DESC"),
	{
		constant = "LOOT_SELF_PREFIX",
		kind = "derived",
		id = "LOOT_ITEM_SELF",
		lookup = function()
			return (ns.GetLootPrefixes())
		end,
	},
	{
		constant = "LOOT_PUSHED_PREFIX",
		kind = "derived",
		id = "LOOT_ITEM_PUSHED_SELF",
		lookup = function()
			return select(2, ns.GetLootPrefixes())
		end,
	},
	{
		constant = "LOCKBOX_REQUIREMENT_PATTERN",
		kind = "derived",
		id = "ITEM_MIN_SKILL",
		lookup = function()
			return ns.BuildFormatPattern(ITEM_MIN_SKILL)
		end,
	},
	{
		constant = "SKILL_LINE_IDS.LOCKPICKING",
		kind = "skillLine",
		id = ns.SKILL_LINE_IDS.LOCKPICKING,
		lookup = function()
			return C_TradeSkillUI.GetTradeSkillDisplayName(ns.SKILL_LINE_IDS.LOCKPICKING)
		end,
	},
	ExampleItem("EXAMPLE_LOCKBOX_ID", 16885),
	ExampleItem("EXAMPLE_IGNORED_ID", 11937),
}

--------------------------------------------------------------------------------
-- Data Sources
--------------------------------------------------------------------------------

--[[
    One entry per file in the flavor folder this client loaded, labeled by the
    file's name without its folder suffix. Each source names a static table on
    ns, its kind ("item", "spell", or "other" for IDs no client API looks up,
    which are only counted), how to reach each row's id (rowId(key, value) over
    the table's pairs), and the row's own values as DATA_* columns. Adding a
    data file adds an entry here, and the panel and the validator pick it up
    with no second list.
]]
local function KeyIsId(key)
	return key
end

local function ValueIsId(_, value)
	return value
end

local function RowValue(_, value)
	return value
end

local function KeyValue(key)
	return key
end

ns.DIAGNOSTIC_DATA_SOURCES = {
	-- { label, sources = { { table, kind, rowId, dataColumns } } }
	{
		label = "Openable-Items",
		sources = {
			{
				table = "ALLOWED_ITEMS",
				kind = "item",
				rowId = KeyIsId,
				dataColumns = { { "DATA_OPENS_WITHOUT_UNLOCK", RowValue } },
			},
			-- The level each row above needs before Auto-Opening uses it, held against the client's own.
			{
				table = "OPENABLE_ITEM_LEVELS",
				kind = "item",
				rowId = KeyIsId,
				dataColumns = { { "DATA_REQUIRED_LEVEL", RowValue } },
			},
		},
	},
	{
		label = "Lockbox-Skill-Levels",
		sources = {
			{
				table = "LOCKBOX_SKILL_LEVELS",
				kind = "item",
				rowId = KeyIsId,
				dataColumns = { { "DATA_REQUIRED_SKILL", RowValue } },
			},
		},
	},
	{
		label = "Default-Ignore-Items",
		sources = {
			{
				table = "DEFAULT_IGNORE_ITEMS",
				kind = "item",
				rowId = KeyIsId,
				dataColumns = { { "DATA_REASON", RowValue } },
			},
		},
	},
	{
		label = "Spells",
		sources = {
			{ table = "SPELLS", kind = "spell", rowId = ValueIsId, dataColumns = { { "DATA_KEY", KeyValue } } },
		},
	},
	{
		label = "Game-IDs",
		sources = {
			{ table = "SKILL_LINE_IDS", kind = "other", rowId = ValueIsId, dataColumns = { { "DATA_KEY", KeyValue } } },
			{ table = "ITEM_IDS", kind = "item", rowId = ValueIsId, dataColumns = { { "DATA_KEY", KeyValue } } },
			{ table = "SOUND_KIT_IDS", kind = "other", rowId = ValueIsId, dataColumns = { { "DATA_KEY", KeyValue } } },
		},
	},
}
