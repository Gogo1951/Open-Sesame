local L = LibStub("AceLocale-3.0"):NewLocale("Open-Sesame", "zhTW")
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

L["TAB_AUTO_OPENING"] = "自動開啟"
L["TAB_NOTIFICATIONS"] = "通知"
L["TAB_LOCKBOXES"] = "鎖箱"
L["TAB_IGNORE_LIST"] = "忽略清單"

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

-- System
L["AUTO_LOOT_ENABLED"] = "自動拾取已啟用。Open Sesame 需要它才能運作。"
L["CHAT_OPTIONS_IN_COMBAT"] = "基於安全考量，戰鬥中無法開啟選項介面。"
L["CHAT_LOADED"] =
	"版本 %s。設定（包含關閉此訊息的選項）位於 選項 > 插件 > Open Sesame。喜歡這個插件嗎？告訴朋友，在 CurseForge 上收藏它，或在 GitHub 上為它加星。(="
L["CHAT_END_OF_SUPPORT"] =
	"停止支援：本插件現已成為 GogoLoot 的一部分，這是它的最後一個版本。安裝 GogoLoot 即可繼續獲得更新，之後你就可以移除 Open Sesame 了。"

-- Auto-Opening
L["PAUSED_BAG_SLOTS"] = "自動開啟已暫停，直到你有至少 %d 個空背包格。"
L["RESUMED"] = "自動開啟已恢復。"
L["ITEM_WILL_AUTO_OPEN"] = "%s 解鎖後將自動開啟。"
L["ITEM_IGNORED"] = "%s 在你的忽略清單中，自動開啟不會碰它。"

--------------------------------------------------------------------------------
-- Handover
--------------------------------------------------------------------------------

L["HANDOVER_TAKEN_OVER"] =
	"{old} 現已成為 {new} 的一部分。你的所有設定都已轉移過去，{old} 已被停用。"
L["HANDOVER_DISABLED_AGAIN"] = "{old} 現已成為 {new} 的一部分，因此已再次停用。"
L["HANDOVER_RELOAD"] = "現在重新載入以完成嗎？"
L["HANDOVER_RELOAD_NOW"] = "立即重新載入"
L["HANDOVER_LATER"] = "稍後"
L["HANDOVER_INSTALL"] = "{old} 現已成為 {new} 的一部分。安裝 {new} 即可繼續獲得更新。"
L["HANDOVER_COPY_HINT"] = "按下 {keys} 複製連結。"
L["HANDOVER_OKAY"] = "確定"

--------------------------------------------------------------------------------
-- Features
--------------------------------------------------------------------------------

L["AUTO_OPENING"] = "自動開啟"
L["AUTO_OPENING_DESCRIPTION"] = "當你有至少 %d 個空背包格時，自動開啟蚌殼和未上鎖的容器。"
L["SPEEDY_LOOT"] = "快速拾取"
L["SPEEDY_LOOT_DESCRIPTION"] = "隱藏拾取視窗，讓拾取幾乎瞬間完成。"
L["NOTIFICATIONS_DESCRIPTION"] =
	"快速拾取會隱藏拾取視窗，因此這些音效會告訴你剛剛撿到了什麼。"
L["LOCKBOXES_DESCRIPTION"] =
	"上鎖的容器需要盜賊的開鎖技能才能打開。這些選項會顯示每個鎖箱的需求，並在有鎖箱等待時提醒你。"
L["LOOT_SOUNDS"] = "拾取音效"
L["LOOT_SOUNDS_DESCRIPTION"] = "拾取達到你所選品質或更高品質的物品時播放音效。"
L["FEATURE_PICK_POCKET_SOUND"] = "偷竊音效"
L["FEATURE_LOCKBOX_TOOLTIPS"] = "鎖箱提示資訊"
L["FEATURE_LOCKBOX_NOTIFICATIONS"] = "鎖箱通知"

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

L["MENU_ON"] = "開啟"
L["MENU_OFF"] = "關閉"
L["MENU_PAUSED"] = "已暫停"
L["MENU_TOGGLE"] = "切換"
L["MENU_MORE"] = "還有 %d 件"
L["MENU_MORE_FEATURES"] = "更多功能"
L["MENU_FEATURE_COUNT_ON"] = "%d 項開啟"
L["MENU_FEATURE_COUNT_OFF"] = "%d 項關閉"
L["MENU_AUTO_OPENING_WAITING"] = "正在等待 %d 個空背包格。"
L["MENU_OPTIONS"] = "Open Sesame 選項"
L["TOOLTIP_LOCKED_ITEMS"] = "上鎖的物品"

--------------------------------------------------------------------------------
-- Tooltip
--------------------------------------------------------------------------------

L["TOOLTIP_REQUIRES_LOCKPICKING_LABEL"] = "需要開鎖"
L["TOOLTIP_YOUR_LOCKPICKING_LABEL"] = "你的開鎖"

--------------------------------------------------------------------------------
-- Options
--------------------------------------------------------------------------------

-- General Panel
L["OPTIONS_DESCRIPTION"] =
	"自動開啟背包中的蚌殼、容器和已解鎖的鎖箱，無需點擊。快速拾取會隱藏拾取視窗，讓自動拾取更快。快速、高效的拾取。"
L["OPTIONS_ENABLE_WELCOME"] = "啟用歡迎訊息"
L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"] = "每次登入時在聊天視窗中顯示版本和簡短的歡迎語。"
L["OPTIONS_ENABLE_MINIMAP"] = "啟用小地圖按鈕"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] = "在小地圖上顯示 Open Sesame 按鈕。"
L["OPTIONS_FEATURES_HEADER"] = "功能"

-- Example Lines
L["SAMPLE_EXAMPLE"] = "範例"

-- Commands
L["OPTIONS_COMMANDS_HEADER"] = "/指令"
L["OPTIONS_COMMAND"] = "/os"
L["OPTIONS_COMMAND_DESCRIPTION"] = "開啟此插件的選項介面。"

-- Auto-Opening
L["OPTIONS_ENABLE_AUTO_OPENING"] = "啟用自動開啟"
L["OPTIONS_ENABLE_AUTO_OPENING_DESCRIPTION"] = "開啟或關閉蚌殼和未上鎖容器的自動開啟。"
L["OPTIONS_AUTO_OPENING_WHERE"] = "地點"
L["OPTIONS_AUTO_OPENING_WHERE_DESCRIPTION"] = "選擇容器在任何地點都開啟，還是僅在副本之外開啟。"
L["OPTIONS_ANYWHERE"] = "任何地點"
L["OPTIONS_OUTSIDE_INSTANCES"] = "副本之外"
L["OPTIONS_AUTO_OPENING_GROUP"] = "隊伍"
L["OPTIONS_AUTO_OPENING_GROUP_DESCRIPTION"] =
	"選擇在隊伍中時也開啟容器，還是僅在單人遊戲時開啟。"
L["OPTIONS_SOLO_OR_GROUPED"] = "單人或組隊"
L["OPTIONS_SOLO_ONLY"] = "僅單人"

-- Speedy Loot
L["OPTIONS_ENABLE_SPEEDY_LOOT"] = "啟用快速拾取"
L["OPTIONS_ENABLE_SPEEDY_LOOT_DESCRIPTION"] =
	"一次拾取所有物品並隱藏拾取視窗，只有放不下的物品才會讓視窗保持開啟。"

-- Lockboxes
L["OPTIONS_ENABLE_LOCKBOX_TOOLTIPS"] = "啟用鎖箱提示資訊"
L["OPTIONS_ENABLE_LOCKBOX_TOOLTIPS_DESCRIPTION"] = "在每個鎖箱的滑鼠提示中加入它所需的開鎖技能。"
L["OPTIONS_LOCKBOX_TOOLTIPS_SCOPE_DESCRIPTION"] =
	"選擇鎖箱提示資訊僅對盜賊顯示，還是對所有角色顯示。"
L["OPTIONS_ENABLE_LOCKBOX_NOTIFICATIONS"] = "啟用鎖箱通知"
L["OPTIONS_ENABLE_LOCKBOX_NOTIFICATIONS_DESCRIPTION"] =
	"當你拾取一個解鎖後就會開啟的鎖箱時，在聊天視窗中提醒你。"
L["OPTIONS_LOCKBOX_NOTIFICATIONS_SCOPE_DESCRIPTION"] =
	"選擇鎖箱通知僅對盜賊顯示，還是對所有角色顯示。"
L["OPTIONS_SHOW_FOR"] = "顯示對象"
L["OPTIONS_FOR_ROGUES"] = "僅盜賊"
L["OPTIONS_FOR_ALL_CHARACTERS"] = "所有角色"

-- Loot Sound
L["OPTIONS_ENABLE_LOOT_SOUNDS"] = "啟用拾取音效"
L["OPTIONS_ENABLE_LOOT_SOUNDS_DESCRIPTION"] =
	"從屍體或寶箱中拾取達到最低品質或更高品質的物品時播放提示音。"
L["OPTIONS_LOOT_SOUND_QUALITY_DESCRIPTION"] = "播放拾取音效的最低物品品質。"
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "立即播放此音效，無論該音效是否已開啟。"
L["OPTIONS_ENABLE_PICK_POCKET_SOUND"] = "啟用偷竊音效"
L["OPTIONS_ENABLE_PICK_POCKET_SOUND_DESCRIPTION"] = "偷竊真正偷到東西時播放背包音效。"
L["OPTIONS_MINIMUM_QUALITY"] = "最低品質"

-- Ignore List
L["OPTIONS_IGNORE_LIST_DESCRIPTION"] =
	"自動開啟永遠不會打開此清單中的物品，它們會保持未開封。該清單由你的所有角色共用。"
L["OPTIONS_ENABLE_IGNORE_LIST_NOTIFICATIONS"] = "啟用忽略清單通知"
L["OPTIONS_ENABLE_IGNORE_LIST_NOTIFICATIONS_DESCRIPTION"] =
	"當 Open Sesame 因物品在你的忽略清單中而不處理它時，在聊天視窗中提醒你。"
L["OPTIONS_IGNORE_LIST_ADD"] = "新增物品"
L["OPTIONS_IGNORE_LIST_ADD_HINT"] = "把物品拖到這裡，或貼上物品連結或物品 ID。"
L["OPTIONS_IGNORE_LIST_REMOVE"] = "從忽略清單中移除此物品。"
L["OPTIONS_ITEM_LOADING"] = "正在載入物品 %d..."
L["OPTIONS_IGNORE_LIST_RESTORE"] = "恢復預設"
L["OPTIONS_IGNORE_LIST_RESTORE_DESCRIPTION"] =
	"用預設清單取代你的忽略清單，並移除你新增的所有物品。"
L["OPTIONS_IGNORE_LIST_RESTORE_CONFIRM"] = "要恢復預設忽略清單嗎？你新增的物品將被移除。"
L["OPTIONS_IGNORE_REASON_RAID"] =
	"由團隊首領掉落。未開啟的容器仍可交易或出售，通常比裡面的東西更值錢。"
L["OPTIONS_IGNORE_REASON_QUEST"] =
	"可能包含唯一的任務物品。如果你已經有一個，開啟時可能會出錯。"
L["OPTIONS_IGNORE_REASON_UNIQUE"] = "可能包含唯一物品。如果你已經有一個，開啟時可能會出錯。"
L["OPTIONS_IGNORE_REASON_RECIPE"] = "可能包含拾取後綁定的配方。未開啟的容器仍可交易或出售。"
L["OPTIONS_IGNORE_REASON_GEAR"] =
	"可能包含拾取後綁定的武器或護甲。未開啟的容器仍可交易或出售。"
L["OPTIONS_IGNORE_REASON_HOLIDAY"] =
	"可能包含拾取後綁定的節日物品。未開啟的容器仍可交易或出售。"
L["OPTIONS_IGNORE_REASON_ITEM"] = "可能包含拾取後綁定的物品。未開啟的容器仍可交易或出售。"

-- Feedback & Support
L["OPTIONS_LEVEL_UP_TITLE"] = "幫助 Open Sesame 升級"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"這個插件由熱愛這款遊戲的玩家打造，我們希望讓每個人都能盡情享受遊戲。我們永遠不會請求捐款。真正的成就感來自知道我們的成果讓你的遊戲體驗更好一點。如果真是如此，我們很樂意聽你分享！"
L["OPTIONS_LEVEL_UP_WAYS"] = "以下是幾種幫助我們接觸更多玩家的方式。"
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• 分享回饋：發現錯誤或有新點子？在 Discord 上告訴我們。你的回饋能幫助我們改進插件，也隨時歡迎提交拉取請求。"
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• 告訴朋友：認識可能會喜歡這個插件的人嗎？告訴他們吧。口碑能幫助更多玩家發現優秀的插件。"
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	'• 在 CurseForge 上收藏：開啟下方的 CurseForge 連結，登入後點擊 "Download" 按鈕下方的星號。收藏能幫助更多玩家發現這個插件。'
L["OPTIONS_LEVEL_UP_GITHUB"] =
	'• 在 GitHub 上加星：開啟下方的 GitHub 連結，登入後點擊右上角的 "Star"。星號能幫助專案取得更多免費開發者工具的資格。'
L["OPTIONS_LEVEL_UP_THANKS"] = "感謝選擇 Open Sesame！"

L["OPTIONS_FEEDBACK"] = "意見回饋與支援"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "意見回饋與支援連結"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "要複製連結，請點擊其文字框，然後按 Ctrl+A 和 Ctrl+C。"
L["OPTIONS_VERSION"] = "版本 %s"
