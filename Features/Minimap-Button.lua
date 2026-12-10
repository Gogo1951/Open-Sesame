local ADDON_NAME, ns = ...

--------------------------------------------------------------------------------
-- Libraries
--------------------------------------------------------------------------------

local L = ns.L
local LDB = LibStub("LibDataBroker-1.1")
local LDBIcon = LibStub("LibDBIcon-1.0")

local brokerObj

--------------------------------------------------------------------------------
-- Icon State
--------------------------------------------------------------------------------

function ns:UpdateMinimapIcon()
	if not brokerObj then
		return
	end

	local state = not ns.isEnabled and "off" or (ns.isPaused and "paused" or "on")
	brokerObj.icon = ns.ICONS[state] or ns.ICONS.off
end

--[[
    ns.db.profile.minimap holds both the button's saved position and its `hide`
    flag, and is passed directly to LibDBIcon, which reads `hide` to show or
    hide. It is profile state under the Simple model, so the Enable Mini-map
    Button toggle and ApplyProfile (profile switch, copy or reset) call this to
    re-bind the live subtable; nothing calls LibDBIcon's Show or Hide.
]]
function ns:ApplyMinimapButton()
	if ns.db then
		LDBIcon:Refresh(ADDON_NAME, ns.db.profile.minimap)
	end
end

--------------------------------------------------------------------------------
-- Initialization
--------------------------------------------------------------------------------

function ns:InitMinimap()
	brokerObj = LDB:NewDataObject(ADDON_NAME, {
		type = "launcher",
		label = L["ADDON_TITLE"],
		icon = ns.ICONS["on"],
		-- All three are the kit's: a rest or Left-Click opens the menu, and no other click has a job.
		OnEnter = function(buttonFrame)
			ns.MinimapMenu:Show(buttonFrame, "hover")
		end,
		OnLeave = function() end,
		OnClick = function(buttonFrame, button)
			ns.MinimapMenu:HandleClick(buttonFrame, button)
		end,
	})

	LDBIcon:Register(ADDON_NAME, brokerObj, ns.db.profile.minimap)

	if ns.FLAVOR == "Camelot" or ns.FLAVOR == "Mainline" then
		local button = LDBIcon:GetMinimapButton(ADDON_NAME)
		if button and button.icon then
			button.icon:SetSize(20, 20)
			button.icon:ClearAllPoints()
			button.icon:SetPoint("CENTER", 1, -0.35)
			local mask = button:CreateMaskTexture()
			mask:SetTexture(130924, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE") -- Interface\CharacterFrame\TempPortraitAlphaMask
			mask:SetAllPoints(button.icon)
			button.icon:AddMaskTexture(mask)
		end
	end
end
