local L = LibStub("AceLocale-3.0"):NewLocale("Open-Sesame", "enUS", true)
if not L then
	return
end

--------------------------------------------------------------------------------
-- General
--------------------------------------------------------------------------------

L["ADDON_TITLE"] = "Open Sesame"
L["ADDON_SHORT_NAME"] = "Open Sesame"

--------------------------------------------------------------------------------
-- Panel Tabs
--------------------------------------------------------------------------------

L["TAB_AUTO_OPENING"] = "Auto-Opening"
L["TAB_NOTIFICATIONS"] = "Notifications"
L["TAB_LOCKBOXES"] = "Lockboxes"
L["TAB_IGNORE_LIST"] = "Ignore List"

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

-- System
L["AUTO_LOOT_ENABLED"] = "Auto Loot has been enabled. Open Sesame requires it to function."
L["CHAT_OPTIONS_IN_COMBAT"] = "As a safety precaution, the Options Interface cannot be opened during combat."
L["CHAT_LOADED"] =
	"Version %s. Settings (including the option to disable this message) are under Options > AddOns > Open Sesame. Enjoying this add-on? Tell a friend, Favorite it on CurseForge, or Star it on GitHub. (="
L["CHAT_END_OF_SUPPORT"] =
	"End of Support: this add-on is now part of GogoLoot, and this is its final release. Install GogoLoot to keep getting updates, and then you can remove Open Sesame."

-- Auto-Opening
L["PAUSED_BAG_SLOTS"] = "Auto-Opening is paused until you have at least %d empty bag slots."
L["RESUMED"] = "Auto-Opening has resumed."
L["ITEM_WILL_AUTO_OPEN"] = "%s will open automatically once it is unlocked."
L["ITEM_IGNORED"] = "%s is on your Ignore List, so Auto-Opening will leave it alone."

--------------------------------------------------------------------------------
-- Handover
--------------------------------------------------------------------------------

L["HANDOVER_TAKEN_OVER"] = "{old} is now a part of {new}. All your settings migrated over, and {old} has been disabled."
L["HANDOVER_DISABLED_AGAIN"] = "{old} is now a part of {new}, so it has been disabled again."
L["HANDOVER_RELOAD"] = "Reload now to finish?"
L["HANDOVER_RELOAD_NOW"] = "Reload Now"
L["HANDOVER_LATER"] = "Later"
L["HANDOVER_INSTALL"] = "{old} is now a part of {new}. Install {new} to keep getting updates."
L["HANDOVER_COPY_HINT"] = "Press {keys} to copy the link."
L["HANDOVER_OKAY"] = "Okay"

--------------------------------------------------------------------------------
-- Features
--------------------------------------------------------------------------------

L["AUTO_OPENING"] = "Auto-Opening"
L["AUTO_OPENING_DESCRIPTION"] =
	"Automatically opens clams and unlocked containers when you have at least %d empty bag slots."
L["SPEEDY_LOOT"] = "Speedy Loot"
L["SPEEDY_LOOT_DESCRIPTION"] = "Hides the loot window for near-instant looting."
L["NOTIFICATIONS_DESCRIPTION"] = "Speedy Loot hides the loot window, so these sounds tell you what you just picked up."
L["LOCKBOXES_DESCRIPTION"] =
	"Locked containers need a Rogue's Lockpicking skill before they will open. These options show what each lockbox requires, and tell you when one is waiting."
L["LOOT_SOUNDS"] = "Loot Sound"
L["LOOT_SOUNDS_DESCRIPTION"] = "Plays a sound when you loot an item at or above the quality you choose."
L["FEATURE_PICK_POCKET_SOUND"] = "Pick Pocket Sound"
L["FEATURE_LOCKBOX_TOOLTIPS"] = "Lockbox Tooltips"
L["FEATURE_LOCKBOX_NOTIFICATIONS"] = "Lockbox Notifications"

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

L["MENU_ON"] = "On"
L["MENU_OFF"] = "Off"
L["MENU_PAUSED"] = "Paused"
L["MENU_TOGGLE"] = "Toggle"
L["MENU_MORE"] = "%d more"
L["MENU_MORE_FEATURES"] = "More Features"
L["MENU_FEATURE_COUNT_ON"] = "%d On"
L["MENU_FEATURE_COUNT_OFF"] = "%d Off"
L["MENU_AUTO_OPENING_WAITING"] = "Waiting for %d empty bag slots."
L["MENU_OPTIONS"] = "Open Sesame Options"
L["TOOLTIP_LOCKED_ITEMS"] = "Locked Items"

--------------------------------------------------------------------------------
-- Tooltip
--------------------------------------------------------------------------------

L["TOOLTIP_REQUIRES_LOCKPICKING_LABEL"] = "Requires Lockpicking"
L["TOOLTIP_YOUR_LOCKPICKING_LABEL"] = "Your Lockpicking"

--------------------------------------------------------------------------------
-- Options
--------------------------------------------------------------------------------

-- General Panel
L["OPTIONS_DESCRIPTION"] =
	"Automatically open clams, containers, and unlocked lockboxes in your bags, no clicking required. Speedy Loot hides the loot window for faster auto loot. Fast, efficient looting."
L["OPTIONS_ENABLE_WELCOME"] = "Enable Welcome Message"
L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"] = "Prints the version and a short welcome in chat each time you log in."
L["OPTIONS_ENABLE_MINIMAP"] = "Enable Mini-map Button"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] = "Shows the Open Sesame button on the mini-map."
L["OPTIONS_FEATURES_HEADER"] = "Features"

-- Example Lines
L["SAMPLE_EXAMPLE"] = "Example"

-- Commands
L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/os"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Opens the Options Interface for this add-on."

-- Auto-Opening
L["OPTIONS_ENABLE_AUTO_OPENING"] = "Enable Auto-Opening"
L["OPTIONS_ENABLE_AUTO_OPENING_DESCRIPTION"] = "Turns automatic opening of clams and unlocked containers on or off."
L["OPTIONS_AUTO_OPENING_WHERE"] = "Where"
L["OPTIONS_AUTO_OPENING_WHERE_DESCRIPTION"] = "Choose whether containers open anywhere, or only outside instances."
L["OPTIONS_ANYWHERE"] = "Anywhere"
L["OPTIONS_OUTSIDE_INSTANCES"] = "Outside Instances"
L["OPTIONS_AUTO_OPENING_GROUP"] = "Group"
L["OPTIONS_AUTO_OPENING_GROUP_DESCRIPTION"] =
	"Choose whether containers open while you are in a group, or only while you play solo."
L["OPTIONS_SOLO_OR_GROUPED"] = "Solo or Grouped"
L["OPTIONS_SOLO_ONLY"] = "Solo Only"

-- Speedy Loot
L["OPTIONS_ENABLE_SPEEDY_LOOT"] = "Enable Speedy Loot"
L["OPTIONS_ENABLE_SPEEDY_LOOT_DESCRIPTION"] =
	"Loots everything at once and hides the loot window, which stays open only for items that do not fit."

-- Lockboxes
L["OPTIONS_ENABLE_LOCKBOX_TOOLTIPS"] = "Enable Lockbox Tooltips"
L["OPTIONS_ENABLE_LOCKBOX_TOOLTIPS_DESCRIPTION"] = "Adds each lockbox's required Lockpicking skill to its tooltip."
L["OPTIONS_LOCKBOX_TOOLTIPS_SCOPE_DESCRIPTION"] =
	"Choose whether lockbox tooltips appear only for Rogues or for all characters."
L["OPTIONS_ENABLE_LOCKBOX_NOTIFICATIONS"] = "Enable Lockbox Notifications"
L["OPTIONS_ENABLE_LOCKBOX_NOTIFICATIONS_DESCRIPTION"] =
	"Tells you in chat when you loot a lockbox that will open once it is unlocked."
L["OPTIONS_LOCKBOX_NOTIFICATIONS_SCOPE_DESCRIPTION"] =
	"Choose whether lockbox notifications appear only for Rogues or for all characters."
L["OPTIONS_SHOW_FOR"] = "Show for"
L["OPTIONS_FOR_ROGUES"] = "For Rogues"
L["OPTIONS_FOR_ALL_CHARACTERS"] = "For All Characters"

-- Loot Sound
L["OPTIONS_ENABLE_LOOT_SOUNDS"] = "Enable Loot Sound"
L["OPTIONS_ENABLE_LOOT_SOUNDS_DESCRIPTION"] =
	"Plays a chime when you loot an item at or above the Minimum Quality from a corpse or chest."
L["OPTIONS_LOOT_SOUND_QUALITY_DESCRIPTION"] = "The lowest item quality that plays the loot sound."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Play this sound now, whether or not the sound is turned on."
L["OPTIONS_ENABLE_PICK_POCKET_SOUND"] = "Enable Pick Pocket Sound"
L["OPTIONS_ENABLE_PICK_POCKET_SOUND_DESCRIPTION"] = "Plays a bag sound when Pick Pocket actually takes something."
L["OPTIONS_MINIMUM_QUALITY"] = "Minimum Quality"

-- Ignore List
L["OPTIONS_IGNORE_LIST_DESCRIPTION"] =
	"Auto-Opening never opens the items on this list, so they stay sealed. The list is shared by all of your characters."
L["OPTIONS_ENABLE_IGNORE_LIST_NOTIFICATIONS"] = "Enable Ignore List Notifications"
L["OPTIONS_ENABLE_IGNORE_LIST_NOTIFICATIONS_DESCRIPTION"] =
	"Tells you in chat when Open Sesame leaves an item alone because it is on your Ignore List."
L["OPTIONS_IGNORE_LIST_ADD"] = "Add Item"
L["OPTIONS_IGNORE_LIST_ADD_HINT"] = "Drag an item here, or paste an item link or item ID."
L["OPTIONS_IGNORE_LIST_REMOVE"] = "Removes this item from the Ignore List."
L["OPTIONS_ITEM_LOADING"] = "Loading item %d..."
L["OPTIONS_IGNORE_LIST_RESTORE"] = "Restore Defaults"
L["OPTIONS_IGNORE_LIST_RESTORE_DESCRIPTION"] =
	"Replaces your Ignore List with the default one, removing any items you added."
L["OPTIONS_IGNORE_LIST_RESTORE_CONFIRM"] = "Restore the default Ignore List? Items you added will be removed."
L["OPTIONS_IGNORE_REASON_RAID"] =
	"Dropped by a raid boss. An unopened container can still be traded or sold, often for more than what is inside."
L["OPTIONS_IGNORE_REASON_QUEST"] =
	"May contain a unique quest item. Opening it may fail with an error if you already have one."
L["OPTIONS_IGNORE_REASON_UNIQUE"] =
	"May contain a unique item. Opening it may fail with an error if you already have one."
L["OPTIONS_IGNORE_REASON_RECIPE"] =
	"May contain a Bind on Pickup recipe. An unopened container can still be traded or sold."
L["OPTIONS_IGNORE_REASON_GEAR"] =
	"May contain a Bind on Pickup weapon or piece of armor. An unopened container can still be traded or sold."
L["OPTIONS_IGNORE_REASON_HOLIDAY"] =
	"May contain a Bind on Pickup holiday item. An unopened container can still be traded or sold."
L["OPTIONS_IGNORE_REASON_ITEM"] =
	"May contain a Bind on Pickup item. An unopened container can still be traded or sold."

-- Feedback & Support
L["OPTIONS_LEVEL_UP_TITLE"] = "Help Open Sesame Level Up"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"This add-on was built by players who love this game and want to make it as fun as possible for everyone. We'll never ask for donations. The real satisfaction comes from knowing our work makes the game a little better for you. If it does, we'd love to hear about it!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Here are a few ways you can help us reach more players."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Share Feedback: Found a bug or have an idea? Let us know on Discord. Your feedback helps us improve the add-on, and pull requests are always welcome."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Tell a Friend: Know someone who might enjoy this add-on? Tell them about it. Word of mouth helps more players discover great add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Favorite on CurseForge: Open the CurseForge link below, sign in, and click the star beneath the Download button. Favorites help more players discover the add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Star on GitHub: Open the GitHub link below, sign in, and click Star in the top right. Stars help the project qualify for more free developer tools."
L["OPTIONS_LEVEL_UP_THANKS"] = "Thanks for choosing Open Sesame!"

L["OPTIONS_FEEDBACK"] = "Feedback & Support"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Feedback & Support Links"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "To copy a link, click its box, then press Ctrl+A and Ctrl+C."
L["OPTIONS_VERSION"] = "Version %s"
