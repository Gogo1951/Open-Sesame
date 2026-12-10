local L = LibStub("AceLocale-3.0"):NewLocale("Open-Sesame", "koKR")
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

L["TAB_AUTO_OPENING"] = "자동 열기"
L["TAB_NOTIFICATIONS"] = "알림"
L["TAB_LOCKBOXES"] = "잠긴 상자"
L["TAB_IGNORE_LIST"] = "제외 목록"

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

-- System
L["AUTO_LOOT_ENABLED"] = "자동 획득이 활성화되었습니다. Open Sesame가 작동하려면 필요합니다."
L["CHAT_OPTIONS_IN_COMBAT"] = "안전을 위해 전투 중에는 설정 화면을 열 수 없습니다."
L["CHAT_LOADED"] =
	"버전 %s. 설정(이 메시지를 비활성화하는 옵션 포함)은 옵션 > 애드온 > Open Sesame에 있습니다. 이 애드온이 마음에 드시나요? 친구에게 알려 주시거나, CurseForge에서 즐겨찾기에 추가하거나, GitHub에서 별을 눌러 주세요. (="
L["CHAT_END_OF_SUPPORT"] =
	"지원 종료: 이 애드온은 이제 GogoLoot의 일부가 되었으며, 이번이 마지막 버전입니다. 업데이트를 계속 받으려면 GogoLoot를 설치하세요. 그 후에는 Open Sesame를 삭제해도 됩니다."

-- Auto-Opening
L["PAUSED_BAG_SLOTS"] = "가방 빈 칸이 %d칸 이상 생길 때까지 자동 열기가 일시 중지됩니다."
L["RESUMED"] = "자동 열기가 재개되었습니다."
L["ITEM_WILL_AUTO_OPEN"] = "%s은(는) 잠금이 풀리는 즉시 자동으로 열립니다."
L["ITEM_IGNORED"] = "%s은(는) 제외 목록에 있어 자동 열기가 건드리지 않습니다."

--------------------------------------------------------------------------------
-- Handover
--------------------------------------------------------------------------------

L["HANDOVER_TAKEN_OVER"] =
	"{old}은(는) 이제 {new}의 일부입니다. 모든 설정을 옮겼으며, {old}은(는) 비활성화되었습니다."
L["HANDOVER_DISABLED_AGAIN"] = "{old}은(는) 이제 {new}의 일부이므로 다시 비활성화되었습니다."
L["HANDOVER_RELOAD"] = "지금 다시 불러와 마무리할까요?"
L["HANDOVER_RELOAD_NOW"] = "지금 다시 불러오기"
L["HANDOVER_LATER"] = "나중에"
L["HANDOVER_INSTALL"] =
	"{old}은(는) 이제 {new}의 일부입니다. 업데이트를 계속 받으려면 {new}을(를) 설치하세요."
L["HANDOVER_COPY_HINT"] = "{keys}를 눌러 링크를 복사하세요."
L["HANDOVER_OKAY"] = "확인"

--------------------------------------------------------------------------------
-- Features
--------------------------------------------------------------------------------

L["AUTO_OPENING"] = "자동 열기"
L["AUTO_OPENING_DESCRIPTION"] =
	"가방 빈 칸이 %d칸 이상일 때 조개와 잠기지 않은 상자를 자동으로 엽니다."
L["SPEEDY_LOOT"] = "빠른 획득"
L["SPEEDY_LOOT_DESCRIPTION"] = "획득 창을 숨겨 거의 즉시 아이템을 획득합니다."
L["NOTIFICATIONS_DESCRIPTION"] =
	"빠른 획득이 획득 창을 숨기므로, 이 소리로 방금 무엇을 주웠는지 알 수 있습니다."
L["LOCKBOXES_DESCRIPTION"] =
	"잠긴 상자는 도적의 자물쇠 따기 숙련이 있어야 열 수 있습니다. 이 설정은 각 상자에 필요한 수치를 보여주고, 기다리는 상자가 있으면 알려줍니다."
L["LOOT_SOUNDS"] = "획득 소리"
L["LOOT_SOUNDS_DESCRIPTION"] = "선택한 품질 이상의 아이템을 획득하면 소리를 재생합니다."
L["FEATURE_PICK_POCKET_SOUND"] = "소매치기 소리"
L["FEATURE_LOCKBOX_TOOLTIPS"] = "잠긴 상자 툴팁"
L["FEATURE_LOCKBOX_NOTIFICATIONS"] = "잠긴 상자 알림"

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

L["MENU_ON"] = "켜짐"
L["MENU_OFF"] = "꺼짐"
L["MENU_PAUSED"] = "일시 중지됨"
L["MENU_TOGGLE"] = "전환"
L["MENU_MORE"] = "외 %d개"
L["MENU_MORE_FEATURES"] = "추가 기능"
L["MENU_FEATURE_COUNT_ON"] = "%d개 켜짐"
L["MENU_FEATURE_COUNT_OFF"] = "%d개 꺼짐"
L["MENU_AUTO_OPENING_WAITING"] = "가방 빈 칸 %d칸을 기다리는 중입니다."
L["MENU_OPTIONS"] = "Open Sesame 옵션"
L["TOOLTIP_LOCKED_ITEMS"] = "잠긴 아이템"

--------------------------------------------------------------------------------
-- Tooltip
--------------------------------------------------------------------------------

L["TOOLTIP_REQUIRES_LOCKPICKING_LABEL"] = "필요 자물쇠 따기"
L["TOOLTIP_YOUR_LOCKPICKING_LABEL"] = "내 자물쇠 따기"

--------------------------------------------------------------------------------
-- Options
--------------------------------------------------------------------------------

-- General Panel
L["OPTIONS_DESCRIPTION"] =
	"가방 속 조개, 상자, 자물쇠를 딴 잠긴 상자를 클릭 없이 자동으로 엽니다. 빠른 획득이 획득 창을 숨겨 자동 획득을 더 빠르게 합니다. 빠르고 효율적인 획득."
L["OPTIONS_ENABLE_WELCOME"] = "시작 메시지 사용"
L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"] =
	"접속할 때마다 대화창에 버전과 짧은 환영 인사를 표시합니다."
L["OPTIONS_ENABLE_MINIMAP"] = "미니맵 버튼 사용"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] = "미니맵에 Open Sesame 버튼을 표시합니다."
L["OPTIONS_FEATURES_HEADER"] = "기능"

-- Example Lines
L["SAMPLE_EXAMPLE"] = "예시"

-- Commands
L["OPTIONS_COMMANDS_HEADER"] = "/명령어"
L["OPTIONS_COMMAND"] = "/os"
L["OPTIONS_COMMAND_DESCRIPTION"] = "이 애드온의 설정 화면을 엽니다."

-- Auto-Opening
L["OPTIONS_ENABLE_AUTO_OPENING"] = "자동 열기 사용"
L["OPTIONS_ENABLE_AUTO_OPENING_DESCRIPTION"] =
	"조개와 잠기지 않은 상자를 자동으로 여는 기능을 켜거나 끕니다."
L["OPTIONS_AUTO_OPENING_WHERE"] = "장소"
L["OPTIONS_AUTO_OPENING_WHERE_DESCRIPTION"] =
	"상자를 모든 장소에서 열지, 인스턴스 밖에서만 열지 선택합니다."
L["OPTIONS_ANYWHERE"] = "모든 장소"
L["OPTIONS_OUTSIDE_INSTANCES"] = "인스턴스 밖에서만"
L["OPTIONS_AUTO_OPENING_GROUP"] = "파티"
L["OPTIONS_AUTO_OPENING_GROUP_DESCRIPTION"] =
	"파티 중에도 상자를 열지, 혼자 플레이할 때만 열지 선택합니다."
L["OPTIONS_SOLO_OR_GROUPED"] = "솔로 또는 파티"
L["OPTIONS_SOLO_ONLY"] = "솔로일 때만"

-- Speedy Loot
L["OPTIONS_ENABLE_SPEEDY_LOOT"] = "빠른 획득 사용"
L["OPTIONS_ENABLE_SPEEDY_LOOT_DESCRIPTION"] =
	"모든 전리품을 한 번에 획득하고 획득 창을 숨깁니다. 가방에 들어가지 않는 아이템이 있을 때만 획득 창이 열려 있습니다."

-- Lockboxes
L["OPTIONS_ENABLE_LOCKBOX_TOOLTIPS"] = "잠긴 상자 툴팁 사용"
L["OPTIONS_ENABLE_LOCKBOX_TOOLTIPS_DESCRIPTION"] =
	"각 잠긴 상자의 툴팁에 필요한 자물쇠 따기 숙련도를 추가합니다."
L["OPTIONS_LOCKBOX_TOOLTIPS_SCOPE_DESCRIPTION"] =
	"잠긴 상자 툴팁을 도적에게만 표시할지 모든 캐릭터에게 표시할지 선택합니다."
L["OPTIONS_ENABLE_LOCKBOX_NOTIFICATIONS"] = "잠긴 상자 알림 사용"
L["OPTIONS_ENABLE_LOCKBOX_NOTIFICATIONS_DESCRIPTION"] =
	"잠금이 풀리면 열리게 될 잠긴 상자를 획득하면 대화창으로 알려줍니다."
L["OPTIONS_LOCKBOX_NOTIFICATIONS_SCOPE_DESCRIPTION"] =
	"잠긴 상자 알림을 도적에게만 표시할지 모든 캐릭터에게 표시할지 선택합니다."
L["OPTIONS_SHOW_FOR"] = "표시 대상"
L["OPTIONS_FOR_ROGUES"] = "도적만"
L["OPTIONS_FOR_ALL_CHARACTERS"] = "모든 캐릭터"

-- Loot Sound
L["OPTIONS_ENABLE_LOOT_SOUNDS"] = "획득 소리 사용"
L["OPTIONS_ENABLE_LOOT_SOUNDS_DESCRIPTION"] =
	"시체나 상자에서 최소 품질 이상의 아이템을 획득하면 알림음을 재생합니다."
L["OPTIONS_LOOT_SOUND_QUALITY_DESCRIPTION"] = "획득 소리를 재생하는 가장 낮은 아이템 품질입니다."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "소리 사용 여부와 관계없이 지금 이 소리를 재생합니다."
L["OPTIONS_ENABLE_PICK_POCKET_SOUND"] = "소매치기 소리 사용"
L["OPTIONS_ENABLE_PICK_POCKET_SOUND_DESCRIPTION"] =
	"소매치기로 실제로 무언가를 훔쳤을 때 가방 소리를 재생합니다."
L["OPTIONS_MINIMUM_QUALITY"] = "최소 품질"

-- Ignore List
L["OPTIONS_IGNORE_LIST_DESCRIPTION"] =
	"자동 열기는 이 목록의 아이템을 절대 열지 않으므로 봉인된 채로 남습니다. 목록은 모든 캐릭터가 공유합니다."
L["OPTIONS_ENABLE_IGNORE_LIST_NOTIFICATIONS"] = "제외 목록 알림 사용"
L["OPTIONS_ENABLE_IGNORE_LIST_NOTIFICATIONS_DESCRIPTION"] =
	"아이템이 제외 목록에 있어 Open Sesame가 건드리지 않았을 때 대화창으로 알려줍니다."
L["OPTIONS_IGNORE_LIST_ADD"] = "아이템 추가"
L["OPTIONS_IGNORE_LIST_ADD_HINT"] =
	"아이템을 여기로 끌어오거나, 아이템 링크 또는 아이템 ID를 붙여넣으세요."
L["OPTIONS_IGNORE_LIST_REMOVE"] = "이 아이템을 제외 목록에서 제거합니다."
L["OPTIONS_ITEM_LOADING"] = "아이템 %d 불러오는 중..."
L["OPTIONS_IGNORE_LIST_RESTORE"] = "기본값 복원"
L["OPTIONS_IGNORE_LIST_RESTORE_DESCRIPTION"] =
	"제외 목록을 기본 목록으로 바꾸고, 직접 추가한 아이템을 제거합니다."
L["OPTIONS_IGNORE_LIST_RESTORE_CONFIRM"] =
	"기본 제외 목록을 복원할까요? 직접 추가한 아이템은 제거됩니다."
L["OPTIONS_IGNORE_REASON_RAID"] =
	"공격대 우두머리가 떨어뜨립니다. 열지 않은 상자는 여전히 거래하거나 판매할 수 있으며, 내용물보다 비싼 경우가 많습니다."
L["OPTIONS_IGNORE_REASON_QUEST"] =
	"고유 퀘스트 아이템이 들어 있을 수 있습니다. 이미 갖고 있다면 열 때 오류가 날 수 있습니다."
L["OPTIONS_IGNORE_REASON_UNIQUE"] =
	"고유 아이템이 들어 있을 수 있습니다. 이미 갖고 있다면 열 때 오류가 날 수 있습니다."
L["OPTIONS_IGNORE_REASON_RECIPE"] =
	"획득 시 귀속되는 제조법이 들어 있을 수 있습니다. 열지 않은 상자는 여전히 거래하거나 판매할 수 있습니다."
L["OPTIONS_IGNORE_REASON_GEAR"] =
	"획득 시 귀속되는 무기나 방어구가 들어 있을 수 있습니다. 열지 않은 상자는 여전히 거래하거나 판매할 수 있습니다."
L["OPTIONS_IGNORE_REASON_HOLIDAY"] =
	"획득 시 귀속되는 축제 아이템이 들어 있을 수 있습니다. 열지 않은 상자는 여전히 거래하거나 판매할 수 있습니다."
L["OPTIONS_IGNORE_REASON_ITEM"] =
	"획득 시 귀속되는 아이템이 들어 있을 수 있습니다. 열지 않은 상자는 여전히 거래하거나 판매할 수 있습니다."

-- Feedback & Support
L["OPTIONS_LEVEL_UP_TITLE"] = "Open Sesame의 레벨 업을 도와주세요"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"이 애드온은 이 게임을 사랑하고 모두가 최대한 즐겁게 플레이하기를 바라는 플레이어들이 만들었습니다. 저희는 절대 후원을 요청하지 않습니다. 저희의 작업이 여러분의 게임을 조금 더 즐겁게 만든다는 것이 진정한 보람입니다. 그렇다면 꼭 이야기를 들려주세요!"
L["OPTIONS_LEVEL_UP_WAYS"] =
	"더 많은 플레이어에게 다가갈 수 있도록 도와주실 수 있는 몇 가지 방법을 소개합니다."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• 피드백 공유: 버그를 발견했거나 아이디어가 있으신가요? Discord에서 알려 주세요. 여러분의 피드백은 애드온을 개선하는 데 도움이 되며, 풀 리퀘스트도 언제나 환영합니다."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• 친구에게 알리기: 이 애드온을 좋아할 만한 사람이 있나요? 그분께 알려 주세요. 입소문은 더 많은 플레이어가 훌륭한 애드온을 발견하는 데 도움이 됩니다."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	'• CurseForge에서 즐겨찾기: 아래 CurseForge 링크를 열고 로그인한 다음 "Download" 버튼 아래의 별을 클릭하세요. 즐겨찾기는 더 많은 플레이어가 애드온을 발견하는 데 도움이 됩니다.'
L["OPTIONS_LEVEL_UP_GITHUB"] =
	'• GitHub에서 별 주기: 아래 GitHub 링크를 열고 로그인한 다음 오른쪽 위의 "Star"를 클릭하세요. 별은 프로젝트가 더 많은 무료 개발자 도구를 이용할 자격을 얻는 데 도움이 됩니다.'
L["OPTIONS_LEVEL_UP_THANKS"] = "Open Sesame를 선택해 주셔서 감사합니다!"

L["OPTIONS_FEEDBACK"] = "피드백 및 지원"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "피드백 및 지원 링크"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "링크를 복사하려면 해당 칸을 클릭한 다음 Ctrl+A와 Ctrl+C를 누르세요."
L["OPTIONS_VERSION"] = "버전 %s"
