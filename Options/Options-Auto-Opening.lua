local _, ns = ...

local L = ns.L

local function IsAutoOpenDisabled()
	return not ns.db.profile.autoOpen
end

--------------------------------------------------------------------------------
-- Options Table
--------------------------------------------------------------------------------

function ns.BuildAutoOpeningOptions()
	return {
		name = L["TAB_AUTO_OPENING"],
		type = "group",
		args = {
			descAutoOpen = ns.OptionsDesc(string.format(L["AUTO_OPENING_DESCRIPTION"], ns.MIN_FREE_SLOTS), 1),
			spaceAutoOpen0 = ns.OptionsSpacer(2),
			toggleAutoOpen = ns.OptionsFeatureSwitch("autoOpen", 3),
			subAutoOpenWhere = ns.OptionsSubSelectRow(4, IsAutoOpenDisabled, L["OPTIONS_AUTO_OPENING_WHERE"], {
				type = "select",
				desc = L["OPTIONS_AUTO_OPENING_WHERE_DESCRIPTION"],
				values = {
					ALWAYS = L["OPTIONS_ANYWHERE"],
					OUTSIDE_INSTANCES = L["OPTIONS_OUTSIDE_INSTANCES"],
				},
				sorting = { "ALWAYS", "OUTSIDE_INSTANCES" },
				get = function()
					return ns.db.profile.autoOpenWhere
				end,
				set = function(_, value)
					ns.db.profile.autoOpenWhere = value
					ns.ScheduleScan(true)
					ns.RefreshSettings()
				end,
			}),
			subAutoOpenGroup = ns.OptionsSubSelectRow(5, IsAutoOpenDisabled, L["OPTIONS_AUTO_OPENING_GROUP"], {
				type = "select",
				desc = L["OPTIONS_AUTO_OPENING_GROUP_DESCRIPTION"],
				values = {
					ALWAYS = L["OPTIONS_SOLO_OR_GROUPED"],
					SOLO_ONLY = L["OPTIONS_SOLO_ONLY"],
				},
				sorting = { "ALWAYS", "SOLO_ONLY" },
				get = function()
					return ns.db.profile.autoOpenGroup
				end,
				set = function(_, value)
					ns.db.profile.autoOpenGroup = value
					ns.ScheduleScan(true)
					ns.RefreshSettings()
				end,
			}),
			exampleAutoOpen = ns.OptionsExample(6, IsAutoOpenDisabled, function()
				return ns.BuildPrintLine(L["PAUSED_BAG_SLOTS"], ns.MIN_FREE_SLOTS)
			end),
		},
	}
end
