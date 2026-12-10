local ADDON_NAME, ns = ...

local L = ns.L
local Kit = ns.MenuKit

--------------------------------------------------------------------------------
-- Text
--------------------------------------------------------------------------------

Kit.SetText({
	on = L["MENU_ON"],
	off = L["MENU_OFF"],
	toggle = L["MENU_TOGGLE"],
	more = L["MENU_MORE"],
	moreFeatures = L["MENU_MORE_FEATURES"],
	featuresOn = L["MENU_FEATURE_COUNT_ON"],
	featuresOff = L["MENU_FEATURE_COUNT_OFF"],
})

--------------------------------------------------------------------------------
-- Main Entries
--------------------------------------------------------------------------------

--[[
    Locked Items leads the menu, above the feature blocks, and appears only while
    boxes wait on a lock (README-Notes → Exceptions): it is the one part that
    changes with the bags rather than with a setting, so it is what the player
    opens the menu to check. A stack count shows only past one, so no locale
    needs a plural form.
]]
local function AddLockedItems(entries)
	local lockedBoxes = ns.GetLockedBoxes()
	if #lockedBoxes == 0 then
		return
	end
	entries[#entries + 1] = { kind = "status", left = L["TOOLTIP_LOCKED_ITEMS"] }
	for _, row in ipairs(lockedBoxes) do
		entries[#entries + 1] = {
			kind = "item",
			itemID = row.itemId,
			link = row.link,
			count = row.count > 1 and row.count or nil,
		}
	end
end

local function AutoOpeningState()
	if not ns.isEnabled then
		return Kit.OnOff(false)
	end
	if ns.isPaused then
		return L["MENU_PAUSED"], "MUTED"
	end
	return Kit.OnOff(true)
end

local function BuildMainEntries()
	-- The kit puts a spacer above every heading, so none is added here.
	local entries = {
		{ kind = "header", left = L["ADDON_TITLE"], right = ns.Version },
	}

	AddLockedItems(entries)

	local autoState, autoColor = AutoOpeningState()
	Kit.FeatureBlock(entries, {
		title = L["AUTO_OPENING"],
		state = autoState,
		stateColor = autoColor,
		description = string.format(L["AUTO_OPENING_DESCRIPTION"], ns.MIN_FREE_SLOTS),
		note = ns.isEnabled and ns.isPaused and string.format(L["MENU_AUTO_OPENING_WAITING"], ns.MIN_FREE_SLOTS) or nil,
		toggle = {
			flip = function()
				ns.SetFeature("autoOpen", not ns.GetFeature("autoOpen"))
			end,
		},
	})

	local speedyState, speedyColor = Kit.OnOff(ns.isSpeedyLoot)
	Kit.FeatureBlock(entries, {
		title = L["SPEEDY_LOOT"],
		state = speedyState,
		stateColor = speedyColor,
		description = L["SPEEDY_LOOT_DESCRIPTION"],
		toggle = {
			flip = function()
				ns.SetFeature("speedyLoot", not ns.GetFeature("speedyLoot"))
			end,
		},
	})

	Kit.MoreFeatures(entries)
	Kit.OptionsRow(entries, L["MENU_OPTIONS"])
	return entries
end

--------------------------------------------------------------------------------
-- The Menu
--------------------------------------------------------------------------------

-- Publishes ns.RefreshMenu, so ns.RefreshSettings redraws the menu while it's open.
ns.MinimapMenu = Kit.CreateMenu({
	name = ADDON_NAME .. "Menu",
	build = BuildMainEntries,
	afterChange = function()
		ns.RefreshSettings()
	end,
})
