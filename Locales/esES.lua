local L = LibStub("AceLocale-3.0"):NewLocale("Open-Sesame", "esES")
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

L["TAB_AUTO_OPENING"] = "Apertura automática"
L["TAB_NOTIFICATIONS"] = "Notificaciones"
L["TAB_LOCKBOXES"] = "Cajas cerradas"
L["TAB_IGNORE_LIST"] = "Lista de ignorados"

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

-- System
L["AUTO_LOOT_ENABLED"] = "Se ha activado el saqueo automático. Open Sesame lo necesita para funcionar."
L["CHAT_OPTIONS_IN_COMBAT"] = "Por precaución, la Interfaz de Opciones no puede abrirse durante el combate."
L["CHAT_LOADED"] =
	"Versión %s. Los ajustes (incluida la opción para desactivar este mensaje) están en Opciones > AddOns > Open Sesame. ¿Te gusta este add-on? Díselo a un amigo, márcalo como favorito en CurseForge o dale una estrella en GitHub. (="
L["CHAT_END_OF_SUPPORT"] =
	"Fin del soporte: este add-on ahora forma parte de GogoLoot y esta es su última versión. Instala GogoLoot para seguir recibiendo actualizaciones y luego podrás desinstalar Open Sesame."

-- Auto-Opening
L["PAUSED_BAG_SLOTS"] =
	"La apertura automática está en pausa hasta que tengas al menos %d espacios libres en la bolsa."
L["RESUMED"] = "La apertura automática se ha reanudado."
L["ITEM_WILL_AUTO_OPEN"] = "%s se abrirá automáticamente en cuanto esté desbloqueado."
L["ITEM_IGNORED"] = "%s está en tu lista de ignorados, así que la apertura automática no lo tocará."

--------------------------------------------------------------------------------
-- Handover
--------------------------------------------------------------------------------

L["HANDOVER_TAKEN_OVER"] =
	"{old} ahora forma parte de {new}. Todos tus ajustes se han transferido y {old} se ha desactivado."
L["HANDOVER_DISABLED_AGAIN"] = "{old} ahora forma parte de {new}, así que se ha vuelto a desactivar."
L["HANDOVER_RELOAD"] = "¿Recargar ahora para terminar?"
L["HANDOVER_RELOAD_NOW"] = "Recargar ahora"
L["HANDOVER_LATER"] = "Más tarde"
L["HANDOVER_INSTALL"] = "{old} ahora forma parte de {new}. Instala {new} para seguir recibiendo actualizaciones."
L["HANDOVER_COPY_HINT"] = "Pulsa {keys} para copiar el enlace."
L["HANDOVER_OKAY"] = "Aceptar"

--------------------------------------------------------------------------------
-- Features
--------------------------------------------------------------------------------

L["AUTO_OPENING"] = "Apertura automática"
L["AUTO_OPENING_DESCRIPTION"] =
	"Abre automáticamente almejas y contenedores desbloqueados cuando tienes al menos %d espacios libres en la bolsa."
L["SPEEDY_LOOT"] = "Saqueo rápido"
L["SPEEDY_LOOT_DESCRIPTION"] = "Oculta la ventana de botín para saquear casi al instante."
L["NOTIFICATIONS_DESCRIPTION"] =
	"El saqueo rápido oculta la ventana de botín, así que estos sonidos te dicen lo que acabas de recoger."
L["LOCKBOXES_DESCRIPTION"] =
	"Los contenedores cerrados necesitan la habilidad Abrir cerraduras de un pícaro para poder abrirse. Estas opciones muestran lo que requiere cada caja y te avisan cuando hay una esperando."
L["LOOT_SOUNDS"] = "Sonido de botín"
L["LOOT_SOUNDS_DESCRIPTION"] = "Reproduce un sonido cuando saqueas un objeto de la calidad que elijas o superior."
L["FEATURE_PICK_POCKET_SOUND"] = "Sonido de Robar bolsillos"
L["FEATURE_LOCKBOX_TOOLTIPS"] = "Descripciones de cajas cerradas"
L["FEATURE_LOCKBOX_NOTIFICATIONS"] = "Notificaciones de cajas cerradas"

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

L["MENU_ON"] = "Activado"
L["MENU_OFF"] = "Desactivado"
L["MENU_PAUSED"] = "En pausa"
L["MENU_TOGGLE"] = "Alternar"
L["MENU_MORE"] = "%d más"
L["MENU_MORE_FEATURES"] = "Más funciones"
L["MENU_FEATURE_COUNT_ON"] = "%d activadas"
L["MENU_FEATURE_COUNT_OFF"] = "%d desactivadas"
L["MENU_AUTO_OPENING_WAITING"] = "Esperando %d espacios libres en la bolsa."
L["MENU_OPTIONS"] = "Opciones de Open Sesame"
L["TOOLTIP_LOCKED_ITEMS"] = "Objetos cerrados"

--------------------------------------------------------------------------------
-- Tooltip
--------------------------------------------------------------------------------

L["TOOLTIP_REQUIRES_LOCKPICKING_LABEL"] = "Requiere Abrir cerraduras"
L["TOOLTIP_YOUR_LOCKPICKING_LABEL"] = "Tu Abrir cerraduras"

--------------------------------------------------------------------------------
-- Options
--------------------------------------------------------------------------------

-- General Panel
L["OPTIONS_DESCRIPTION"] =
	"Abre automáticamente almejas, contenedores y cajas cerradas ya desbloqueadas de tus bolsas, sin hacer clic. El saqueo rápido oculta la ventana de botín para agilizar el saqueo automático. Un saqueo veloz y eficiente."
L["OPTIONS_ENABLE_WELCOME"] = "Activar mensaje de bienvenida"
L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"] =
	"Muestra la versión y una breve bienvenida en el chat cada vez que inicias sesión."
L["OPTIONS_ENABLE_MINIMAP"] = "Activar botón del minimapa"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] = "Muestra el botón de Open Sesame en el minimapa."
L["OPTIONS_FEATURES_HEADER"] = "Funciones"

-- Example Lines
L["SAMPLE_EXAMPLE"] = "Ejemplo"

-- Commands
L["OPTIONS_COMMANDS_HEADER"] = "/Comandos"
L["OPTIONS_COMMAND"] = "/os"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Abre la Interfaz de Opciones de este add-on."

-- Auto-Opening
L["OPTIONS_ENABLE_AUTO_OPENING"] = "Activar apertura automática"
L["OPTIONS_ENABLE_AUTO_OPENING_DESCRIPTION"] =
	"Activa o desactiva la apertura automática de almejas y contenedores desbloqueados."
L["OPTIONS_AUTO_OPENING_WHERE"] = "Dónde"
L["OPTIONS_AUTO_OPENING_WHERE_DESCRIPTION"] =
	"Elige si los contenedores se abren en cualquier lugar o solo fuera de estancias."
L["OPTIONS_ANYWHERE"] = "En cualquier lugar"
L["OPTIONS_OUTSIDE_INSTANCES"] = "Fuera de estancias"
L["OPTIONS_AUTO_OPENING_GROUP"] = "Grupo"
L["OPTIONS_AUTO_OPENING_GROUP_DESCRIPTION"] =
	"Elige si los contenedores se abren mientras estás en grupo o solo cuando juegas en solitario."
L["OPTIONS_SOLO_OR_GROUPED"] = "Solo o en grupo"
L["OPTIONS_SOLO_ONLY"] = "Únicamente en solitario"

-- Speedy Loot
L["OPTIONS_ENABLE_SPEEDY_LOOT"] = "Activar saqueo rápido"
L["OPTIONS_ENABLE_SPEEDY_LOOT_DESCRIPTION"] =
	"Saquea todo a la vez y oculta la ventana de botín, que solo se queda abierta para los objetos que no caben."

-- Lockboxes
L["OPTIONS_ENABLE_LOCKBOX_TOOLTIPS"] = "Activar descripciones de cajas cerradas"
L["OPTIONS_ENABLE_LOCKBOX_TOOLTIPS_DESCRIPTION"] =
	"Añade a la descripción de cada caja cerrada la habilidad de Abrir cerraduras que necesita."
L["OPTIONS_LOCKBOX_TOOLTIPS_SCOPE_DESCRIPTION"] =
	"Elige si las descripciones de cajas cerradas aparecen solo para pícaros o para todos los personajes."
L["OPTIONS_ENABLE_LOCKBOX_NOTIFICATIONS"] = "Activar notificaciones de cajas cerradas"
L["OPTIONS_ENABLE_LOCKBOX_NOTIFICATIONS_DESCRIPTION"] =
	"Te avisa en el chat cuando saqueas una caja cerrada que se abrirá en cuanto esté desbloqueada."
L["OPTIONS_LOCKBOX_NOTIFICATIONS_SCOPE_DESCRIPTION"] =
	"Elige si las notificaciones de cajas cerradas aparecen solo para pícaros o para todos los personajes."
L["OPTIONS_SHOW_FOR"] = "Mostrar para"
L["OPTIONS_FOR_ROGUES"] = "Para pícaros"
L["OPTIONS_FOR_ALL_CHARACTERS"] = "Para todos los personajes"

-- Loot Sound
L["OPTIONS_ENABLE_LOOT_SOUNDS"] = "Activar sonido de botín"
L["OPTIONS_ENABLE_LOOT_SOUNDS_DESCRIPTION"] =
	"Reproduce un aviso sonoro cuando saqueas de un cadáver o un cofre un objeto de la Calidad mínima o superior."
L["OPTIONS_LOOT_SOUND_QUALITY_DESCRIPTION"] = "La calidad de objeto más baja que reproduce el sonido de botín."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Reproduce este sonido ahora, esté activado o no."
L["OPTIONS_ENABLE_PICK_POCKET_SOUND"] = "Activar sonido de Robar bolsillos"
L["OPTIONS_ENABLE_PICK_POCKET_SOUND_DESCRIPTION"] =
	"Reproduce un sonido de bolsa cuando Robar bolsillos consigue algo de verdad."
L["OPTIONS_MINIMUM_QUALITY"] = "Calidad mínima"

-- Ignore List
L["OPTIONS_IGNORE_LIST_DESCRIPTION"] =
	"La apertura automática nunca abre los objetos de esta lista, así que se quedan sellados. La lista es común a todos tus personajes."
L["OPTIONS_ENABLE_IGNORE_LIST_NOTIFICATIONS"] = "Activar notificaciones de la lista de ignorados"
L["OPTIONS_ENABLE_IGNORE_LIST_NOTIFICATIONS_DESCRIPTION"] =
	"Te avisa en el chat cuando Open Sesame deja un objeto intacto porque está en tu lista de ignorados."
L["OPTIONS_IGNORE_LIST_ADD"] = "Añadir objeto"
L["OPTIONS_IGNORE_LIST_ADD_HINT"] = "Arrastra un objeto aquí o pega un enlace de objeto o un ID de objeto."
L["OPTIONS_IGNORE_LIST_REMOVE"] = "Quita este objeto de la lista de ignorados."
L["OPTIONS_ITEM_LOADING"] = "Cargando objeto %d..."
L["OPTIONS_IGNORE_LIST_RESTORE"] = "Restaurar valores predeterminados"
L["OPTIONS_IGNORE_LIST_RESTORE_DESCRIPTION"] =
	"Sustituye tu lista de ignorados por la predeterminada y quita los objetos que hayas añadido."
L["OPTIONS_IGNORE_LIST_RESTORE_CONFIRM"] =
	"¿Restaurar la lista de ignorados predeterminada? Se quitarán los objetos que hayas añadido."
L["OPTIONS_IGNORE_REASON_RAID"] =
	"Lo suelta un jefe de banda. Un contenedor sin abrir todavía se puede comerciar o vender, a menudo por más de lo que contiene."
L["OPTIONS_IGNORE_REASON_QUEST"] =
	"Puede contener un objeto de misión único. Abrirlo puede fallar con un error si ya tienes uno."
L["OPTIONS_IGNORE_REASON_UNIQUE"] =
	"Puede contener un objeto único. Abrirlo puede fallar con un error si ya tienes uno."
L["OPTIONS_IGNORE_REASON_RECIPE"] =
	"Puede contener una receta que se liga al recoger. Un contenedor sin abrir todavía se puede comerciar o vender."
L["OPTIONS_IGNORE_REASON_GEAR"] =
	"Puede contener un arma o una pieza de armadura que se liga al recoger. Un contenedor sin abrir todavía se puede comerciar o vender."
L["OPTIONS_IGNORE_REASON_HOLIDAY"] =
	"Puede contener un objeto de evento que se liga al recoger. Un contenedor sin abrir todavía se puede comerciar o vender."
L["OPTIONS_IGNORE_REASON_ITEM"] =
	"Puede contener un objeto que se liga al recoger. Un contenedor sin abrir todavía se puede comerciar o vender."

-- Feedback & Support
L["OPTIONS_LEVEL_UP_TITLE"] = "Ayuda a Open Sesame a subir de nivel"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Este add-on lo han creado jugadores que aman este juego y quieren que sea lo más divertido posible para todos. Nunca pediremos donaciones. La verdadera satisfacción es saber que nuestro trabajo hace el juego un poco mejor para ti. Si es así, ¡nos encantaría saberlo!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Aquí tienes algunas formas de ayudarnos a llegar a más jugadores."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Comparte tus comentarios: ¿has encontrado un error o tienes una idea? Cuéntanoslo en Discord. Tus comentarios nos ayudan a mejorar el add-on, y los pull requests siempre son bienvenidos."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Cuéntaselo a un amigo: ¿conoces a alguien a quien le podría gustar este add-on? Háblale de él. El boca a boca ayuda a que más jugadores descubran grandes add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	'• Márcalo como favorito en CurseForge: abre el enlace de CurseForge de abajo, inicia sesión y haz clic en la estrella que hay bajo el botón "Download". Los favoritos ayudan a que más jugadores descubran el add-on.'
L["OPTIONS_LEVEL_UP_GITHUB"] =
	'• Dale una estrella en GitHub: abre el enlace de GitHub de abajo, inicia sesión y haz clic en "Star", arriba a la derecha. Las estrellas ayudan al proyecto a acceder a más herramientas gratuitas para desarrolladores.'
L["OPTIONS_LEVEL_UP_THANKS"] = "¡Gracias por elegir Open Sesame!"

L["OPTIONS_FEEDBACK"] = "Comentarios y soporte"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Enlaces de comentarios y soporte"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Para copiar un enlace, haz clic en su casilla y luego pulsa Ctrl+A y Ctrl+C."
L["OPTIONS_VERSION"] = "Versión %s"
