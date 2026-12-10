local L = LibStub("AceLocale-3.0"):NewLocale("Open-Sesame", "deDE")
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

L["TAB_AUTO_OPENING"] = "Automatisches Öffnen"
L["TAB_NOTIFICATIONS"] = "Benachrichtigungen"
L["TAB_LOCKBOXES"] = "Schließkassetten"
L["TAB_IGNORE_LIST"] = "Ignorierliste"

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

-- System
L["AUTO_LOOT_ENABLED"] = "Automatisches Plündern wurde aktiviert. Open Sesame benötigt es, um zu funktionieren."
L["CHAT_OPTIONS_IN_COMBAT"] = "Aus Sicherheitsgründen kann die Optionen-Oberfläche im Kampf nicht geöffnet werden."
L["CHAT_LOADED"] =
	"Version %s. Einstellungen (einschließlich der Option, diese Nachricht zu deaktivieren) findest du unter Optionen > AddOns > Open Sesame. Gefällt dir dieses Add-on? Erzähl einem Freund davon, markiere es auf CurseForge als Favorit oder gib ihm auf GitHub einen Stern. (="
L["CHAT_END_OF_SUPPORT"] =
	"Ende des Supports: Dieses Add-on ist jetzt Teil von GogoLoot, und dies ist seine letzte Version. Installiere GogoLoot, um weiterhin Updates zu erhalten, und danach kannst du Open Sesame entfernen."

-- Auto-Opening
L["PAUSED_BAG_SLOTS"] = "Das automatische Öffnen ist pausiert, bis mindestens %d Taschenplätze frei sind."
L["RESUMED"] = "Das automatische Öffnen wurde fortgesetzt."
L["ITEM_WILL_AUTO_OPEN"] = "%s öffnet sich automatisch, sobald es entsperrt ist."
L["ITEM_IGNORED"] = "%s steht auf deiner Ignorierliste, daher lässt das automatische Öffnen es in Ruhe."

--------------------------------------------------------------------------------
-- Handover
--------------------------------------------------------------------------------

L["HANDOVER_TAKEN_OVER"] =
	"{old} ist jetzt ein Teil von {new}. Alle deine Einstellungen wurden übernommen, und {old} wurde deaktiviert."
L["HANDOVER_DISABLED_AGAIN"] = "{old} ist jetzt ein Teil von {new} und wurde deshalb erneut deaktiviert."
L["HANDOVER_RELOAD"] = "Jetzt neu laden, um abzuschließen?"
L["HANDOVER_RELOAD_NOW"] = "Jetzt neu laden"
L["HANDOVER_LATER"] = "Später"
L["HANDOVER_INSTALL"] = "{old} ist jetzt ein Teil von {new}. Installiere {new}, um weiterhin Updates zu erhalten."
L["HANDOVER_COPY_HINT"] = "Drücke {keys}, um den Link zu kopieren."
L["HANDOVER_OKAY"] = "Okay"

--------------------------------------------------------------------------------
-- Features
--------------------------------------------------------------------------------

L["AUTO_OPENING"] = "Automatisches Öffnen"
L["AUTO_OPENING_DESCRIPTION"] =
	"Öffnet automatisch Muscheln und entsperrte Behälter, wenn mindestens %d Taschenplätze frei sind."
L["SPEEDY_LOOT"] = "Schnelle Beute"
L["SPEEDY_LOOT_DESCRIPTION"] = "Blendet das Beutefenster aus, um Beute nahezu sofort aufzusammeln."
L["NOTIFICATIONS_DESCRIPTION"] =
	"Die Schnelle Beute blendet das Beutefenster aus, daher verraten dir diese Geräusche, was du gerade aufgesammelt hast."
L["LOCKBOXES_DESCRIPTION"] =
	"Verschlossene Behälter benötigen die Fertigkeit Schlossknacken eines Schurken, bevor sie sich öffnen lassen. Diese Optionen zeigen, was jede Schließkassette erfordert, und melden dir, wenn eine wartet."
L["LOOT_SOUNDS"] = "Beutegeräusch"
L["LOOT_SOUNDS_DESCRIPTION"] =
	"Spielt einen Ton ab, wenn du einen Gegenstand der gewählten Qualität oder besser plünderst."
L["FEATURE_PICK_POCKET_SOUND"] = "Taschendiebstahl-Geräusch"
L["FEATURE_LOCKBOX_TOOLTIPS"] = "Schließkassetten-Tooltips"
L["FEATURE_LOCKBOX_NOTIFICATIONS"] = "Schließkassetten-Benachrichtigungen"

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

L["MENU_ON"] = "An"
L["MENU_OFF"] = "Aus"
L["MENU_PAUSED"] = "Pausiert"
L["MENU_TOGGLE"] = "Umschalten"
L["MENU_MORE"] = "%d weitere"
L["MENU_MORE_FEATURES"] = "Weitere Funktionen"
L["MENU_FEATURE_COUNT_ON"] = "%d an"
L["MENU_FEATURE_COUNT_OFF"] = "%d aus"
L["MENU_AUTO_OPENING_WAITING"] = "Wartet auf %d freie Taschenplätze."
L["MENU_OPTIONS"] = "Open Sesame Optionen"
L["TOOLTIP_LOCKED_ITEMS"] = "Verschlossene Gegenstände"

--------------------------------------------------------------------------------
-- Tooltip
--------------------------------------------------------------------------------

L["TOOLTIP_REQUIRES_LOCKPICKING_LABEL"] = "Benötigt Schlossknacken"
L["TOOLTIP_YOUR_LOCKPICKING_LABEL"] = "Dein Schlossknacken"

--------------------------------------------------------------------------------
-- Options
--------------------------------------------------------------------------------

-- General Panel
L["OPTIONS_DESCRIPTION"] =
	"Öffnet automatisch Muscheln, Behälter und entsperrte Schließkassetten in deinen Taschen, ganz ohne Klicken. Die Schnelle Beute blendet das Beutefenster für schnelleres automatisches Plündern aus. Schnelles, effizientes Plündern."
L["OPTIONS_ENABLE_WELCOME"] = "Willkommensnachricht aktivieren"
L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"] =
	"Zeigt bei jedem Einloggen die Version und einen kurzen Willkommensgruß im Chat an."
L["OPTIONS_ENABLE_MINIMAP"] = "Minikarten-Schaltfläche aktivieren"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] = "Zeigt die Schaltfläche von Open Sesame an der Minikarte an."
L["OPTIONS_FEATURES_HEADER"] = "Funktionen"

-- Example Lines
L["SAMPLE_EXAMPLE"] = "Beispiel"

-- Commands
L["OPTIONS_COMMANDS_HEADER"] = "/Befehle"
L["OPTIONS_COMMAND"] = "/os"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Öffnet die Optionen-Oberfläche für dieses Add-on."

-- Auto-Opening
L["OPTIONS_ENABLE_AUTO_OPENING"] = "Automatisches Öffnen aktivieren"
L["OPTIONS_ENABLE_AUTO_OPENING_DESCRIPTION"] =
	"Schaltet das automatische Öffnen von Muscheln und entsperrten Behältern ein oder aus."
L["OPTIONS_AUTO_OPENING_WHERE"] = "Wo"
L["OPTIONS_AUTO_OPENING_WHERE_DESCRIPTION"] =
	"Lege fest, ob Behälter überall geöffnet werden oder nur außerhalb von Instanzen."
L["OPTIONS_ANYWHERE"] = "Überall"
L["OPTIONS_OUTSIDE_INSTANCES"] = "Außerhalb von Instanzen"
L["OPTIONS_AUTO_OPENING_GROUP"] = "Gruppe"
L["OPTIONS_AUTO_OPENING_GROUP_DESCRIPTION"] =
	"Lege fest, ob Behälter auch in einer Gruppe geöffnet werden oder nur, wenn du allein spielst."
L["OPTIONS_SOLO_OR_GROUPED"] = "Allein oder in Gruppe"
L["OPTIONS_SOLO_ONLY"] = "Nur allein"

-- Speedy Loot
L["OPTIONS_ENABLE_SPEEDY_LOOT"] = "Schnelle Beute aktivieren"
L["OPTIONS_ENABLE_SPEEDY_LOOT_DESCRIPTION"] =
	"Plündert alles auf einmal und blendet das Beutefenster aus, das nur für Gegenstände offen bleibt, die nicht mehr in die Taschen passen."

-- Lockboxes
L["OPTIONS_ENABLE_LOCKBOX_TOOLTIPS"] = "Schließkassetten-Tooltips aktivieren"
L["OPTIONS_ENABLE_LOCKBOX_TOOLTIPS_DESCRIPTION"] =
	"Fügt dem Tooltip jeder Schließkassette die benötigte Schlossknacken-Fertigkeit hinzu."
L["OPTIONS_LOCKBOX_TOOLTIPS_SCOPE_DESCRIPTION"] =
	"Lege fest, ob Schließkassetten-Tooltips nur für Schurken oder für alle Charaktere erscheinen."
L["OPTIONS_ENABLE_LOCKBOX_NOTIFICATIONS"] = "Schließkassetten-Benachrichtigungen aktivieren"
L["OPTIONS_ENABLE_LOCKBOX_NOTIFICATIONS_DESCRIPTION"] =
	"Meldet dir im Chat, wenn du eine Schließkassette erbeutest, die sich öffnet, sobald sie entsperrt ist."
L["OPTIONS_LOCKBOX_NOTIFICATIONS_SCOPE_DESCRIPTION"] =
	"Lege fest, ob Schließkassetten-Benachrichtigungen nur für Schurken oder für alle Charaktere erscheinen."
L["OPTIONS_SHOW_FOR"] = "Anzeigen für"
L["OPTIONS_FOR_ROGUES"] = "Für Schurken"
L["OPTIONS_FOR_ALL_CHARACTERS"] = "Für alle Charaktere"

-- Loot Sound
L["OPTIONS_ENABLE_LOOT_SOUNDS"] = "Beutegeräusch aktivieren"
L["OPTIONS_ENABLE_LOOT_SOUNDS_DESCRIPTION"] =
	"Spielt einen Klang ab, wenn du von einer Leiche oder aus einer Truhe einen Gegenstand mit mindestens der Mindestqualität plünderst."
L["OPTIONS_LOOT_SOUND_QUALITY_DESCRIPTION"] =
	"Die niedrigste Gegenstandsqualität, bei der das Beutegeräusch abgespielt wird."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Spielt dieses Geräusch jetzt ab, ob es eingeschaltet ist oder nicht."
L["OPTIONS_ENABLE_PICK_POCKET_SOUND"] = "Taschendiebstahl-Geräusch aktivieren"
L["OPTIONS_ENABLE_PICK_POCKET_SOUND_DESCRIPTION"] =
	"Spielt ein Taschengeräusch ab, wenn Taschendiebstahl tatsächlich etwas erbeutet."
L["OPTIONS_MINIMUM_QUALITY"] = "Mindestqualität"

-- Ignore List
L["OPTIONS_IGNORE_LIST_DESCRIPTION"] =
	"Das automatische Öffnen öffnet die Gegenstände auf dieser Liste nie, sie bleiben also versiegelt. Die Liste gilt für alle deine Charaktere."
L["OPTIONS_ENABLE_IGNORE_LIST_NOTIFICATIONS"] = "Benachrichtigungen zur Ignorierliste aktivieren"
L["OPTIONS_ENABLE_IGNORE_LIST_NOTIFICATIONS_DESCRIPTION"] =
	"Meldet dir im Chat, wenn Open Sesame einen Gegenstand in Ruhe lässt, weil er auf deiner Ignorierliste steht."
L["OPTIONS_IGNORE_LIST_ADD"] = "Gegenstand hinzufügen"
L["OPTIONS_IGNORE_LIST_ADD_HINT"] =
	"Ziehe einen Gegenstand hierher oder füge einen Gegenstandslink oder eine Gegenstands-ID ein."
L["OPTIONS_IGNORE_LIST_REMOVE"] = "Entfernt diesen Gegenstand von der Ignorierliste."
L["OPTIONS_ITEM_LOADING"] = "Gegenstand %d wird geladen..."
L["OPTIONS_IGNORE_LIST_RESTORE"] = "Standard wiederherstellen"
L["OPTIONS_IGNORE_LIST_RESTORE_DESCRIPTION"] =
	"Ersetzt deine Ignorierliste durch die Standardliste und entfernt alle Gegenstände, die du hinzugefügt hast."
L["OPTIONS_IGNORE_LIST_RESTORE_CONFIRM"] =
	"Die Standard-Ignorierliste wiederherstellen? Von dir hinzugefügte Gegenstände werden entfernt."
L["OPTIONS_IGNORE_REASON_RAID"] =
	"Beute eines Schlachtzugsbosses. Ein ungeöffneter Behälter kann weiterhin gehandelt oder verkauft werden, oft für mehr als sein Inhalt."
L["OPTIONS_IGNORE_REASON_QUEST"] =
	"Kann einen einzigartigen Questgegenstand enthalten. Das Öffnen kann mit einem Fehler fehlschlagen, wenn du bereits einen besitzt."
L["OPTIONS_IGNORE_REASON_UNIQUE"] =
	"Kann einen einzigartigen Gegenstand enthalten. Das Öffnen kann mit einem Fehler fehlschlagen, wenn du bereits einen besitzt."
L["OPTIONS_IGNORE_REASON_RECIPE"] =
	"Kann ein beim Aufheben gebundenes Rezept enthalten. Ein ungeöffneter Behälter kann weiterhin gehandelt oder verkauft werden."
L["OPTIONS_IGNORE_REASON_GEAR"] =
	"Kann eine beim Aufheben gebundene Waffe oder ein Rüstungsteil enthalten. Ein ungeöffneter Behälter kann weiterhin gehandelt oder verkauft werden."
L["OPTIONS_IGNORE_REASON_HOLIDAY"] =
	"Kann einen beim Aufheben gebundenen Feiertagsgegenstand enthalten. Ein ungeöffneter Behälter kann weiterhin gehandelt oder verkauft werden."
L["OPTIONS_IGNORE_REASON_ITEM"] =
	"Kann einen beim Aufheben gebundenen Gegenstand enthalten. Ein ungeöffneter Behälter kann weiterhin gehandelt oder verkauft werden."

-- Feedback & Support
L["OPTIONS_LEVEL_UP_TITLE"] = "Hilf Open Sesame beim Leveln"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Dieses Add-on wurde von Spielern gebaut, die dieses Spiel lieben und es für alle so unterhaltsam wie möglich machen wollen. Wir werden nie um Spenden bitten. Die wahre Belohnung ist das Wissen, dass unsere Arbeit das Spiel für dich ein bisschen besser macht. Wenn das so ist, würden wir uns freuen, davon zu hören!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Hier sind ein paar Möglichkeiten, wie du uns helfen kannst, mehr Spieler zu erreichen."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Feedback geben: Einen Fehler gefunden oder eine Idee? Sag es uns auf Discord. Dein Feedback hilft uns, das Add-on zu verbessern, und Pull-Requests sind jederzeit willkommen."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Einem Freund erzählen: Kennst du jemanden, dem dieses Add-on gefallen könnte? Erzähl ihm davon. Mundpropaganda hilft mehr Spielern, großartige Add-ons zu entdecken."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	'• Auf CurseForge favorisieren: Öffne unten den CurseForge-Link, melde dich an und klicke auf den Stern unter der Schaltfläche "Download". Favoriten helfen mehr Spielern, das Add-on zu entdecken.'
L["OPTIONS_LEVEL_UP_GITHUB"] =
	'• Auf GitHub einen Stern geben: Öffne unten den GitHub-Link, melde dich an und klicke oben rechts auf "Star". Sterne helfen dem Projekt, sich für mehr kostenlose Entwicklertools zu qualifizieren.'
L["OPTIONS_LEVEL_UP_THANKS"] = "Danke, dass du dich für Open Sesame entschieden hast!"

L["OPTIONS_FEEDBACK"] = "Feedback & Unterstützung"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Links zu Feedback & Unterstützung"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Um einen Link zu kopieren, klicke in sein Feld und drücke dann Strg+A und Strg+C."
L["OPTIONS_VERSION"] = "Version %s"
