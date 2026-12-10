local L = LibStub("AceLocale-3.0"):NewLocale("Open-Sesame", "ptBR")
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

L["TAB_AUTO_OPENING"] = "Abertura automática"
L["TAB_NOTIFICATIONS"] = "Notificações"
L["TAB_LOCKBOXES"] = "Cofres trancados"
L["TAB_IGNORE_LIST"] = "Lista de ignorados"

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

-- System
L["AUTO_LOOT_ENABLED"] = "O saque automático foi ativado. O Open Sesame precisa dele para funcionar."
L["CHAT_OPTIONS_IN_COMBAT"] = "Por precaução, a Interface de Opções não pode ser aberta durante o combate."
L["CHAT_LOADED"] =
	"Versão %s. As configurações (incluindo a opção de desativar esta mensagem) ficam em Opções > AddOns > Open Sesame. Está gostando deste add-on? Conte a um amigo, favorite-o no CurseForge ou dê uma estrela no GitHub. (="
L["CHAT_END_OF_SUPPORT"] =
	"Fim do suporte: este add-on agora faz parte do GogoLoot e esta é a sua última versão. Instale o GogoLoot para continuar recebendo atualizações e depois você pode desinstalar o Open Sesame."

-- Auto-Opening
L["PAUSED_BAG_SLOTS"] = "A abertura automática está pausada até você ter pelo menos %d espaços livres nas bolsas."
L["RESUMED"] = "A abertura automática foi retomada."
L["ITEM_WILL_AUTO_OPEN"] = "%s vai se abrir automaticamente assim que for destrancado."
L["ITEM_IGNORED"] = "%s está na sua lista de ignorados, então a abertura automática não vai mexer nele."

--------------------------------------------------------------------------------
-- Handover
--------------------------------------------------------------------------------

L["HANDOVER_TAKEN_OVER"] =
	"{old} agora faz parte do {new}. Todas as suas configurações foram transferidas e o {old} foi desativado."
L["HANDOVER_DISABLED_AGAIN"] = "{old} agora faz parte do {new}, então foi desativado novamente."
L["HANDOVER_RELOAD"] = "Recarregar agora para concluir?"
L["HANDOVER_RELOAD_NOW"] = "Recarregar agora"
L["HANDOVER_LATER"] = "Mais tarde"
L["HANDOVER_INSTALL"] = "{old} agora faz parte do {new}. Instale o {new} para continuar recebendo atualizações."
L["HANDOVER_COPY_HINT"] = "Pressione {keys} para copiar o link."
L["HANDOVER_OKAY"] = "OK"

--------------------------------------------------------------------------------
-- Features
--------------------------------------------------------------------------------

L["AUTO_OPENING"] = "Abertura automática"
L["AUTO_OPENING_DESCRIPTION"] =
	"Abre automaticamente mariscos e recipientes destrancados quando você tem pelo menos %d espaços livres nas bolsas."
L["SPEEDY_LOOT"] = "Saque rápido"
L["SPEEDY_LOOT_DESCRIPTION"] = "Oculta a janela de saque para coletar quase instantaneamente."
L["NOTIFICATIONS_DESCRIPTION"] =
	"O saque rápido oculta a janela de saque, então estes sons contam o que você acabou de pegar."
L["LOCKBOXES_DESCRIPTION"] =
	"Recipientes trancados precisam da perícia Arrombamento de um ladino para abrir. Estas opções mostram o que cada cofre exige e avisam quando há um esperando."
L["LOOT_SOUNDS"] = "Som de saque"
L["LOOT_SOUNDS_DESCRIPTION"] = "Toca um som quando você saqueia um item da qualidade que escolher ou superior."
L["FEATURE_PICK_POCKET_SOUND"] = "Som de Furtar"
L["FEATURE_LOCKBOX_TOOLTIPS"] = "Dicas de cofres"
L["FEATURE_LOCKBOX_NOTIFICATIONS"] = "Notificações de cofres"

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

L["MENU_ON"] = "Ligado"
L["MENU_OFF"] = "Desligado"
L["MENU_PAUSED"] = "Pausado"
L["MENU_TOGGLE"] = "Alternar"
L["MENU_MORE"] = "Mais %d"
L["MENU_MORE_FEATURES"] = "Mais recursos"
L["MENU_FEATURE_COUNT_ON"] = "%d ligados"
L["MENU_FEATURE_COUNT_OFF"] = "%d desligados"
L["MENU_AUTO_OPENING_WAITING"] = "Aguardando %d espaços livres nas bolsas."
L["MENU_OPTIONS"] = "Opções do Open Sesame"
L["TOOLTIP_LOCKED_ITEMS"] = "Itens trancados"

--------------------------------------------------------------------------------
-- Tooltip
--------------------------------------------------------------------------------

L["TOOLTIP_REQUIRES_LOCKPICKING_LABEL"] = "Requer Arrombamento"
L["TOOLTIP_YOUR_LOCKPICKING_LABEL"] = "Seu Arrombamento"

--------------------------------------------------------------------------------
-- Options
--------------------------------------------------------------------------------

-- General Panel
L["OPTIONS_DESCRIPTION"] =
	"Abre automaticamente mariscos, recipientes e cofres destrancados nas suas bolsas, sem precisar clicar. O saque rápido oculta a janela de saque para agilizar o saque automático. Coleta rápida e eficiente."
L["OPTIONS_ENABLE_WELCOME"] = "Ativar mensagem de boas-vindas"
L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"] =
	"Mostra a versão e uma breve mensagem de boas-vindas no chat sempre que você entra no jogo."
L["OPTIONS_ENABLE_MINIMAP"] = "Ativar botão do minimapa"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] = "Mostra o botão do Open Sesame no minimapa."
L["OPTIONS_FEATURES_HEADER"] = "Recursos"

-- Example Lines
L["SAMPLE_EXAMPLE"] = "Exemplo"

-- Commands
L["OPTIONS_COMMANDS_HEADER"] = "/Comandos"
L["OPTIONS_COMMAND"] = "/os"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Abre a Interface de Opções deste add-on."

-- Auto-Opening
L["OPTIONS_ENABLE_AUTO_OPENING"] = "Ativar abertura automática"
L["OPTIONS_ENABLE_AUTO_OPENING_DESCRIPTION"] =
	"Liga ou desliga a abertura automática de mariscos e recipientes destrancados."
L["OPTIONS_AUTO_OPENING_WHERE"] = "Onde"
L["OPTIONS_AUTO_OPENING_WHERE_DESCRIPTION"] =
	"Escolha se os recipientes abrem em qualquer lugar ou só fora de instâncias."
L["OPTIONS_ANYWHERE"] = "Em qualquer lugar"
L["OPTIONS_OUTSIDE_INSTANCES"] = "Fora de instâncias"
L["OPTIONS_AUTO_OPENING_GROUP"] = "Grupo"
L["OPTIONS_AUTO_OPENING_GROUP_DESCRIPTION"] =
	"Escolha se os recipientes abrem enquanto você está em grupo ou só quando joga sozinho."
L["OPTIONS_SOLO_OR_GROUPED"] = "Sozinho ou em grupo"
L["OPTIONS_SOLO_ONLY"] = "Somente sozinho"

-- Speedy Loot
L["OPTIONS_ENABLE_SPEEDY_LOOT"] = "Ativar saque rápido"
L["OPTIONS_ENABLE_SPEEDY_LOOT_DESCRIPTION"] =
	"Saqueia tudo de uma vez e oculta a janela de saque, que só fica aberta para itens que não cabem."

-- Lockboxes
L["OPTIONS_ENABLE_LOCKBOX_TOOLTIPS"] = "Ativar dicas de cofres"
L["OPTIONS_ENABLE_LOCKBOX_TOOLTIPS_DESCRIPTION"] =
	"Adiciona à dica de cada cofre a perícia em Arrombamento que ele exige."
L["OPTIONS_LOCKBOX_TOOLTIPS_SCOPE_DESCRIPTION"] =
	"Escolha se as dicas de cofres aparecem só para ladinos ou para todos os personagens."
L["OPTIONS_ENABLE_LOCKBOX_NOTIFICATIONS"] = "Ativar notificações de cofres"
L["OPTIONS_ENABLE_LOCKBOX_NOTIFICATIONS_DESCRIPTION"] =
	"Avisa no chat quando você saqueia um cofre que vai abrir assim que for destrancado."
L["OPTIONS_LOCKBOX_NOTIFICATIONS_SCOPE_DESCRIPTION"] =
	"Escolha se as notificações de cofres aparecem só para ladinos ou para todos os personagens."
L["OPTIONS_SHOW_FOR"] = "Mostrar para"
L["OPTIONS_FOR_ROGUES"] = "Para ladinos"
L["OPTIONS_FOR_ALL_CHARACTERS"] = "Para todos os personagens"

-- Loot Sound
L["OPTIONS_ENABLE_LOOT_SOUNDS"] = "Ativar som de saque"
L["OPTIONS_ENABLE_LOOT_SOUNDS_DESCRIPTION"] =
	"Toca um sinal sonoro quando você saqueia de um cadáver ou baú um item com a Qualidade mínima ou superior."
L["OPTIONS_LOOT_SOUND_QUALITY_DESCRIPTION"] = "A qualidade de item mais baixa que toca o som de saque."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Toca este som agora, esteja ele ativado ou não."
L["OPTIONS_ENABLE_PICK_POCKET_SOUND"] = "Ativar som de Furtar"
L["OPTIONS_ENABLE_PICK_POCKET_SOUND_DESCRIPTION"] = "Toca um som de bolsa quando Furtar realmente consegue algo."
L["OPTIONS_MINIMUM_QUALITY"] = "Qualidade mínima"

-- Ignore List
L["OPTIONS_IGNORE_LIST_DESCRIPTION"] =
	"A abertura automática nunca abre os itens desta lista, então eles continuam lacrados. A lista é compartilhada por todos os seus personagens."
L["OPTIONS_ENABLE_IGNORE_LIST_NOTIFICATIONS"] = "Ativar notificações da lista de ignorados"
L["OPTIONS_ENABLE_IGNORE_LIST_NOTIFICATIONS_DESCRIPTION"] =
	"Avisa no chat quando o Open Sesame deixa um item em paz porque ele está na sua lista de ignorados."
L["OPTIONS_IGNORE_LIST_ADD"] = "Adicionar item"
L["OPTIONS_IGNORE_LIST_ADD_HINT"] = "Arraste um item para cá, ou cole um link de item ou um ID de item."
L["OPTIONS_IGNORE_LIST_REMOVE"] = "Remove este item da lista de ignorados."
L["OPTIONS_ITEM_LOADING"] = "Carregando item %d..."
L["OPTIONS_IGNORE_LIST_RESTORE"] = "Restaurar padrões"
L["OPTIONS_IGNORE_LIST_RESTORE_DESCRIPTION"] =
	"Substitui sua lista de ignorados pela padrão, removendo os itens que você adicionou."
L["OPTIONS_IGNORE_LIST_RESTORE_CONFIRM"] =
	"Restaurar a lista de ignorados padrão? Os itens que você adicionou serão removidos."
L["OPTIONS_IGNORE_REASON_RAID"] =
	"Largado por um chefe de raide. Um recipiente fechado ainda pode ser negociado ou vendido, muitas vezes por mais do que o conteúdo."
L["OPTIONS_IGNORE_REASON_QUEST"] =
	"Pode conter um item de missão único. Abrir pode falhar com um erro se você já tiver um."
L["OPTIONS_IGNORE_REASON_UNIQUE"] = "Pode conter um item único. Abrir pode falhar com um erro se você já tiver um."
L["OPTIONS_IGNORE_REASON_RECIPE"] =
	"Pode conter uma receita ligada ao coletar. Um recipiente fechado ainda pode ser negociado ou vendido."
L["OPTIONS_IGNORE_REASON_GEAR"] =
	"Pode conter uma arma ou peça de armadura ligada ao coletar. Um recipiente fechado ainda pode ser negociado ou vendido."
L["OPTIONS_IGNORE_REASON_HOLIDAY"] =
	"Pode conter um item de evento ligado ao coletar. Um recipiente fechado ainda pode ser negociado ou vendido."
L["OPTIONS_IGNORE_REASON_ITEM"] =
	"Pode conter um item ligado ao coletar. Um recipiente fechado ainda pode ser negociado ou vendido."

-- Feedback & Support
L["OPTIONS_LEVEL_UP_TITLE"] = "Ajude o Open Sesame a subir de nível"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Este add-on foi criado por jogadores que amam este jogo e querem deixá-lo o mais divertido possível para todos. Nunca vamos pedir doações. A verdadeira satisfação vem de saber que nosso trabalho deixa o jogo um pouco melhor para você. Se for o caso, adoraríamos saber!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Aqui estão algumas formas de nos ajudar a alcançar mais jogadores."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Compartilhe sua opinião: encontrou um bug ou tem uma ideia? Conte para a gente no Discord. Seus comentários nos ajudam a melhorar o add-on, e pull requests são sempre bem-vindos."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Conte a um amigo: conhece alguém que pode gostar deste add-on? Fale dele para essa pessoa. O boca a boca ajuda mais jogadores a descobrir ótimos add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	'• Favorite no CurseForge: abra o link do CurseForge abaixo, entre na sua conta e clique na estrela sob o botão "Download". Os favoritos ajudam mais jogadores a descobrir o add-on.'
L["OPTIONS_LEVEL_UP_GITHUB"] =
	'• Dê uma estrela no GitHub: abra o link do GitHub abaixo, entre na sua conta e clique em "Star" no canto superior direito. As estrelas ajudam o projeto a se qualificar para mais ferramentas de desenvolvimento gratuitas.'
L["OPTIONS_LEVEL_UP_THANKS"] = "Obrigado por escolher o Open Sesame!"

L["OPTIONS_FEEDBACK"] = "Feedback e suporte"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Links de feedback e suporte"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Para copiar um link, clique na caixa dele e depois pressione Ctrl+A e Ctrl+C."
L["OPTIONS_VERSION"] = "Versão %s"
