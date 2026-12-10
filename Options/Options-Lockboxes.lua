local _, ns = ...

local L = ns.L

--------------------------------------------------------------------------------
-- Lockboxes Panel
--------------------------------------------------------------------------------

--[[
    Everything the add-on does about locked containers: what a lockbox needs, and
    when it says so.

    Both features carry a scope beside their toggle rather than only an on/off,
    because a non-Rogue cannot pick a lock and has little use for either. The
    scope rule both features apply lives in Features/Utilities.lua.
]]

local function TooltipsOff()
	return not ns.db.profile.lockboxTooltips
end

local function NotificationsOff()
	return not ns.db.profile.lockboxNotifications
end

-- The notice prints only while Auto-Opening is on too (ns.AnnounceLootedContainer), so its Example leaves with either.
local function NotificationExampleHidden()
	return not ns.db.profile.lockboxNotifications or not ns.db.profile.autoOpen
end

local function ScopeControl(desc, get, set)
	return {
		type = "select",
		desc = desc,
		values = {
			ROGUES = L["OPTIONS_FOR_ROGUES"],
			ALL = L["OPTIONS_FOR_ALL_CHARACTERS"],
		},
		sorting = { "ROGUES", "ALL" },
		get = get,
		set = set,
	}
end

-- Heavy Junkbox: a lockbox every flavor's ns.LOCKBOX_SKILL_LEVELS lists, so the Example names a real one.
local EXAMPLE_LOCKBOX_ID = 16885

--[[
    The notification as it prints. Until the client has the item, nothing shows
    and the watcher redraws the panel once it arrives.
]]
local function NotificationExample()
	local _, link = C_Item.GetItemInfo(EXAMPLE_LOCKBOX_ID)
	if not link then
		ns.WatchUncachedItem(EXAMPLE_LOCKBOX_ID, ns.OPTIONS_REGISTRY.Lockboxes)
		return nil
	end
	return ns.BuildPrintLine(L["ITEM_WILL_AUTO_OPEN"], link)
end

function ns.BuildLockboxesOptions()
	return {
		name = L["TAB_LOCKBOXES"],
		type = "group",
		args = {
			descLockboxes = ns.OptionsDesc(L["LOCKBOXES_DESCRIPTION"], 1),
			spaceIntro = ns.OptionsSpacer(2),

			toggleLockboxTooltips = ns.OptionsFeatureSwitch("lockboxTooltips", 10),
			subTooltipsScope = ns.OptionsSubSelectRow(
				11,
				TooltipsOff,
				L["OPTIONS_SHOW_FOR"],
				ScopeControl(L["OPTIONS_LOCKBOX_TOOLTIPS_SCOPE_DESCRIPTION"], function()
					return ns.db.profile.lockboxTooltipsScope
				end, function(_, value)
					ns.db.profile.lockboxTooltipsScope = value
					ns.RefreshSettings()
				end)
			),

			spaceNotifications = ns.OptionsSpacer(20),
			toggleLockboxNotifications = ns.OptionsFeatureSwitch("lockboxNotifications", 21),
			subNotificationsScope = ns.OptionsSubSelectRow(
				22,
				NotificationsOff,
				L["OPTIONS_SHOW_FOR"],
				ScopeControl(L["OPTIONS_LOCKBOX_NOTIFICATIONS_SCOPE_DESCRIPTION"], function()
					return ns.db.profile.lockboxNotificationsScope
				end, function(_, value)
					ns.db.profile.lockboxNotificationsScope = value
					ns.RefreshSettings()
				end)
			),
			exampleNotifications = ns.OptionsExample(23, NotificationExampleHidden, NotificationExample),
		},
	}
end
