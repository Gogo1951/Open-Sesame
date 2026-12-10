local _, ns = ...

local L = ns.L
local GetColor = ns.GetColor

--[[
    The label is one short word and the box holds a full URL the player selects
    and copies, so the label takes 0.6 and the box the rest of the row.
]]
local LINK_LABEL_WIDTH = 0.6
local LINK_URL_WIDTH = ns.OPTIONS_ROW_WIDTH - LINK_LABEL_WIDTH

-- { captionKey, linkKey }, in display order
local LINKS = {
	{ "OPTIONS_DISCORD", "DISCORD" },
	{ "OPTIONS_CURSEFORGE", "CURSEFORGE" },
	{ "OPTIONS_WAGO", "WAGO" },
	{ "OPTIONS_GITHUB", "GITHUB" },
}

local LEVEL_UP_PARAGRAPHS = {
	"OPTIONS_LEVEL_UP_INTRO",
	"OPTIONS_LEVEL_UP_WAYS",
	"OPTIONS_LEVEL_UP_FEEDBACK",
	"OPTIONS_LEVEL_UP_FRIEND",
	"OPTIONS_LEVEL_UP_CURSEFORGE",
	"OPTIONS_LEVEL_UP_GITHUB",
	"OPTIONS_LEVEL_UP_THANKS",
}

--------------------------------------------------------------------------------
-- Feedback & Support Panel
--------------------------------------------------------------------------------

-- The group's name is the page title; the tree lists it by its registered name.
function ns.BuildFeedbackSupportOptions()
	local args = {}
	local order = 1

	for index, key in ipairs(LEVEL_UP_PARAGRAPHS) do
		if index > 1 then
			args["spaceLevelUp" .. index] = ns.OptionsSpacer(order)
			order = order + 1
		end
		args["descLevelUp" .. index] = ns.OptionsDesc(L[key], order)
		order = order + 1
	end

	args.spaceLinks0 = ns.OptionsSpacer(50)
	args.headerLinks = ns.OptionsHeader(L["OPTIONS_FEEDBACK_LINKS_HEADER"], 51)

	order = 52
	for index, entry in ipairs(LINKS) do
		local captionKey, linkKey = entry[1], entry[2]
		args["spaceLink" .. index] = ns.OptionsSpacer(order)
		args["labelLink" .. index] =
			ns.OptionsRowLabel(GetColor("TITLE") .. L[captionKey] .. "|r", order + 1, LINK_LABEL_WIDTH)
		args["link" .. index] = {
			type = "input",
			name = "",
			width = LINK_URL_WIDTH,
			order = order + 2,
			get = function()
				return ns.LINKS[linkKey]
			end,
			set = function() end,
		}
		order = order + 3
	end

	args.spaceCopyLink = ns.OptionsSpacer(order)
	args.descCopyLink = ns.OptionsDesc(GetColor("HELP") .. L["OPTIONS_COPY_LINK"] .. "|r", order + 1)

	args.spaceVersion = { type = "description", name = " ", width = "full", order = 998 }
	args.versionLine = ns.OptionsDesc(GetColor("INFO") .. string.format(L["OPTIONS_VERSION"], ns.Version) .. "|r", 999)

	return {
		type = "group",
		name = L["OPTIONS_LEVEL_UP_TITLE"],
		args = args,
	}
end
