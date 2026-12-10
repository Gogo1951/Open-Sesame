local _, ns = ...

--------------------------------------------------------------------------------
-- Loot API
--------------------------------------------------------------------------------

local GetCVarBool = C_CVar.GetCVarBool

local function IsAutoLootEnabled()
	return GetCVarBool("autoLootDefault")
end

--[[
    Loot method comes back as a NUMBER on all three target clients: the
    string-returning GetLootMethod global is gone from every one of them.
    Enum.LootMethod is not guaranteed to exist on Era and TBC, so the master-loot
    value is written out as the literal the API actually returns, which is also
    Enum.LootMethod.Masterlooter's value on Forever. Diagnostics' Loot Method
    report prints the live return values and their types, which is what proves
    this mapping rather than an existence check.
]]
local LOOT_METHOD_MASTER = 2

local function IsPlayerMasterLooter()
	local method, masterLooterPartyID = C_PartyInfo.GetLootMethod()
	return method == LOOT_METHOD_MASTER and masterLooterPartyID == 0
end

--------------------------------------------------------------------------------
-- Loot Slot Type
--------------------------------------------------------------------------------

--[[
    Money and currency slots take no bag space, so they must never count against
    the free-slot budget.
]]
local function IsItemLootSlot(slot)
	return GetLootSlotType(slot) == ns.LOOT_SLOT_TYPE_ITEM
end

--------------------------------------------------------------------------------
-- Loot Window
--------------------------------------------------------------------------------

--[[
    "The loot window" is whichever one is in use: the game's, or ElvUI's or
    Tukui's. Those two create their window only while their loot module is on,
    so whichever exists is the loot window. They build it at login, after this
    add-on loads, so it is looked up at loot time, never cached.
]]
local function GetLootWindow()
	for _, frameName in ipairs(ns.LOOT_WINDOW_REPLACEMENTS) do
		local frame = _G[frameName]
		if frame then
			return frame
		end
	end
	return LootFrame
end

--------------------------------------------------------------------------------
-- Loot Window Suppression
--------------------------------------------------------------------------------

--[[
    True only when the most recent Speedy Loot pass took everything with bag space
    to spare, so nothing was left in the loot window and nothing it asked for can
    still bounce off full bags. The loot window hooks below and at the bottom of
    this file re-hide the window the instant the default UI re-shows it on
    LOOT_OPENED. That re-show is what makes the window flash for ~0.5s: a plain
    LootFrame:Hide() on LOOT_READY is a no-op because the frame is not shown yet,
    and the default UI then shows it, with nothing re-hiding it until
    LOOT_CLOSED. Using OnShow (rather than a LOOT_OPENED handler) makes
    suppression robust to event-handler ordering — it hides after whatever
    showed the frame.

    Reset to false on LOOT_CLOSED via ns.ResetSpeedyLootWindow (called from
    Core's EventHandlers:LOOT_CLOSED) so a throttled LOOT_READY can't carry one
    corpse's "fully looted" verdict onto the next corpse's unlooted window.
]]
local suppressLootWindow = false

--[[
    Re-hide the loot window the instant it is shown, but only when the last pass
    took everything. This is what actually kills the flash — see the
    suppressLootWindow comment above.
]]
local function HideFromOnShow(frame)
	if suppressLootWindow then
		frame:Hide()
	end
end

-- ElvUI and Tukui build their windows at login, after this add-on loads. Once per frame: a HookScript stacks.
local hookedReplacements = {}

local function HookReplacementLootWindows()
	for _, frameName in ipairs(ns.LOOT_WINDOW_REPLACEMENTS) do
		local frame = _G[frameName]
		if frame and not hookedReplacements[frameName] then
			hookedReplacements[frameName] = true
			frame:HookScript("OnShow", HideFromOnShow)
		end
	end
end

--------------------------------------------------------------------------------
-- Speedy Loot
--------------------------------------------------------------------------------

--[[
    The LOOT_READY response, invoked from Core's central dispatcher
    (EventHandlers:LOOT_READY) so a single registration owns the event. Core
    stamps world-loot state and plays the Pick Pocket sound first, because this
    empties the slots both of them read.
]]
function ns.HandleSpeedyLoot()
	HookReplacementLootWindows()

	if not ns.isSpeedyLoot then
		return
	end

	local autoLoot = IsAutoLootEnabled()
	local modified = IsModifiedClick("AUTOLOOTTOGGLE")
	local shouldAutoLoot = (autoLoot ~= modified)

	if not shouldAutoLoot then
		return
	end

	local now = GetTime()
	if (now - ns.state.lastLootAt) < ns.LOOT_DELAY then
		return
	end

	local numItems = GetNumLootItems()
	if numItems < 1 then
		return
	end

	--[[
        Stand down entirely when we are the master looter. Master loot is a
        managed flow: at-or-above-threshold items are assigned through the ML
        window and sub-threshold items are handed out by the group method, so
        there is nothing here for Speedy Loot to take. Calling LootSlot on a
        threshold item also pops MasterLooterFrame_Show with no
        selectedLootButton, which crashes on a nil colorInfo on some clients.
    ]]
	if IsPlayerMasterLooter() then
		return
	end

	--[[
        Only general-purpose bag space counts, by design: profession bags
        and quivers are intentionally ignored. Money/currency take no bag
        space and are looted regardless, so they never count against this.
    ]]
	local freeSlots = ns.GetFreeSlots()

	--[[
        General bags are full and real items are waiting: loot nothing and
        leave the loot window visible so items can be taken manually. Hiding
        it here would strand the loot.
    ]]
	if freeSlots <= 0 then
		for slot = 1, numItems do
			if IsItemLootSlot(slot) then
				return
			end
		end
	end

	--[[
        Set whenever the window has to stay up: an item skipped because bags
        filled up partway through this loop, or a Bind on Pickup item, whose bind question
        the client only asks while the loot session is open, so hiding the
        window would cancel it and leave the item behind. Drives both re-showing
        the window and the suppressLootWindow flag below: the window is only
        suppressed when this pass took everything, so anything left behind stays
        reachable.
    ]]
	local leftBehind = false
	local tookItem = false

	for slot = numItems, 1, -1 do
		-- A locked slot is still being rolled for, or isn't the player's to take yet; its roll window handles it.
		local locked = select(6, GetLootSlotInfo(slot))
		if not locked then
			if not IsItemLootSlot(slot) then
				-- Money/currency: no bag cost, always loot.
				LootSlot(slot)
			elseif freeSlots > 0 then
				local link = GetLootSlotLink(slot)
				--[[
                    An item on the Ignore List is looted like anything else: the
                    list only keeps a container sealed in the bags. Leaving it in
                    the window would lose it for good on loot that can't be
                    reopened, such as a fishing catch.
                ]]
				LootSlot(slot)
				freeSlots = freeSlots - 1
				tookItem = true
				if link then
					-- A nil bind type is an uncached item, which may be Bind on Pickup too.
					local bindType = select(14, C_Item.GetItemInfo(link))
					if bindType == nil or bindType == ns.BIND_ON_PICKUP then
						leftBehind = true
					end
				end
			else
				--[[
                Item slot we can't take: bags filled up earlier in this
                loop. Flag it so the loot window is re-shown below.
            ]]
				leftBehind = true
			end
		end
	end

	--[[
        Hiding the loot window closes the loot (the default UI calls CloseLoot
        from its OnHide), and the hide lands before the server has answered a
        single LootSlot. The free-slot count is only a guess until then: items
        from the previous corpse can still be arriving. So once this pass leaves
        fewer than MIN_FREE_SLOTS free, the line Auto-Opening pauses at, the window
        stays up. It closes itself when the last item is taken, and a pickup that
        bounces off full bags stays in it instead of on a corpse the player can no
        longer see.
    ]]
	local bagsTight = tookItem and freeSlots < ns.MIN_FREE_SLOTS

	--[[
        Suppress the window only when this pass took everything with room to
        spare. Otherwise the OnShow hook stays a no-op and the natural LOOT_OPENED
        show goes through; when something was left behind, the explicit Show
        below (belt-and-suspenders with that show) reveals the stranded loot.
    ]]
	suppressLootWindow = not leftBehind and not bagsTight

	local lootWindow = GetLootWindow()
	if leftBehind and lootWindow then
		lootWindow:Show()
	end

	ns.state.lastLootAt = now
end

--------------------------------------------------------------------------------
-- Loot Window Hooks
--------------------------------------------------------------------------------

-- Reset on LOOT_CLOSED (from Core's dispatcher); see the suppressLootWindow comment above for why.
function ns.ResetSpeedyLootWindow()
	suppressLootWindow = false
end

--[[
    WoW Forever runs the Retail LootFrameMixin. GogoLoot found that a hide from
    OnShow there lands mid-Open and strands an empty "Items" window that won't
    close, so on that client the hide waits for Open to return and goes through
    Close and HideUIPanel instead. Open is a mixin method on the frame table, so
    rawget finds it only there. Hooked once at load; LootFrame exists by then
    (FrameXML loads before add-ons).
]]
if LootFrame then
	if type(rawget(LootFrame, "Open")) == "function" then
		hooksecurefunc(LootFrame, "Open", function(self)
			if suppressLootWindow then
				self:Close()
				self:StopAllAnimations()
				HideUIPanel(self)
			end
		end)
	else
		LootFrame:HookScript("OnShow", HideFromOnShow)
	end
end
