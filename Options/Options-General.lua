local _, ns = ...

local L = ns.L
local GetColor = ns.GetColor

--------------------------------------------------------------------------------
-- Options Table
--------------------------------------------------------------------------------

function ns.BuildGeneralOptions()
	return {
		name = L["ADDON_TITLE"],
		type = "group",
		args = {
			descIntro = ns.OptionsDesc(L["OPTIONS_DESCRIPTION"], 1),
			-- Welcome Message

			spaceWelcome0 = ns.OptionsSpacer(5),
			toggleWelcome = {
				type = "toggle",
				name = L["OPTIONS_ENABLE_WELCOME"],
				desc = L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"],
				order = 6,
				width = "full",
				get = function()
					return ns.db.profile.showWelcome
				end,
				set = function(_, value)
					ns.db.profile.showWelcome = value
					ns.RefreshSettings()
				end,
			},
			toggleMinimap = {
				type = "toggle",
				name = L["OPTIONS_ENABLE_MINIMAP"],
				desc = L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"],
				order = 7,
				width = "full",
				get = function()
					return ns.db and not ns.db.profile.minimap.hide
				end,
				set = function(_, value)
					ns.db.profile.minimap.hide = not value
					ns:ApplyMinimapButton()
					ns.RefreshSettings()
				end,
			},
			-- Features

			spaceFeatures0 = ns.OptionsSpacer(20),
			headerFeatures = ns.OptionsHeader(L["OPTIONS_FEATURES_HEADER"], 21),
			spaceFeatures1 = ns.OptionsSpacer(22),
			featureSwitches = ns.OptionsFeatureSwitches(23),
			-- /Commands

			spaceCommands0 = ns.OptionsSpacer(80),
			headerCommands = ns.OptionsHeader(L["OPTIONS_COMMANDS_HEADER"], 81),
			spaceCommands1 = ns.OptionsSpacer(82),
			descCommands = ns.OptionsDesc(
				GetColor("INFO") .. L["OPTIONS_COMMAND"] .. "|r" .. "  " .. L["OPTIONS_COMMAND_DESCRIPTION"],
				83
			),
		},
	}
end
