// Spanish UI strings for Parallax.
const stringsEs = <String, String>{
  "account": "Cuenta",
  "notifications": "Notificaciones",
  "appearance": "Apariencia",
  "chats": "Chats",
  "media": "Multimedia",
  "privacy": "Privacidad",
  "security": "Seguridad",
  "advanced": "Avanzado",
  "about": "Acerca de y ayuda",
  "signOut": "Cerrar sesión",
  "language": "Idioma",
  "systemDefault": "Predeterminado del sistema",
  "search": "Buscar",
  "newChat": "Nuevo chat",
  "settings": "Ajustes",
  "rooms": "Salas",
  "common_cancel": "Cancelar",
  "common_back": "Atrás",
  "common_retry": "Reintentar",
  "common_save": "Guardar",
  "common_saving": "Guardando…",
  "common_close": "Cerrar",
  "common_try_again": "Intentar de nuevo",
  "common_delete": "Eliminar",
  "common_accept": "Aceptar",
  "common_decline": "Declinar",
  "common_reject": "Rechazar",
  "common_done": "Listo",
  "common_refresh": "Actualizar",
  "common_share": "Compartir",
  "common_clear": "Borrar",
  "common_copy": "Copiar",
  "common_remove": "Quitar",
  "common_add": "Añadir",
  "common_create": "Crear",
  "common_continue": "Continuar",
  "common_ok": "Aceptar",
  "common_got_it": "Entendido",
  "common_open": "Abrir",
  "common_leave": "Salir",
  "common_join": "Unirse",
  "common_send": "Enviar",
  "common_reply": "Responder",
  "common_forward": "Reenviar",
  "common_reset": "Restablecer",
  "common_apply": "Aplicar",
  "common_skip": "Omitir",
  "common_no": "No",
  "common_off": "Desactivado",
  "common_loading": "Cargando…",
  "common_load_more": "Cargar más",
  "common_check_again": "Volver a comprobar",
  "common_password": "Contraseña",
  "common_message": "Mensaje",
  "common_messages": "Mensajes",
  "common_message_removed": "Mensaje eliminado",
  "common_emoji": "Emoji",
  "common_could_not_save_setting": "No se pudo guardar este ajuste.",
  "common_something_went_wrong": "Algo ha salido mal.",
  "common_dismiss": "Descartar",
  "core_push_unavailable":
      "Las notificaciones push no están disponibles: no se pudo borrar el almacenamiento local de notificaciones. Las notificaciones push siguen desactivadas. Reinténtalo para habilitar los ajustes de notificaciones.",
  "core_startup_storage_error":
      "No se pudo inicializar el almacenamiento local o el cifrado de Matrix. Inténtalo de nuevo; si el problema continúa, revisa el almacenamiento y los permisos del dispositivo.",
  "core_push_cleanup_failed":
      "No se pudo completar la limpieza de las notificaciones push. Reinténtalo antes de activarlas o cerrar sesión; puede que tengas que eliminar el pusher de este dispositivo en tu servidor base.",
  "core_push_room_unavailable":
      "No te has unido a la sala de esta notificación o no está disponible.",
  "core_push_room_open_failed":
      "No se pudo abrir la sala de la notificación. Inténtalo de nuevo.",
  "core_push_room_resolve_failed":
      "No se pudo encontrar la sala de la notificación. Actualiza y reinténtalo.",
  "core_retry_notifications": "Reintentar notificaciones",
  "core_could_not_start": "No se pudo iniciar Parallax",
  "login_error_invalid_provider":
      "Introduce un ID de Matrix, un nombre de servidor o una URL HTTPS.",
  "login_error_discover_failed":
      "No se pudieron encontrar opciones de inicio de sesión. Comprueba el proveedor y la conexión.",
  "login_error_browser_failed":
      "No se completó el inicio de sesión en el navegador. Puedes intentarlo de nuevo.",
  "login_error_provider_mismatch":
      "Este ID de Matrix pertenece a {domain}. Elige Otro e introduce ese proveedor para iniciar sesión allí.",
  "login_error_sign_in_failed":
      "No se pudo iniciar sesión. Comprueba el servidor, tus credenciales y la conexión.",
  "login_eyebrow": "Mensajería Matrix, en profundidad",
  "login_headline_wide": "Todos los ángulos de\nla conversación.",
  "login_headline": "Todos los ángulos\nde la\nconversación.",
  "login_tagline":
      "Parallax mantiene cerca tus conversaciones: cifradas, rápidas y cálidas.",
  "login_panel_heading": "INICIA SESIÓN EN MATRIX",
  "login_account_provider": "Proveedor de la cuenta",
  "login_matrix_org_description":
      "Matrix.org es un gran servidor gratuito de la red pública Matrix para una comunicación segura y descentralizada, gestionado por la Fundación Matrix.org.",
  "login_provider_other": "Otro",
  "login_provider_other_description":
      "Usa otro proveedor de cuenta, como tu propio servidor privado o una cuenta de trabajo.",
  "login_about_to_sign_in": "Vas a iniciar sesión en {host}",
  "login_homeserver_label": "Servidor base",
  "login_homeserver_or_id_label": "URL del servidor base o ID de Matrix",
  "login_homeserver_url_label": "URL del servidor base",
  "login_homeserver_helper":
      "Si tu cuenta la proporciona tu empresa o una comunidad, introduce su dirección (ejemplo: nombreempresa.com).",
  "login_validate_provider":
      "Introduce un ID de Matrix o un servidor base HTTPS",
  "login_validate_https_url": "Introduce la URL HTTPS de un servidor base",
  "login_find_options": "Buscar opciones de inicio de sesión",
  "login_continue_sso": "Continuar con SSO",
  "login_continue_oidc": "Continuar con OpenID Connect",
  "login_no_supported_methods":
      "El servidor no ofrece ningún método de inicio de sesión compatible.",
  "login_username_label": "ID de Matrix o nombre de usuario",
  "login_validate_username": "Introduce tu nombre de usuario",
  "login_hide_password": "Ocultar contraseña",
  "login_show_password": "Mostrar contraseña",
  "login_validate_password": "Introduce tu contraseña",
  "login_connecting": "Conectando…",
  "login_submit": "Entrar en Matrix",
  "login_qr_code": "Iniciar sesión con código QR",
  "login_footer_features":
      "Elige uno de los métodos de inicio de sesión que ofrece tu proveedor. Al iniciar sesión en el navegador, volverás a esta aplicación.",
  "login_footer_basic": "Tu cuenta ya debe existir en el servidor base.",
  "settings_connected_to_matrix": "CONECTADO A MATRIX",
  "settings_matrix_account": "Cuenta de Matrix",
  "settings_security_restore_required":
      "Recuperación necesaria en este dispositivo",
  "settings_security_setup_account": "Configura el cifrado de esta cuenta",
  "settings_security_finish_identity": "Termina de configurar tu identidad",
  "settings_security_needs_attention": "El cifrado requiere tu atención",
  "settings_security_subtitle": "Claves, recuperación, verificación",
  "settings_eyebrow": "Hazlo tuyo",
  "settings_account_subtitle": "Perfil, dispositivos, eliminación",
  "settings_notifications_subtitle": "Chats, menciones y llamadas",
  "settings_appearance_theme_summary": "Tema: {theme}",
  "settings_chats_subtitle": "Deshacer envío, reacciones, emojis",
  "settings_media_subtitle": "Miniaturas y calidad de subida",
  "settings_privacy_subtitle": "Bloqueo de pantalla, confirmaciones de lectura",
  "settings_advanced_subtitle":
      "Llamadas, enlaces y configuración del servidor",
  "settings_about_subtitle": "Versión, licencias, comentarios",
  "settings_version_footer":
      "Parallax {version} · Todos los ángulos de la conversación.",
  "settings_account_manage": "Gestionar cuenta",
  "settings_account_profile_password": "Perfil y contraseña",
  "settings_account_profile_password_sub":
      "Nombre visible, avatar y contraseña",
  "settings_account_eyebrow": "Quién eres",
  "settings_account_profile_group": "Perfil",
  "settings_account_devices_group": "Dispositivos",
  "settings_account_devices_sub": "Esta y otras sesiones",
  "settings_account_danger_zone": "Zona de peligro",
  "settings_account_danger_footer":
      "Eliminar tu cuenta no se puede deshacer. Para cambiar de cuenta, cierra sesión desde la pantalla principal de Ajustes.",
  "settings_account_delete": "Eliminar cuenta",
  "settings_account_delete_sub":
      "Desactiva permanentemente tu cuenta en este servidor base",
  "settings_chats_eyebrow": "Dilo a tu manera",
  "settings_chats_touch_group": "Gestos táctiles",
  "settings_media_eyebrow": "Fotos, vídeos y archivos",
  "settings_media_in_chats_group": "En los chats",
  "settings_privacy_eyebrow": "Asunto tuyo",
  "settings_privacy_this_device_group": "Este dispositivo",
  "settings_privacy_screen_lock": "Bloqueo de pantalla",
  "settings_privacy_pin_biometric": "Desbloqueo con PIN y biometría",
  "settings_privacy_pin": "PIN",
  "settings_privacy_activity_group": "Actividad",
  "settings_privacy_invites_blocking_group": "Invitaciones y bloqueos",
  "settings_privacy_blocked_users": "Usuarios bloqueados",
  "settings_privacy_blocked_users_sub": "Personas cuyos mensajes no ves",
  "settings_advanced_eyebrow": "Bajo el capó",
  "settings_advanced_required_group": "Necesario para funciones avanzadas",
  "settings_advanced_required_footer":
      "Complementos opcionales para tu propio servidor base. Los chats normales no requieren un servidor personalizado.",
  "settings_advanced_server_setup": "Configuración de servidor y puentes",
  "settings_advanced_server_setup_sub":
      "Miniaturas de vídeo, compatibilidad e instrucciones de configuración",
  "appearance_could_not_save_pref":
      "No se pudo guardar esta preferencia. Inténtalo de nuevo.",
  "appearance_double_tap_reaction": "Reacción con doble toque",
  "appearance_more_emoji": "Más emojis…",
  "appearance_single_emoji_required": "Elige un solo emoji estándar.",
  "appearance_font": "Fuente",
  "appearance_text_size": "Tamaño del texto",
  "appearance_percent_semantic": "{percent} por ciento",
  "appearance_compact_layout": "Diseño compacto",
  "appearance_compact_layout_sub": "Reduce el espaciado en las conversaciones.",
  "appearance_sync_all_devices": "Los mismos ajustes en todos los dispositivos",
  "appearance_sync_all_devices_sub":
      "Usa tu cuenta de Matrix. El tema, la fuente, los colores y fondos de los chats, y tus ajustes de chats, multimedia, privacidad y notificaciones te acompañan en todos los dispositivos. El tamaño del texto, el bloqueo de la aplicación y la forma en que llegan las notificaciones son propios de cada dispositivo. Al activar esta opción, se aplican los ajustes de tus otros dispositivos.",
  "appearance_show_chat_themes": "Mostrar temas de chat",
  "appearance_show_chat_themes_sub":
      "Colores de burbujas y fondos que otros usuarios de Parallax definen para todos en un chat. Lo que tú elijas para un chat siempre tiene prioridad.",
  "appearance_chat_row_style": "Estilo de las filas de chat",
  "appearance_chat_row_style_sub":
      "Tarjetas, una lista plana o filas compactas en las que caben más chats.",
  "appearance_row_style_cards": "Tarjetas",
  "appearance_row_style_list": "Lista",
  "appearance_row_style_compact": "Compacto",
  "appearance_message_preview": "Vista previa del mensaje",
  "appearance_message_preview_sub":
      "Cuánto se muestra del último mensaje de cada chat: nada, una línea o dos.",
  "appearance_preview_none": "Ninguna",
  "appearance_preview_small": "Corta",
  "appearance_preview_long": "Larga",
  "appearance_show_all_home_options": "Mostrar todas las opciones de inicio",
  "appearance_show_all_home_options_sub":
      "Mantén los filtros, espacios y carpetas encima de tus chats. Si se desactiva, están en el menú de opciones de la parte superior.",
  "appearance_app_logos": "Logotipos de aplicaciones en vez de letras",
  "appearance_app_logos_sub":
      "Los chats sin imagen muestran la aplicación de la que proceden: WhatsApp, Messenger, Google Messages, Discord, LinkedIn, Xbox o Matrix. Mantén pulsado un chat para ponerle tu propia imagen.",
  "appearance_double_tap_reaction_sub":
      "Toca dos veces cualquier mensaje para reaccionar.",
  "appearance_haptic_feedback": "Respuesta háptica",
  "appearance_haptic_feedback_sub":
      "Vibra al mantener pulsado un mensaje, enviar, reaccionar o elegir un filtro. También respeta el ajuste de respuesta táctil de tu teléfono.",
  "appearance_show_media_timeline": "Mostrar multimedia en la cronología",
  "appearance_show_media_timeline_sub":
      "Siempre puedes tocar el contenido multimedia oculto para mostrarlo. Cargar multimedia consume datos.",
  "appearance_media_always_show": "Mostrar siempre",
  "appearance_media_private_rooms": "Mostrar en salas privadas",
  "appearance_media_always_hide": "Ocultar siempre",
  "appearance_send_read_receipts": "Enviar confirmaciones de lectura",
  "appearance_send_read_receipts_sub":
      "Permite que los demás sepan cuándo has leído los mensajes. Si se desactiva, las confirmaciones solo son visibles para tu cuenta.",
  "appearance_send_typing": "Enviar notificaciones de escritura",
  "appearance_send_typing_sub":
      "Permite que los demás vean cuándo estás escribiendo. Nunca se envían en salas cifradas.",
  "appearance_hide_invite_avatars": "Ocultar avatares en invitaciones a salas",
  "appearance_hide_invite_avatars_sub":
      "No cargar imágenes de las personas y salas que te invitan hasta que aceptes.",
  "appearance_theme_group": "Tema",
  "appearance_match_system": "Igual que el sistema",
  "appearance_match_system_caption":
      "Parallax o Parallax Day, según tu dispositivo",
  "appearance_eyebrow": "Elige tu frecuencia",
  "appearance_themes_group": "Temas",
  "appearance_reading_group": "Lectura",
  "appearance_home_screen_group": "Pantalla de inicio",
  "theme_parallax_day_label": "Parallax Day",
  "theme_ultraviolet_label": "Ultravioleta",
  "theme_ember_label": "Arrebol",
  "theme_daylight_label": "Amanecer",
  "theme_parallax_caption": "Tinta brasa · bermellón · ámbar",
  "theme_parallax_day_caption": "Papel cálido · bermellón · óxido",
  "theme_ultraviolet_caption": "Violeta eléctrico · menta",
  "theme_ember_caption": "Tinta de medianoche · coral cálido",
  "theme_daylight_caption": "Marfil suave · cobalto",
  "security_restore_identity_title": "Restaurar identidad de cifrado",
  "security_restore_identity_desc":
      "Introduce tu clave o frase de recuperación existente. Parallax no la guardará. No la compartas nunca.",
  "security_screen_protection_unavailable":
      "La protección de pantalla no está disponible.",
  "security_repair_title": "Reparar identidad incompleta",
  "security_repair_desc":
      "Introduce la clave o frase de recuperación existente. Esto conserva la clave actual del almacenamiento secreto y nunca la restablece.",
  "security_identity_repaired": "Identidad de cifrado reparada.",
  "security_repair_failed":
      "No se pudo reparar la identidad. Conserva tu clave de recuperación existente; no se ha restablecido nada.",
  "security_verify_other_device": "Verificar con otro dispositivo",
  "security_verify_other_device_sub":
      "Tus otros dispositivos con sesión iniciada",
  "security_retry_loading_devices": "Reintentar la carga de dispositivos",
  "security_loading_other_devices": "Cargando tus otros dispositivos…",
  "security_no_other_devices":
      "No se encontró ningún otro dispositivo. Primero inicia sesión en un segundo cliente.",
  "security_device_verified": "{id} · Verificado",
  "security_device_not_verified": "{id} · Sin verificar",
  "security_refresh_devices": "Actualizar dispositivos",
  "security_start_verification_failed":
      "No se pudo iniciar la verificación del dispositivo. Inténtalo de nuevo.",
  "security_identity_restored":
      "Identidad de cifrado restaurada en este dispositivo.",
  "security_recovery_failed":
      "No se pudo completar la recuperación. Comprueba tu clave o frase de recuperación.",
  "security_restore_history_title": "¿Restaurar el historial de mensajes?",
  "security_restore_history_body":
      "La descarga de las claves de cifrado de la copia de seguridad puede tardar y consumir datos móviles.",
  "security_restore_action": "Restaurar",
  "security_keys_restored":
      "Claves de mensajes restauradas desde la copia de seguridad.",
  "security_keys_restore_failed":
      "No se pudieron restaurar las claves de la copia de seguridad.",
  "security_eyebrow": "Que siga siendo tuyo",
  "security_encryption_group": "Cifrado",
  "security_status_unavailable": "Estado no disponible",
  "security_checking_identity": "Comprobando la identidad de cifrado…",
  "security_status_connected": "Identidad conectada en este dispositivo",
  "security_status_create": "Configura el cifrado de esta cuenta nueva",
  "security_status_repair": "Termina de configurar tu identidad existente",
  "security_status_other_devices": "Hay otros dispositivos con sesión iniciada",
  "security_status_blocked":
      "La identidad existente requiere una recuperación cuidadosa",
  "security_key_backup_cross_signing":
      "Copia de seguridad de claves: {backup} · Firma cruzada: {crossSigning}",
  "security_state_on": "activada",
  "security_state_off": "desactivada",
  "security_detail_create":
      "Crea el almacenamiento secreto, la firma cruzada y la copia de seguridad de claves. Primero debes guardar una frase de recuperación.",
  "security_detail_repair":
      "Usa tu credencial de recuperación existente para completar la configuración sin cambiar las claves.",
  "security_detail_other_devices":
      "Solo puedes configurar una identidad nueva si este es tu único dispositivo con sesión iniciada. Cierra sesión en los demás dispositivos y actualiza.",
  "security_detail_blocked":
      "Las claves o la copia de seguridad existentes no se pueden reparar aquí de forma segura. Conserva tu frase de recuperación; esta aplicación no las cambiará automáticamente.",
  "security_detail_incomplete": "La identidad de cifrado está incompleta.",
  "security_setup_button": "Configurar cifrado",
  "security_repairing": "Reparando…",
  "security_repair_button": "Reparar con la clave existente",
  "security_restoring": "Restaurando…",
  "security_enter_recovery_key": "Introducir clave de recuperación",
  "security_restore_history_button":
      "Restaurar historial de la copia de seguridad",
  "security_recovery_key_or_passphrase": "Clave o frase de recuperación",
  "push_cleanup_failed":
      "No se pudo completar la limpieza de las notificaciones push. Reinténtalo antes de cerrar sesión.",
  "push_sign_in_first": "Inicia sesión antes de activar las notificaciones.",
  "push_save_config_first":
      "Guarda la configuración completa de tu pasarela HTTPS y de Firebase e inicia sesión antes de activar las notificaciones push.",
  "push_consent_title":
      "¿Activar las notificaciones push con tus propios servicios?",
  "push_consent_body":
      "Tu servidor base de Matrix enviará identificadores de eventos y salas y un token push del dispositivo a la pasarela que has configurado. Esa pasarela usa tu proyecto de Firebase correspondiente y Google FCM para entregar las notificaciones.\n\nEl contenido de los mensajes no pasa por ellos: Parallax obtiene y descifra en este dispositivo cada mensaje notificado para mostrar el remitente, el texto y las vistas previas multimedia (puedes ocultar el contenido en Ajustes → Notificaciones). Tu pasarela debe enviar cargas que solo contengan datos y devolver el ID de registro. No uses nunca el servicio de un amigo sin autorización.\n\nContinúa solo si esta pasarela y este proyecto de Firebase son tuyos o tienes autorización para usarlos. Android también pedirá permiso para mostrar notificaciones. La entrega en tiempo real no está verificada.",
  "push_keep_off": "Mantener desactivadas",
  "push_agree_enable": "Acepto: activar",
  "push_firebase_heading": "Configuración de tu pasarela y de Firebase",
  "push_firebase_desc":
      "No se incluyen credenciales de ningún servicio. Usa una pasarela que controles o que tengas autorización para usar, configurada para el mismo proyecto de Firebase. Los identificadores de cliente de abajo no son claves de cuenta de servicio de la pasarela. La configuración por sí sola nunca activa las notificaciones push.",
  "push_gateway_url_label": "URL HTTPS de la pasarela de Matrix",
  "push_matrix_app_id_label": "ID de aplicación del pusher de Matrix",
  "push_firebase_project_id_label": "ID del proyecto de Firebase",
  "push_firebase_sender_id_label": "ID de remitente de mensajería de Firebase",
  "push_firebase_android_app_id_label":
      "ID de la aplicación Android de Firebase",
  "push_firebase_api_key_label": "Clave de API de cliente de Firebase",
  "push_save_config_keep_off": "Guardar configuración (sin activar push)",
  "push_looking_for_distributors": "Buscando distribuidores de UnifiedPush…",
  "push_no_distributor_found":
      "No se encontró ningún distribuidor de UnifiedPush. Instala uno, como ntfy, conéctalo a su servidor y luego actualiza.",
  "push_find_distributor": "Buscar un distribuidor",
  "push_built_in_heading": "Integrado en Parallax",
  "push_built_in_desc":
      "Parallax permanece conectado a tu servidor base en segundo plano y muestra los mensajes nuevos por sí mismo, como hace Element, pero sin Google, sin pasarela push y sin otra aplicación. Los mensajes se obtienen y descifran en este dispositivo.",
  "push_get_ntfy_title": "Recibe notificaciones push con ntfy",
  "push_get_ntfy_sub":
      "Instala ntfy desde Google Play y ábrelo una vez. Después, Parallax lo usará automáticamente, sin notificación permanente y con menos consumo de batería.",
  "push_get_ntfy_button": "Obtener ntfy",
  "push_battery_title": "Actividad en segundo plano",
  "push_battery_allowed":
      "Permitida. Android no detendrá la conexión para ahorrar batería.",
  "push_battery_restricted":
      "Android puede pausar Parallax para ahorrar batería, lo que puede retrasar las notificaciones. Permite la actividad en segundo plano para que lleguen a tiempo.",
  "push_battery_allow_button": "Permitir",
  "push_up_heading": "Distribuidor de UnifiedPush",
  "push_up_desc":
      "UnifiedPush entrega las notificaciones mediante una aplicación distribuidora que tú eliges, como ntfy, en lugar de Google. Parallax se registra en ella automáticamente y luego comprueba si su servidor tiene una pasarela de Matrix, como hace Element X.",
  "push_up_gateway_label": "URL de la pasarela de Matrix (opcional)",
  "push_up_gateway_hint":
      "Déjalo vacío para usar la pasarela de tu distribuidor",
  "push_up_save": "Guardar ajustes de UnifiedPush",
  "push_screen_title": "Notificaciones en este dispositivo",
  "push_enable_push_notifications": "Activar notificaciones push",
  "push_on_by_default_sub":
      "Activadas de forma predeterminada. Desactívalas para no recibir notificaciones en este dispositivo.",
  "push_off_by_default_sub":
      "Desactivadas de forma predeterminada. Requieren tu consentimiento y tus propios servicios configurados.",
  "push_status_on": "Las notificaciones están activadas",
  "push_status_off": "Las notificaciones están desactivadas",
  "push_status_registered_unverified": "Registrado: entrega sin verificar",
  "push_status_not_active": "Las notificaciones push no están activas",
  "push_how_arrive_heading": "Cómo llegan las notificaciones",
  "push_non_android_windows":
      "Conexión integrada: Parallax mantiene en marcha su propia sincronización de Matrix y muestra notificaciones obtenidas y descifradas en este dispositivo. Sigue funcionando en el área de notificación cuando cierras la ventana. La entrega mediante UnifiedPush y Firebase solo está disponible en Android.",
  "push_non_android_apple":
      "Conexión integrada: Parallax mantiene en marcha su propia sincronización de Matrix y muestra notificaciones obtenidas y descifradas en este dispositivo. En iPhone, iPad y Mac funciona mientras Parallax está en ejecución; iOS no permite la conexión permanente en segundo plano que usa Android. Por ahora, la entrega mediante UnifiedPush y Firebase solo está disponible en Android.",
  "push_provider_built_in": "Integrado",
  "push_retry_cleanup": "Reintentar limpieza de push",
  "push_footer_windows":
      "Parallax mantiene su conexión con Matrix mientras la aplicación está abierta y sigue funcionando en el área de notificación cuando cierras la ventana, así que las notificaciones siguen llegando. Usa la opción Salir del icono de la bandeja para detenerlo por completo. Las notificaciones muestran contenido obtenido y descifrado en este dispositivo; puedes ocultarlo en Ajustes → Notificaciones.",
  "push_footer_apple":
      "Las notificaciones muestran contenido obtenido y descifrado en este dispositivo; puedes ocultarlo en Ajustes → Notificaciones. Mientras Parallax esté cerrado, los mensajes nuevos aparecerán la próxima vez que lo abras.",
  "push_footer_in_app":
      "Android muestra una pequeña notificación «Parallax está conectado» mientras la conexión está activa; puedes ocultarla en los ajustes de notificaciones de Android sin detener la conexión. Aun así, algunos fabricantes de teléfonos detienen las aplicaciones en segundo plano. Las notificaciones muestran contenido obtenido y descifrado en este dispositivo; puedes ocultarlo en Ajustes → Notificaciones.",
  "push_footer_unified_push":
      "Parallax usa UnifiedPush automáticamente cuando hay instalada una aplicación distribuidora como ntfy; en caso contrario, o si UnifiedPush no puede iniciarse, usa su conexión integrada. Tu servidor base solo envía los ID de salas y eventos a través del servidor de tu distribuidor y su pasarela de Matrix (o la pasarela pública del proyecto UnifiedPush si no tiene ninguna); Parallax obtiene y descifra cada mensaje en este dispositivo.",
  "push_footer_firebase":
      "Solo para Android. El permiso no garantiza la entrega. Sigue siendo necesaria una prueba real con tu propio proyecto de Firebase, tu pasarela y tu cuenta de Matrix. La configuración se conserva durante esta sesión de la aplicación; si se reinicia en primer plano o cambias de cuenta, tendrás que volver a activarlas. Las notificaciones muestran contenido obtenido en este dispositivo o un aviso genérico si no se puede descifrar a tiempo; los toques en notificaciones obsoletas se descartan.",
  "crypto_setup_screen_protection_unavailable":
      "La protección de pantalla no está disponible. No se ha iniciado la configuración.",
  "crypto_setup_stopped":
      "La configuración se ha detenido. Conserva la frase que guardaste. Vuelve atrás y actualiza el estado de la identidad. Repárala solo si se ofrece esa opción; de lo contrario, no restablezcas las claves existentes.",
  "crypto_setup_leave_title": "¿Salir de la configuración incompleta?",
  "crypto_setup_leave_body":
      "Conserva la frase que guardaste. Actualiza Ajustes antes de volver a intentarlo; una identidad parcial debe repararse, no restablecerse.",
  "crypto_setup_stay": "Quedarse",
  "crypto_setup_title_setup": "Configura tu identidad",
  "crypto_setup_title_save_key": "Guarda tu clave de recuperación",
  "crypto_setup_phrase_instructions":
      "Guarda esta frase generada fuera de Parallax antes de continuar. Puede ayudar a reparar una configuración parcial y permite restaurar una identidad completa en otro dispositivo. Algunos fallos no se pueden reparar sin otro cliente de confianza. No la compartas nunca. Mantén cerrada la sesión en otros clientes de Matrix durante la configuración; configurar otro dispositivo a la vez no es una operación atómica.",
  "crypto_setup_saved_phrase_check":
      "He guardado esta frase fuera de la aplicación",
  "crypto_setup_confirm_phrase_label":
      "Vuelve a introducir la frase para confirmar",
  "crypto_setup_setting_up": "Configurando…",
  "crypto_setup_create_button": "Crear identidad de cifrado",
  "crypto_setup_creating_progress":
      "Creando el almacenamiento secreto, la firma cruzada y la copia de seguridad de claves. Mantén abierta la aplicación; esto puede tardar un poco.",
  "crypto_setup_ready_message":
      "El almacenamiento secreto, la firma cruzada y la copia de seguridad de claves están conectados.",
  "crypto_setup_unconfirmed_message":
      "Se creó la identidad, pero no se pudo confirmar que el proceso haya finalizado. Conserva ambas credenciales y actualiza Ajustes.",
  "crypto_setup_recovery_key_heading":
      "Clave de recuperación (alternativa a la frase que guardaste):",
  "crypto_setup_saved_credentials_check":
      "He guardado mis credenciales de recuperación",
  "crypto_setup_finish_button": "Finalizar configuración",
  "security_overlay_step_failed":
      "Este paso ha fallado. Inténtalo de nuevo o cancela.",
  "security_overlay_verify_identity": "Verificar identidad",
  "security_overlay_device_id": "Dispositivo: {id}",
  "security_overlay_stage_accept":
      "Este dispositivo ha recibido una solicitud de verificación. Acéptala solo si la iniciaste en otro dispositivo o si estás hablando con esta persona ahora mismo.",
  "security_overlay_stage_waiting":
      "Esperando al otro dispositivo. Mantén abiertos ambos clientes. No confirmes hasta que puedas comparar los códigos en las dos pantallas.",
  "security_overlay_stage_choose":
      "Inicia la comparación de un código corto de autenticación en ambos dispositivos.",
  "security_overlay_stage_secret":
      "Desbloquea tu clave o frase de recuperación existente para firmar las claves verificadas. No se envía al otro dispositivo.",
  "security_overlay_stage_done_skipped":
      "La comparación ha finalizado, pero se omitió la firma. Es posible que algunas claves sigan sin verificar en otros dispositivos.",
  "security_overlay_stage_done":
      "Verificación completada. Las claves de los dispositivos coinciden.",
  "security_overlay_stage_error":
      "La verificación no se completó. No consideres verificado este dispositivo.",
  "security_overlay_stage_error_detail":
      "La verificación no se completó: {error} No consideres verificado este dispositivo.",
  "security_overlay_accept_request": "Aceptar solicitud",
  "security_overlay_compare_button": "Comparar emojis o números",
  "security_overlay_match": "Coinciden exactamente",
  "security_overlay_no_match": "No coinciden",
  "security_overlay_unlock_sign": "Desbloquear y firmar",
  "security_overlay_skip_signing": "Continuar sin firmar",
  "security_overlay_cancel_verification": "Cancelar verificación",
  "security_overlay_compare_instructions":
      "Compáralos en AMBOS dispositivos, en el mismo orden. Si hay una sola diferencia, elige «No coinciden». No confirmes nunca basándote solo en una captura de pantalla o un mensaje.",
  "security_overlay_no_code":
      "No hay ningún código para comparar. Cancela e inténtalo de nuevo.",
  "security_overlay_show_emoji": "Mostrar emojis",
  "security_overlay_show_numbers": "Mostrar números",
  "security_overlay_unverified_recipients": "Destinatarios sin verificar",
  "security_overlay_room_id": "Sala: {roomId}",
  "security_overlay_unverified_body":
      "Esta sala cifrada incluye identidades que no has verificado. El cifrado por sí solo no demuestra quién controla sus claves. Para verificarlas antes, elige No enviar, verifica a un participante desde la sala y vuelve a intentarlo. Si continúas, confiarás en las claves mostradas en su primer uso; las claves que faltan no se pueden considerar de confianza y se te volverá a preguntar.",
  "security_overlay_no_master_key":
      "No hay ninguna clave maestra de firma cruzada disponible",
  "security_overlay_do_not_send": "No enviar",
  "security_overlay_send_without_verification": "Enviar sin verificar",
  "directory_search_failed":
      "No se pudieron buscar las salas públicas de este servidor.",
  "directory_load_more_failed": "No se pudieron cargar más salas.",
  "directory_join_failed": "No se pudo entrar en esta sala.",
  "directory_explore_rooms": "Explorar salas",
  "directory_eyebrow": "Directorio de salas públicas",
  "directory_search_hint": "Buscar salas publicadas",
  "directory_privacy_note":
      "Busca salas públicas en tu servidor base. Las salas privadas y los mensajes cifrados no se indexan aquí.",
  "directory_empty": "No se encontraron salas públicas.",
  "directory_members_count": "{count} miembros",
  "directory_join_tooltip": "Unirse a {name}",
  "space_browser_load_failed":
      "No se pudo cargar este espacio. Inténtalo de nuevo.",
  "space_browser_load_more_failed":
      "No se pudieron cargar más salas. Inténtalo de nuevo.",
  "space_browser_already_open":
      "Este espacio ya está abierto en la ruta actual.",
  "space_browser_join_invite_required":
      "No se pudo entrar en esta sala. Es posible que tu servidor exija una invitación.",
  "space_browser_space_label": "Espacio",
  "space_browser_leave_title": "¿Salir de este espacio?",
  "space_browser_leave_body":
      "Saldrás del espacio. Las salas a las que te uniste desde él seguirán en tu lista de chats hasta que también salgas de ellas.",
  "space_browser_leave_space": "Salir del espacio",
  "space_browser_leave_failed": "No se pudo salir de este espacio.",
  "space_browser_title_spaces": "Espacios",
  "space_browser_title_browse": "Explorar espacio",
  "space_browser_new_space": "Nuevo espacio",
  "space_browser_manage_rooms": "Gestionar salas",
  "space_browser_space_settings": "Ajustes del espacio",
  "space_browser_account_changed":
      "La cuenta ha cambiado. Vuelve a abrir Espacios.",
  "space_browser_unavailable":
      "Los espacios no están disponibles para esta cuenta.",
  "space_browser_empty_admin":
      "Aún no te has unido a ningún espacio. Crea uno o únete a un espacio desde el directorio de salas para explorar sus salas.",
  "space_browser_empty":
      "Aún no te has unido a ningún espacio. Únete a un espacio desde el directorio de salas para explorar sus salas.",
  "space_browser_empty_rooms": "No hay salas accesibles en este espacio.",
  "space_browser_joining": "Uniéndose…",
  "user_directory_search_failed":
      "No se pudo buscar en el directorio de usuarios. Inténtalo de nuevo.",
  "user_directory_title": "Buscar personas",
  "user_directory_field_label": "Nombre o ID de usuario de Matrix",
  "user_directory_account_changed":
      "La cuenta ha cambiado. Vuelve a abrir el directorio.",
  "user_directory_unavailable":
      "La búsqueda de usuarios no está disponible para esta cuenta.",
  "user_directory_empty_prompt":
      "Busca en el directorio de usuarios de tu servidor.",
  "user_directory_no_results":
      "No se encontró a nadie. Prueba con un ID de usuario de Matrix completo.",
  "home_app_lock_allow_biometric": "Permitir desbloqueo biométrico",
  "home_app_lock_biometric_confirm_reason":
      "Confirma tu biometría para desbloquear Parallax",
  "home_app_lock_biometric_not_confirmed":
      "No se confirmó el desbloqueo biométrico.",
  "home_app_lock_biometric_prompt_body":
      "Ahorra tiempo y usa el desbloqueo biométrico cada vez que abras la aplicación.",
  "home_app_lock_biometric_unlock_reason": "Desbloquear Parallax",
  "home_app_lock_change_pin": "Cambiar PIN",
  "home_app_lock_choose_pin": "Elegir PIN",
  "home_app_lock_choose_pin_subtitle":
      "Bloquea Parallax para añadir seguridad a tus chats.",
  "home_app_lock_confirm_pin": "Confirmar PIN",
  "home_app_lock_confirm_pin_subtitle": "Vuelve a introducir el mismo PIN.",
  "home_app_lock_delete_digit": "Borrar dígito",
  "home_app_lock_device_removing": "Se está eliminando este dispositivo",
  "home_app_lock_digits_entered": "{entered} de {total} dígitos introducidos",
  "home_app_lock_enter_current_pin": "Introduce tu PIN actual",
  "home_app_lock_enter_pin": "Introduce tu PIN para desbloquear Parallax",
  "home_app_lock_entry_subtitle": "Tu PIN mantiene la privacidad de Parallax.",
  "home_app_lock_eyebrow": "Privacidad y seguridad",
  "home_app_lock_footer":
      "{count, plural, one{Parallax se bloquea tras dos minutos en segundo plano. Tras {count} PIN incorrecto se cerrará tu sesión.} other{Parallax se bloquea tras dos minutos en segundo plano. Tras {count} PIN incorrectos se cerrará tu sesión.}}",
  "home_app_lock_forgot_pin": "¿Has olvidado el PIN?",
  "home_app_lock_forgot_pin_body":
      "Tendrás que volver a iniciar sesión y crear un nuevo PIN para continuar. Asegúrate de tener tu clave de recuperación para poder leer después el historial cifrado.",
  "home_app_lock_forgot_pin_title": "¿Has olvidado tu PIN?",
  "home_app_lock_load_error":
      "No se pudieron leer los ajustes del bloqueo de pantalla.",
  "home_app_lock_locked_title": "Parallax está bloqueado",
  "home_app_lock_pin_forbidden":
      "Por motivos de seguridad, no puedes elegir este PIN. Elige otro.",
  "home_app_lock_pin_length":
      "{count, plural, one{Introduce {count} dígito.} other{Introduce {count} dígitos.}}",
  "home_app_lock_pin_mismatch":
      "Los PIN no coinciden. Introduce el mismo PIN dos veces.",
  "home_app_lock_pin_save_error":
      "No se pudo guardar tu PIN. Inténtalo de nuevo.",
  "home_app_lock_prefer_pin": "Prefiero usar el PIN",
  "home_app_lock_remove_pin": "Quitar PIN",
  "home_app_lock_remove_pin_body": "¿Seguro que quieres quitar el PIN?",
  "home_app_lock_remove_pin_title": "¿Quitar PIN?",
  "home_app_lock_set_up_pin": "Configurar PIN",
  "home_app_lock_setup_intro":
      "Bloquea Parallax para añadir seguridad a tus chats. Elige algo fácil de recordar: si olvidas este PIN, se cerrará tu sesión.",
  "home_app_lock_sign_out_error":
      "No se pudo cerrar sesión. Comprueba la conexión e inténtalo de nuevo.",
  "home_app_lock_signing_out": "Cerrando sesión…",
  "home_app_lock_title": "Bloqueo de pantalla",
  "home_app_lock_too_many_attempts":
      "Demasiados intentos incorrectos. Tienes que volver a iniciar sesión.",
  "home_app_lock_too_many_attempts_short": "Demasiados intentos fallidos.",
  "home_app_lock_use_biometric": "Usar biometría",
  "home_app_lock_wrong_pin_chances":
      "{count, plural, one{PIN incorrecto. Te queda {count} intento} other{PIN incorrecto. Te quedan {count} intentos}}",
  "home_app_lock_wrong_pin_left":
      "{count, plural, one{PIN incorrecto. Queda {count} intento} other{PIN incorrecto. Quedan {count} intentos}}",
  "home_blocked_empty": "No tienes usuarios bloqueados",
  "home_blocked_footer":
      "Los usuarios bloqueados no pueden escribirte y sus mensajes se ocultan. Puedes bloquear a alguien desde su perfil en una sala.",
  "home_blocked_title": "Usuarios bloqueados",
  "home_blocked_unblock": "Desbloquear",
  "home_blocked_unblock_body": "Volverás a ver todos los mensajes de {userId}.",
  "home_blocked_unblock_error": "No se pudo desbloquear a este usuario.",
  "home_blocked_unblock_title": "Desbloquear usuario",
  "home_blocked_unblocking": "Desbloqueando…",
  "home_delete_account_bullet_disable":
      "Se desactivará tu cuenta para siempre (no podrás volver a iniciar sesión y tu ID no se podrá reutilizar).",
  "home_delete_account_bullet_identity":
      "Se eliminarán los datos de tu cuenta de tu servidor de identidad.",
  "home_delete_account_bullet_messages":
      "Tus mensajes serán invisibles para los futuros miembros si decides eliminarlos. Los miembros actuales podrán seguir viéndolos.",
  "home_delete_account_bullet_rooms": "Saldrás de todas las salas.",
  "home_delete_account_confirm_body":
      "Confirma que quieres eliminar tu cuenta. Esta acción no se puede deshacer.",
  "home_delete_account_delegated_footer":
      "Tu proveedor gestiona tu cuenta, así que debes eliminarla allí.",
  "home_delete_account_deleting": "Eliminando…",
  "home_delete_account_erase_subtitle":
      "Advertencia: es posible que los futuros usuarios vean conversaciones incompletas.",
  "home_delete_account_erase_title": "Eliminar todos mis mensajes",
  "home_delete_account_error":
      "No se pudo eliminar tu cuenta. Comprueba tu contraseña.",
  "home_delete_account_eyebrow": "Zona de peligro",
  "home_delete_account_intro":
      "Eliminar tu cuenta es {emphasis} y tendrá estos efectos:",
  "home_delete_account_irreversible_word": "irreversible",
  "home_delete_account_open_page": "Abrir página de la cuenta",
  "home_delete_account_title": "Eliminar cuenta",
  "home_delete_account_unsupported_auth":
      "Tu servidor base requiere otro paso de confirmación. Elimina tu cuenta desde la página de cuenta de tu proveedor.",
  "home_empty_deselect_filters":
      "Puedes quitar los filtros para ver tus otros chats",
  "home_empty_favourites_subtitle":
      "Puedes añadir un chat a favoritos desde el menú que aparece al mantenerlo pulsado.",
  "home_empty_favourites_title": "Aún no tienes chats favoritos",
  "home_empty_invites_title": "No tienes invitaciones pendientes",
  "home_empty_low_priority_title": "Aún no tienes chats de prioridad baja",
  "home_empty_people_title": "Aún no tienes mensajes directos",
  "home_empty_rooms_title": "Aún no estás en ninguna sala",
  "home_empty_selection_title": "No tienes chats para esta selección",
  "home_empty_space_subtitle":
      "Los chats a los que te unas en este espacio aparecerán aquí.",
  "home_empty_space_title": "Aún no hay chats en este espacio",
  "home_empty_unread_title": "¡Enhorabuena! ¡No tienes mensajes sin leer!",
  "home_external_no_email_app":
      "No se encontró ninguna app de correo. Escribe a {address}.",
  "home_external_open_error": "No se pudo abrir {target}.",
  "home_filter_favourites": "Favoritos",
  "home_filter_invites": "Invitaciones",
  "home_filter_low_priority": "Prioridad baja",
  "home_filter_people": "Personas",
  "home_filter_unread": "No leídos",
  "home_leave_dm_confirm_body":
      "¿Seguro que quieres salir de esta conversación? No es pública y no podrás volver sin una invitación.",
  "home_leave_room_confirm_body":
      "Ya no verás los mensajes nuevos de esta sala. Es posible que necesites otra invitación para volver.",
  "home_leave_room_confirm_title": "¿Salir de {name}?",
  "home_notif_account_rules_footer":
      "Estas reglas se guardan en tu cuenta, así que se aplican en todos tus dispositivos.",
  "home_notif_additional_settings": "Ajustes adicionales",
  "home_notif_all_messages": "Todos los mensajes",
  "home_notif_calls": "Llamadas de audio y vídeo",
  "home_notif_delivery_in_app_on":
      "Activadas · integradas, sin Google ni servicio push",
  "home_notif_delivery_provider_off": "{provider} · desactivado",
  "home_notif_delivery_provider_on": "{provider} · activado",
  "home_notif_direct_chats": "Chats directos",
  "home_notif_direct_sheet_title": "En chats directos, notificarme sobre",
  "home_notif_enable_device": "Activar notificaciones en este dispositivo",
  "home_notif_eyebrow": "No te pierdas nada",
  "home_notif_group_chats": "Chats de grupo",
  "home_notif_group_sheet_title": "En chats de grupo, notificarme sobre",
  "home_notif_invitations": "Invitaciones",
  "home_notif_load_error":
      "No se pudieron cargar los ajustes de notificaciones.",
  "home_notif_mentions_and_keywords": "Menciones y palabras clave",
  "home_notif_mentions_encrypted_hint":
      "En los chats cifrados, tu servidor base no puede ver las menciones, así que es posible que no recibas algunas notificaciones.",
  "home_notif_mentions_only": "Solo menciones y palabras clave",
  "home_notif_mentions_section": "Menciones",
  "home_notif_mismatch_body":
      "Los chats cifrados y sin cifrar usan ajustes distintos. El modo que elijas abajo se aplicará a ambos.",
  "home_notif_mismatch_title": "Los ajustes no coinciden",
  "home_notif_notify_me_for": "Notificarme sobre",
  "home_notif_push_unavailable":
      "La configuración push no está disponible en este momento",
  "home_notif_room_mentions": "Menciones de @room",
  "home_notif_update_error":
      "Se produjo un error al actualizar el ajuste de notificaciones.",
  "home_profile_avatar_remove_error": "No se pudo eliminar tu avatar.",
  "home_profile_avatar_too_large": "Elige una imagen de menos de 10 MB.",
  "home_profile_avatar_update_error": "No se pudo actualizar tu avatar.",
  "home_profile_change_password": "Cambiar contraseña",
  "home_profile_change_photo": "Cambiar foto",
  "home_profile_confirm_new_password": "Confirmar contraseña nueva",
  "home_profile_copy_matrix_id": "Copiar Matrix ID",
  "home_profile_current_password": "Contraseña actual",
  "home_profile_delegated_footer":
      "Tu proveedor gestiona tu cuenta. Cambia allí tu contraseña, correo y sesiones.",
  "home_profile_display_name": "Nombre visible",
  "home_profile_load_error":
      "No se pudo cargar tu perfil. Comprueba tu conexión.",
  "home_profile_manage_account": "Gestionar cuenta",
  "home_profile_matrix_id": "Matrix ID",
  "home_profile_matrix_id_copied": "Matrix ID copiado",
  "home_profile_name_error": "No se pudo actualizar tu nombre visible.",
  "home_profile_new_password": "Contraseña nueva",
  "home_profile_other_sessions_stay": "Tus otras sesiones seguirán iniciadas.",
  "home_profile_password_change_error":
      "No se pudo cambiar tu contraseña. Comprueba la contraseña actual.",
  "home_profile_password_changed": "Contraseña cambiada.",
  "home_profile_password_disallowed_footer":
      "Tu servidor base no permite cambiar la contraseña aquí.",
  "home_profile_password_too_short": "Usa al menos 8 caracteres.",
  "home_profile_passwords_mismatch": "Las contraseñas no coinciden.",
  "home_profile_photos_error": "No se pudieron abrir tus fotos.",
  "home_profile_remove_photo": "Eliminar foto",
  "home_profile_save_display_name": "Guardar nombre visible",
  "home_profile_title": "Perfil",
  "home_profile_unavailable": "Perfil no disponible",
  "home_room_menu_add_favourite": "Añadir a favoritos",
  "home_room_menu_add_to_folder": "Añadir a carpeta…",
  "home_room_menu_chat_picture": "Imagen del chat…",
  "home_room_menu_copy_link": "Copiar enlace de la sala",
  "home_room_menu_leave_conversation": "Salir de la conversación",
  "home_room_menu_leave_room": "Salir de la sala",
  "home_room_menu_lock_chat": "Bloquear chat",
  "home_room_menu_mark_low_priority": "Marcar como prioridad baja",
  "home_room_menu_mark_read": "Marcar como leído",
  "home_room_menu_mark_unread": "Marcar como no leído",
  "home_room_menu_mute": "Silenciar notificaciones",
  "home_room_menu_pin": "Fijar arriba",
  "home_room_menu_remove_favourite": "Quitar de favoritos",
  "home_room_menu_remove_low_priority": "Quitar de prioridad baja",
  "home_room_menu_subtitle": "Acciones de la sala",
  "home_room_menu_unlock_chat": "Desbloquear chat",
  "home_room_menu_unmute": "Activar notificaciones",
  "home_room_menu_unpin": "Dejar de fijar arriba",
  "home_sessions_confirm_password_body":
      "Introduce la contraseña de tu cuenta para cerrar sesiones.",
  "home_sessions_confirm_password_title": "Confirma que eres tú",
  "home_sessions_current_section": "Sesión actual",
  "home_sessions_delegated_footer":
      "El proveedor de tu cuenta gestiona el cierre de sesión; irás a su página.",
  "home_sessions_last_active_days": "Última actividad hace {count} días",
  "home_sessions_last_active_hours": "Última actividad hace {count} h",
  "home_sessions_last_active_inactive":
      "Última actividad hace más de 90 días (inactiva)",
  "home_sessions_last_active_just_now": "Última actividad ahora mismo",
  "home_sessions_last_active_minutes": "Última actividad hace {count} min",
  "home_sessions_last_activity_unknown": "Última actividad desconocida",
  "home_sessions_load_error": "No se pudieron cargar tus sesiones.",
  "home_sessions_no_others": "No hay otras sesiones",
  "home_sessions_not_verified": "Sin verificar",
  "home_sessions_options_tooltip": "Opciones de la sesión",
  "home_sessions_other_footer": "Cierra cualquier sesión que no reconozcas.",
  "home_sessions_other_section": "Otras sesiones",
  "home_sessions_refresh_tooltip": "Actualizar sesiones",
  "home_sessions_rename": "Cambiar nombre",
  "home_sessions_rename_error": "No se pudo cambiar el nombre de la sesión.",
  "home_sessions_rename_label": "Nombre de la sesión",
  "home_sessions_rename_title": "Cambiar nombre de la sesión",
  "home_sessions_sign_out_all_others": "Cerrar todas las demás sesiones",
  "home_sessions_sign_out_error":
      "No se pudo cerrar sesión. Comprueba tu contraseña e inténtalo de nuevo.",
  "home_sessions_sign_out_one_body":
      "Se cerrará esta sesión y perderá el acceso a los mensajes cifrados, salvo que sus claves tengan copia de seguridad.",
  "home_sessions_sign_out_one_title": "¿Cerrar la sesión {name}?",
  "home_sessions_sign_out_others_body":
      "{count, plural, one{Se cerrará {count} sesión más.} other{Se cerrarán las otras {count} sesiones.}}",
  "home_sessions_sign_out_others_title": "¿Cerrar las demás sesiones?",
  "home_sessions_signed_out_one": "Sesión cerrada.",
  "home_sessions_signed_out_others": "Se cerraron las demás sesiones.",
  "home_sessions_title": "Dispositivos",
  "home_sessions_unsupported_auth":
      "Tu servidor base requiere otro paso de inicio de sesión. Usa otro cliente o la página de tu cuenta.",
  "home_sessions_verified": "Verificado",
  "home_sign_out_anyway": "Cerrar sesión de todos modos",
  "home_sign_out_backup_ok_body":
      "Asegúrate de tener siempre acceso a otro dispositivo verificado o a tu clave de recuperación para no perder tu historial de chats cifrados.",
  "home_sign_out_checking_backup":
      "Comprobando la copia de seguridad de tus claves…",
  "home_sign_out_error": "No se pudo cerrar sesión. Inténtalo de nuevo.",
  "home_sign_out_no_backup_body":
      "La copia de seguridad de claves no está activada. Si cierras sesión, necesitarás una clave de recuperación para confirmar tu identidad digital y restaurar tus chats cifrados la próxima vez que inicies sesión. Configura primero la recuperación en Ajustes → Seguridad.",
  "home_sign_out_no_backup_title":
      "Estás a punto de perder el acceso a tus chats cifrados",
  "home_sign_out_title": "¿Cerrar sesión?",
  "home_sign_out_unknown_backup_body":
      "Parallax no pudo comprobar la copia de seguridad de tus claves. Asegúrate de tener tu clave de recuperación antes de cerrar sesión o podrías perder el acceso al historial cifrado.",
  "home_spaces_all_chats": "Todos los chats",
  "home_spaces_new_space": "Nuevo espacio",
  "home_spaces_options_tooltip":
      "Mantén pulsado para ver las opciones del espacio",
  "home_this_device": "Este dispositivo",
  "home_tile_broadcast_tooltip": "Canal de difusión",
  "home_tile_copy_code_button": "Copiar «{code}»",
  "home_tile_copy_code_semantic": "Copiar código {code}",
  "home_tile_failed_send_tooltip": "Mensaje no enviado",
  "home_tile_invite_badge": "INVITACIÓN",
  "home_tile_invited_dm": "Te ha invitado a chatear",
  "home_tile_invited_room": "Te ha invitado a unirte",
  "home_tile_locked_chat": "Chat bloqueado",
  "home_tile_mentioned_tooltip": "Te han mencionado",
  "home_tile_muted_tooltip": "Notificaciones silenciadas",
  "home_tile_no_messages": "Aún no hay mensajes",
  "home_time_yesterday": "Ayer",
  "home_unavailable": "No disponible",
  "home_weekday_fri": "vie",
  "home_weekday_mon": "lun",
  "home_weekday_sat": "sáb",
  "home_weekday_sun": "dom",
  "home_weekday_thu": "jue",
  "home_weekday_tue": "mar",
  "home_weekday_wed": "mié",
  "home_whats_new_title": "Novedades de {version}",
  "inbox_decline_invite_title": "¿Rechazar la invitación a {name}?",
  "inbox_decline_invite_body":
      "No podrás unirte a menos que te vuelvan a invitar.",
  "inbox_decline_invite_action": "Rechazar invitación",
  "inbox_decline_invite_failed": "No se pudo rechazar esta invitación.",
  "inbox_app_lock_pin_required":
      "Configura primero un PIN de bloqueo de la app en Ajustes → Seguridad.",
  "inbox_room_link_copied": "Enlace de la sala copiado",
  "inbox_copy_link_failed": "No se pudo copiar el enlace.",
  "inbox_leave_room_failed": "No se pudo salir de esta sala.",
  "inbox_update_favourites_failed": "No se pudieron actualizar los favoritos.",
  "inbox_update_low_priority_failed":
      "No se pudo actualizar la prioridad baja.",
  "inbox_pin_note_failed": "No se pudo cambiar si Nota personal está fijada.",
  "inbox_change_notifications_failed":
      "No se pudieron cambiar las notificaciones de esta sala.",
  "inbox_update_unread_failed":
      "No se pudo actualizar el estado de no leído de esta sala.",
  "inbox_dismiss_suggestion_failed":
      "No se pudo descartar esta sugerencia. Inténtalo de nuevo.",
  "inbox_explore_space_rooms": "Explorar las salas de este espacio",
  "inbox_leave_space_title": "¿Salir de {name}?",
  "inbox_start_chat_failed":
      "No se pudo iniciar esta conversación. Inténtalo de nuevo.",
  "inbox_new_conversation": "Nueva conversación",
  "inbox_matrix_user_id_label": "ID de usuario de Matrix",
  "inbox_start_chat": "Iniciar chat",
  "inbox_invalid_user_id":
      "Introduce un ID de usuario de Matrix completo, como @alex:example.org.",
  "inbox_room_creation_unconfirmed_snack":
      "No se confirmó la creación de la sala. Revisa la bandeja de entrada antes de volver a intentarlo.",
  "inbox_room_created_sync_wait":
      "Sala creada. La sincronización aún no está lista; vuelve a comprobar la sala creada.",
  "inbox_copy_code_failed": "No se pudo copiar el código.",
  "inbox_code_copied": "Código copiado",
  "inbox_search_local_failed":
      "No se pudo buscar en el historial de este dispositivo.",
  "inbox_search_server_failed":
      "No se pudieron buscar mensajes en este servidor.",
  "inbox_load_more_matches_failed": "No se pudieron cargar más resultados.",
  "inbox_jump_to_message_failed":
      "No se pudo ir a ese mensaje. Se abrirá la sala.",
  "inbox_no_matches_title": "Aún no hay resultados",
  "inbox_no_matches_sub": "Prueba con otra búsqueda.",
  "inbox_show_all_chats": "Mostrar los {count} chats",
  "inbox_message_matches": "Mensajes encontrados",
  "inbox_search_min_chars":
      "Escribe al menos dos caracteres para buscar mensajes.",
  "inbox_no_matching_messages": "No hay mensajes que coincidan.",
  "inbox_load_more_messages": "Cargar más mensajes",
  "inbox_opening": "Abriendo…",
  "inbox_in_thread": "En un hilo",
  "inbox_select_conversation": "Selecciona una conversación",
  "inbox_select_conversation_sub":
      "Elige un chat de la lista para empezar a leer.",
  "inbox_tagline": "TU ESPACIO PARA CONECTAR",
  "inbox_hide_search": "Ocultar búsqueda de conversaciones",
  "inbox_search_conversations": "Buscar conversaciones",
  "inbox_create_room": "Crear sala",
  "inbox_hide_options": "Ocultar opciones",
  "inbox_show_options": "Mostrar opciones",
  "inbox_rooms_pill": "{count} SALAS",
  "inbox_syncing_pill": "SINCRONIZANDO",
  "inbox_sync_error_pill": "ERROR DE SINCRONIZACIÓN",
  "inbox_zero_rooms_pill": "0 SALAS",
  "inbox_folder_empty_title": "Aún no hay chats en esta carpeta",
  "inbox_folder_empty_sub":
      "Mantén pulsado un chat y elige Añadir a carpeta…, o mantén pulsada la pestaña de la carpeta para editarla.",
  "inbox_room_not_created": "Sala no creada",
  "inbox_room_creation_not_confirmed": "Creación de la sala sin confirmar",
  "inbox_waiting_room_ack": "Esperando la confirmación de la sala…",
  "inbox_room_creation_uncertain_body":
      "Es posible que la solicitud ya haya creado una sala. Revisa la bandeja de entrada; no se enviará una segunda solicitud. Si la confirmación llega más tarde, se conservará.",
  "inbox_waiting_room_sync": "Esperando la sincronización de la sala…",
  "inbox_room_created": "Sala creada",
  "inbox_open_created_room": "Abrir sala creada",
  "inbox_saved_messages": "Mensajes guardados",
  "inbox_search_hint": "Buscar personas, salas y mensajes",
  "inbox_clear_search": "Borrar búsqueda",
  "inbox_clear_filters": "Quitar filtros",
  "inbox_expanded_eyebrow": "Lo bueno",
  "inbox_showing_narrowing": "Mostrando {filters}",
  "inbox_no_rooms_title": "No se encontraron salas",
  "inbox_no_rooms_sub":
      "Sincronizado como {account}. No se recibieron salas ni invitaciones.",
  "inbox_this_account": "esta cuenta",
  "inbox_refresh_rooms": "Actualizar salas",
  "inbox_edit_folder": "Editar carpeta",
  "inbox_room_name_label": "Nombre de la sala",
  "inbox_encrypted_room": "Sala cifrada",
  "inbox_encrypted_room_on_sub":
      "Sala privada. El cifrado no se puede desactivar después.",
  "inbox_encrypted_room_off_sub":
      "Sala privada sin cifrado de extremo a extremo.",
  "inbox_message_requests_count":
      "{count, plural, one{{count} solicitud de mensaje} other{{count} solicitudes de mensajes}}",
  "inbox_searching": "Buscando…",
  "file_preview_opening_preview": "Abriendo vista previa…",
  "file_preview_load_failed": "No se pudo cargar este archivo.",
  "file_preview_check_connection":
      "Comprueba tu conexión e inténtalo de nuevo.",
  "file_preview_truncated_note":
      "Esta vista previa muestra el principio del archivo. Guárdalo o compártelo para ver el resto.",
  "file_preview_slide_number": "Diapositiva {number}",
  "file_preview_more_rows": "{count} filas más",
  "file_preview_showing_rows": "Mostrando {shown} de {total} filas",
  "file_preview_row_count":
      "{count, plural, one{{count} fila} other{{count} filas}}",
  "file_preview_column_count":
      "{count, plural, one{{count} columna} other{{count} columnas}}",
  "file_preview_start_of_sheet": "principio de la hoja",
  "file_preview_sheet_number": "Hoja {number}",
  "file_preview_cell_ref": "Celda {cell}",
  "file_preview_sheet_empty": "Esta hoja está vacía.",
  "file_preview_loading_preview": "Cargando vista previa",
  "file_preview_preview_of": "Vista previa de {name}",
  "file_preview_opening_pdf": "Abriendo PDF…",
  "file_preview_pdf_locked_title": "Este PDF está protegido con contraseña.",
  "file_preview_pdf_locked_detail":
      "Guárdalo o compártelo para abrirlo en otra aplicación.",
  "file_preview_page_number": "Página {page}",
  "file_preview_page_of_total": "Página {page} de {total}",
  "file_preview_page_draw_failed":
      "No se pudo mostrar la página {page}. Toca para reintentar.",
  "media_editor_edit_failed": "No se pudo editar esta imagen.",
  "media_editor_cancel_tooltip": "Cancelar edición de la imagen",
  "media_editor_title": "Editar imagen",
  "media_editor_unsupported_format":
      "Este formato de imagen no se puede editar.",
  "media_editor_markup_colour_tooltip": "Color de anotación: {colour}",
  "media_editor_crop_tooltip": "Recortar imagen",
  "media_editor_draw_tooltip": "Dibujar en la imagen",
  "media_editor_rotate_tooltip": "Girar imagen",
  "media_editor_undo_tooltip": "Deshacer anotación",
  "media_editor_reset_crop_tooltip": "Restablecer recorte",
  "media_editor_crop_hint":
      "Arrastra las esquinas del recorte o mueve la selección",
  "media_editor_draw_hint": "Dibuja dentro del recorte seleccionado",
  "media_preparing_to_share": "Preparando para compartir…",
  "media_share_failed": "No se pudo compartir este archivo.",
  "media_delete_file_title": "¿Eliminar archivo?",
  "media_delete_file_body":
      "Este archivo se eliminará de la sala y los miembros ya no tendrán acceso a él.",
  "media_delete_failed": "No se pudo eliminar este archivo.",
  "media_month_1": "enero",
  "media_month_2": "febrero",
  "media_month_3": "marzo",
  "media_month_4": "abril",
  "media_month_5": "mayo",
  "media_month_6": "junio",
  "media_month_7": "julio",
  "media_month_8": "agosto",
  "media_month_9": "septiembre",
  "media_month_10": "octubre",
  "media_month_11": "noviembre",
  "media_month_12": "diciembre",
  "media_am": "a. m.",
  "media_pm": "p. m.",
  "media_uploaded_date_format":
      "{day} de {month} de {year}, {hour}:{minute} {period}",
  "media_gallery_month_year": "{month} de {year}",
  "media_file_info": "Información del archivo",
  "media_info_name": "Nombre",
  "media_info_uploaded_by": "Subido por",
  "media_info_uploaded_on": "Fecha de subida",
  "media_info_format": "Formato",
  "media_info_size": "Tamaño",
  "media_info_dimensions": "Dimensiones",
  "media_info_duration": "Duración",
  "media_info_caption": "Descripción",
  "media_video_play_failed": "No se pudo reproducir este vídeo.",
  "media_pause_video": "Pausar vídeo",
  "media_play_video": "Reproducir vídeo",
  "media_fullscreen_video": "Vídeo a pantalla completa",
  "media_pause": "Pausar",
  "media_play": "Reproducir",
  "media_voice_message": "Mensaje de voz",
  "media_voice_message_semantics": "Mensaje de voz, {duration}",
  "media_playback_speed_semantics":
      "Velocidad de reproducción: {speed}. Toca para cambiarla.",
  "media_sticker_semantics": "Sticker: {description}",
  "media_save_file_tooltip": "Guardar {name}",
  "media_attachment_fallback": "Archivo adjunto",
  "media_file_type_fallback": "ARCHIVO",
  "media_and_files": "Multimedia y archivos",
  "media_and_files_subtitle": "Imágenes, vídeos, archivos y mensajes de voz",
  "media_save_image": "Guardar imagen",
  "media_gallery_tab_files": "Archivos",
  "media_gallery_loading_media": "Cargando multimedia…",
  "media_gallery_loading_files": "Cargando archivos…",
  "media_gallery_load_failed":
      "Comprueba tu conexión a internet e inténtalo de nuevo.",
  "media_gallery_empty_media_title": "Aún no se ha subido contenido multimedia",
  "media_gallery_empty_files_title": "Aún no se han subido archivos",
  "media_gallery_empty_media_body":
      "Aquí se mostrarán las imágenes y los vídeos que se suban a esta sala.",
  "media_gallery_empty_files_body":
      "Aquí se mostrarán los documentos, archivos de audio y mensajes de voz que se suban a esta sala.",
  "media_gallery_no_more_media": "No hay más contenido multimedia",
  "media_gallery_no_more_files": "No hay más archivos",
  "media_gallery_video_semantics": "Vídeo: {name}",
  "media_gallery_image_semantics": "Imagen: {name}",
  "media_gallery_more_options_for": "Más opciones para {name}",
  "media_settings_uploads": "Subidas",
  "media_settings_optimise_images_title":
      "Optimizar la calidad de las imágenes al subirlas",
  "media_settings_optimise_images_subtitle":
      "Optimiza las imágenes automáticamente para que se suban más rápido y ocupen menos.",
  "media_settings_video_quality_title": "Calidad de subida de vídeos",
  "media_settings_video_quality_subtitle":
      "Los vídeos de hasta 100 MB y 1080p se envían tal como se grabaron. Los más grandes se comprimen a 720p para que quepan (hasta unos 20 minutos).",
  "media_viewer_close_tooltip": "Cerrar multimedia",
  "media_viewer_sender_position": "{sender} · {current} de {total}",
  "media_viewer_session_ended": "Esta sesión multimedia ha finalizado.",
  "media_viewer_cannot_preview":
      "No se puede previsualizar este archivo. Guárdalo o compártelo para abrirlo en otra aplicación.",
  "media_thumbnails_signed_out_error":
      "No se pueden guardar miniaturas en este momento. Comprueba que has iniciado sesión.",
  "media_thumbnails_stopped_signed_out":
      "Se ha detenido porque has cerrado sesión.",
  "media_thumbnails_clear_title": "¿Borrar las miniaturas guardadas?",
  "media_thumbnails_clear_body":
      "Las imágenes y vistas previas se volverán a descargar cuando abras los chats o la próxima vez que sincronices las miniaturas.",
  "media_thumbnails_clear_failed":
      "No se pudieron borrar las miniaturas guardadas.",
  "media_thumbnails_section": "Miniaturas sin conexión",
  "media_thumbnails_sync_title": "Sincronizar miniaturas",
  "media_thumbnails_sync_subtitle":
      "Guarda en este dispositivo las imágenes de chats y perfiles y las vistas previas de fotos, stickers y vídeos de todos los chats, para que aparezcan al instante, incluso sin conexión. Consume datos; mejor con Wi-Fi.",
  "media_thumbnails_saved_on_device": "Guardado en este dispositivo",
  "media_thumbnails_checking": "Comprobando…",
  "media_thumbnails_nothing_saved": "Aún no hay nada guardado",
  "media_thumbnails_usage":
      "{size} · {count, plural, one{{formattedCount} archivo} other{{formattedCount} archivos}}",
  "media_thumbnails_footnote":
      "Las imágenes que ves también se guardan automáticamente. Las vistas previas de los chats cifrados permanecen cifradas en el dispositivo, y todo lo guardado se elimina al cerrar sesión.",
  "media_thumbnails_finding_chats": "Buscando tus chats…",
  "media_thumbnails_progress_chats": "{done} de {total} chats · {counts}",
  "media_thumbnails_stop": "Detener",
  "media_thumbnails_sync_again": "Sincronizar de nuevo",
  "media_thumbnails_start_sync": "Iniciar sincronización",
  "media_thumbnails_count_saved": "guardadas: {count}",
  "media_thumbnails_count_already_saved": "ya guardadas: {count}",
  "media_thumbnails_count_failed": "con error: {count}",
  "media_thumbnails_error_with_counts": "{error} {counts}.",
  "media_thumbnails_stopped_summary":
      "Detenido tras {done} de {total} chats: {counts}.",
  "media_thumbnails_done": "Listo: {counts}.",
  "media_thumbnails_done_with_failures":
      "Listo: {counts}. Las que han fallado se volverán a intentar la próxima vez.",
  "media_video_note_record_failed": "No se pudo grabar la nota de vídeo.",
  "media_video_note": "Nota de vídeo",
  "media_video_compression_failed": "No se pudo comprimir el vídeo",
  "media_video_compression_unavailable":
      "La compresión de vídeo no está disponible aquí",
  "media_room_limit": "Este chat acepta archivos adjuntos de hasta {max}.",
  "media_minutes_count":
      "{count, plural, one{{count} minuto} other{{count} minutos}}",
  "media_video_too_large_no_compress":
      "Este vídeo supera los 100 MB y no se puede comprimir aquí.",
  "media_video_too_long":
      "Este vídeo es demasiado largo para enviarlo. Los vídeos pueden durar hasta unos {maxLength}.",
  "accounts_add": "Añadir cuenta",
  "accounts_count_on_device":
      "{count, plural, one{{count} cuenta en este dispositivo} other{{count} cuentas en este dispositivo}}",
  "accounts_new_account": "Cuenta nueva",
  "accounts_sign_in_another": "Iniciar sesión en otra cuenta de Matrix",
  "accounts_switch_or_add": "Cambiar o añadir cuenta",
  "accounts_title": "Cuentas",
  "app_fonts_desc_atkinson": "Diseñada para lectores con baja visión",
  "app_fonts_desc_bitter": "Serifa egipcia robusta",
  "app_fonts_desc_caveat": "Manuscrita",
  "app_fonts_desc_comicneue": "Letra de cómic informal",
  "app_fonts_desc_figtree": "Limpia y cercana",
  "app_fonts_desc_jetbrainsmono": "Monoespaciada, como el código",
  "app_fonts_desc_josefinsans": "Elegante y clásica",
  "app_fonts_desc_karla": "Grotesca con personalidad",
  "app_fonts_desc_lexend": "Ancha y fácil de leer",
  "app_fonts_desc_librebaskerville": "Serifa clásica de libro",
  "app_fonts_desc_lora": "Serifa caligráfica",
  "app_fonts_desc_manrope": "Nítida y abierta",
  "app_fonts_desc_nunito": "Suave y redondeada",
  "app_fonts_desc_outfit": "Geométrica y moderna",
  "app_fonts_desc_quicksand": "Ligera y redondeada",
  "app_fonts_desc_spacegrotesk": "La fuente propia de Parallax",
  "app_fonts_desc_system": "La fuente de tu dispositivo",
  "app_fonts_subtitle":
      "Se usa en todas las pantallas de Parallax. Los mensajes enviados con una fuente de mensaje la conservan.",
  "app_fonts_system_label": "Sistema",
  "app_fonts_title": "Fuente",
  "auto_self_name": "Yo",
  "bug_report_copied": "Informe copiado al portapapeles.",
  "bug_report_copy": "Copiar informe",
  "bug_report_description_hint":
      "Describe el problema y los pasos para reproducirlo…",
  "bug_report_description_label": "¿Qué ha fallado?",
  "bug_report_hide_logs":
      "{count, plural, one{Ocultar {count} línea de registro} other{Ocultar {count} líneas de registro}}",
  "bug_report_include_logs": "Incluir registros de diagnóstico",
  "bug_report_include_logs_subtitle":
      "Depurados en tu dispositivo: se ocultan los tokens, las contraseñas y las claves.",
  "bug_report_no_logs": "(aún no hay registros)",
  "bug_report_prepare_error": "No se pudo preparar el informe.",
  "bug_report_preparing": "Preparando…",
  "bug_report_preview_logs":
      "{count, plural, one{Ver {count} línea de registro} other{Ver {count} líneas de registro}}",
  "bug_report_row_subtitle":
      "Describe un problema y adjunta registros depurados",
  "bug_report_shake_subtitle":
      "Abre la pantalla de informe al agitar el teléfono",
  "bug_report_shake_title": "Agitar para informar de un problema",
  "bug_report_share": "Compartir informe",
  "bug_report_share_subject": "Informe de problema de Parallax",
  "bug_report_title": "Informar de un problema",
  "catch_up_banner":
      "{count, plural, one{Ponte al día con {count} mensaje no leído} other{Ponte al día con {count} mensajes no leídos}}",
  "catch_up_empty_highlights":
      "Sin menciones, preguntas ni encuestas: solo conversación.",
  "catch_up_media_and_links":
      "Compartido: {media} multimedia · {links, plural, one{{links} enlace} other{{links} enlaces}}",
  "catch_up_most_active": "Más activos: {senders}",
  "catch_up_privacy_note":
      "Resumido en tu dispositivo. No se ha enviado nada a ningún servidor.",
  "catch_up_section_mentions": "Te han mencionado",
  "catch_up_section_polls": "Encuestas",
  "catch_up_section_questions": "Preguntas",
  "catch_up_section_threads": "Hilos activos",
  "catch_up_sheet_title": "Ponte al día · {room}",
  "catch_up_summary_counts":
      "{messages, plural, one{{messages} mensaje no leído} other{{messages} mensajes no leídos}} de {senders, plural, one{{senders} persona} other{{senders} personas}}.",
  "catch_up_thread_replies":
      "{snippet} ({count, plural, one{{count} respuesta} other{{count} respuestas}})",
  "chat_export_confirm_action": "Exportar",
  "chat_export_confirm_body":
      "El archivo exportado es texto sin cifrar y ya no tiene cifrado de extremo a extremo. Cualquiera que lo obtenga podrá leerlo. ¿Continuar?",
  "chat_export_confirm_title": "La exportación no está cifrada",
  "chat_export_error": "No se pudo exportar el chat. Inténtalo de nuevo.",
  "chat_export_exporting": "Exportando…",
  "chat_export_format_heading": "Formato",
  "chat_export_format_html": "HTML con estilo (.html)",
  "chat_export_format_text": "Texto sin formato (.txt)",
  "chat_export_format_zip": "ZIP con multimedia (.zip)",
  "chat_export_format_zip_subtitle":
      "Incluye hasta 50 fotos, vídeos y archivos",
  "chat_export_html_meta":
      "Exportado: {time} · {count, plural, one{{count} mensaje} other{{count} mensajes}}",
  "chat_export_html_title": "{room} — Exportación de Parallax",
  "chat_export_html_warning":
      "Esta exportación es texto sin cifrar. Guárdala en un lugar seguro.",
  "chat_export_intro":
      "Exporta {room} como un archivo que puedes guardar o compartir.",
  "chat_export_last_n": "Últimos {count}",
  "chat_export_no_messages": "No hay mensajes para exportar.",
  "chat_export_text_exported": "Exportado: {time}",
  "chat_export_text_header": "Exportación de chat de Parallax",
  "chat_export_text_messages": "Mensajes: {count}",
  "chat_export_text_room": "Sala: {room}",
  "chat_export_text_warning":
      "NOTA: Esta exportación es texto sin cifrar. Guárdala en un lugar seguro.",
  "chat_export_this_room": "esta sala",
  "chat_export_tile_subtitle": "Guarda la conversación como texto, HTML o ZIP",
  "chat_export_title": "Exportar chat",
  "chat_export_warning":
      "Las exportaciones son texto sin cifrar. Guarda el archivo en un lugar seguro: cualquiera que lo obtenga podrá leer la conversación.",
  "chat_lock_biometric_failed":
      "El desbloqueo biométrico ha fallado. Usa tu PIN.",
  "chat_lock_biometric_reason": "Desbloquear chat",
  "chat_lock_chat_locked": "Chat bloqueado",
  "chat_lock_lock_chat": "Bloquear chat",
  "chat_lock_locked_row_subtitle":
      "Vista previa oculta; desbloquéalo para leer",
  "chat_lock_locked_subtitle": "Este chat está bloqueado",
  "chat_lock_pin_label": "PIN",
  "chat_lock_setup_first":
      "Primero configura un PIN de bloqueo de la aplicación en Ajustes → Seguridad.",
  "chat_lock_setup_hint":
      "Configura un PIN de bloqueo de la aplicación en Ajustes → Seguridad para bloquear chats.",
  "chat_lock_unlock": "Desbloquear",
  "chat_lock_unlock_biometrics": "Desbloquear con biometría",
  "chat_lock_unlocked_row_subtitle": "Pedir biometría o tu PIN para abrirlo",
  "chat_lock_unlocking": "Desbloqueando…",
  "chat_lock_wrong_pin": "PIN incorrecto. Inténtalo de nuevo.",
  "gif_animated_emoji": "Emojis animados",
  "gif_catalog_unavailable":
      "El catálogo de GIF no está disponible en esta versión.",
  "gif_clear_search": "Borrar búsqueda",
  "gif_footer_hint": "Toca para enviar · funciona sin conexión",
  "gif_licenses_title": "Licencias de las ilustraciones GIF",
  "gif_no_matches": "Ninguna reacción coincide con «{query}».",
  "gif_reactions_count":
      "{count, plural, one{{count} reacción} other{{count} reacciones}}",
  "gif_search_hint": "Buscar emojis animados",
  "gif_semantics_label": "GIF: {label}",
  "gif_send_error": "No se pudo enviar este GIF.",
  "link_preview_close_fullscreen": "Cerrar vídeo a pantalla completa",
  "link_preview_encrypted_subtitle":
      "Desactivado de forma predeterminada. Si lo activas, tu servidor base podrá ver los enlaces de tus mensajes cifrados.",
  "link_preview_encrypted_title": "Previsualizar enlaces en chats cifrados",
  "link_preview_fullscreen_video": "Vídeo a pantalla completa",
  "link_preview_pause_video": "Pausar vídeo",
  "link_preview_play_video": "Reproducir vídeo",
  "link_preview_semantics": "Vista previa del enlace: {title}",
  "link_preview_settings_title": "Vistas previas de enlaces",
  "link_preview_show_subtitle":
      "Muestra el título y la imagen de la página de los enlaces en los mensajes. La vista previa la obtiene tu servidor base, no tu teléfono.",
  "link_preview_show_title": "Mostrar vistas previas de enlaces",
  "link_preview_video_error":
      "No se pudo reproducir este vídeo. Abre el enlace en su lugar.",
  "theme_custom_automatic": "Automático",
  "theme_custom_automatic_note":
      "La opción automática elige negro o blanco, el que mejor se lea.",
  "theme_custom_brightness": "Brillo",
  "theme_custom_bubble_colours_title": "Colores de las burbujas",
  "theme_custom_bubble_heading": "Burbuja",
  "theme_custom_hex_colour": "Color hexadecimal",
  "theme_custom_hex_error": "Usa #RRGGBB",
  "theme_custom_hue": "Tono",
  "theme_custom_preview_incoming": "¿Sigue en pie lo del sábado?",
  "theme_custom_preview_outgoing": "¡Sí! Nos vemos a las 10 👋",
  "theme_custom_preview_time": "9:41 a. m.",
  "theme_custom_room_sync_note":
      "Para {room}. Los colores se sincronizan en todos tus dispositivos.",
  "theme_custom_saturation": "Saturación",
  "theme_custom_save_colours_error":
      "No se pudieron guardar los colores. Inténtalo de nuevo.",
  "theme_custom_sender_changed_background":
      "{sender} ha cambiado el fondo del chat",
  "theme_custom_sender_changed_colours":
      "{sender} ha cambiado los colores del chat",
  "theme_custom_sender_changed_theme": "{sender} ha cambiado el tema del chat",
  "theme_custom_sender_removed_theme": "{sender} ha quitado el tema del chat",
  "theme_custom_text_heading": "Texto",
  "theme_custom_their_messages": "Sus mensajes",
  "theme_custom_theme_colour": "Color del tema",
  "theme_custom_you_changed_background": "Has cambiado el fondo del chat",
  "theme_custom_you_changed_colours": "Has cambiado los colores del chat",
  "theme_custom_you_changed_theme": "Has cambiado el tema del chat",
  "theme_custom_you_removed_theme": "Has quitado el tema del chat",
  "theme_custom_your_messages": "Tus mensajes",
  "msg_fonts_default": "Predeterminada",
  "msg_fonts_title": "Fuente de los mensajes",
  "msg_fonts_description":
      "Tus mensajes se envían con esta fuente. La ven quienes usan Parallax; otras aplicaciones muestran la predeterminada.",
  "msg_history_removed_by": "Eliminado por {remover}",
  "msg_history_removed": "Eliminado",
  "msg_history_deleted_title": "Mensaje eliminado",
  "msg_history_edit_title": "Historial de ediciones",
  "msg_history_empty": "No hay ninguna versión anterior en este dispositivo.",
  "msg_history_original": "Original",
  "msg_history_edited": "Editado",
  "msg_requests_separate_title": "Separar solicitudes de mensajes",
  "msg_requests_separate_subtitle":
      "Revisa las invitaciones de remitentes desconocidos en su propia bandeja",
  "msg_requests_accept_error": "No se pudo aceptar la invitación.",
  "msg_requests_decline_error": "No se pudo rechazar la invitación.",
  "msg_requests_title": "Solicitudes de mensajes",
  "msg_requests_empty_title": "No hay solicitudes de mensajes",
  "msg_requests_empty_body":
      "Aquí aparecen las invitaciones de personas con las que no compartes ninguna sala.",
  "msg_requests_invited_chat": "Te ha invitado a chatear",
  "msg_requests_invited_join": "Te ha invitado a unirte",
  "msg_requests_from_sender": "De {sender}",
  "msg_requests_from_unknown": "De un remitente desconocido",
  "msg_requests_hidden_hint":
      "Avatar y remitente ocultos. Toca el avatar para mostrarlos.",
  "msg_requests_decline_block": "Rechazar y bloquear",
  "reminders_notification_title": "Recordatorio",
  "reminders_notification_default_body": "Pediste que te lo recordáramos",
  "reminders_title": "Recordatorios",
  "reminders_channel_description": "Recordatorios de mensajes que has creado",
  "reminders_action_remind_me": "Recordármelo…",
  "reminders_pending_summary":
      "{count, plural, =0{No hay recordatorios pendientes} one{{count} pendiente} other{{count} pendientes}}",
  "reminders_sheet_title": "Recordarme este mensaje",
  "reminders_in_20_min": "En 20 minutos",
  "reminders_in_1_hour": "En 1 hora",
  "reminders_in_3_hours": "En 3 horas",
  "reminders_tomorrow_morning": "Mañana por la mañana",
  "reminders_pick_date_time": "Elegir fecha y hora…",
  "reminders_set_confirmation": "Recordatorio creado.",
  "reminders_due_now": "Ahora",
  "reminders_in_minutes":
      "{count, plural, one{En {count} min} other{En {count} min}}",
  "reminders_in_hours":
      "{count, plural, one{En {count} h} other{En {count} h}}",
  "reminders_empty":
      "Aún no hay recordatorios.\nMantén pulsado un mensaje y elige «Recordármelo».",
  "reminders_fallback_title": "Recordatorio de mensaje",
  "retention_this_room": "esta sala",
  "retention_title": "Mensajes temporales",
  "retention_subtitle_after": "Los mensajes desaparecen después de {duration}",
  "retention_banner_text": "Mensajes temporales: {duration}",
  "retention_duration_days":
      "{count, plural, one{{count} día} other{{count} días}}",
  "retention_duration_hours":
      "{count, plural, one{{count} hora} other{{count} horas}}",
  "retention_duration_minutes":
      "{count, plural, one{{count} minuto} other{{count} minutos}}",
  "retention_load_error": "No se pudo leer el ajuste actual.",
  "retention_custom_hours_error":
      "Introduce un número de horas entre 1 y 8760.",
  "retention_save_error":
      "No se pudo guardar. Comprueba tus permisos e inténtalo de nuevo.",
  "retention_room_intro":
      "Los mensajes de {room} desaparecen después del tiempo elegido.",
  "retention_custom": "Personalizado",
  "retention_hours_label": "Horas",
  "retention_hours_suffix": "horas",
  "retention_disclaimer":
      "No se puede garantizar que los mensajes temporales desaparezcan por completo. Tu servidor base elimina los eventos antiguos y Parallax los oculta aquí, pero otros clientes, los servidores federados y las capturas de pantalla pueden conservar copias. No confíes en esta función para secretos importantes.",
  "stories_not_signed_in": "Sesión no iniciada",
  "stories_encryption_required":
      "Configura el cifrado antes de publicar una historia.",
  "stories_my_story_room_name": "Mi historia",
  "stories_session_changed": "La sesión ha cambiado",
  "stories_story_label": "Historia",
  "stories_write_first": "Escribe primero una historia.",
  "stories_your_story": "Tu historia",
  "stories_pick_photo_error": "No se pudo elegir esa foto.",
  "stories_empty_post_error": "Escribe una historia o añade una foto primero.",
  "stories_post_error": "No se pudo publicar tu historia. Inténtalo de nuevo.",
  "stories_new_title": "Nueva historia",
  "stories_hint": "Comparte un momento…",
  "stories_remove_photo": "Quitar foto",
  "stories_add_photo": "Añadir foto",
  "stories_privacy_note":
      "Las historias desaparecen después de 24 horas. Están cifradas de extremo a extremo y solo las ven las personas con las que las compartes.",
  "stories_posting": "Publicando…",
  "stories_post_button": "Publicar historia",
  "stories_add_story": "Añadir historia",
  "stories_title": "Historias",
  "stories_toggle_subtitle":
      "Mostrar fotos y textos de 24 horas en la parte superior de la bandeja de entrada",
  "stories_load_error": "No se pudieron cargar las historias.",
  "stories_no_active": "No hay historias activas",
  "transcription_unavailable":
      "La transcripción en el dispositivo no está disponible aquí.",
  "transcription_mic_permission_needed":
      "El reconocimiento de voz de Android necesita acceso al micrófono, aunque no se graba nada.",
  "transcription_no_recognizer":
      "Este dispositivo no tiene reconocimiento de voz local.",
  "transcription_no_speech": "No se reconoció ninguna voz.",
  "transcription_language_unavailable":
      "{reason}. Inténtalo de nuevo en un rato.",
  "transcription_language_fallback": "Este idioma no está disponible",
  "transcription_failed": "No se pudo transcribir este mensaje.",
  "transcription_transcribe": "Transcribir",
  "transcription_working": "Transcribiendo…",
  "transcription_semantics_label": "Transcripción: {text}",
  "translation_unavailable":
      "La traducción en el dispositivo no está disponible aquí.",
  "translation_detect_failed": "No se pudo detectar el idioma.",
  "translation_no_result": "No se obtuvo ninguna traducción.",
  "translation_failed": "No se pudo traducir.",
  "translation_lang_en": "Inglés",
  "translation_lang_es": "Español",
  "translation_lang_fr": "Francés",
  "translation_lang_de": "Alemán",
  "translation_lang_pt": "Portugués",
  "translation_lang_it": "Italiano",
  "translation_lang_nl": "Neerlandés",
  "translation_lang_ja": "Japonés",
  "translation_lang_zh": "Chino",
  "translation_lang_ru": "Ruso",
  "translation_lang_ar": "Árabe",
  "translation_lang_hi": "Hindi",
  "translation_translate": "Traducir",
  "translation_consent_title": "Traducción en el dispositivo",
  "translation_consent_body":
      "La traducción se realiza por completo en tu teléfono. La primera vez que traduces a un idioma, se descarga un modelo pequeño (~30 MB). Tus mensajes nunca salen del dispositivo.",
  "translation_failed_retry": "No se pudo traducir. Inténtalo de nuevo.",
  "translation_into": "Al",
  "translation_working": "Traduciendo…",
  "user_status_expiry_never": "No borrar",
  "user_status_expiry_1_hour": "1 hora",
  "user_status_expiry_4_hours": "4 horas",
  "user_status_expiry_today": "Hoy",
  "user_status_label": "Estado",
  "user_status_set_prompt": "Añade un estado o una nota",
  "user_status_title": "Tu estado",
  "user_status_hint": "¿Qué pasa?",
  "user_status_clear_after": "Borrar después de",
  "user_status_save": "Guardar estado",
  "widgets_host_title": "Apps y widgets",
  "widgets_host_count_summary":
      "{count, plural, =0{Integraciones y widgets personalizados} one{{count} widget} other{{count} widgets}}",
  "widgets_host_this_room": "esta sala",
  "widgets_host_add_title": "Añadir widget",
  "widgets_host_name_label": "Nombre",
  "widgets_host_url_label": "URL HTTPS",
  "widgets_host_personal_title": "Solo para mí",
  "widgets_host_personal_subtitle":
      "Si no, se añade para todas las personas de la sala",
  "widgets_host_invalid_input": "Introduce un nombre y una URL HTTPS válida.",
  "widgets_host_add_error":
      "No se pudo añadir el widget. Comprueba tus permisos.",
  "widgets_host_remove_error": "No se pudo eliminar el widget.",
  "widgets_host_empty":
      "Aún no hay widgets.\nAñade una integración o un widget personalizado con el botón +.",
  "widgets_host_host_personal": "{host} · solo para mí",
  "widgets_host_load_error": "No se pudo cargar el widget.",
  "widgets_host_consent_room_title":
      "¿Permitir que este widget lea información de la sala?",
  "widgets_host_consent_room_body":
      "El widget «{name}» quiere interactuar con esta sala. Concede acceso solo a widgets de confianza.",
  "widgets_host_consent_openid_title":
      "¿Compartir el token de tu cuenta con este widget?",
  "widgets_host_consent_openid_body":
      "El widget «{name}» solicita un token OpenID que identifica tu cuenta. Aprueba solo widgets de confianza.",
  "widgets_host_deny": "Denegar",
  "widgets_host_allow": "Permitir",
  "widgets_host_sandbox_banner":
      "Widget aislado — el acceso está denegado hasta que lo apruebes.",
  "live_loc_am": "a. m.",
  "live_loc_background_note":
      "Parallax sigue compartiendo en segundo plano y muestra una notificación hasta que lo detengas o se acabe el tiempo.",
  "live_loc_card_live_ends": "Ubicación en directo · termina {time}",
  "live_loc_choose_duration":
      "Elige cuánto tiempo quieres compartir tu ubicación en directo.",
  "live_loc_date_time": "{day}/{month} {time}",
  "live_loc_disclaimer":
      "Tu historial de ubicación en directo se guardará en la sala y los miembros podrán verlo cuando termine la sesión.",
  "live_loc_duration_15m": "15 minutos",
  "live_loc_duration_1h": "1 hora",
  "live_loc_duration_8h": "8 horas",
  "live_loc_ended": "La ubicación en directo ha terminado",
  "live_loc_ends_at": "Termina {time}",
  "live_loc_first_and_others":
      "{count, plural, one{{name} y 1 más} other{{name} y {count} más}}",
  "live_loc_gps_disabled":
      "Activa el GPS para usar las funciones de ubicación.",
  "live_loc_marker_last": "Última ubicación conocida de {name}",
  "live_loc_marker_live": "Ubicación en directo de {name}",
  "live_loc_name_you": "{name} (tú)",
  "live_loc_no_maps_app": "Ninguna app pudo abrir esta ubicación.",
  "live_loc_no_permission":
      "No tienes permiso para compartir tu ubicación en directo en esta sala",
  "live_loc_nobody_sharing": "Nadie está compartiendo su ubicación",
  "live_loc_notif_channel": "Ubicación compartida en directo",
  "live_loc_notif_text": "Abre Parallax para dejar de compartir.",
  "live_loc_notif_title": "Parallax está compartiendo tu ubicación en directo",
  "live_loc_on_the_map": "En el mapa",
  "live_loc_open_in_maps": "Abrir en mapas",
  "live_loc_open_settings": "Abrir ajustes",
  "live_loc_others_sharing":
      "{count, plural, one{1 persona más está compartiendo} other{{count} personas más están compartiendo}}",
  "live_loc_people_count":
      "{count, plural, one{1 persona} other{{count} personas}}",
  "live_loc_people_sharing":
      "{count, plural, one{1 persona está compartiendo su ubicación en directo} other{{count} personas están compartiendo su ubicación en directo}}",
  "live_loc_permission_denied":
      "Parallax necesita acceso a tu ubicación para compartirla en directo. Permite el acceso cuando se te pida e inténtalo de nuevo.",
  "live_loc_permission_denied_forever":
      "Parallax no tiene permiso para acceder a tu ubicación. Puedes activarlo en Ajustes.",
  "live_loc_permission_unavailable":
      "Parallax no pudo acceder a tu ubicación. Inténtalo más tarde.",
  "live_loc_pm": "p. m.",
  "live_loc_send_retrying": "No se pudo enviar tu ubicación. Reintentando…",
  "live_loc_share_action": "Compartir ubicación en directo",
  "live_loc_shared_other_device": "Compartida desde otro dispositivo",
  "live_loc_show_on_map": "Mostrar ubicación en directo en el mapa",
  "live_loc_start_error":
      "No se pudo empezar a compartir tu ubicación en directo. Comprueba tu conexión e inténtalo de nuevo.",
  "live_loc_starting": "Iniciando ubicación en directo…",
  "live_loc_stop": "Detener",
  "live_loc_stop_error":
      "No se pudo dejar de compartir tu ubicación en directo. Comprueba tu conexión e inténtalo de nuevo.",
  "live_loc_stop_sharing": "Dejar de compartir",
  "live_loc_title": "Ubicación en directo",
  "live_loc_tomorrow_time": "mañana {time}",
  "live_loc_two_sharers": "{first} y {second}",
  "live_loc_until_time": "Hasta {time}",
  "live_loc_updated_and_ends": "{updated} · termina {time}",
  "live_loc_updated_days_ago": "Actualizada hace {count} d",
  "live_loc_updated_hours_ago": "Actualizada hace {count} h",
  "live_loc_updated_just_now": "Actualizada ahora mismo",
  "live_loc_updated_min_ago": "Actualizada hace {count} min",
  "live_loc_waiting": "Esperando la ubicación en directo…",
  "live_loc_you_are_sharing": "Estás compartiendo tu ubicación en directo",
  "notifs_audio": "Audio",
  "notifs_call_started": "Llamada iniciada",
  "notifs_channel_calls": "Llamadas",
  "notifs_channel_calls_desc": "Llamadas entrantes",
  "notifs_channel_messages_desc": "Mensajes y menciones",
  "notifs_check_battery_error":
      "No se pudo leer el estado de la optimización de batería.",
  "notifs_check_battery_exempt":
      "Parallax está excluida de la optimización de batería.",
  "notifs_check_battery_fix": "Excluir",
  "notifs_check_battery_na":
      "No hay optimización de batería en esta plataforma.",
  "notifs_check_battery_restricted":
      "Android puede detener Parallax en segundo plano.",
  "notifs_check_battery_title": "Optimización de batería",
  "notifs_check_connection_fix": "Iniciar",
  "notifs_check_connection_na": "No se aplica en esta plataforma.",
  "notifs_check_connection_running":
      "La conexión en segundo plano está activa.",
  "notifs_check_connection_stopped":
      "La conexión en segundo plano no está activa.",
  "notifs_check_connection_title": "Conexión en segundo plano",
  "notifs_check_permission_allowed": "Las notificaciones están permitidas.",
  "notifs_check_permission_blocked":
      "Las notificaciones de Parallax están bloqueadas.",
  "notifs_check_permission_error": "No se pudo leer el estado del permiso.",
  "notifs_check_permission_fix": "Permitir",
  "notifs_check_permission_platform":
      "Lo gestiona la plataforma en este dispositivo.",
  "notifs_check_permission_title": "Permiso de notificaciones",
  "notifs_check_pushers_count":
      "{count, plural, one{1 servicio push registrado en tu servidor base.} other{{count} servicios push registrados en tu servidor base.}}",
  "notifs_check_pushers_error":
      "No se pudo conectar con el servidor base para consultar los servicios push.",
  "notifs_check_pushers_none":
      "No hay servicios push registrados — la conexión integrada entrega las notificaciones.",
  "notifs_check_pushers_signed_out":
      "Inicia sesión para comprobar los servicios push.",
  "notifs_check_pushers_title": "Servicios push del servidor base",
  "notifs_conversation": "Conversación",
  "notifs_copy_code": "Copiar código",
  "notifs_copy_number": "Copiar número",
  "notifs_file": "Archivo",
  "notifs_image": "Imagen",
  "notifs_incoming_call": "Llamada entrante",
  "notifs_invited_chat": "{sender} te ha invitado a chatear",
  "notifs_invited_room": "{sender} te ha invitado a {room}",
  "notifs_location": "📍 Ubicación",
  "notifs_locked_chat": "Chat bloqueado",
  "notifs_mark_as_read": "Marcar como leído",
  "notifs_me": "Yo",
  "notifs_missed_call": "Llamada perdida",
  "notifs_poll": "Encuesta",
  "notifs_poll_ended": "Encuesta finalizada",
  "notifs_poll_question": "Encuesta: {question}",
  "notifs_privacy_note":
      "Las notificaciones push solo contienen los ID de la sala y del evento. Parallax descarga y descifra cada mensaje en este dispositivo antes de mostrarlo. En una pantalla de bloqueo segura, Android oculta el contenido si eliges ocultar las notificaciones sensibles en los ajustes del sistema.",
  "notifs_quick_reply": "Respuesta rápida",
  "notifs_quick_reply_failed":
      "No se pudo enviar tu respuesta. Abre la sala para intentarlo de nuevo.",
  "notifs_quick_reply_pending":
      "La respuesta aún no se ha enviado. Abre Parallax para enviarla.",
  "notifs_reacted_with": "Reaccionó con {reaction}",
  "notifs_save_error": "No se pudieron guardar los ajustes de notificaciones.",
  "notifs_show_content_subtitle":
      "Remitente, texto del mensaje y nombre de la sala. Si está desactivado, las notificaciones solo indican que tienes un mensaje nuevo.",
  "notifs_show_content_title": "Mostrar contenido del mensaje",
  "notifs_show_media_subtitle":
      "Fotos, stickers y miniaturas de vídeo, descargados y descifrados en este dispositivo.",
  "notifs_show_media_title":
      "Mostrar vista previa multimedia en las notificaciones",
  "notifs_someone": "Alguien",
  "notifs_started_live_location":
      "Ha empezado a compartir su ubicación en directo",
  "notifs_sticker": "Sticker",
  "notifs_summary_count":
      "{count, plural, one{1 notificación} other{{count} notificaciones}}",
  "notifs_test_body": "Si puedes ver esto, las notificaciones funcionan.",
  "notifs_test_channel_desc":
      "Notificaciones de prueba de la pantalla de solución de problemas",
  "notifs_test_channel_name": "Prueba de solución de problemas",
  "notifs_test_title": "Notificación de prueba de Parallax",
  "notifs_troubleshoot_intro":
      "Comprobaciones en tiempo real de cómo recibe notificaciones este dispositivo.",
  "notifs_troubleshoot_rerun": "Repetir comprobaciones",
  "notifs_troubleshoot_send_test": "Enviar notificación de prueba",
  "notifs_troubleshoot_sending": "Enviando…",
  "notifs_troubleshoot_subtitle":
      "Comprueba los permisos, la sincronización en segundo plano y los servicios push",
  "notifs_troubleshoot_title": "Solucionar problemas de notificaciones",
  "notifs_unavailable_note":
      "Los ajustes de notificaciones no están disponibles en este dispositivo.",
  "notifs_verification_request": "Solicitud de verificación",
  "notifs_video": "Vídeo",
  "notifs_voice_message": "Mensaje de voz",
  "platform_accept_invitation": "Aceptar invitación",
  "platform_cant_open_link": "Parallax no puede abrir ese enlace.",
  "platform_chat_unavailable": "Ese chat ya no está disponible.",
  "platform_direct_chat": "Chat directo",
  "platform_encrypted": "Cifrado",
  "platform_files_unreadable": "No se pudieron leer esos archivos.",
  "platform_invalid_matrix_link":
      "Introduce un enlace matrix.to o matrix: a una sala o persona.",
  "platform_invite_accept_error":
      "No se pudo aceptar la invitación. Inténtalo de nuevo.",
  "platform_join_error":
      "No se pudo entrar en esta sala. Comprueba tu conexión e inténtalo de nuevo.",
  "platform_join_forbidden":
      "No puedes entrar en esta sala. Es posible que necesites una invitación.",
  "platform_join_not_found":
      "No se pudo encontrar esta sala desde tu servidor.",
  "platform_join_room": "Unirse a la sala",
  "platform_join_space": "Unirse al espacio",
  "platform_join_timeout":
      "La entrada está tardando más de lo esperado. La sala aparecerá en tu lista cuando tu servidor lo confirme.",
  "platform_link_label": "Enlace",
  "platform_link_own_account": "Ese enlace es de tu propia cuenta.",
  "platform_link_points_to_message":
      "Este enlace lleva a un mensaje de esta sala.",
  "platform_links_and_sharing": "Enlaces y uso compartido",
  "platform_mark_read_error": "No se pudo marcar esa conversación como leída.",
  "platform_marked_as_read": "Marcada como leída.",
  "platform_matrix_user": "Usuario de Matrix",
  "platform_member_count":
      "{count, plural, one{1 miembro} other{{count} miembros}}",
  "platform_no_rooms_match": "Ninguna sala coincide con «{query}».",
  "platform_no_rooms_yet":
      "Aún no hay salas. Primero únete a una conversación o inicia una.",
  "platform_open_matrix_link": "Abrir un enlace de Matrix",
  "platform_open_matrix_link_subtitle":
      "Pega el enlace de una sala, un mensaje o un usuario",
  "platform_room_alias_unsupported":
      "No se pueden abrir direcciones de salas en esta sesión.",
  "platform_room_fallback": "Sala",
  "platform_room_invite_only":
      "Solo se puede entrar en esta sala con invitación, así que puede que no puedas unirte sin una.",
  "platform_room_invited": "Te han invitado a esta sala.",
  "platform_room_link": "Enlace de la sala",
  "platform_room_not_found":
      "No se pudo encontrar {room}. Comprueba la dirección o inténtalo más tarde.",
  "platform_search_rooms": "Buscar salas",
  "platform_send_another_room": "O enviar a otra sala",
  "platform_send_to_room": "Enviar a una sala",
  "platform_send_to_target": "Enviar a {room}",
  "platform_share_dropped_size":
      "{count, plural, one{Se ha omitido 1 elemento: los archivos deben ocupar 100 MB o menos, hasta {max} a la vez.} other{Se han omitido {count} elementos: los archivos deben ocupar 100 MB o menos, hasta {max} a la vez.}}",
  "platform_share_dropped_unreadable":
      "{count, plural, one{No se pudo leer 1 elemento y se omitirá.} other{No se pudieron leer {count} elementos y se omitirán.}}",
  "platform_share_files":
      "{count, plural, one{1 archivo} other{{count} archivos}}",
  "platform_share_partial_error": "No se pudieron compartir algunos elementos.",
  "platform_share_photos": "{count, plural, one{1 foto} other{{count} fotos}}",
  "platform_share_room_error":
      "No se pudo compartir en {room}. Inténtalo de nuevo.",
  "platform_share_too_large":
      "Los archivos deben ocupar 100 MB o menos para poder compartirlos.",
  "platform_share_unreadable":
      "No se pudo leer nada de lo que se ha compartido.",
  "platform_share_videos":
      "{count, plural, one{1 vídeo} other{{count} vídeos}}",
  "platform_sharing_desc_android":
      "Comparte fotos, vídeos, archivos y texto con Parallax desde otras aplicaciones. El menú para compartir de Android sugiere tus chats más recientes, salvo que haya un PIN de bloqueo de pantalla. Los enlaces matrix.to y matrix: también se abren aquí.",
  "platform_sharing_desc_apple":
      "En iPhone y iPad, comparte fotos, vídeos, archivos y texto con Parallax desde el menú Compartir. En Mac, aún no se puede compartir arrastrando y soltando. Los enlaces matrix.to y matrix: se abren aquí en ambos casos.",
  "platform_sharing_desc_windows":
      "Comparte fotos, vídeos, archivos y texto con Parallax arrastrándolos a la ventana o abriéndolos con Parallax. Tus chats más recientes aparecen en la lista de accesos directos de la barra de tareas, salvo que haya un PIN de bloqueo de pantalla. Los enlaces matrix.to y matrix: también se abren aquí.",
  "platform_space_link": "Enlace del espacio",
  "platform_start_dm_error":
      "No se pudo iniciar esta conversación. Inténtalo de nuevo.",
  "platform_up_android_only": "UnifiedPush solo está disponible en Android.",
  "platform_up_choose_distributor":
      "Elige qué distribuidor de UnifiedPush usar y vuelve a activar las notificaciones push.",
  "platform_up_distributor_removed":
      "El distribuidor de UnifiedPush elegido ya no está instalado. Elige otro.",
  "platform_up_endpoint_timeout":
      "Tu distribuidor no proporcionó un punto de conexión push en 30 segundos. Ábrelo, asegúrate de que esté conectado e inténtalo de nuevo.",
  "platform_up_fcm_distributor": "Distribuidor FCM",
  "platform_up_gateway_unreachable":
      "No se pudo conectar con {host} para comprobar su pasarela de Matrix. Comprueba tu conexión o introduce manualmente la URL de una pasarela.",
  "platform_up_invalid_endpoint":
      "Tu distribuidor ha devuelto un punto de conexión no válido.",
  "platform_up_no_distributor":
      "No hay ningún distribuidor de UnifiedPush instalado. Instala uno, como ntfy, e inténtalo de nuevo.",
  "platform_up_no_gateway":
      "El servidor de tu distribuidor no ofrece una pasarela de Matrix. Introduce la URL de una pasarela de Matrix (por ejemplo, https://matrix.gateway.unifiedpush.org/_matrix/push/v1/notify) e inténtalo de nuevo.",
  "platform_up_non_https":
      "Tu distribuidor ha proporcionado un punto de conexión sin HTTPS. Introduce manualmente la URL HTTPS de una pasarela de Matrix.",
  "platform_up_reg_action_required":
      "Tu distribuidor requiere tu atención (por ejemplo, iniciar sesión). Ábrelo e inténtalo de nuevo.",
  "platform_up_reg_failed":
      "Tu distribuidor no pudo registrar Parallax. Inténtalo de nuevo.",
  "platform_up_reg_network":
      "Tu distribuidor no pudo completar el registro porque no tiene conexión de red. Inténtalo de nuevo cuando tengas conexión.",
  "platform_up_reg_vapid":
      "Este distribuidor requiere claves VAPID, que las pasarelas de Matrix no usan. Elige otro distribuidor.",
  "platform_up_turned_off": "Se han desactivado las notificaciones push.",
  "platform_up_unregistered":
      "Tu distribuidor de UnifiedPush ha eliminado el registro de Parallax. Vuelve a activar las notificaciones push para registrarte de nuevo.",
  "platform_window_maximize": "Maximizar",
  "platform_window_minimize": "Minimizar",
  "platform_window_restore": "Restaurar",
  "scheduled_am": "a. m.",
  "scheduled_cancel_dialog_body": "No se enviará.",
  "scheduled_cancel_dialog_title": "¿Cancelar este mensaje programado?",
  "scheduled_cancel_message": "Cancelar mensaje",
  "scheduled_cancelled": "Mensaje programado cancelado.",
  "scheduled_count":
      "{count, plural, one{1 mensaje programado} other{{count} mensajes programados}}",
  "scheduled_date_time": "{weekday}, {day} {month}, {time}",
  "scheduled_date_year_time": "{weekday}, {day} {month} {year}, {time}",
  "scheduled_duration_days": "{count, plural, one{1 día} other{{count} días}}",
  "scheduled_duration_hours":
      "{count, plural, one{1 hora} other{{count} horas}}",
  "scheduled_duration_minutes":
      "{count, plural, one{1 minuto} other{{count} minutos}}",
  "scheduled_duration_seconds":
      "{count, plural, one{1 segundo} other{{count} segundos}}",
  "scheduled_empty": "No hay mensajes programados en esta sala.",
  "scheduled_encrypted_list_note":
      "Los mensajes cifrados se cifraron cuando los programaste. Las personas que se unieron después no podrán leerlos.",
  "scheduled_encrypted_note":
      "Se cifra ahora. Las personas que se unan a la sala después de programarlo no podrán leerlo.",
  "scheduled_err_cant_reschedule":
      "Este mensaje no se puede reprogramar desde este dispositivo.",
  "scheduled_err_empty": "Primero escribe un mensaje.",
  "scheduled_err_encryption_unavailable":
      "El cifrado no está disponible en este momento, así que no se ha programado nada.",
  "scheduled_err_future": "Elige una hora futura.",
  "scheduled_err_generic":
      "No se pudo programar este mensaje. Inténtalo de nuevo.",
  "scheduled_err_invalid_response":
      "Tu servidor base dio una respuesta inesperada. Consulta la lista de mensajes programados antes de volver a intentarlo.",
  "scheduled_err_limited":
      "Tu servidor base no acepta más mensajes programados en este momento. Inténtalo más tarde o cancela uno que ya no necesites.",
  "scheduled_err_max_delay":
      "Tu servidor base solo permite programar mensajes con un máximo de {duration} de antelación.",
  "scheduled_err_no_edits": "Las ediciones no se pueden programar.",
  "scheduled_err_not_found": "Este mensaje ya se ha enviado o cancelado.",
  "scheduled_err_not_in_room": "Ya no estás en esta sala.",
  "scheduled_err_probe_failed":
      "No se pudo comprobar si tu servidor base admite mensajes programados.",
  "scheduled_err_reply_unavailable":
      "El mensaje al que respondes ya no está disponible.",
  "scheduled_err_reschedule_both":
      "El original ya se envió y la copia nueva sigue programada. Cancélala desde la lista.",
  "scheduled_err_reschedule_original_remaining":
      "Reprogramado, pero el original sigue programado. Cancélalo desde la lista.",
  "scheduled_err_sent_immediately":
      "Tu servidor base envió este mensaje de inmediato en lugar de programarlo.",
  "scheduled_err_too_far":
      "Es más tarde de lo que permite tu servidor base. Elige una hora anterior.",
  "scheduled_err_unsupported":
      "Tu servidor base no admite mensajes programados.",
  "scheduled_err_within_year": "Elige una hora dentro del próximo año.",
  "scheduled_keep": "Conservar",
  "scheduled_message_fallback": "Mensaje programado",
  "scheduled_month_apr": "abr",
  "scheduled_month_aug": "ago",
  "scheduled_month_dec": "dic",
  "scheduled_month_feb": "feb",
  "scheduled_month_jan": "ene",
  "scheduled_month_jul": "jul",
  "scheduled_month_jun": "jun",
  "scheduled_month_mar": "mar",
  "scheduled_month_may": "may",
  "scheduled_month_nov": "nov",
  "scheduled_month_oct": "oct",
  "scheduled_month_sep": "sept",
  "scheduled_next": "Próximo: {time}",
  "scheduled_pick_date_time": "Elegir fecha y hora…",
  "scheduled_pm": "p. m.",
  "scheduled_preset_30m": "En 30 minutos",
  "scheduled_preset_monday": "Lunes, 9 a. m.",
  "scheduled_preset_tomorrow": "Mañana, 9 a. m.",
  "scheduled_preset_tonight": "Esta tarde, 6 p. m.",
  "scheduled_preset_too_far": "Más tarde de lo que permite tu servidor base",
  "scheduled_preview_unavailable":
      "La vista previa del mensaje no está disponible en este dispositivo.",
  "scheduled_refresh_failed":
      "No se pudo actualizar desde tu servidor base. Se muestra lo guardado en este dispositivo.",
  "scheduled_reschedule": "Reprogramar",
  "scheduled_rescheduled_for": "Reprogramado: {time}.",
  "scheduled_scheduled_for": "Programado: {time}.",
  "scheduled_send_at": "Hora de envío",
  "scheduled_send_later": "Enviar más tarde",
  "scheduled_send_later_ellipsis": "Enviar más tarde…",
  "scheduled_send_now": "Enviar ahora",
  "scheduled_send_on": "Fecha de envío",
  "scheduled_sending_eyebrow": "Envío",
  "scheduled_sent": "Mensaje enviado.",
  "scheduled_title": "Mensajes programados",
  "scheduled_today_time": "Hoy, {time}",
  "scheduled_tomorrow_time": "Mañana, {time}",
  "scheduled_unconfirmed": "Tu servidor base aún no lo ha confirmado.",
  "scheduled_undo_seconds_short": "{seconds} s",
  "scheduled_undo_send_off_desc": "Los mensajes se envían de inmediato.",
  "scheduled_undo_send_on_desc":
      "{seconds, plural, one{Los mensajes esperan 1 segundo antes de enviarse, para que puedas deshacerlos. Se envían de inmediato si sales de la aplicación.} other{Los mensajes esperan {seconds} segundos antes de enviarse, para que puedas deshacerlos. Se envían de inmediato si sales de la aplicación.}}",
  "scheduled_undo_send_title": "Deshacer envío",
  "scheduled_weekday_fri": "vie",
  "scheduled_weekday_mon": "lun",
  "scheduled_weekday_sat": "sáb",
  "scheduled_weekday_sun": "dom",
  "scheduled_weekday_thu": "jue",
  "scheduled_weekday_tue": "mar",
  "scheduled_weekday_wed": "mié",
  "threads_account_changed": "La cuenta ha cambiado. Vuelve a abrir esta sala.",
  "threads_browse_subtitle": "Explora todos los hilos de esta sala",
  "threads_empty_all":
      "Aún no hay hilos en esta sala. Inicia uno desde cualquier mensaje.",
  "threads_empty_mine": "Aún no has participado en ningún hilo de esta sala.",
  "threads_filter_all": "Todos los hilos",
  "threads_filter_mine": "Mis hilos",
  "threads_in_room_semantics": "Hilos de {room}",
  "threads_jump_to_latest": "Ir a lo más reciente",
  "threads_jump_to_latest_error":
      "No se pudieron cargar los mensajes más recientes.",
  "threads_jumped_to_message": "Has saltado a este mensaje",
  "threads_load_error": "No se pudieron cargar los hilos. Inténtalo de nuevo.",
  "threads_load_more": "Cargar más hilos",
  "threads_load_more_error": "No se pudieron cargar más hilos.",
  "threads_open_semantics": "Abrir hilo, {count}",
  "threads_preview_audio": "Audio",
  "threads_preview_file": "Archivo",
  "threads_preview_image": "Imagen",
  "threads_preview_location": "Ubicación",
  "threads_preview_poll": "Encuesta",
  "threads_preview_sticker": "Sticker",
  "threads_preview_video": "Vídeo",
  "threads_preview_voice": "Mensaje de voz",
  "threads_reply_count":
      "{count, plural, one{1 respuesta} other{{count} respuestas}}",
  "threads_search_clear_body":
      "Se eliminan los mensajes ya indexados en este dispositivo. Los mensajes nuevos se vuelven a indexar mientras la búsqueda en el dispositivo esté activada.",
  "threads_search_clear_button": "Borrar índice de búsqueda",
  "threads_search_clear_error": "No se pudo borrar el índice de búsqueda.",
  "threads_search_clear_title":
      "¿Borrar el índice de búsqueda del dispositivo?",
  "threads_search_eyebrow": "Búsqueda de mensajes",
  "threads_search_off_body":
      "Esto elimina el índice de búsqueda guardado en este dispositivo. Los mensajes cifrados dejarán de aparecer en la búsqueda de mensajes.",
  "threads_search_off_title": "¿Desactivar la búsqueda en el dispositivo?",
  "threads_search_privacy_note":
      "Los mensajes cifrados no se pueden buscar en el servidor, así que Parallax mantiene un índice de búsqueda de los mensajes que descifra este dispositivo. El índice nunca sale de este dispositivo. Al igual que el almacén de mensajes de Parallax, se guarda sin cifrar en el almacenamiento privado de la aplicación y se elimina al cerrar sesión o desactivar esta opción. Solo se indexan los mensajes recibidos mientras está activada.",
  "threads_search_toggle_error":
      "No se pudo cambiar la búsqueda en el dispositivo.",
  "threads_search_toggle_subtitle":
      "Incluir salas cifradas en la búsqueda de mensajes",
  "threads_search_toggle_title": "Buscar en el historial de este dispositivo",
  "threads_search_turn_off": "Desactivar",
  "threads_title": "Hilos",
  "threads_unable_to_decrypt": "🔒 No se puede descifrar este mensaje",
  "threads_unavailable": "Los hilos no están disponibles para esta cuenta.",
  "threads_unread_replies": "Respuestas no leídas",
  "threads_unsupported":
      "Este servidor base no ofrece una lista de hilos. Abre el hilo desde su mensaje en la sala.",
  "threads_weekday_fri": "vie",
  "threads_weekday_mon": "lun",
  "threads_weekday_sat": "sáb",
  "threads_weekday_sun": "dom",
  "threads_weekday_thu": "jue",
  "threads_weekday_tue": "mar",
  "threads_weekday_wed": "mié",
  "threads_yesterday": "Ayer",
  "composer_chat_effects": "Efectos de chat",
  "composer_create_link": "Crear un enlace",
  "composer_edit_link": "Editar enlace",
  "composer_effect_confetti_desc": "Envía el mensaje con confeti",
  "composer_effect_fireworks_desc": "Envía el mensaje con fuegos artificiales",
  "composer_effect_hearts_desc": "Envía el mensaje con corazones",
  "composer_effect_rainfall_desc": "Envía el mensaje con lluvia",
  "composer_effect_snowfall_desc": "Envía el mensaje con nieve",
  "composer_effect_space_invaders_desc":
      "Envía el mensaje con un efecto espacial",
  "composer_format_bold": "Aplicar negrita",
  "composer_format_bullet_list": "Activar o desactivar lista con viñetas",
  "composer_format_code_block": "Activar o desactivar bloque de código",
  "composer_format_indent": "Aumentar sangría",
  "composer_format_inline_code": "Aplicar código en línea",
  "composer_format_italic": "Aplicar cursiva",
  "composer_format_link": "Insertar enlace",
  "composer_format_numbered_list": "Activar o desactivar lista numerada",
  "composer_format_quote": "Activar o desactivar cita",
  "composer_format_strikethrough": "Aplicar tachado",
  "composer_format_underline": "Aplicar subrayado",
  "composer_format_unindent": "Reducir sangría",
  "composer_link_invalid":
      "Introduce un enlace válido que empiece por https://, http:// o mailto:.",
  "composer_link_text_label": "Texto",
  "composer_link_url_label": "Enlace",
  "composer_remove_link": "Quitar enlace",
  "composer_show_chat_effects": "Mostrar efectos de chat",
  "composer_show_chat_effects_subtitle":
      "Reproduce animaciones, como confeti, cuando llega un mensaje como /confetti o 🎉. Se desactiva mientras tu dispositivo tenga activada la opción de reducir movimiento.",
  "composer_slash_arg_message": "<mensaje>",
  "composer_slash_me_desc": "Muestra una acción",
  "composer_slash_plain_desc":
      "Envía un mensaje como texto sin formato, sin interpretarlo como Markdown",
  "composer_slash_prepend_emoticon_desc":
      "Antepone {emoticon} a un mensaje de texto sin formato",
  "composer_slash_spoiler_desc": "Envía el mensaje como spoiler",
  "composer_slash_unrecognised":
      "Comando no reconocido: /{command}. Empieza tu mensaje con // para que comience con una barra.",
  "composer_slash_usage": "Uso: /{command} {args}",
  "reactions_account_changed_reopen_message":
      "La cuenta ha cambiado. Vuelve a abrir este mensaje.",
  "reactions_account_changed_reopen_room":
      "La cuenta ha cambiado. Vuelve a abrir esta sala.",
  "reactions_add_reaction": "Añadir una reacción",
  "reactions_block_user": "Bloquear usuario",
  "reactions_block_user_subtitle":
      "Oculta los futuros mensajes de esta persona. Los que ya están en este dispositivo pueden seguir visibles hasta que se recargue la sala.",
  "reactions_choose_rooms": "Elegir salas",
  "reactions_could_not_load_message_retry":
      "No se pudo cargar este mensaje. Toca para reintentar.",
  "reactions_could_not_pin": "No se pudo fijar este mensaje.",
  "reactions_could_not_remove_message": "No se pudo eliminar este mensaje.",
  "reactions_could_not_unpin": "No se pudo dejar de fijar este mensaje.",
  "reactions_encrypted": "Cifrada",
  "reactions_enter_reason": "Escribe un motivo…",
  "reactions_forward_account_changed":
      "La cuenta ha cambiado. Vuelve a reenviar desde el mensaje.",
  "reactions_forward_all_rooms": "Todas las salas",
  "reactions_forward_failed":
      "No se pudo reenviar a {rooms}. Inténtalo de nuevo.",
  "reactions_forward_max_rooms":
      "Puedes reenviar a un máximo de {max} salas a la vez.",
  "reactions_forward_more_count": "+{count} más",
  "reactions_forward_no_matches": "Ninguna sala coincide con tu búsqueda.",
  "reactions_forward_no_rooms": "Aún no hay salas en las que puedas publicar.",
  "reactions_forward_partial_failed":
      "{sentCount, plural, one{No se pudo reenviar a {rooms}. Se envió a {sentCount} sala más. Inténtalo de nuevo.} other{No se pudo reenviar a {rooms}. Se envió a otras {sentCount} salas. Inténtalo de nuevo.}}",
  "reactions_forward_suggestions": "Sugerencias",
  "reactions_forward_title":
      "{count, plural, one{Reenviar mensaje} other{Reenviar {count} mensajes}}",
  "reactions_forward_to_rooms":
      "{count, plural, one{Reenviar a {count} sala} other{Reenviar a {count} salas}}",
  "reactions_forwarded": "Reenviado",
  "reactions_forwarded_count":
      "{count, plural, one{{count} mensaje reenviado} other{{count} mensajes reenviados}}",
  "reactions_forwarding": "Reenviando…",
  "reactions_load_failed":
      "No se pudo cargar quién ha reaccionado. Los recuentos de arriba son de este dispositivo.",
  "reactions_loading_message": "Cargando mensaje…",
  "reactions_message_from": "Mensaje de {sender}",
  "reactions_message_not_available": "Mensaje no disponible",
  "reactions_no_details": "Aún no hay detalles de esta reacción.",
  "reactions_not_encrypted": "Sin cifrar",
  "reactions_pin": "Fijar",
  "reactions_pinned_empty_subtitle":
      "Mantén pulsado un mensaje y elige «Fijar» para incluirlo aquí.",
  "reactions_pinned_empty_title":
      "Fija los mensajes importantes para encontrarlos fácilmente",
  "reactions_pinned_message": "Mensaje fijado",
  "reactions_pinned_message_of": "Mensaje fijado · {current} de {total}",
  "reactions_pinned_messages": "Mensajes fijados",
  "reactions_pinned_messages_title":
      "{count, plural, =0{Mensajes fijados} one{{count} mensaje fijado} other{{count} mensajes fijados}}",
  "reactions_pinned_options": "Opciones del mensaje fijado",
  "reactions_preview_audio": "Audio",
  "reactions_preview_file": "Archivo",
  "reactions_preview_image": "Imagen",
  "reactions_preview_location": "Ubicación",
  "reactions_preview_poll": "Encuesta",
  "reactions_preview_sticker": "Sticker",
  "reactions_preview_undecryptable": "No se puede descifrar este mensaje",
  "reactions_preview_video": "Vídeo",
  "reactions_preview_voice": "Mensaje de voz",
  "reactions_quick_mode_manual": "Manual",
  "reactions_quick_mode_manual_desc": "Una lista que eliges tú.",
  "reactions_quick_mode_most_used": "Más usadas",
  "reactions_quick_mode_most_used_desc":
      "Tus reacciones más usadas, de izquierda a derecha.",
  "reactions_quick_mode_recent": "Recientes",
  "reactions_quick_mode_recent_desc":
      "Primero, las reacciones que has usado más recientemente.",
  "reactions_quick_reactions": "Reacciones rápidas",
  "reactions_quick_reactions_footer":
      "La fila de emojis que aparece al mantener pulsado un mensaje.",
  "reactions_reason_optional": "Motivo (opcional)",
  "reactions_remove_message_body":
      "El mensaje se eliminará para todas las personas de la sala.",
  "reactions_remove_message_title": "¿Eliminar mensaje?",
  "reactions_report_content": "Denunciar contenido",
  "reactions_report_helper":
      "Este mensaje se denunciará al proveedor de tu cuenta. No podrá leer ningún mensaje cifrado.",
  "reactions_report_reason_hint": "Motivo para denunciar este contenido",
  "reactions_report_send_failed":
      "No se pudo enviar la denuncia. Inténtalo de nuevo.",
  "reactions_report_submitted": "Denuncia enviada",
  "reactions_report_submitted_block_failed":
      "Denuncia enviada, pero no se pudo bloquear a este usuario.",
  "reactions_report_submitted_blocked": "Denuncia enviada. Usuario bloqueado.",
  "reactions_search_emoji": "Buscar emoji",
  "reactions_search_rooms": "Buscar salas",
  "reactions_select_messages": "Seleccionar mensajes",
  "reactions_selected_of_max": "{selected} seleccionados de un máximo de {max}",
  "reactions_send_report": "Enviar denuncia",
  "reactions_sender_you": "{name} (tú)",
  "reactions_sending": "Enviando…",
  "reactions_title": "Reacciones",
  "reactions_unable_to_decrypt_lock": "🔒 No se puede descifrar este mensaje",
  "reactions_unpin": "Dejar de fijar",
  "reactions_view_all": "Ver todos",
  "rich_timeline_call": "Llamada",
  "rich_timeline_check_link_body":
      "El enlace {text} te lleva a otro sitio: {target}\n\n¿Seguro que quieres continuar?",
  "rich_timeline_check_link_title": "Revisa este enlace",
  "rich_timeline_copy_kind_code": "Código",
  "rich_timeline_copy_kind_ip": "Dirección IP",
  "rich_timeline_copy_kind_phone": "Número de teléfono",
  "rich_timeline_copy_link": "Copiar enlace al mensaje",
  "rich_timeline_copy_text": "Copiar texto",
  "rich_timeline_could_not_open_link": "No se pudo abrir este enlace.",
  "rich_timeline_could_not_start_call": "No se pudo iniciar la llamada.",
  "rich_timeline_date_day_month": "{day} de {month}",
  "rich_timeline_date_day_month_year": "{day} de {month} de {year}",
  "rich_timeline_date_weekday_day_month": "{weekday}, {day} de {month}",
  "rich_timeline_decrypted_source_note":
      "Se muestra el contenido descifrado, con las ediciones aplicadas.",
  "rich_timeline_details_summary": "Detalles",
  "rich_timeline_jump_to_latest": "Ir a los últimos mensajes",
  "rich_timeline_link_copied": "Enlace copiado",
  "rich_timeline_mention_everyone": "Todos",
  "rich_timeline_message_copied": "Mensaje copiado",
  "rich_timeline_month_apr": "abril",
  "rich_timeline_month_aug": "agosto",
  "rich_timeline_month_dec": "diciembre",
  "rich_timeline_month_feb": "febrero",
  "rich_timeline_month_jan": "enero",
  "rich_timeline_month_jul": "julio",
  "rich_timeline_month_jun": "junio",
  "rich_timeline_month_mar": "marzo",
  "rich_timeline_month_may": "mayo",
  "rich_timeline_month_nov": "noviembre",
  "rich_timeline_month_oct": "octubre",
  "rich_timeline_month_sep": "septiembre",
  "rich_timeline_read_by_many":
      "{others, plural, one{Leído por {first}, {second} y {others} más} other{Leído por {first}, {second} y {others} más}}",
  "rich_timeline_read_by_one": "Leído por {name}",
  "rich_timeline_read_by_two": "Leído por {first} y {second}",
  "rich_timeline_removed_messages":
      "{count, plural, one{{count} mensaje eliminado} other{{count} mensajes eliminados}}",
  "rich_timeline_role_admin": "administrador",
  "rich_timeline_role_member": "miembro",
  "rich_timeline_role_moderator": "moderador",
  "rich_timeline_room_changes":
      "{count, plural, one{{count} cambio en la sala} other{{count} cambios en la sala}}",
  "rich_timeline_room_pill_fallback": "Sala",
  "rich_timeline_sent": "Enviado",
  "rich_timeline_show_read_receipts":
      "Mostrar todas las confirmaciones de lectura",
  "rich_timeline_state_accepted_invite": "{target} aceptó la invitación",
  "rich_timeline_state_allowed_guests":
      "{sender} permitió que los invitados se unan a la sala",
  "rich_timeline_state_avatar_changed_too":
      "{change} (también se cambió el avatar)",
  "rich_timeline_state_banned": "{sender} vetó a {target}",
  "rich_timeline_state_cancelled_knock": "{sender} ya no quiere unirse",
  "rich_timeline_state_changed_avatar": "{sender} cambió su avatar",
  "rich_timeline_state_changed_display_name":
      "{sender} cambió su nombre visible de {oldName} a {newName}",
  "rich_timeline_state_changed_permissions":
      "{sender} cambió los permisos de la sala",
  "rich_timeline_state_changed_pins": "{sender} cambió los mensajes fijados",
  "rich_timeline_state_changed_room_avatar":
      "{sender} cambió el avatar de la sala",
  "rich_timeline_state_changed_room_name":
      "{sender} cambió el nombre de la sala a: {name}",
  "rich_timeline_state_changed_server_acl":
      "{sender} cambió las reglas de acceso de servidores de esta sala",
  "rich_timeline_state_changed_topic": "{sender} cambió el tema a: {topic}",
  "rich_timeline_state_created_room": "{sender} creó la sala",
  "rich_timeline_state_demoted": "El rol de {name} bajó a {role}",
  "rich_timeline_state_encryption_enabled": "Cifrado activado",
  "rich_timeline_state_granted_access": "{sender} dio acceso a {target}",
  "rich_timeline_state_history_changed":
      "{sender} cambió quién puede leer el historial de la sala",
  "rich_timeline_state_history_invited":
      "{sender} hizo que el historial futuro sea visible para todos los miembros de la sala desde que reciben la invitación",
  "rich_timeline_state_history_joined":
      "{sender} hizo que el historial futuro sea visible para todos los miembros de la sala desde que se unieron",
  "rich_timeline_state_history_shared":
      "{sender} hizo que el historial futuro sea visible para todos los miembros de la sala",
  "rich_timeline_state_history_world":
      "{sender} hizo que el historial futuro sea visible para cualquier persona",
  "rich_timeline_state_invited": "{sender} invitó a {target}",
  "rich_timeline_state_invited_you": "{sender} te invitó",
  "rich_timeline_state_join_changed":
      "{sender} cambió quién puede unirse a esta sala",
  "rich_timeline_state_join_invite":
      "{sender} hizo que la sala sea solo por invitación",
  "rich_timeline_state_join_knock":
      "{sender} hizo que haya que solicitar acceso para unirse a la sala",
  "rich_timeline_state_join_public":
      "{sender} hizo pública la sala para cualquiera que conozca el enlace",
  "rich_timeline_state_join_restricted":
      "{sender} limitó quién puede unirse a esta sala",
  "rich_timeline_state_joined": "{sender} se unió a la sala",
  "rich_timeline_state_left": "{sender} salió de la sala",
  "rich_timeline_state_no_changes": "{sender} no hizo cambios",
  "rich_timeline_state_pinned": "{sender} fijó un mensaje",
  "rich_timeline_state_power_level_changed":
      "El nivel de permisos de {name} cambió a {level}",
  "rich_timeline_state_prevented_guests":
      "{sender} impidió que los invitados se unan a la sala",
  "rich_timeline_state_promoted": "El rol de {name} subió a {role}",
  "rich_timeline_state_rejected_invite": "{target} rechazó la invitación",
  "rich_timeline_state_rejected_knock":
      "{sender} rechazó la solicitud de {target} para unirse",
  "rich_timeline_state_rejected_your_knock":
      "{sender} rechazó tu solicitud para unirte",
  "rich_timeline_state_removed_alias":
      "{sender} quitó la dirección principal de esta sala",
  "rich_timeline_state_removed_display_name":
      "{sender} quitó su nombre visible (era {oldName})",
  "rich_timeline_state_removed_member": "{sender} expulsó a {target}",
  "rich_timeline_state_removed_room_avatar":
      "{sender} quitó el avatar de la sala",
  "rich_timeline_state_removed_room_name":
      "{sender} quitó el nombre de la sala",
  "rich_timeline_state_removed_topic": "{sender} quitó el tema de la sala",
  "rich_timeline_state_requested_join": "{sender} solicita unirse",
  "rich_timeline_state_revoked_invite":
      "{sender} retiró la invitación de {target} a la sala",
  "rich_timeline_state_room_replaced":
      "Esta sala se ha reemplazado y ya no está activa",
  "rich_timeline_state_set_alias":
      "{sender} estableció {alias} como dirección principal de esta sala",
  "rich_timeline_state_set_display_name":
      "{sender} estableció su nombre visible como {newName}",
  "rich_timeline_state_unbanned": "{sender} quitó el veto a {target}",
  "rich_timeline_state_unpinned": "{sender} dejó de fijar un mensaje",
  "rich_timeline_state_you_accepted_invite": "Aceptaste la invitación",
  "rich_timeline_state_you_allowed_guests":
      "Permitiste que los invitados se unan a la sala",
  "rich_timeline_state_you_allowed_join": "Permitiste que {target} se una",
  "rich_timeline_state_you_banned": "Vetaste a {target}",
  "rich_timeline_state_you_cancelled_knock":
      "Cancelaste tu solicitud para unirte",
  "rich_timeline_state_you_changed_avatar": "Cambiaste tu avatar",
  "rich_timeline_state_you_changed_display_name":
      "Cambiaste tu nombre visible de {oldName} a {newName}",
  "rich_timeline_state_you_changed_permissions":
      "Cambiaste los permisos de la sala",
  "rich_timeline_state_you_changed_pins": "Cambiaste los mensajes fijados",
  "rich_timeline_state_you_changed_room_avatar":
      "Cambiaste el avatar de la sala",
  "rich_timeline_state_you_changed_room_name":
      "Cambiaste el nombre de la sala a: {name}",
  "rich_timeline_state_you_changed_server_acl":
      "Cambiaste las reglas de acceso de servidores de esta sala",
  "rich_timeline_state_you_changed_topic": "Cambiaste el tema a: {topic}",
  "rich_timeline_state_you_created_room": "Creaste la sala",
  "rich_timeline_state_you_history_changed":
      "Cambiaste quién puede leer el historial de la sala",
  "rich_timeline_state_you_history_invited":
      "Hiciste que el historial futuro sea visible para todos los miembros de la sala desde que reciben la invitación",
  "rich_timeline_state_you_history_joined":
      "Hiciste que el historial futuro sea visible para todos los miembros de la sala desde que se unieron",
  "rich_timeline_state_you_history_shared":
      "Hiciste que el historial futuro sea visible para todos los miembros de la sala",
  "rich_timeline_state_you_history_world":
      "Hiciste que el historial futuro sea visible para cualquier persona",
  "rich_timeline_state_you_invited": "Invitaste a {target}",
  "rich_timeline_state_you_join_changed":
      "Cambiaste quién puede unirse a esta sala",
  "rich_timeline_state_you_join_invite":
      "Hiciste que la sala sea solo por invitación",
  "rich_timeline_state_you_join_knock":
      "Hiciste que haya que solicitar acceso para unirse a la sala",
  "rich_timeline_state_you_join_public":
      "Hiciste pública la sala para cualquiera que conozca el enlace",
  "rich_timeline_state_you_join_restricted":
      "Limitaste quién puede unirse a esta sala",
  "rich_timeline_state_you_joined": "Te uniste a la sala",
  "rich_timeline_state_you_left": "Saliste de la sala",
  "rich_timeline_state_you_no_changes": "No hiciste cambios",
  "rich_timeline_state_you_pinned": "Fijaste un mensaje",
  "rich_timeline_state_you_prevented_guests":
      "Impediste que los invitados se unan a la sala",
  "rich_timeline_state_you_rejected_invite": "Rechazaste la invitación",
  "rich_timeline_state_you_rejected_knock":
      "Rechazaste la solicitud de {target} para unirse",
  "rich_timeline_state_you_removed_alias":
      "Quitaste la dirección principal de esta sala",
  "rich_timeline_state_you_removed_display_name":
      "Quitaste tu nombre visible (era {oldName})",
  "rich_timeline_state_you_removed_member": "Expulsaste a {target}",
  "rich_timeline_state_you_removed_room_avatar":
      "Quitaste el avatar de la sala",
  "rich_timeline_state_you_removed_room_name": "Quitaste el nombre de la sala",
  "rich_timeline_state_you_removed_topic": "Quitaste el tema de la sala",
  "rich_timeline_state_you_requested_join": "Solicitaste unirte",
  "rich_timeline_state_you_revoked_invite":
      "Retiraste la invitación de {target} a la sala",
  "rich_timeline_state_you_set_alias":
      "Estableciste {alias} como dirección principal de esta sala",
  "rich_timeline_state_you_set_display_name":
      "Estableciste tu nombre visible como {newName}",
  "rich_timeline_state_you_unbanned": "Quitaste el veto a {target}",
  "rich_timeline_state_you_unpinned": "Dejaste de fijar un mensaje",
  "rich_timeline_today": "Hoy",
  "rich_timeline_unable_to_decrypt_detail":
      "No se puede descifrar. Este dispositivo aún no tiene la clave — puede llegar desde tus otros dispositivos o desde la copia de seguridad de claves cuando este dispositivo esté verificado.",
  "rich_timeline_user_removed_messages":
      "{count, plural, one{{who} eliminó {count} mensaje} other{{who} eliminó {count} mensajes}}",
  "rich_timeline_view_source": "Ver código fuente",
  "rich_timeline_waiting_for_message": "Esperando este mensaje",
  "rich_timeline_weekday_fri": "viernes",
  "rich_timeline_weekday_mon": "lunes",
  "rich_timeline_weekday_sat": "sábado",
  "rich_timeline_weekday_sun": "domingo",
  "rich_timeline_weekday_thu": "jueves",
  "rich_timeline_weekday_tue": "martes",
  "rich_timeline_weekday_wed": "miércoles",
  "rich_timeline_yesterday": "Ayer",
  "rich_timeline_you_removed_messages":
      "{count, plural, one{Eliminaste {count} mensaje} other{Eliminaste {count} mensajes}}",
  "timeline_action_failed": "No se pudo completar la acción: {action}.",
  "timeline_close_message_actions": "Cerrar acciones del mensaje",
  "timeline_could_not_jump": "No se pudo ir a ese mensaje.",
  "timeline_edited": "(editado)",
  "timeline_in_reply_to_earlier": "En respuesta a un mensaje anterior",
  "timeline_list_and": "{first} y {last}",
  "timeline_load_earlier_messages": "Cargar mensajes anteriores",
  "timeline_reacted_count":
      "{count, plural, one{{count} persona reaccionó con {emoji}{suffix}} other{{count} personas reaccionaron con {emoji}{suffix}}}",
  "timeline_reacted_with": "{who} · reacción {emoji}{suffix}",
  "timeline_reaction_others":
      "{count, plural, one{{count} más} other{{count} más}}",
  "timeline_reply_to_message": "Responder al mensaje",
  "timeline_you": "Tú",
  "room_default_name": "Chat",
  "room_draft_save_failed":
      "No se pudo guardar este borrador en este dispositivo.",
  "room_chat_theme_title": "Tema del chat para todos",
  "room_chat_theme_desc":
      "Los demás usuarios de Parallax de este chat lo ven, y el chat indica quién lo cambió. Otras apps no muestran temas de chat. Tus colores y tu fondo para este chat se convierten en el tema del chat.",
  "room_chat_theme_share_colours": "Compartir los colores de mis burbujas",
  "room_chat_theme_share_background": "Compartir mi fondo",
  "room_chat_theme_share_both": "Compartir ambos",
  "room_chat_theme_remove": "Quitar el tema del chat",
  "room_chat_theme_empty_hint":
      "Primero elige colores de burbuja o un fondo para este chat y luego compártelos aquí.",
  "room_chat_theme_set_failed":
      "No se pudo aplicar el tema del chat. Comprueba que tienes conexión y que puedes enviar mensajes aquí.",
  "room_background_update_failed":
      "No se pudo actualizar el fondo de esta sala.",
  "room_background_fallback_to_chat_theme":
      "El tema de este chat tiene un fondo, así que ahora se muestra ese. Quítalo en «Tema del chat para todos…».",
  "room_load_failed": "No se pudo cargar esta sala.",
  "room_send_failed": "Mensaje no enviado. Inténtalo de nuevo.",
  "room_react_not_allowed": "No puedes reaccionar a mensajes en esta sala.",
  "room_react_failed": "No se pudo reaccionar a este mensaje.",
  "room_action_add_reaction": "Añadir reacción",
  "room_action_open_thread": "Abrir hilo",
  "room_action_edit_message": "Editar mensaje",
  "room_action_more_actions": "Más acciones",
  "room_action_more": "Más",
  "room_action_verify_sender": "Verificar remitente",
  "room_action_read_receipts": "Confirmaciones de lectura",
  "room_action_open_media": "Abrir contenido multimedia",
  "room_action_save_attachment": "Guardar archivo adjunto",
  "room_action_discard_unsent": "Descartar mensaje no enviado",
  "room_action_delete_message": "Eliminar mensaje",
  "room_action_less": "Menos",
  "room_action_hook_failed": "No se pudo completar la acción: {action}.",
  "room_start_verification_failed": "No se pudo iniciar la verificación.",
  "room_discard_unsent_title": "¿Descartar el mensaje no enviado?",
  "room_delete_message_title": "¿Eliminar este mensaje?",
  "room_discard_unsent_body":
      "El mensaje no enviado se eliminará solo de este dispositivo.",
  "room_delete_message_body":
      "El mensaje se eliminará para todas las personas de la sala.",
  "room_discard_action": "Descartar",
  "room_discard_unsent_failed": "No se pudo descartar este mensaje no enviado.",
  "room_delete_message_failed": "No se pudo eliminar este mensaje.",
  "room_load_older_failed": "No se pudieron cargar mensajes anteriores.",
  "room_pending_update_failed": "No se pudo actualizar este mensaje pendiente.",
  "room_why_not_sent_title": "Por qué no se envió",
  "room_no_error_recorded": "No se registró ningún error.",
  "room_undo_too_late":
      "Ya no se puede deshacer. Este mensaje se está enviando.",
  "room_undo_failed": "No se pudo deshacer este mensaje.",
  "room_undo_attachment_removed":
      "Archivo adjunto quitado. Vuelve a adjuntarlo para enviarlo.",
  "room_undo_attachment_removed_caption":
      "Archivo adjunto quitado. Su descripción vuelve a estar en el cuadro de mensaje.",
  "room_channel_read_only":
      "Solo los administradores del canal pueden publicar aquí",
  "room_sending_in_seconds": "Se enviará en {seconds} s ·",
  "room_undo_action": "Deshacer",
  "room_not_sent_reason": "No enviado: {reason}",
  "room_delivery_queued": "En cola",
  "room_delivery_sending": "Enviando…",
  "room_delivery_failed": "No enviado",
  "room_delivery_sent": "Enviado",
  "room_back_to_rooms": "Volver a las salas",
  "room_encryption_not_enabled": "Cifrado no activado",
  "room_details_tooltip": "Detalles de la sala",
  "room_background_tooltip": "Fondo de la sala",
  "room_this_room": "esta sala",
  "room_menu_bubble_colours": "Colores de las burbujas…",
  "room_menu_choose_background": "Elegir fondo",
  "room_menu_remove_background": "Quitar fondo",
  "room_menu_chat_theme": "Tema del chat para todos…",
  "room_menu_background_device_only": "Fondo solo en este dispositivo",
  "room_empty_title": "Empieza algo bueno.",
  "room_empty_sub": "Aquí aparecerán los mensajes de esta sala.",
  "room_load_earlier_messages": "Cargar mensajes anteriores",
  "room_draft_unavailable":
      "El borrador guardado no está disponible. No se sobrescribirá el almacenamiento.",
  "room_retry_draft": "Reintentar borrador",
  "room_typing_users": "Escribiendo: {users}…",
  "room_photo_gallery": "Galería de fotos",
  "room_editing_preview": "Editando: {body}",
  "room_replying_preview": "Respondiendo a {sender}: {body}",
  "room_attach_file": "Adjuntar archivo",
  "room_attach_photos": "Adjuntar fotos",
  "room_cancel_reply_or_edit": "Cancelar respuesta o edición",
  "room_write_message": "Escribe un mensaje…",
  "room_send_message": "Enviar mensaje",
  "room_react_emoji_tooltip": "Reaccionar con {emoji}",
  "room_more_reactions_tooltip": "Más reacciones",
  "invite_accept_failed": "No se pudo aceptar la invitación.",
  "invite_reject_failed": "No se pudo rechazar la invitación.",
  "invite_default_title": "Invitación",
  "invite_direct_subtitle": "Te ha invitado a chatear",
  "invite_room_subtitle": "Te ha invitado a unirte",
  "invite_unavailable": "Esta invitación ya no está disponible.",
  "composer_attachment_empty": "El archivo adjunto seleccionado está vacío.",
  "composer_attachments_total_too_large":
      "En conjunto, estos archivos adjuntos superan los 200 MB. Envía primero algunos de ellos.",
  "composer_attachment_too_large":
      "Los archivos adjuntos deben ocupar 100 MB o menos.",
  "composer_finish_voice_before_attach":
      "Finaliza o descarta la grabación de voz antes de adjuntar multimedia.",
  "composer_too_many_images": "Puedes adjuntar hasta {max} imágenes a la vez.",
  "composer_too_many_attachments":
      "Puedes adjuntar hasta {max} archivos a la vez.",
  "composer_pick_photo_dialog": "Adjuntar una foto",
  "composer_pick_photo_video_dialog": "Adjuntar una foto o un vídeo",
  "composer_pick_video_dialog": "Adjuntar un vídeo",
  "composer_pick_file_dialog": "Adjuntar un archivo",
  "composer_pick_any_dialog": "Adjuntar una foto, un vídeo o un archivo",
  "composer_attach_media": "Adjuntar multimedia",
  "composer_attach_media_sub":
      "Un archivo adjunto · hasta 100 MB · los vídeos más largos se comprimen para que quepan",
  "composer_source_any": "Foto, vídeo o archivo",
  "composer_source_photo_or_video": "Foto o vídeo",
  "composer_source_take_photo": "Hacer foto",
  "composer_source_record_video": "Grabar vídeo",
  "composer_source_file": "Archivo",
  "composer_open_attachment_failed":
      "No se pudo abrir el archivo adjunto: {error}",
  "composer_attach_file_failed": "No se pudo adjuntar {name}: {error}",
  "composer_keyboard_images_only":
      "Desde el teclado solo se pueden insertar imágenes, GIF y stickers de imagen.",
  "composer_keyboard_no_bytes":
      "El teclado no proporcionó los datos de la imagen. Prueba a adjuntarla desde la galería.",
  "composer_save_font_failed": "No se pudo guardar la fuente de los mensajes.",
  "composer_send_failed_detail":
      "No se pudo enviar. Tu borrador se conserva; inténtalo de nuevo. {error}",
  "composer_send_options": "Opciones de envío",
  "composer_voice_preview_failed":
      "No se pudo reproducir la vista previa de voz: {error}",
  "composer_mic_permission":
      "Se necesita permiso para usar el micrófono y grabar un mensaje de voz. Actívalo en los ajustes de la aplicación.",
  "composer_voice_record_failed": "No se pudo grabar la voz: {error}",
  "composer_voice_finish_failed":
      "No se pudo finalizar la grabación de voz: {error}",
  "composer_voice_discard_failed":
      "No se pudo descartar la grabación de voz: {error}",
  "composer_voice_discarded_background":
      "La grabación de voz se descartó cuando la aplicación pasó a segundo plano.",
  "composer_remove_image_n": "Quitar imagen {index}",
  "composer_remove_attachment_n": "Quitar archivo adjunto {index}",
  "composer_staged_images_count": "{count} imágenes",
  "composer_staged_attachments_count": "{count} archivos adjuntos",
  "composer_remove_all_images": "Quitar todas las imágenes",
  "composer_remove_all_attachments": "Quitar todos los archivos adjuntos",
  "composer_voice_duration": "Mensaje de voz · {duration}",
  "composer_attachment_kb_mime": "{kb} KB · {mime}",
  "composer_stop_voice_preview": "Detener vista previa de voz",
  "composer_play_voice_preview": "Reproducir vista previa de voz",
  "composer_edit_image": "Editar imagen",
  "composer_replace_attachment": "Reemplazar archivo adjunto",
  "composer_remove_attachment": "Quitar archivo adjunto",
  "composer_dismiss_error": "Descartar error",
  "composer_preparing_video": "Preparando vídeo…",
  "composer_preparing_mic": "Preparando micrófono…",
  "composer_recording_time": "Grabando {duration}",
  "composer_finishing_voice": "Finalizando grabación de voz…",
  "composer_stop_recording": "Detener grabación",
  "composer_discard_recording": "Descartar grabación",
  "composer_close_formatting": "Cerrar formato de texto",
  "composer_text_formatting": "Formato de texto",
  "composer_message_font": "Fuente de los mensajes",
  "composer_record_voice": "Grabar mensaje de voz",
  "composer_add_caption": "Añade una descripción…",
  "composer_add_message": "Añade un mensaje…",
  "thread_load_failed": "No se pudo cargar este hilo. Inténtalo de nuevo.",
  "thread_load_older_failed":
      "No se pudieron cargar respuestas anteriores. Inténtalo de nuevo.",
  "thread_send_reply_failed":
      "No se pudo enviar esta respuesta. Tu borrador se conserva; toca Enviar para reintentar.",
  "thread_quote_in_reply": "Citar en la respuesta",
  "thread_copy_text": "Copiar texto",
  "thread_jump_failed": "No se pudo ir a ese mensaje.",
  "thread_in_reply_to_earlier": "En respuesta a un mensaje anterior",
  "thread_replies_label": "Respuestas",
  "thread_title": "Hilo",
  "thread_account_changed": "La cuenta ha cambiado. Vuelve a abrir este hilo.",
  "thread_unavailable": "Los hilos no están disponibles para esta cuenta.",
  "thread_load_older_replies": "Cargar respuestas anteriores",
  "thread_empty": "Aún no hay respuestas. Inicia la conversación.",
  "thread_cancel_reply": "Cancelar respuesta",
  "thread_reply_label": "Responder en el hilo",
  "thread_send_reply": "Enviar respuesta",
  "rooms_admin_accept_all": "Aceptar todas",
  "rooms_admin_accept_all_requests_message":
      "¿Seguro que quieres aceptar todas las solicitudes para unirse?",
  "rooms_admin_accept_all_requests_title": "Aceptar todas las solicitudes",
  "rooms_admin_accept_invite": "Aceptar invitación",
  "rooms_admin_access": "Acceso",
  "rooms_admin_access_anyone": "Cualquiera",
  "rooms_admin_access_ask_everyone_desc": "Todos deben solicitar acceso.",
  "rooms_admin_access_ask_space_members":
      "Solicitar unirse (los miembros del espacio entran directamente)",
  "rooms_admin_access_ask_to_join": "Solicitar unirse",
  "rooms_admin_access_ask_to_join_desc":
      "Cualquiera puede solicitar unirse, pero un administrador o moderador debe aceptar la solicitud.",
  "rooms_admin_access_invite_only": "Solo con invitación",
  "rooms_admin_access_invite_only_desc":
      "Solo pueden unirse las personas invitadas.",
  "rooms_admin_access_private": "Privada",
  "rooms_admin_access_private_desc":
      "Solo pueden unirse las personas invitadas. Los mensajes están cifrados de extremo a extremo.",
  "rooms_admin_access_public": "Pública",
  "rooms_admin_access_public_desc":
      "Cualquiera puede unirse, incluidas personas ajenas a tu organización.",
  "rooms_admin_access_space_members": "Miembros del espacio",
  "rooms_admin_add_address": "Añadir dirección",
  "rooms_admin_add_admin": "Añadir administrador",
  "rooms_admin_add_admin_message":
      "No podrás deshacer esta acción. Vas a dar a este usuario el mismo nivel de permisos que tienes tú.",
  "rooms_admin_add_admin_title": "¿Añadir administrador?",
  "rooms_admin_add_description_hint": "Añade una descripción…",
  "rooms_admin_add_name_hint": "Añade un nombre…",
  "rooms_admin_address": "Dirección",
  "rooms_admin_address_example": "p. ej., #nombre-sala:matrix.org",
  "rooms_admin_address_example_server": "p. ej., #nombre-sala:{server}",
  "rooms_admin_admins": "Administradores",
  "rooms_admin_admins_auto_moderator":
      "Los administradores tienen automáticamente permisos de moderador.",
  "rooms_admin_already_a_member": "Ya es miembro",
  "rooms_admin_authorised_spaces_count":
      "{count, plural, one{{count} espacio autorizado} other{{count} espacios autorizados}}",
  "rooms_admin_ban": "Vetar",
  "rooms_admin_ban_from_room": "Vetar de la sala",
  "rooms_admin_ban_user": "Vetar usuario",
  "rooms_admin_banned": "Vetados",
  "rooms_admin_banned_from_room": "Te han vetado de esta sala.",
  "rooms_admin_banning_member": "Vetando a {name}…",
  "rooms_admin_block": "Bloquear",
  "rooms_admin_block_inviter_desc":
      "No verás ningún mensaje ni invitación a salas de {userId}.",
  "rooms_admin_block_user": "Bloquear usuario",
  "rooms_admin_block_user_message":
      "Los usuarios bloqueados no podrán enviarte mensajes y todos sus mensajes se ocultarán. Puedes desbloquearlos cuando quieras.",
  "rooms_admin_blocked": "Bloqueado",
  "rooms_admin_broadcast_channel": "Canal de difusión",
  "rooms_admin_broadcast_channel_footer":
      "En un canal de difusión solo pueden publicar los administradores; los demás leen los anuncios.",
  "rooms_admin_broadcast_channel_subtitle":
      "Los administradores publican, los miembros leen",
  "rooms_admin_call": "Llamar",
  "rooms_admin_cancel_join_request_message":
      "¿Seguro que quieres cancelar tu solicitud para unirte a esta sala?",
  "rooms_admin_cancel_join_request_title": "Cancelar solicitud para unirse",
  "rooms_admin_cancel_request": "Cancelar solicitud",
  "rooms_admin_change_avatar": "Cambiar avatar",
  "rooms_admin_change_my_role": "Cambiar mi rol",
  "rooms_admin_channel": "Canal",
  "rooms_admin_check_spelling_or_search":
      "Revisa la ortografía o prueba con otra búsqueda",
  "rooms_admin_choose_admins": "Elegir administradores",
  "rooms_admin_choose_photo": "Elegir una foto",
  "rooms_admin_choose_room_avatar": "Elegir avatar de la sala",
  "rooms_admin_confirm_ban_member_message":
      "No podrá volver a unirse aunque reciba una invitación.",
  "rooms_admin_confirm_ban_member_title":
      "¿Seguro que quieres vetar a este miembro?",
  "rooms_admin_confirm_remove_member_message":
      "Podrá volver a unirse a esta sala si recibe una invitación.",
  "rooms_admin_confirm_remove_member_title":
      "¿Seguro que quieres quitar a este miembro?",
  "rooms_admin_confirm_unban_member_message":
      "Podría volver a unirse si recibe una invitación.",
  "rooms_admin_confirm_unban_member_title":
      "¿Seguro que quieres levantar el veto a este miembro?",
  "rooms_admin_could_not_accept_all_knocks":
      "No se pudieron aceptar todas las solicitudes. Inténtalo de nuevo.",
  "rooms_admin_could_not_accept_knock":
      "No se pudo aceptar esta solicitud. Inténtalo de nuevo.",
  "rooms_admin_could_not_accept_knock_retry":
      "No se pudo aceptar esta solicitud. ¿Quieres intentarlo de nuevo?",
  "rooms_admin_could_not_ban_member":
      "No se pudo vetar a {name}. Es posible que hayan cambiado tus permisos o la sala.",
  "rooms_admin_could_not_block_user": "No se pudo bloquear a este usuario.",
  "rooms_admin_could_not_cancel_request": "No se pudo cancelar la solicitud.",
  "rooms_admin_could_not_change_directory":
      "No se pudo cambiar la visibilidad en el directorio.",
  "rooms_admin_could_not_change_history":
      "No se pudo cambiar quién puede leer el historial.",
  "rooms_admin_could_not_change_join_rule":
      "No se pudo cambiar quién puede unirse.",
  "rooms_admin_could_not_change_own_role": "No se pudo cambiar tu rol.",
  "rooms_admin_could_not_change_role": "No se pudo cambiar el rol.",
  "rooms_admin_could_not_check_directory":
      "No se pudo consultar el directorio.",
  "rooms_admin_could_not_decline_and_ban_knock":
      "No se pudo rechazar y vetar esta solicitud. Inténtalo de nuevo.",
  "rooms_admin_could_not_decline_knock":
      "No se pudo rechazar esta solicitud. Inténtalo de nuevo.",
  "rooms_admin_could_not_enable_encryption": "No se pudo activar el cifrado.",
  "rooms_admin_could_not_invite_people":
      "{count, plural, one{No se pudo invitar a {count} persona. Inténtalo de nuevo.} other{No se pudo invitar a {count} personas. Inténtalo de nuevo.}}",
  "rooms_admin_could_not_invite_user":
      "No se pudo invitar a {userId}. Comprueba el ID y tus permisos e inténtalo de nuevo.",
  "rooms_admin_could_not_leave_room":
      "No se pudo salir de esta sala. Inténtalo de nuevo.",
  "rooms_admin_could_not_load_knocks":
      "No se pudieron cargar las solicitudes para unirse. Comprueba tu conexión.",
  "rooms_admin_could_not_load_people":
      "No se pudieron cargar las personas. Comprueba tu conexión y reinténtalo.",
  "rooms_admin_could_not_load_roles":
      "No se pudieron cargar los roles. Comprueba tu conexión y reinténtalo.",
  "rooms_admin_could_not_load_room_settings":
      "No se pudieron cargar los ajustes de la sala. Comprueba tu conexión.",
  "rooms_admin_could_not_open_sharing":
      "No se pudo abrir el menú para compartir.",
  "rooms_admin_could_not_remove_address": "No se pudo quitar la dirección.",
  "rooms_admin_could_not_remove_member":
      "No se pudo quitar a {name}. Es posible que hayan cambiado tus permisos o la sala.",
  "rooms_admin_could_not_remove_message":
      "No se pudo eliminar este mensaje. Es posible que hayan cambiado tus permisos.",
  "rooms_admin_could_not_reset_permissions":
      "No se pudieron restablecer los permisos.",
  "rooms_admin_could_not_save_role_changes":
      "No se pudieron guardar los cambios de roles.",
  "rooms_admin_could_not_search_directory":
      "No se pudo buscar en el directorio de usuarios. Inténtalo de nuevo.",
  "rooms_admin_could_not_send_report":
      "No se pudo enviar la denuncia. Comprueba tu conexión y reinténtalo.",
  "rooms_admin_could_not_send_request":
      "No se pudo enviar tu solicitud. Inténtalo de nuevo.",
  "rooms_admin_could_not_set_address":
      "No se pudo establecer esa dirección. Puede que ya esté en uso.",
  "rooms_admin_could_not_start_verification":
      "No se pudo iniciar la verificación.",
  "rooms_admin_could_not_unban_member":
      "No se pudo levantar el veto a {name}. Es posible que hayan cambiado tus permisos o la sala.",
  "rooms_admin_could_not_unblock_user":
      "No se pudo desbloquear a este usuario.",
  "rooms_admin_could_not_update_permission":
      "No se pudo actualizar este permiso.",
  "rooms_admin_could_not_use_image":
      "No se pudo usar esa imagen. Prueba con otra.",
  "rooms_admin_create_room": "Crear sala",
  "rooms_admin_creating": "Creando…",
  "rooms_admin_decline_access_message":
      "¿Seguro que quieres rechazar la solicitud de {name} para unirse a esta sala?",
  "rooms_admin_decline_access_title": "Rechazar acceso",
  "rooms_admin_decline_and_ban": "Rechazar y vetar",
  "rooms_admin_decline_and_ban_message":
      "¿Seguro que quieres rechazar y vetar a {name}? Este usuario no podrá volver a solicitar acceso a esta sala.",
  "rooms_admin_decline_and_ban_title": "Rechazar y vetar el acceso",
  "rooms_admin_decline_and_block": "Rechazar y bloquear",
  "rooms_admin_decline_error": "Algo ha salido mal. Inténtalo de nuevo.",
  "rooms_admin_decline_error_blocked":
      "Algo ha salido mal. El usuario está bloqueado. Inténtalo de nuevo.",
  "rooms_admin_decline_error_reported":
      "Algo ha salido mal. La denuncia se ha enviado. Inténtalo de nuevo.",
  "rooms_admin_decline_error_reported_and_blocked":
      "Algo ha salido mal. La denuncia se ha enviado. El usuario está bloqueado. Inténtalo de nuevo.",
  "rooms_admin_demote": "Degradar",
  "rooms_admin_demote_yourself_message":
      "No podrás deshacer este cambio, ya que te estás quitando permisos. Si eres el último usuario con privilegios en la sala, será imposible recuperarlos.",
  "rooms_admin_demote_yourself_title": "¿Quitarte permisos?",
  "rooms_admin_describe_report_reason": "Describe el motivo de la denuncia…",
  "rooms_admin_edit_address": "Editar dirección",
  "rooms_admin_edit_admins": "Editar administradores",
  "rooms_admin_edit_details": "Editar detalles",
  "rooms_admin_edit_moderators": "Editar moderadores",
  "rooms_admin_enable_e2ee": "Activar cifrado de extremo a extremo",
  "rooms_admin_enable_encryption_message":
      "Una vez activado, el cifrado de una sala no se puede desactivar. El historial de mensajes solo será visible para los miembros de la sala desde que recibieron la invitación o se unieron. Nadie más podrá leer los mensajes. Esto puede impedir que los bots y puentes funcionen correctamente.",
  "rooms_admin_enable_encryption_title": "¿Activar el cifrado?",
  "rooms_admin_encryption": "Cifrado",
  "rooms_admin_encryption_footer":
      "Una vez activado, el cifrado no se puede desactivar.",
  "rooms_admin_enter_address_hint": "Introduce una dirección…",
  "rooms_admin_enter_full_matrix_id":
      "Introduce un ID de Matrix completo, como @alex:example.org.",
  "rooms_admin_err_avatar_too_large":
      "Esa imagen es demasiado grande para el avatar de la sala. Elige una más pequeña.",
  "rooms_admin_err_avatar_upload_failed":
      "No se pudo subir el avatar de la sala. Inténtalo de nuevo o quítalo.",
  "rooms_admin_err_encryption_unavailable":
      "El cifrado no está disponible. Configúralo antes de crear una sala privada e inténtalo de nuevo.",
  "rooms_admin_err_name_length":
      "El nombre de la sala debe tener entre 1 y 255 caracteres. Inténtalo de nuevo.",
  "rooms_admin_err_public_address_invalid":
      "Las salas públicas necesitan una dirección válida. Compruébala e inténtalo de nuevo.",
  "rooms_admin_err_session_changed":
      "Tu sesión ha cambiado. Inténtalo de nuevo.",
  "rooms_admin_err_sign_in_before_create":
      "Inicia sesión y conéctate antes de crear una sala e inténtalo de nuevo.",
  "rooms_admin_filter_count": "{label} ({count})",
  "rooms_admin_history_footer":
      "Los cambios no afectarán a los mensajes anteriores, solo a los nuevos.",
  "rooms_admin_history_invited": "Miembros desde que recibieron la invitación",
  "rooms_admin_history_joined": "Miembros desde que se unieron",
  "rooms_admin_history_shared": "Miembros (historial completo)",
  "rooms_admin_history_world_readable": "Cualquiera (el historial es público)",
  "rooms_admin_in_this_room": "En esta sala",
  "rooms_admin_invalid_address": "No es una dirección válida",
  "rooms_admin_invitations_sent":
      "{count, plural, one{Invitación enviada.} other{{count} invitaciones enviadas.}}",
  "rooms_admin_invite": "Invitar",
  "rooms_admin_invite_count": "Invitar ({count})",
  "rooms_admin_invite_people": "Invitar personas",
  "rooms_admin_invite_people_to_parallax": "Invitar personas a Parallax",
  "rooms_admin_invite_required_to_join":
      "Necesitas una invitación para unirte.",
  "rooms_admin_invite_share_subject": "Chatea conmigo en Parallax",
  "rooms_admin_invite_share_text": "Hola, háblame por Parallax: {link}",
  "rooms_admin_invited": "Invitados",
  "rooms_admin_inviter_unknown": "Se desconoce quién envió la invitación.",
  "rooms_admin_join_room_by_address": "Unirse a una sala por dirección",
  "rooms_admin_joining_failed":
      "No se pudo entrar. Puede que necesites una invitación o que el acceso esté restringido.",
  "rooms_admin_knock_instructions":
      "Toca el botón de abajo y se avisará a un administrador de la sala. Podrás unirte a la conversación cuando te aprueben.",
  "rooms_admin_leave_anyway": "Salir de todos modos",
  "rooms_admin_leave_conversation": "Salir de la conversación",
  "rooms_admin_leave_room": "Salir de la sala",
  "rooms_admin_leave_warning_conversation":
      "¿Seguro que quieres salir de esta conversación? No es pública y no podrás volver a unirte sin una invitación.",
  "rooms_admin_leave_warning_empty":
      "¿Seguro que quieres salir de esta sala? Eres la única persona aquí. Si sales, nadie podrá unirse en el futuro, ni siquiera tú.",
  "rooms_admin_leave_warning_last_admin":
      "Solo tú administras esta sala. Si sales, nadie podrá cambiar sus ajustes ni moderarla. Nombra antes a otro administrador o sal de todos modos.",
  "rooms_admin_leave_warning_plain": "¿Seguro que quieres salir de la sala?",
  "rooms_admin_leave_warning_private":
      "¿Seguro que quieres salir de esta sala? No es pública y no podrás volver a unirte sin una invitación.",
  "rooms_admin_leaving": "Saliendo…",
  "rooms_admin_looking_up_room": "Buscando la sala…",
  "rooms_admin_manage_spaces": "Gestionar espacios",
  "rooms_admin_matching_room_found": "Se encontró una sala",
  "rooms_admin_member_count":
      "{count, plural, one{{count} miembro} other{{count} miembros}}",
  "rooms_admin_member_id_pending": "{userId} · Pendiente",
  "rooms_admin_member_pending": "{name} (pendiente)",
  "rooms_admin_member_you": "{name} (tú)",
  "rooms_admin_members": "Miembros",
  "rooms_admin_message_optional": "Mensaje (opcional)",
  "rooms_admin_moderate_user_tooltip": "Moderar a {userId}",
  "rooms_admin_moderators": "Moderadores",
  "rooms_admin_needs_newer_room_version":
      "Requiere una versión de sala más reciente.",
  "rooms_admin_new_room": "Nueva sala",
  "rooms_admin_new_space": "Nuevo espacio",
  "rooms_admin_no_banned_users": "No hay usuarios vetados.",
  "rooms_admin_no_members": "No hay miembros.",
  "rooms_admin_no_pending_invitations": "No hay invitaciones pendientes.",
  "rooms_admin_no_pending_knocks": "No hay solicitudes pendientes",
  "rooms_admin_no_pending_knocks_desc":
      "Cuando alguien pida unirse a la sala, verás su solicitud aquí.",
  "rooms_admin_no_people_found": "No se encontraron personas",
  "rooms_admin_no_results_for_query": "No hay resultados para «{query}»",
  "rooms_admin_not_verified": "Sin verificar",
  "rooms_admin_notif_all_messages": "Todos los mensajes",
  "rooms_admin_notif_allow_custom": "Permitir ajuste personalizado",
  "rooms_admin_notif_custom_footer":
      "Al activarlo, se anulará tu ajuste predeterminado.",
  "rooms_admin_notif_default_footer":
      "Puedes cambiar el valor predeterminado en los ajustes generales de notificaciones.",
  "rooms_admin_notif_default_setting": "Ajuste predeterminado",
  "rooms_admin_notif_load_error":
      "Se produjo un error al cargar los ajustes de notificaciones.",
  "rooms_admin_notif_mentions_and_keywords": "Solo menciones y palabras clave",
  "rooms_admin_notif_mute": "Silenciar",
  "rooms_admin_notif_notify_me_for": "En esta sala, notificarme sobre",
  "rooms_admin_notif_remove_custom": "Quitar ajuste personalizado",
  "rooms_admin_notif_restore_default_error":
      "No se pudo restaurar el modo predeterminado. Inténtalo de nuevo.",
  "rooms_admin_notif_set_mode_error":
      "No se pudo establecer el modo. Inténtalo de nuevo.",
  "rooms_admin_notif_unavailable_desc":
      "Los ajustes de notificaciones no están disponibles.",
  "rooms_admin_notif_unavailable_title":
      "Ajustes de notificaciones no disponibles",
  "rooms_admin_open_room": "Abrir sala",
  "rooms_admin_owners": "Propietarios",
  "rooms_admin_owners_auto_admin":
      "Los propietarios tienen automáticamente privilegios de administrador.",
  "rooms_admin_people": "Personas",
  "rooms_admin_people_unavailable": "Personas no disponibles",
  "rooms_admin_people_want_to_join":
      "{count, plural, one{{count} persona quiere unirse a esta sala} other{{count} personas quieren unirse a esta sala}}",
  "rooms_admin_perm_ban_people": "Vetar personas",
  "rooms_admin_perm_change_avatar": "Cambiar avatar",
  "rooms_admin_perm_change_name": "Cambiar nombre",
  "rooms_admin_perm_change_topic": "Cambiar tema",
  "rooms_admin_perm_remove_messages": "Eliminar mensajes",
  "rooms_admin_perm_remove_people": "Expulsar personas",
  "rooms_admin_perm_section_members": "Gestionar miembros",
  "rooms_admin_perm_section_messages": "Mensajes y contenido",
  "rooms_admin_perm_send_messages": "Enviar mensajes",
  "rooms_admin_preparing_invitations":
      "Preparando invitaciones… No cierres la app hasta que termine.",
  "rooms_admin_preview_unavailable":
      "La vista previa no está disponible. Es posible que aún puedas unirte.",
  "rooms_admin_profile": "Perfil",
  "rooms_admin_public_address_footer":
      "Necesitarás una dirección para que aparezca en el directorio público. Las salas públicas no están cifradas de extremo a extremo.",
  "rooms_admin_reason": "Motivo",
  "rooms_admin_reason_optional": "Motivo (opcional)",
  "rooms_admin_recent": "Recientes",
  "rooms_admin_remove_address": "Eliminar dirección",
  "rooms_admin_remove_address_message":
      "Ya no se podrá encontrar esta sala ni unirse a ella con su dirección. La sala también necesitará una dirección para seguir en el directorio público.",
  "rooms_admin_remove_address_title": "¿Eliminar dirección?",
  "rooms_admin_remove_avatar": "Quitar avatar",
  "rooms_admin_remove_ellipsis": "Expulsar…",
  "rooms_admin_remove_from_room": "Expulsar de la sala",
  "rooms_admin_remove_message_desc":
      "Esto elimina el mensaje para todos en la sala. Puedes añadir un motivo, que otras personas podrán ver.",
  "rooms_admin_remove_message_title": "¿Eliminar mensaje?",
  "rooms_admin_remove_user": "Expulsar usuario",
  "rooms_admin_remove_user_tooltip": "Expulsar a {userId}",
  "rooms_admin_removing_member": "Expulsando a {name}…",
  "rooms_admin_report": "Denunciar",
  "rooms_admin_report_room": "Denunciar sala",
  "rooms_admin_report_room_encryption_note":
      "Denuncia este chat a tu proveedor de cuenta. Si los mensajes están cifrados, tu proveedor no podrá leerlos.",
  "rooms_admin_report_room_to_provider":
      "Denuncia esta sala a tu proveedor de cuenta.",
  "rooms_admin_report_room_unsupported":
      "Tu proveedor de cuenta aún no permite denunciar salas. Aun así, puedes salir de la sala o bloquear a personas.",
  "rooms_admin_report_sent": "Denuncia enviada.",
  "rooms_admin_report_sent_and_left":
      "Denuncia enviada. Has salido de la sala.",
  "rooms_admin_report_sent_leave_failed":
      "Tu denuncia se envió correctamente, pero hubo un problema al salir de la sala. Inténtalo de nuevo.",
  "rooms_admin_report_unsupported_decline_block":
      "Tu proveedor de cuenta no permite denunciar salas. Desactiva «Denunciar sala» para rechazar y bloquear.",
  "rooms_admin_request_to_join_sent": "Solicitud para unirse enviada",
  "rooms_admin_request_to_join_sent_desc":
      "Recibirás una invitación para unirte a la sala si se acepta tu solicitud.",
  "rooms_admin_requests_to_join": "Solicitudes para unirse",
  "rooms_admin_requests_unavailable": "Solicitudes no disponibles",
  "rooms_admin_reset_permissions": "Restablecer permisos",
  "rooms_admin_reset_permissions_message":
      "Al restablecer los permisos, perderás la configuración actual.",
  "rooms_admin_reset_permissions_title": "¿Restablecer permisos?",
  "rooms_admin_role": "Rol",
  "rooms_admin_role_admin": "Administrador",
  "rooms_admin_role_admin_desc": "Control total de la sala.",
  "rooms_admin_role_custom": "Personalizado ({level})",
  "rooms_admin_role_for_user": "Rol de {name}",
  "rooms_admin_role_member": "Miembro",
  "rooms_admin_role_member_desc": "Puede chatear y participar.",
  "rooms_admin_role_moderator": "Moderador",
  "rooms_admin_role_moderator_desc":
      "Puede expulsar personas y eliminar mensajes.",
  "rooms_admin_roles": "Roles",
  "rooms_admin_roles_and_permissions": "Roles y permisos",
  "rooms_admin_roles_unavailable": "Roles no disponibles",
  "rooms_admin_room_address": "Dirección de la sala",
  "rooms_admin_room_created": "Sala creada",
  "rooms_admin_room_creation_not_confirmed":
      "Creación de la sala sin confirmar",
  "rooms_admin_room_creation_uncertain_desc":
      "Es posible que la solicitud ya haya llegado a tu servidor. Revisa tus salas antes de volver a intentarlo.",
  "rooms_admin_room_directory": "Directorio de salas",
  "rooms_admin_room_name": "Nombre de la sala",
  "rooms_admin_room_not_created": "Sala no creada",
  "rooms_admin_room_not_found": "Sala no encontrada",
  "rooms_admin_room_still_creating": "Aún se está creando una sala",
  "rooms_admin_search_for_someone": "Buscar a alguien",
  "rooms_admin_search_people": "Buscar personas",
  "rooms_admin_search_people_to_invite": "Buscar personas para invitar",
  "rooms_admin_search_user_hint": "Nombre o @usuario:servidor",
  "rooms_admin_searching": "Buscando…",
  "rooms_admin_security_and_privacy": "Seguridad y privacidad",
  "rooms_admin_send_request_to_join": "Enviar solicitud para unirse",
  "rooms_admin_settings_unavailable": "Ajustes no disponibles",
  "rooms_admin_space_members_multi":
      "Cualquier persona de los espacios autorizados puede unirse.",
  "rooms_admin_space_members_multi_ask":
      "Cualquier persona de los espacios autorizados puede unirse; las demás deben solicitar acceso.",
  "rooms_admin_space_members_single":
      "Cualquier persona de {space} puede unirse.",
  "rooms_admin_space_members_single_ask":
      "Cualquier persona de {space} puede unirse; las demás deben solicitar acceso.",
  "rooms_admin_space_name": "Nombre del espacio",
  "rooms_admin_start_chat": "Iniciar chat",
  "rooms_admin_start_chat_confirm": "¿Iniciar un chat con {name}?",
  "rooms_admin_start_chat_error":
      "Se produjo un error al intentar iniciar un chat.",
  "rooms_admin_sync_not_ready":
      "La sincronización aún no está lista. Vuelve a comprobarlo en un momento.",
  "rooms_admin_the_authorised_space": "el espacio autorizado",
  "rooms_admin_topic": "Tema",
  "rooms_admin_topic_optional": "Tema (opcional)",
  "rooms_admin_try_full_matrix_id":
      "Prueba con un ID de Matrix completo, como @alex:example.org.",
  "rooms_admin_unable_to_update_room":
      "No se pudo actualizar la sala. Se produjo un error desconocido y no se pudo cambiar la información.",
  "rooms_admin_unban": "Levantar veto",
  "rooms_admin_unban_user": "Levantar veto al usuario",
  "rooms_admin_unbanning_member": "Levantando el veto a {name}…",
  "rooms_admin_unblock": "Desbloquear",
  "rooms_admin_unblock_user": "Desbloquear usuario",
  "rooms_admin_unblock_user_message": "Podrás volver a ver todos sus mensajes.",
  "rooms_admin_user_wants_to_join": "{name} quiere unirse a esta sala",
  "rooms_admin_verification_request_sent":
      "Solicitud de verificación enviada. Sigue las indicaciones para comparar los emojis.",
  "rooms_admin_verified": "Verificado",
  "rooms_admin_verify_user": "Verificar a {name}",
  "rooms_admin_verify_user_subtitle":
      "Compara los emojis para confirmar su identidad.",
  "rooms_admin_view": "Ver",
  "rooms_admin_view_all": "Ver todo",
  "rooms_admin_view_profile": "Ver perfil",
  "rooms_admin_visibility": "Visibilidad",
  "rooms_admin_visibility_footer":
      "Las direcciones sirven para encontrar salas y acceder a ellas. Necesitarás una dirección para que la sala aparezca en el directorio público.",
  "rooms_admin_visible_in_public_directory": "Visible en el directorio público",
  "rooms_admin_visible_in_public_directory_desc":
      "Permite que se encuentre al buscar en el directorio público.",
  "rooms_admin_voice_room": "Sala de voz",
  "rooms_admin_voice_room_subtitle":
      "Audio abierto al que cualquiera puede unirse",
  "rooms_admin_wait_previous_request":
      "Espera a que termine la solicitud anterior.",
  "rooms_admin_who_can_read_history": "Quién puede leer el historial",
  "rooms_admin_who_has_access": "Quién tiene acceso",
  "rooms_admin_yes_accept_all": "Sí, aceptar todas",
  "rooms_admin_yes_cancel": "Sí, cancelar",
  "rooms_admin_yes_decline": "Sí, rechazar",
  "rooms_admin_yes_decline_and_ban": "Sí, rechazar y vetar",
  "rooms_admin_yes_enable_encryption": "Sí, activar el cifrado",
  "rooms_admin_your_server": "tu servidor",
  "packs_add_image": "Añadir imagen",
  "packs_added_image": "Se añadió :{shortcode}:",
  "packs_cannot_edit_pack":
      "Solo quienes pueden cambiar los ajustes de la sala pueden editar este paquete.",
  "packs_change_avatar": "Cambiar avatar del paquete",
  "packs_create_pack": "Crear paquete",
  "packs_custom_emoji": "emoji personalizado",
  "packs_default_title": "Paquete",
  "packs_delete_image_message": "Ya no estará disponible en este paquete.",
  "packs_delete_image_title": "¿Eliminar :{shortcode}:?",
  "packs_delete_pack": "Eliminar paquete",
  "packs_delete_pack_message":
      "Sus emojis y stickers personalizados ya no estarán disponibles para nadie en esta sala. Los mensajes que ya los usan los seguirán mostrando.",
  "packs_delete_pack_title": "¿Eliminar este paquete?",
  "packs_description_label": "Descripción (opcional)",
  "packs_edit_image": "Editar :{shortcode}:",
  "packs_error_image_empty": "La imagen está vacía.",
  "packs_error_image_too_large": "Las imágenes deben ocupar 2 MB como máximo.",
  "packs_error_image_type": "Usa una imagen PNG, GIF, WebP o JPEG.",
  "packs_error_image_unreadable": "No se pudo leer esta imagen.",
  "packs_error_save_pack":
      "No se pudo guardar el paquete. Comprueba tu conexión y tus permisos, e inténtalo de nuevo.",
  "packs_error_send_sticker": "No se pudo enviar este sticker.",
  "packs_error_shortcode_used": "Ese código corto ya se usa en este paquete.",
  "packs_global_pack_count":
      "{count, plural, one{{count} paquete de sala en todas partes} other{{count} paquetes de sala en todas partes}}",
  "packs_global_section_footer":
      "Activa «Usar en todas las salas» en el paquete de una sala para añadirlo aquí.",
  "packs_global_section_title": "Paquetes de sala en todas las salas",
  "packs_image_count":
      "{count, plural, one{{count} imagen} other{{count} imágenes}}",
  "packs_images_footer":
      "Escribe :shortcode: en un mensaje para usar un emoji. Los stickers se envían desde el menú de adjuntos.",
  "packs_images_section": "Imágenes",
  "packs_in_all_your_rooms": "En todas tus salas",
  "packs_name_label": "Nombre",
  "packs_no_images_subtitle":
      "Añade imágenes PNG, GIF, WebP o JPEG de hasta 2 MB.",
  "packs_no_images_yet": "Aún no hay imágenes",
  "packs_no_packs_can_edit":
      "Crea un paquete para añadir emojis y stickers personalizados.",
  "packs_no_packs_cannot_edit":
      "Solo quienes pueden cambiar los ajustes de la sala pueden añadir paquetes.",
  "packs_no_packs_yet": "Aún no hay paquetes",
  "packs_no_sticker_packs":
      "Aún no hay paquetes de stickers. Añade stickers a tu propio paquete en Ajustes, o a los paquetes de esta sala en Detalles de la sala › Emojis y stickers.",
  "packs_none_yet": "Aún no hay ninguno",
  "packs_none_yet_subtitle":
      "Los paquetes de sala que usas en todas partes aparecen aquí.",
  "packs_pack_count":
      "{count, plural, one{{count} paquete} other{{count} paquetes}}",
  "packs_pack_name": "Nombre del paquete",
  "packs_personal_image_count":
      "{count, plural, one{{count} imagen en tu paquete} other{{count} imágenes en tu paquete}}",
  "packs_room_details_empty": "Paquetes de emojis y stickers personalizados",
  "packs_room_section_footer":
      "Todos en esta sala pueden usar estos emojis y stickers personalizados. Las imágenes se suben sin cifrar para que la app de cada miembro pueda mostrarlas.",
  "packs_room_section_title": "Paquetes de esta sala",
  "packs_settings_tile_title": "Emojis y stickers personalizados",
  "packs_shortcode_already_used": "Ya se usa en este paquete",
  "packs_shortcode_invalid": "Usa letras, números, _ - + o .",
  "packs_shortcode_label": "Código corto",
  "packs_sticker_semantic": "Sticker: {description}",
  "packs_stickers_heading": "Stickers",
  "packs_title": "Emojis y stickers",
  "packs_usage_both": "Emoji y sticker",
  "packs_usage_both_short": "Ambos",
  "packs_usage_not_shown": "No se muestra",
  "packs_usage_sticker": "Sticker",
  "packs_use_as": "Usar como",
  "packs_use_in_all_rooms": "Usar en todas las salas",
  "packs_use_in_all_rooms_subtitle":
      "Ten este paquete disponible en todas las salas.",
  "packs_your_emoji": "Tus emojis",
  "packs_your_pack_footer":
      "Tus propios emojis y stickers personalizados, disponibles en todas las salas. Se guardan en tu cuenta, así que otras apps de Matrix compatibles con paquetes también pueden usarlos.",
  "packs_your_pack_section": "Tu paquete",
  "polls_add_option": "Añadir opción",
  "polls_cannot_display": "No se puede mostrar esta encuesta.",
  "polls_choose_up_to": "Elige hasta {count} opciones",
  "polls_create_poll": "Crear encuesta",
  "polls_decrease_votes": "Reducir los votos permitidos por persona",
  "polls_delete_confirm": "¿Seguro que quieres eliminar esta encuesta?",
  "polls_delete_option": "Eliminar opción {number}",
  "polls_delete_poll": "Eliminar encuesta",
  "polls_discard_message":
      "No se han guardado los cambios. ¿Seguro que quieres volver?",
  "polls_edit_poll": "Editar encuesta",
  "polls_edited_tag": "(editado)",
  "polls_end_confirm": "¿Seguro que quieres finalizar esta encuesta?",
  "polls_end_poll": "Finalizar encuesta",
  "polls_ended_poll": "Encuesta finalizada",
  "polls_error_create":
      "No se pudo crear la encuesta. Comprueba tu conexión e inténtalo de nuevo.",
  "polls_error_delete": "No se pudo eliminar la encuesta. Inténtalo de nuevo.",
  "polls_error_end": "No se pudo finalizar la encuesta. Inténtalo de nuevo.",
  "polls_error_load_older": "No se pudieron cargar encuestas anteriores.",
  "polls_error_load_votes": "No se pudieron cargar todos los votos. Reintentar",
  "polls_error_open_location": "Ninguna app pudo abrir esta ubicación.",
  "polls_error_save":
      "No se pudo guardar la encuesta. Comprueba tu conexión e inténtalo de nuevo.",
  "polls_error_share_location":
      "No se pudo compartir esta ubicación. Comprueba tu conexión e inténtalo de nuevo.",
  "polls_error_vote": "No se pudo enviar tu voto. Inténtalo de nuevo.",
  "polls_filter_ongoing": "En curso",
  "polls_filter_past": "Anteriores",
  "polls_final_results":
      "Resultados finales basados en {count, plural, one{{count} voto} other{{count} votos}}",
  "polls_hide_votes": "Ocultar votos",
  "polls_hide_votes_subtitle":
      "Mostrar resultados solo al finalizar la encuesta",
  "polls_increase_votes": "Aumentar los votos permitidos por persona",
  "polls_location_denied":
      "Parallax no tiene permiso para acceder a tu ubicación. Aun así, puedes colocar un marcador moviendo el mapa.",
  "polls_location_denied_forever":
      "Parallax no tiene permiso para acceder a tu ubicación. Puedes activar el acceso en Ajustes.",
  "polls_location_gps_disabled":
      "Activa el GPS para usar las funciones de ubicación.",
  "polls_location_sharing_title": "Compartir ubicación",
  "polls_location_title": "Ubicación",
  "polls_location_unavailable":
      "Parallax no pudo acceder a tu ubicación. Inténtalo más tarde.",
  "polls_marker_me": "Yo",
  "polls_move_map_to_my_location": "Mover el mapa a mi ubicación",
  "polls_move_map_to_place_pin": "Mueve el mapa para colocar el marcador",
  "polls_no_ongoing": "No hay encuestas en curso.",
  "polls_no_past": "No hay encuestas anteriores.",
  "polls_on_the_map": "En el mapa",
  "polls_open_in_maps": "Abrir en mapas",
  "polls_open_room_to_browse": "Abre esta sala para ver sus encuestas.",
  "polls_open_settings": "Abrir ajustes",
  "polls_option_label": "Opción {number}",
  "polls_options_section": "Opciones",
  "polls_osm_attribution": "© Colaboradores de OpenStreetMap",
  "polls_percent_of_votes": "{percent} por ciento del total de votos",
  "polls_pinned_location": "Ubicación marcada",
  "polls_poll": "Encuesta",
  "polls_question_hint": "¿De qué trata la encuesta?",
  "polls_question_label": "Pregunta",
  "polls_question_section": "Pregunta o tema",
  "polls_results_after_end":
      "Los resultados se mostrarán cuando termine la encuesta",
  "polls_room_details_subtitle": "Encuestas en curso y anteriores de esta sala",
  "polls_sender_location": "Ubicación del remitente",
  "polls_sender_location_caption": "Ubicación de {sender}",
  "polls_share_location": "Compartir ubicación",
  "polls_share_my_location": "Compartir mi ubicación",
  "polls_share_selected_location": "Compartir la ubicación seleccionada",
  "polls_shared_at_coords": "Compartida {when} · {lat}, {lon}",
  "polls_shared_location": "Ubicación compartida",
  "polls_show_location_on_map": "Mostrar la ubicación en el mapa",
  "polls_title": "Encuestas",
  "polls_total_votes": "Votos totales: {count}",
  "polls_vote_count": "{count, plural, one{{count} voto} other{{count} votos}}",
  "polls_votes_per_person": "Votos permitidos por persona",
  "polls_winning_answer": "Esta es la respuesta ganadora",
  "polls_your_current_location": "Tu ubicación actual",
  "saved_add_chats": "Añadir chats",
  "saved_add_icon": "Añadir un icono",
  "saved_add_to_folder_title": "Añadir «{room}» a una carpeta",
  "saved_all_rooms": "Todas las salas",
  "saved_change_icon": "Cambiar icono",
  "saved_chat_count": "{count, plural, one{{count} chat} other{{count} chats}}",
  "saved_chat_direct": "Chat directo",
  "saved_chat_folder_singular": "Carpeta de chats",
  "saved_chat_folders": "Carpetas de chats",
  "saved_chat_invitation": "Invitación",
  "saved_chat_room": "Sala",
  "saved_chat_types": "Tipos de chat",
  "saved_chat_types_footer":
      "Los chats de estos tipos aparecen en la carpeta automáticamente.",
  "saved_create_folder": "Crear carpeta",
  "saved_delete_folder": "Eliminar carpeta",
  "saved_delete_folder_message":
      "La carpeta se elimina en todos tus dispositivos. Los chats que contiene no se ven afectados.",
  "saved_delete_folder_title": "¿Eliminar «{name}»?",
  "saved_done_count": "Listo ({count})",
  "saved_edit_folder": "Editar carpeta",
  "saved_exclude_chats": "Excluir chats",
  "saved_excluded_chats": "Chats excluidos",
  "saved_excluded_chats_footer":
      "Nunca se muestran en esta carpeta, aunque coincidan con un tipo de chat.",
  "saved_eyebrow": "Guardado",
  "saved_find_chat_hint": "Buscar un chat",
  "saved_folder_all": "Todos",
  "saved_folder_count":
      "{count, plural, one{{count} carpeta} other{{count} carpetas}}",
  "saved_folder_delete_error":
      "No se pudo eliminar esta carpeta. Inténtalo de nuevo.",
  "saved_folder_empty": "Vacía",
  "saved_folder_full": "En esta carpeta no caben más chats.",
  "saved_folder_name_hint": "Trabajo, Familia, Proyectos…",
  "saved_folder_name_label": "Nombre de la carpeta",
  "saved_folder_save_error":
      "No se pudo guardar esta carpeta. Inténtalo de nuevo.",
  "saved_folder_sync_footer":
      "Las carpetas se sincronizan entre tus dispositivos. En tu servidor base solo se guardan los nombres de las carpetas y los ID de los chats.",
  "saved_folder_tab_unread": "{label}, {count} sin leer",
  "saved_folder_too_large":
      "Tienes demasiadas carpetas o chats en carpetas. Quita algunos e inténtalo de nuevo.",
  "saved_folder_update_error":
      "No se pudo actualizar esta carpeta. Inténtalo de nuevo.",
  "saved_folder_validation_hint":
      "Elige al menos un tipo de chat o añade un chat.",
  "saved_folders_reorder_error":
      "No se pudieron reordenar tus carpetas. Inténtalo de nuevo.",
  "saved_folders_screen_footer":
      "Las carpetas aparecen como pestañas encima de tus chats. Mantén pulsada una pestaña para editarla. Las carpetas se sincronizan entre tus dispositivos; en tu servidor base solo se guardan los nombres de las carpetas y los ID de los chats.",
  "saved_folders_sync_short":
      "Las carpetas se sincronizan entre tus dispositivos.",
  "saved_folders_update_error":
      "No se pudieron actualizar tus carpetas. Inténtalo de nuevo.",
  "saved_go_to_message": "Ir al mensaje",
  "saved_group_chats_into_tabs": "Agrupa los chats en pestañas",
  "saved_icon_subtitle":
      "Emoji opcional que se muestra en la pestaña de la carpeta",
  "saved_included_chats": "Chats incluidos",
  "saved_included_chats_footer": "Siempre se muestran en esta carpeta.",
  "saved_jump_failed":
      "No se pudo ir a ese mensaje. Se abrirá la sala en su lugar.",
  "saved_load_failed_subtitle": "Toca para intentarlo de nuevo.",
  "saved_load_failed_title": "No se pudo cargar este mensaje",
  "saved_message_count":
      "{count, plural, one{{count} mensaje} other{{count} mensajes}}",
  "saved_message_saved": "Mensaje guardado",
  "saved_message_unavailable_subtitle":
      "Es posible que este mensaje se haya eliminado.",
  "saved_message_unavailable_title": "Mensaje no disponible",
  "saved_messages_footer":
      "Los mensajes guardados se sincronizan entre tus dispositivos. En tu servidor base solo se guardan enlaces a ellos, nunca su texto. Desliza un mensaje para quitarlo.",
  "saved_messages_title": "Mensajes guardados",
  "saved_move_left": "Mover a la izquierda",
  "saved_move_right": "Mover a la derecha",
  "saved_new_folder": "Nueva carpeta",
  "saved_new_folder_ellipsis": "Nueva carpeta…",
  "saved_no_chats_found": "No se encontraron chats",
  "saved_no_folders_subtitle":
      "Agrupa los chats en pestañas como Trabajo o Familia.",
  "saved_no_folders_yet": "Aún no hay carpetas",
  "saved_no_longer_in_room": "Ya no estás en esta sala.",
  "saved_no_saved_messages": "Aún no hay mensajes guardados",
  "saved_no_saved_messages_body":
      "Mantén pulsado cualquier mensaje y elige Guardar para conservarlo aquí. Los mensajes guardados se sincronizan entre tus dispositivos; solo se guardan enlaces a ellos, nunca su texto.",
  "saved_note_to_self": "Notas personales",
  "saved_note_to_self_empty_preview": "Notas, enlaces y archivos solo para ti",
  "saved_note_to_self_encryption_unavailable":
      "El cifrado aún no está disponible en este dispositivo, así que no se creó tu chat de notas personales. Configura el cifrado e inténtalo de nuevo.",
  "saved_note_to_self_not_synced":
      "Tu chat de notas personales está listo, pero aún no se ha sincronizado. Inténtalo de nuevo en un momento.",
  "saved_note_to_self_open_error":
      "No se pudo abrir tu chat de notas personales. Inténtalo de nuevo.",
  "saved_note_to_self_subtitle_exists": "Tus notas privadas y cifradas",
  "saved_note_to_self_subtitle_new":
      "Inicia un chat privado y cifrado solo contigo",
  "saved_nothing_saved_yet": "Aún no hay nada guardado",
  "saved_pinned": "Fijados",
  "saved_remove_error": "No se pudo quitar este mensaje guardado.",
  "saved_remove_from_saved": "Quitar de guardados",
  "saved_remove_icon": "Quitar icono",
  "saved_removed_from_saved": "Quitado de los mensajes guardados",
  "saved_reorder_folders": "Reordenar carpetas",
  "saved_restore_error": "No se pudo restaurar este mensaje guardado.",
  "saved_room_unavailable_subtitle":
      "Ya no estás en esta sala. Vuelve a unirte para ver este mensaje o quítalo de los mensajes guardados.",
  "saved_room_unavailable_title": "Sala no disponible",
  "saved_save_changes": "Guardar cambios",
  "saved_settings_footer":
      "Los mensajes guardados y las carpetas se sincronizan entre tus dispositivos a través de tu cuenta. Solo se guardan los ID de chats y mensajes y los nombres de las carpetas, nunca el texto de los mensajes.",
  "saved_start_note_to_self": "Empieza tus notas personales",
  "saved_start_note_to_self_subtitle":
      "Un chat privado y cifrado solo para ti, sincronizado entre tus dispositivos.",
  "saved_type_favourites": "Favoritos",
  "saved_type_favourites_subtitle": "Chats que marcaste como favoritos",
  "saved_type_invites": "Invitaciones",
  "saved_type_invites_subtitle": "Invitaciones pendientes",
  "saved_type_people": "Personas",
  "saved_type_people_subtitle": "Chats directos",
  "saved_type_rooms_subtitle": "Chats de grupo",
  "saved_type_unread": "Sin leer",
  "saved_type_unread_subtitle": "Chats con mensajes sin leer",
  "saved_undo": "Deshacer",
  "saved_unknown_room": "Sala desconocida",
  "saved_update_error": "No se pudieron actualizar tus mensajes guardados.",
  "saved_view": "Ver",
  "sec_account_password": "Contraseña de la cuenta",
  "sec_account_password_helper":
      "Déjala en blanco si inicias sesión con un navegador; allí se te pedirá que apruebes el restablecimiento.",
  "sec_action_failed":
      "No ha funcionado. Comprueba tu conexión e inténtalo de nuevo.",
  "sec_allow_key_storage": "Permitir almacenamiento de claves",
  "sec_approve_reset_body":
      "Tu proveedor de cuenta necesita que confirmes este restablecimiento en tu navegador ({host}). Apruébalo allí y luego vuelve para continuar.",
  "sec_approve_reset_title": "Aprueba el restablecimiento",
  "sec_cancel_reset": "Cancelar restablecimiento",
  "sec_cant_confirm": "¿No puedes confirmar?",
  "sec_change": "Cambiar",
  "sec_change_recovery_key": "Cambiar clave de recuperación",
  "sec_change_recovery_key_failed":
      "Tu clave de recuperación no se ha cambiado. Comprueba la clave o frase de contraseña actual y tu conexión; tu clave anterior sigue funcionando.",
  "sec_change_recovery_key_intro":
      "Cuando cambies tu clave de recuperación, la anterior dejará de funcionar. Todos los secretos se copian a la nueva clave y se comprueban antes del cambio, así que, si se interrumpe, tu clave actual seguirá funcionando. Evita que otros clientes de Matrix cambien la recuperación al mismo tiempo.",
  "sec_change_recovery_key_question": "¿Cambiar la clave de recuperación?",
  "sec_changing": "Cambiando…",
  "sec_checking_security": "Comprobando la seguridad…",
  "sec_choose_file": "Elegir archivo",
  "sec_choose_how_to_verify":
      "Elige cómo verificar para configurar la mensajería segura.",
  "sec_choose_room_key_file": "Elige un archivo de claves de sala",
  "sec_confirm_digital_identity": "Confirma tu identidad digital",
  "sec_confirm_later_body":
      "Element X exige este paso; Parallax te permite continuar por ahora. Hasta que confirmes, este dispositivo no podrá leer el historial cifrado de tus otros dispositivos ni del almacenamiento de claves, y las personas con las que chateas podrían verlo como no verificado. Se te volverá a pedir la próxima vez que abras Parallax, o puedes confirmar cuando quieras en Ajustes → Seguridad.",
  "sec_confirm_later_title": "¿Confirmar más tarde?",
  "sec_confirm_passphrase": "Confirma la frase de contraseña",
  "sec_continue_without_confirming": "Continuar sin confirmar",
  "sec_could_not_check_identity":
      "No se pudo comprobar tu identidad. Inténtalo de nuevo.",
  "sec_could_not_open_file": "No se pudo abrir ese archivo.",
  "sec_could_not_start_verification":
      "No se pudo iniciar la verificación. Inténtalo de nuevo.",
  "sec_could_not_update_identity":
      "No se pudo actualizar esta identidad. Revísala de nuevo.",
  "sec_current_recovery_key_label":
      "Clave de recuperación o frase de contraseña actual",
  "sec_delete_key_storage": "Eliminar almacenamiento de claves",
  "sec_delete_key_storage_dialog_body":
      "Si eliminas todos tus dispositivos, perderás tu historial de chats cifrado.",
  "sec_delete_key_storage_dialog_title":
      "¿Seguro que quieres eliminar el almacenamiento de claves?",
  "sec_delete_key_storage_failed":
      "El almacenamiento de claves no se eliminó por completo. Comprueba tu conexión e inténtalo de nuevo.",
  "sec_deleting": "Eliminando…",
  "sec_device_is_verified": "Este dispositivo está verificado",
  "sec_device_not_verified": "Este dispositivo no está verificado",
  "sec_device_unverified_subtitle":
      "Confírmalo para leer el historial cifrado y que las personas con las que chateas confíen en él.",
  "sec_device_verified": "Dispositivo verificado",
  "sec_device_verified_body":
      "Ahora puedes leer y enviar mensajes de forma segura, y las personas con las que chateas también pueden confiar en este dispositivo.",
  "sec_device_verified_subtitle": "Firmado por tu identidad digital.",
  "sec_digital_identity": "Identidad digital",
  "sec_disable_key_storage_bullet_history":
      "No tendrás el historial de mensajes cifrados en dispositivos nuevos",
  "sec_disable_key_storage_bullet_recovery":
      "Tu clave de recuperación seguirá confirmando tu identidad digital en dispositivos nuevos",
  "sec_disable_key_storage_bullet_signed_out":
      "Perderás el acceso a tus mensajes cifrados si se cierra tu sesión de Parallax en todas partes",
  "sec_disable_key_storage_intro":
      "Al eliminar el almacenamiento de claves, se borran del servidor tus claves de mensajes y se desactivan las siguientes funciones de seguridad:",
  "sec_disable_key_storage_title":
      "¿Seguro que quieres desactivar y eliminar el almacenamiento de claves?",
  "sec_encrypted_keys_count":
      "{count, plural, one{Tu {count} clave está cifrada} other{Tus {count} claves están cifradas}}",
  "sec_encryption": "Cifrado",
  "sec_enter_passphrase": "Introduce la frase de contraseña",
  "sec_enter_recovery_key_desc":
      "Asegúrate de que nadie pueda ver esta pantalla. Si tienes una clave de seguridad o una frase de seguridad, también servirá.",
  "sec_enter_recovery_key_title": "Introduce tu clave de recuperación",
  "sec_export": "Exportar",
  "sec_export_room_keys": "Exportar claves de sala",
  "sec_export_room_keys_subtitle": "Guárdalas en un archivo cifrado",
  "sec_exported_keys_count":
      "{count, plural, one{{count} clave exportada} other{{count} claves exportadas}}",
  "sec_exporting": "Exportando…",
  "sec_finish_turning_off_key_storage":
      "Terminar de desactivar el almacenamiento de claves",
  "sec_go_back": "Volver",
  "sec_identity_reset":
      "Se ha restablecido la identidad digital de {name} ({userId}). ",
  "sec_identity_verified_reset":
      "Se ha restablecido la identidad digital verificada de {name} ({userId}). ",
  "sec_import": "Importar",
  "sec_import_room_keys": "Importar claves de sala",
  "sec_import_room_keys_subtitle": "Restaura claves desde un archivo exportado",
  "sec_imported_keys_count":
      "{total, plural, one{{imported} de {total} clave importada} other{{imported} de {total} claves importadas}}",
  "sec_importing": "Importando…",
  "sec_incorrect_recovery_key":
      "La clave de recuperación es incorrecta o no se pudo confirmar la identidad. Inténtalo de nuevo.",
  "sec_ive_approved_it": "Ya lo he aprobado",
  "sec_key_error_bad_passphrase":
      "No se pudo descifrar este archivo. Comprueba la frase de contraseña e inténtalo de nuevo. Si es correcta, es posible que el archivo se haya modificado.",
  "sec_key_error_damaged": "Este archivo de claves está incompleto o dañado.",
  "sec_key_error_export_generic":
      "No se pudieron exportar tus claves. No se guardó nada.",
  "sec_key_error_import_generic":
      "No se pudieron importar claves de este archivo.",
  "sec_key_error_interrupted":
      "La importación se detuvo antes de terminar. {kept} Inténtalo de nuevo para importar el resto.",
  "sec_key_error_invalid_content":
      "El archivo se descifró, pero no contiene claves de sala.",
  "sec_key_error_no_keys":
      "Aún no hay claves de sala que exportar en este dispositivo.",
  "sec_key_error_not_key_file":
      "Este no es un archivo de claves de sala. Elige un archivo exportado desde Parallax, Element u otra aplicación de Matrix.",
  "sec_key_error_session_changed_export":
      "Cerraste sesión o cambiaste de cuenta, así que no se exportó nada.",
  "sec_key_error_session_changed_import":
      "Cerraste sesión o cambiaste de cuenta, así que la importación se detuvo. {kept}",
  "sec_key_error_too_large":
      "Este archivo es demasiado grande para ser un archivo de claves.",
  "sec_key_error_unavailable":
      "El cifrado está ocupado o no está disponible. Termina cualquier verificación o cambio del almacenamiento de claves e inténtalo de nuevo.",
  "sec_key_error_unreadable": "No se pudo leer este archivo de claves.",
  "sec_key_error_unsupported":
      "Este archivo de claves usa un formato que Parallax no admite.",
  "sec_key_export_intro":
      "Este proceso te permite exportar a un archivo local las claves de los mensajes que has recibido en salas cifradas. Más adelante podrás importar el archivo en otro cliente de Matrix para que también pueda descifrar estos mensajes.",
  "sec_key_export_not_saved":
      "El archivo no se guardó. Elige dónde guardarlo para terminar.",
  "sec_key_export_save_failed":
      "No se pudo guardar el archivo. Prueba en otro lugar.",
  "sec_key_export_save_prompt":
      "Guarda el archivo para terminar la exportación.",
  "sec_key_export_saved_body":
      "Guardado como {fileName}. Conserva el archivo y su frase de contraseña en un lugar seguro, y elimina el archivo cuando lo hayas importado.",
  "sec_key_export_warning":
      "El archivo exportado permitirá a cualquiera que pueda leerlo descifrar todos los mensajes cifrados que tú puedes ver, así que mantenlo a salvo. Introduce una frase de contraseña única a continuación; solo se usa para cifrar este archivo y será necesaria para importarlo.",
  "sec_key_import_intro":
      "Este proceso te permite importar claves de cifrado que hayas exportado antes desde otro cliente de Matrix. Después podrás descifrar los mensajes que ese cliente podía descifrar.",
  "sec_key_import_passphrase_hint":
      "El archivo exportado está protegido con una frase de contraseña. Introdúcela aquí para descifrar el archivo.",
  "sec_key_import_skipped":
      "Se omitieron las claves que ya tenías o que no se podían usar.",
  "sec_key_import_unlocked_note":
      "Los mensajes que desbloquean estas claves se descifran a medida que se cargan. Las claves importadas se tratan como claves compartidas por otro dispositivo, no como verificadas.",
  "sec_key_storage": "Almacenamiento de claves",
  "sec_key_storage_and_recovery": "Almacenamiento de claves y recuperación",
  "sec_key_storage_deleted": "Almacenamiento de claves eliminado.",
  "sec_key_storage_incomplete_desc":
      "El almacenamiento de claves solo está configurado en parte, por ejemplo, tras un cambio interrumpido.",
  "sec_key_storage_off_desc":
      "El almacenamiento de claves está desactivado. Los dispositivos nuevos no podrán leer tu historial cifrado.",
  "sec_key_storage_on": "El almacenamiento de claves está activado.",
  "sec_key_storage_on_desc":
      "Las claves de tus mensajes se guardan con cifrado de extremo a extremo, así los dispositivos nuevos pueden leer tu historial de chats.",
  "sec_keys_kept":
      "{count, plural, =0{No se importó ninguna clave.} one{Se conserva {count} clave importada hasta ahora.} other{Se conservan {count} claves importadas hasta ahora.}}",
  "sec_later": "Más tarde",
  "sec_learn_more": "Más información",
  "sec_new_recovery_key_active":
      "Tu nueva clave de recuperación ya está activa",
  "sec_new_recovery_phrase_warning":
      "Tu nueva frase de recuperación. ¡No la compartas con nadie!",
  "sec_no_file_chosen": "Ningún archivo seleccionado",
  "sec_no_other_device_or_key":
      "No tienes acceso a otros dispositivos verificados ni a una clave de recuperación, así que tendrás que restablecer tu identidad digital para usar la mensajería segura en este dispositivo.",
  "sec_old_recovery_key_partial":
      "La nueva clave está activa, pero algunos secretos aún se pueden leer también con la anterior. Vuelve a cambiar la clave más tarde para retirarla del todo.",
  "sec_old_recovery_key_retired":
      "Tu clave de recuperación anterior ya no funciona.",
  "sec_open_browser": "Abrir navegador",
  "sec_other_identities_changed":
      "{count, plural, one{También cambió la identidad de {count} persona más.} other{También cambiaron las identidades de {count} personas más.}}",
  "sec_passphrase_fair":
      "Aceptable: una frase de contraseña más larga es más segura",
  "sec_passphrase_strong": "Frase de contraseña segura",
  "sec_passphrase_weak":
      "Demasiado débil: usa una frase de contraseña más larga y variada",
  "sec_passphrases_must_match": "Las frases de contraseña deben coincidir",
  "sec_progress_collecting": "Recopilando claves…",
  "sec_progress_collecting_count": "Recopilando claves… {done} de {total}",
  "sec_progress_decrypting":
      "Comprobando la frase de contraseña y descifrando…",
  "sec_progress_encrypting": "Cifrando el archivo…",
  "sec_progress_importing": "Importando claves…",
  "sec_progress_importing_count": "Importando claves… {done} de {total}",
  "sec_progress_starting": "Iniciando…",
  "sec_recovery": "Recuperación",
  "sec_recovery_cannot_be_changed":
      "No se puede cambiar la recuperación hasta que tu identidad esté completa en esta cuenta.",
  "sec_recovery_key_confirmed_syncing":
      "Clave de recuperación confirmada. Esperando a que se sincronice la nueva firma de este dispositivo…",
  "sec_recovery_key_instead_of_phrase":
      "Clave de recuperación (sirve en lugar de la frase que guardaste):",
  "sec_recovery_key_or_passphrase_label":
      "Clave de recuperación o frase de contraseña",
  "sec_recovery_not_setup_desc":
      "Configura la recuperación para conservar tu identidad digital y tu historial de chats si pierdes todos tus dispositivos.",
  "sec_recovery_setup_desc":
      "Tu clave de recuperación restaura tu identidad digital y el almacén de claves si pierdes el acceso a todos tus dispositivos.",
  "sec_reenter_phrase_label": "Vuelve a escribir la frase para confirmar",
  "sec_reset_bullet_devices":
      "Tendrás que volver a confirmar todos los dispositivos en los que hayas iniciado sesión",
  "sec_reset_bullet_history":
      "Perderás el historial de mensajes que solo esté guardado en el servidor",
  "sec_reset_bullet_kept":
      "Se conservarán los datos de tu cuenta, contactos, preferencias y lista de chats",
  "sec_reset_bullet_others":
      "Los demás usuarios verán que tu identidad digital se ha restablecido",
  "sec_reset_confirm_dialog_body": "Este proceso es irreversible.",
  "sec_reset_confirm_dialog_title":
      "¿Seguro que quieres restablecer tu identidad digital?",
  "sec_reset_digital_identity": "Restablecer identidad digital",
  "sec_reset_digital_identity_subtitle":
      "Solo si has perdido la clave de recuperación y todos los dispositivos verificados.",
  "sec_reset_done_body":
      "Las nuevas claves de firma cruzada, el almacén de secretos y el almacén de claves están configurados. Vuelve a verificar tus otros dispositivos; las personas con las que chateas verán que tu identidad se restableció.",
  "sec_reset_done_title": "Tu identidad digital se restableció",
  "sec_reset_explain_note":
      "Restablece tu identidad digital solo si no tienes acceso a otro dispositivo verificado ni a tu clave de recuperación.",
  "sec_reset_explain_title":
      "¿No puedes confirmar? Tendrás que restablecer tu identidad digital.",
  "sec_reset_failed":
      "El restablecimiento no se completó. Comprueba la contraseña de tu cuenta y la conexión, e inténtalo de nuevo. Conserva la nueva frase que guardaste: si el servidor aceptó parte del restablecimiento, la necesitarás.",
  "sec_reset_form_title": "Restablece tu identidad digital",
  "sec_reset_in_progress_note":
      "Creando nuevas claves de firma cruzada, el almacén de secretos y el almacén de claves. Mantén Parallax abierto.",
  "sec_reset_step_1":
      "1. Guarda una nueva frase de recuperación. Sustituye a tu clave de recuperación anterior y se muestra antes de que cambie nada.",
  "sec_reset_step_2":
      "2. Escribe {word} para confirmar que entiendes que esto no se puede deshacer.",
  "sec_reset_step_3": "3. Introduce la contraseña de tu cuenta para continuar.",
  "sec_resetting": "Restableciendo…",
  "sec_room_keys": "Claves de sala",
  "sec_room_keys_desc":
      "Guarda una copia de las claves de tus mensajes protegida con una frase de contraseña, o importa claves exportadas de Element u otra app de Matrix.",
  "sec_save_file": "Guardar archivo",
  "sec_saved_phrase_outside_parallax":
      "He guardado esta frase fuera de Parallax",
  "sec_saved_recovery_credentials":
      "He guardado mis credenciales de recuperación",
  "sec_screen_protection_step_blocked":
      "La protección de pantalla no está disponible, así que este paso no se inició.",
  "sec_screen_protection_unavailable":
      "La protección de pantalla no está disponible.",
  "sec_secure_messaging": "Mensajería segura",
  "sec_setup_desc_blocked":
      "Las claves existentes no se pueden completar aquí de forma segura. Conserva cualquier frase de recuperación que tengas. Si no puedes recuperar ninguno de tus dispositivos ni claves, puedes restablecer tu identidad digital.",
  "sec_setup_desc_create":
      "Tu cuenta aún no tiene una identidad digital. Crea una para verificar tus dispositivos y hacer una copia de las claves de tus mensajes. Primero guardarás una frase de recuperación.",
  "sec_setup_desc_repair":
      "Parte de tu identidad ya existe. Introduce tu clave de recuperación o frase de contraseña para terminar de configurarla sin reemplazarla.",
  "sec_setup_desc_single_device":
      "Hay otros dispositivos con la sesión iniciada en tu cuenta. Solo se puede crear una identidad nueva si este es el único. Cierra sesión en los demás y vuelve a comprobarlo.",
  "sec_setup_encryption": "Configurar cifrado",
  "sec_setup_recovery": "Configurar recuperación",
  "sec_setup_secure_messaging": "Configurar mensajería segura",
  "sec_status_unavailable": "Estado de seguridad no disponible",
  "sec_turn_on": "Activar",
  "sec_turn_on_key_storage_desc":
      "Introduce tu clave de recuperación o frase de contraseña. Se creará una copia de seguridad nueva, protegida con tu clave de recuperación actual.",
  "sec_turn_on_key_storage_failed":
      "No se pudo activar el almacén de claves. Comprueba tu clave de recuperación; no se restableció nada.",
  "sec_turn_on_key_storage_title": "Activar almacén de claves",
  "sec_type_word_label": "Escribe {word}",
  "sec_use_another_device": "Usar otro dispositivo",
  "sec_use_recovery_key": "Usar clave de recuperación",
  "sec_verify": "Verificar",
  "sec_verify_again": "Verificar de nuevo",
  "sec_verify_this_device": "Verificar este dispositivo",
  "sec_waiting_for_other_device":
      "Abre la app en otro dispositivo verificado y acepta la solicitud. Mantén ambos dispositivos abiertos mientras comparas los emojis.",
  "sec_withdraw_verification": "Retirar verificación",
  "sec_yes_reset_now": "Sí, restablecer ahora",
  "spaces_admin_add_rooms_title": "Añadir salas",
  "spaces_admin_add_rooms_failed":
      "{count, plural, one{No se pudo añadir {count} sala. Comprueba tus permisos e inténtalo de nuevo.} other{No se pudieron añadir {count} salas. Comprueba tus permisos e inténtalo de nuevo.}}",
  "spaces_admin_search_rooms_hint": "Buscar salas",
  "spaces_admin_no_rooms_to_add": "No hay salas para añadir",
  "spaces_admin_no_rooms_found": "No se encontraron salas",
  "spaces_admin_no_rooms_to_add_message":
      "Aquí aparecen las salas a las que te has unido y que aún no están en este espacio. No se pueden añadir chats directos ni espacios.",
  "spaces_admin_add_room_access_footer":
      "Añadir una sala no afecta a su acceso. Para cambiarlo, ve a Información de la sala › Seguridad y privacidad.",
  "spaces_admin_member_count":
      "{count, plural, one{{count} miembro} other{{count} miembros}}",
  "spaces_admin_suggest_to_members": "Sugerir a los miembros del espacio",
  "spaces_admin_add_rooms_button":
      "{count, plural, one{Añadir {count} sala} other{Añadir {count} salas}}",
  "spaces_admin_avatar_pick_failed":
      "No se pudo usar esa imagen. Prueba con otra.",
  "spaces_admin_the_space_fallback": "el espacio",
  "spaces_admin_access_space_members": "Miembros del espacio",
  "spaces_admin_access_space_members_desc":
      "Cualquier persona de {space} puede unirse.",
  "spaces_admin_access_ask_to_join": "Pedir unirse",
  "spaces_admin_access_ask_to_join_space_desc":
      "Cualquier persona de {space} puede unirse; las demás deben solicitar acceso.",
  "spaces_admin_access_private": "Privada",
  "spaces_admin_access_private_room_desc":
      "Solo pueden unirse las personas invitadas. Los mensajes están cifrados de extremo a extremo.",
  "spaces_admin_access_public": "Pública",
  "spaces_admin_access_public_desc":
      "Cualquiera puede unirse, incluidas personas ajenas a tu organización.",
  "spaces_admin_access_private_space_desc":
      "Solo pueden unirse las personas invitadas.",
  "spaces_admin_access_ask_to_join_space_root_desc":
      "Cualquiera puede pedir unirse, pero un administrador o moderador debe aceptar la solicitud.",
  "spaces_admin_your_server_fallback": "tu servidor",
  "spaces_admin_new_room_title": "Nueva sala",
  "spaces_admin_new_space_title": "Nuevo espacio",
  "spaces_admin_spaces_unavailable":
      "Los espacios no están disponibles para esta cuenta.",
  "spaces_admin_choose_room_avatar": "Elegir avatar de la sala",
  "spaces_admin_choose_space_avatar": "Elegir avatar del espacio",
  "spaces_admin_room_name_label": "Nombre de la sala",
  "spaces_admin_space_name_label": "Nombre del espacio",
  "spaces_admin_add_name_hint": "Añadir nombre…",
  "spaces_admin_topic_label": "Tema (opcional)",
  "spaces_admin_add_description_hint": "Añadir descripción…",
  "spaces_admin_who_has_access": "Quién tiene acceso",
  "spaces_admin_address_section": "Dirección",
  "spaces_admin_address_footer":
      "Necesitarás una dirección para que aparezca en el directorio público.",
  "spaces_admin_room_address_label": "Dirección de la sala",
  "spaces_admin_space_address_label": "Dirección del espacio",
  "spaces_admin_invalid_address": "Dirección no válida",
  "spaces_admin_room_not_created": "Sala no creada",
  "spaces_admin_space_not_created": "Espacio no creado",
  "spaces_admin_creation_not_confirmed": "Creación sin confirmar",
  "spaces_admin_creation_not_confirmed_message":
      "Es posible que la solicitud ya haya llegado a tu servidor. Revisa tus salas antes de volver a intentarlo.",
  "spaces_admin_room_created": "Sala creada",
  "spaces_admin_space_created": "Espacio creado",
  "spaces_admin_sync_not_ready":
      "La sincronización aún no está lista. Vuelve a comprobarlo en un momento.",
  "spaces_admin_room_link_failed": "Aún no se pudo añadir al espacio.",
  "spaces_admin_creation_in_progress": "Aún se está creando una sala",
  "spaces_admin_creation_in_progress_message":
      "Espera a que termine la solicitud anterior.",
  "spaces_admin_creating": "Creando…",
  "spaces_admin_create_room": "Crear sala",
  "spaces_admin_create_space": "Crear espacio",
  "spaces_admin_leave_load_error":
      "No se pudieron cargar las salas de este espacio. Comprueba tu conexión.",
  "spaces_admin_leave_anyway_title": "¿Salir de todos modos?",
  "spaces_admin_leave_anyway_message":
      "Nadie más administra {spaceName}. Si sales, nadie podrá cambiar sus ajustes ni gestionar sus salas.",
  "spaces_admin_leave_anyway": "Salir de todos modos",
  "spaces_admin_leave_room_failed":
      "No se pudo salir de {name}. Inténtalo de nuevo.",
  "spaces_admin_leave_space_failed":
      "No se pudo salir del espacio. Inténtalo de nuevo.",
  "spaces_admin_leave_space_title": "Salir del espacio",
  "spaces_admin_leave_prepare_failed": "No se pudo preparar la salida",
  "spaces_admin_leave_only_admin_heading": "Nadie más administra {spaceName}",
  "spaces_admin_leave_space_heading": "¿Salir de {spaceName}?",
  "spaces_admin_leave_assign_admin_warning":
      "Debes asignar otro administrador a este espacio antes de poder salir.",
  "spaces_admin_leave_assign_admin_subtitle":
      "De lo contrario, nadie podrá gestionarlo.",
  "spaces_admin_choose_admins": "Elegir administradores",
  "spaces_admin_leave_select_rooms_footer":
      "Selecciona las salas de las que quieres salir y que también administra otra persona.",
  "spaces_admin_rooms_selected_count":
      "{count, plural, one{{count} sala seleccionada} other{{count} salas seleccionadas}}",
  "spaces_admin_deselect_all": "Deseleccionar todo",
  "spaces_admin_select_all": "Seleccionar todo",
  "spaces_admin_space_label": "Espacio",
  "spaces_admin_rooms_stay_in_title": "Salas en las que seguirás",
  "spaces_admin_rooms_stay_in_footer":
      "No saldrás de estas salas porque nadie más las administra.",
  "spaces_admin_room_admin_suffix": "{name} (administrador)",
  "spaces_admin_leave_rooms_and_space":
      "{count, plural, one{Salir de {count} sala y del espacio} other{Salir de {count} salas y del espacio}}",
  "spaces_admin_manage_spaces_title": "Gestionar espacios",
  "spaces_admin_authorised_spaces_intro":
      "Espacios cuyos miembros pueden unirse a la sala sin invitación.",
  "spaces_admin_your_spaces": "Tus espacios",
  "spaces_admin_other_spaces_not_member":
      "Otros espacios de los que no eres miembro",
  "spaces_admin_unknown_space": "(Espacio desconocido)",
  "spaces_admin_no_spaces_to_choose": "No hay espacios para elegir",
  "spaces_admin_no_spaces_to_choose_message":
      "Añade esta sala a un espacio al que te hayas unido e inténtalo de nuevo.",
  "spaces_admin_load_space_error":
      "No se pudo cargar este espacio. Comprueba tu conexión.",
  "spaces_admin_update_suggestion_failed":
      "No se pudo actualizar la sugerencia. Inténtalo de nuevo.",
  "spaces_admin_move_room_failed":
      "No se pudo mover la sala. Inténtalo de nuevo.",
  "spaces_admin_remove_room_confirm_title":
      "¿Quitar {roomName} de {spaceName}?",
  "spaces_admin_remove_room_confirm_message":
      "Quitar una sala no afecta a su acceso. Para cambiarlo, ve a Información de la sala › Seguridad y privacidad.",
  "spaces_admin_remove_room_failed":
      "No se pudo quitar la sala. Inténtalo de nuevo.",
  "spaces_admin_space_settings": "Ajustes del espacio",
  "spaces_admin_space_unavailable": "Espacio no disponible",
  "spaces_admin_add_existing_rooms": "Añadir salas existentes",
  "spaces_admin_create_new_room": "Crear una sala nueva",
  "spaces_admin_add_first_room": "Añade tu primera sala",
  "spaces_admin_no_rooms_in_space": "Aún no hay salas en este espacio",
  "spaces_admin_manage_rooms_admin_footer":
      "Las salas sugeridas se destacan para los miembros del espacio. Usa el menú para reordenar o quitar salas.",
  "spaces_admin_manage_rooms_readonly_footer":
      "Solo los administradores del espacio pueden añadir, quitar o reordenar salas.",
  "spaces_admin_room_count":
      "{count, plural, one{{count} sala} other{{count} salas}}",
  "spaces_admin_suggested_badge": "Sugerida",
  "spaces_admin_not_joined_badge": "Sin unirse",
  "spaces_admin_options_for_room": "Opciones de {name}",
  "spaces_admin_remove_suggestion": "Quitar sugerencia",
  "spaces_admin_mark_as_suggested": "Marcar como sugerida",
  "spaces_admin_move_up": "Subir",
  "spaces_admin_move_down": "Bajar",
  "spaces_admin_remove_from_space": "Quitar del espacio",
  "spaces_admin_error_name_length":
      "El nombre debe tener entre 1 y 255 caracteres. Inténtalo de nuevo.",
  "spaces_admin_error_address_required":
      "El acceso público y el acceso con solicitud necesitan una dirección válida. Compruébala e inténtalo de nuevo.",
  "spaces_admin_error_offline":
      "Inicia sesión y conéctate, e inténtalo de nuevo.",
  "spaces_admin_error_encryption_unavailable":
      "El cifrado no está disponible. Configúralo antes de crear una sala privada e inténtalo de nuevo.",
  "spaces_admin_error_avatar_too_large":
      "Esa imagen es demasiado grande para un avatar. Elige una más pequeña.",
  "spaces_admin_error_avatar_upload":
      "No se pudo subir el avatar. Inténtalo de nuevo o quítalo.",
  "spaces_admin_error_session_changed":
      "Tu sesión ha cambiado. Inténtalo de nuevo.",
  "spaces_admin_error_choose_access":
      "Elige quién puede unirse al espacio e inténtalo de nuevo.",
  "spaces_admin_error_join_space_first":
      "Únete al espacio antes de crear salas en él.",
  "spaces_admin_error_no_add_permission":
      "No tienes permiso para añadir salas a este espacio.",
  "spaces_admin_error_access_not_supported":
      "Tu servidor no admite este tipo de acceso. Elige otro.",
  "spaces_admin_explore_rooms": "Explorar salas",
  "spaces_admin_manage_rooms": "Gestionar salas",
  "spaces_admin_manage_rooms_subtitle":
      "Añade, quita, sugiere y reordena las salas de este espacio",
  "spaces_admin_add_to_space": "Añadir al espacio",
  "spaces_admin_add_room_access_note": "Añadir una sala no afecta a su acceso.",
  "spaces_admin_added_to_space": "Se añadió a {spaceName}.",
  "spaces_admin_add_to_space_failed":
      "No se pudo añadir la sala a {spaceName}. Inténtalo de nuevo.",
  "qr_login_link_recovery_description":
      "Parallax comparte tus claves de cifrado con el dispositivo nuevo para que quede verificado al instante. Asegúrate de que nadie pueda ver esta pantalla.",
  "qr_login_enter_2_digit_code": "Introduce el código de 2 dígitos",
  "qr_login_link_new_device": "Vincular dispositivo nuevo",
  "qr_login_link_new_device_subtitle":
      "Inicia sesión en otro teléfono con un código QR",
  "qr_login_new_device_linked": "Dispositivo nuevo vinculado.",
  "qr_login_link_intro_subtitle":
      "Inicia sesión en otro teléfono escaneando el código QR que se muestra aquí. El dispositivo nuevo queda verificado y puede leer tu historial de mensajes.",
  "qr_login_link_step_1": "Abre Parallax o Element X en el otro dispositivo",
  "qr_login_link_step_2": "Selecciona «Iniciar sesión con código QR»",
  "qr_login_link_step_3":
      "Escanea con el otro dispositivo el código QR que se muestra aquí",
  "qr_login_show_qr_code": "Mostrar código QR",
  "qr_login_loading_qr_code": "Cargando código QR…",
  "qr_login_qr_semantics_label": "Código QR de inicio de sesión",
  "qr_login_enter_number_title":
      "Introduce el número que aparece en tu otro dispositivo",
  "qr_login_enter_number_subtitle":
      "Así se verificará que la conexión con tu otro dispositivo es segura.",
  "qr_login_finish_in_browser_title": "Termina en tu navegador",
  "qr_login_finish_in_browser_subtitle":
      "Confirma el nuevo inicio de sesión con tu proveedor de cuenta. Si muestra un código, comprueba que coincida con el de tu otro dispositivo.",
  "qr_login_open_browser_again": "Abrir el navegador de nuevo",
  "qr_login_sharing_encryption_keys": "Compartiendo tus claves de cifrado",
  "qr_login_secrets_error_title": "No se pudieron leer tus claves de cifrado",
  "qr_login_secrets_error_subtitle":
      "Comprueba tu clave de recuperación e inténtalo de nuevo. Para vincular un dispositivo, la recuperación debe estar configurada en Ajustes → Seguridad.",
  "qr_login_error_cancelled_title": "Solicitud de inicio de sesión cancelada",
  "qr_login_error_cancelled_subtitle":
      "El inicio de sesión se canceló en el otro dispositivo.",
  "qr_login_error_declined_title": "Inicio de sesión rechazado",
  "qr_login_error_declined_subtitle":
      "El inicio de sesión se rechazó en el otro dispositivo.",
  "qr_login_error_expired_title": "El inicio de sesión no se completó a tiempo",
  "qr_login_error_expired_subtitle":
      "El inicio de sesión ha caducado. Inténtalo de nuevo.",
  "qr_login_error_unsupported_title": "Código QR no compatible",
  "qr_login_error_provider_unsupported_subtitle":
      "Tu proveedor de cuenta no permite iniciar sesión en un dispositivo nuevo con un código QR.",
  "qr_login_error_linking_unsupported_subtitle":
      "Tu otro dispositivo no permite iniciar sesión en Parallax con un código QR.",
  "qr_login_error_insecure_title": "Conexión no segura",
  "qr_login_error_insecure_subtitle":
      "No se pudo establecer una conexión segura con el dispositivo nuevo. Tus dispositivos actuales siguen siendo seguros y no tienes que preocuparte por ellos.",
  "qr_login_error_check_code_title": "Los números no coinciden",
  "qr_login_error_check_code_subtitle":
      "Inténtalo de nuevo y asegúrate de introducir bien el código de 2 dígitos. Si los números siguen sin coincidir, contacta con tu proveedor de cuenta.",
  "qr_login_error_something_went_wrong": "Algo ha salido mal",
  "qr_login_error_connection_lost_subtitle":
      "Puede deberse a problemas de red o del servidor. Comprueba tu conexión a Internet.",
  "qr_login_error_unexpected_subtitle":
      "Se ha producido un error inesperado. Inténtalo de nuevo.",
  "qr_login_error_other_not_signed_in_title":
      "El otro dispositivo no tiene la sesión iniciada",
  "qr_login_error_other_not_signed_in_subtitle":
      "Inicia sesión en tu otro dispositivo e inténtalo de nuevo, o usa otro que ya tenga la sesión iniciada.",
  "qr_login_windows_scanner_unavailable":
      "El escaneo de códigos QR con la cámara aún no está disponible en Windows. Inicia sesión con tu contraseña o clave de recuperación, o escanea este código desde tu teléfono.",
  "qr_login_intro_title":
      "Abre Element o Parallax en otro dispositivo para obtener el código QR",
  "qr_login_intro_subtitle":
      "Solo disponible si tu proveedor de cuenta lo admite.",
  "qr_login_intro_step_1":
      "Abre Element en un ordenador o Parallax en otro teléfono",
  "qr_login_intro_step_2": "Haz clic en tu avatar (en Parallax, abre Ajustes)",
  "qr_login_intro_step_3": "Selecciona «Vincular nuevo dispositivo»",
  "qr_login_intro_step_4": "Escanea el código QR con este dispositivo",
  "qr_login_ready_to_scan": "Listo para escanear",
  "qr_login_camera_permission_title":
      "Permite el acceso a la cámara para escanear el código QR",
  "qr_login_camera_permission_subtitle":
      "Para continuar, debes permitir que Parallax use la cámara de tu dispositivo.",
  "qr_login_check_code_title":
      "Introduce el siguiente número en tu otro dispositivo",
  "qr_login_check_code_subtitle":
      "Se te pedirá que introduzcas los dos dígitos que aparecen en este dispositivo.",
  "qr_login_verification_code_title": "Tu código de verificación",
  "qr_login_verification_code_subtitle":
      "Es posible que tu proveedor de cuenta te pida este código para verificar el inicio de sesión.",
  "qr_login_scan_title": "Escanea el código QR",
  "qr_login_establishing_connection": "Estableciendo una conexión segura",
  "qr_login_wrong_qr_code_title": "Código QR incorrecto",
  "qr_login_wrong_qr_code_subtitle":
      "Usa el código QR que aparece en el otro dispositivo.",
  "qr_login_what_now": "¿Y ahora qué?",
  "qr_login_insecure_step_1":
      "Intenta iniciar sesión de nuevo con un código QR por si fue un problema de red",
  "qr_login_insecure_step_2":
      "Si el problema continúa, prueba otra red wifi o usa los datos móviles en lugar del wifi",
  "qr_login_insecure_step_3": "Si eso no funciona, inicia sesión manualmente",
  "qr_login_waiting_other_device": "Esperando a tu otro dispositivo",
  "backend_error_init_storage":
      "No se pudo inicializar el almacenamiento local de Matrix o el cifrado.",
  "backend_error_outbox_open_failed":
      "No se pudo abrir la bandeja de salida cifrada. No se ha reemplazado ningún mensaje guardado.",
  "backend_error_reauthenticate":
      "Inicia sesión de nuevo para reconectar la sesión de Matrix existente.",
  "backend_failure_account_reconnecting": "la cuenta se estaba reconectando",
  "backend_failure_cannot_edit": "ese mensaje ya no se puede editar",
  "backend_failure_devices_unapproved":
      "no se aprobaron los dispositivos nuevos",
  "backend_failure_encryption_recipients":
      "no se pudo confirmar quién puede leerlo (cifrado)",
  "backend_failure_no_connection": "no hay conexión con el servidor",
  "backend_failure_not_acknowledged": "el servidor no lo confirmó",
  "backend_failure_not_in_room": "ya no estás en esta sala",
  "backend_failure_rate_limited": "el servidor pidió ir más despacio",
  "backend_failure_reconnecting": "aún se está reconectando a tu cuenta",
  "backend_failure_reply_unavailable":
      "el mensaje al que respondiste no está disponible",
  "backend_failure_server_refused": "el servidor lo rechazó",
  "backend_failure_sign_in_again": "tienes que iniciar sesión de nuevo",
  "backend_failure_still_sending": "aún se estaba enviando otro mensaje",
  "backend_failure_timeout": "el servidor tardó demasiado",
  "backend_failure_too_large": "demasiado grande para el servidor",
  "backend_failure_undo_save_failed":
      "no se pudo guardar la acción de deshacer",
  "backend_failure_unknown": "error desconocido",
  "backend_preview_chat_theme_changed": "Tema del chat cambiado",
  "backend_preview_deleted_message": "Mensaje eliminado",
  "backend_preview_encrypted_message": "Mensaje cifrado",
  "backend_preview_file": "Archivo",
  "backend_preview_photo": "Foto",
  "backend_preview_sender_you": "Tú",
  "backend_preview_sent_file": "{sender} envió un archivo",
  "backend_preview_sent_photo": "{sender} envió una foto",
  "backend_preview_sent_video": "{sender} envió un vídeo",
  "backend_preview_video": "Vídeo",
  "backend_push_action_mark_as_read": "Marcar como leído",
  "backend_push_active_firebase":
      "Dispositivo registrado. No se ha verificado la entrega push en directo.",
  "backend_push_active_in_app_android_foreground":
      "Las notificaciones están activadas, pero Android no permitió la conexión en segundo plano, así que solo llegan mientras Parallax está en ejecución.",
  "backend_push_active_in_app_apple_foreground":
      "Las notificaciones están activadas. Llegan mientras Parallax está en ejecución; iPhone, iPad y Mac no permiten la conexión permanente en segundo plano que usa Android.",
  "backend_push_active_in_app_background":
      "Las notificaciones están activadas. Parallax se mantiene conectado a tu servidor base en segundo plano.",
  "backend_push_active_unified_push":
      "Las notificaciones están activadas con UnifiedPush a través de {host}.",
  "backend_push_channel_description":
      "Alertas genéricas de mensajes de Parallax",
  "backend_push_cleanup_failed":
      "Push está desactivado localmente, pero la limpieza falló. Vuelve a intentarlo antes de cerrar sesión; si es necesario, elimina el pusher de este dispositivo en los ajustes de tu servidor base.",
  "backend_push_error_firebase_start":
      "No se pudo iniciar push. Comprueba tu aplicación Android de Firebase, la correspondencia entre pasarela y proyecto, el permiso y la conexión con el servidor base. No hay ninguna entrega confirmada.",
  "backend_push_error_in_app_start":
      "No se pudieron iniciar las notificaciones. Permite las notificaciones de Parallax en {settings} e inténtalo de nuevo.",
  "backend_push_error_no_gateway":
      "No se encontró ninguna pasarela push de Matrix utilizable para este punto de conexión.",
  "backend_push_error_setup_unconfirmed":
      "{message} No hay ninguna entrega confirmada.",
  "backend_push_error_stopped":
      "Push se detuvo tras un fallo de registro o de notificación. Reintenta la limpieza, comprueba tu configuración y vuelve a activarlo.",
  "backend_push_error_unified_push_start":
      "No se pudo iniciar UnifiedPush. Comprueba tu aplicación distribuidora (por ejemplo, ntfy), su pasarela de Matrix, el permiso de notificaciones y la conexión con el servidor base. No hay ninguna entrega confirmada.",
  "backend_push_issue_app_id":
      "Define un ID de aplicación de pusher de Matrix en DNS inverso que coincida con tu pasarela (máximo 64 caracteres).",
  "backend_push_issue_choose_distributor":
      "Elige un distribuidor de UnifiedPush instalado.",
  "backend_push_issue_firebase_app_id":
      "El ID de aplicación Android de Firebase debe pertenecer al ID de remitente de mensajería indicado. Usa el mismo proyecto de Firebase que tu pasarela.",
  "backend_push_issue_firebase_options":
      "Proporciona tus propias FirebaseOptions: clave de API, ID de aplicación Android, ID de remitente de mensajería e ID de proyecto.",
  "backend_push_issue_gateway_path":
      "La URL de la pasarela debe terminar en /_matrix/push/v1/notify.",
  "backend_push_issue_gateway_url":
      "Define la URL HTTPS de tu propia pasarela push de Matrix (sin credenciales, consulta ni fragmento).",
  "backend_push_notification_body": "Abre Parallax para leer tus mensajes.",
  "backend_push_notification_title": "Mensaje nuevo",
  "backend_push_provider_built_in": "Integrado",
  "backend_push_status_blocked_android":
      "Las notificaciones están bloqueadas. Permítelas en los ajustes de la aplicación en Android y vuelve a activar push.",
  "backend_push_status_blocked_in_app":
      "Las notificaciones están bloqueadas. Permítelas para Parallax en {settings} y vuelve a activarlas.",
  "backend_push_status_configured_off":
      "Configurado, pero desactivado. Revisa el consentimiento para activar push.",
  "backend_push_status_disabled":
      "Push está desactivado. No se permite ningún registro ni navegación nuevos.",
  "backend_push_status_off":
      "Push está desactivado. Usa solo tu propia pasarela y proyecto de Firebase.",
  "backend_push_status_registering_device":
      "Solicitando permiso de notificaciones y registrando tu dispositivo…",
  "backend_push_status_registering_unified_push":
      "Solicitando permiso de notificaciones y registrando con tu distribuidor de UnifiedPush…",
  "backend_push_status_signed_out":
      "Inicia sesión en una cuenta de Matrix antes de activar push.",
  "backend_push_status_turning_on": "Activando notificaciones…",
  "backend_push_status_updating": "Actualizando tu registro push…",
  "backend_room_address_in_use":
      "Esa dirección de sala ya está en uso. Elige otra.",
  "backend_room_creation_encryption_unavailable":
      "El cifrado no está disponible. Configura el cifrado o desactiva expresamente «Sala cifrada» e inténtalo de nuevo.",
  "backend_room_creation_invalid_name":
      "El nombre de la sala debe tener entre 1 y 255 caracteres. Inténtalo de nuevo.",
  "backend_room_creation_rejected":
      "El servidor rechazó esta solicitud de sala. Comprueba tus ajustes o permisos e inténtalo de nuevo.",
  "backend_room_creation_sign_in_first":
      "Inicia sesión y conéctate antes de crear una sala, y luego inténtalo de nuevo.",
  "backend_room_details_unavailable": "Detalles de la sala no disponibles",
  "backend_system_settings_android": "los ajustes de Android",
  "backend_system_settings_browser": "los ajustes de tu navegador",
  "backend_system_settings_ios": "la aplicación Ajustes",
  "backend_system_settings_macos": "Ajustes del Sistema",
  "backend_system_settings_windows": "Configuración de Windows",
  "backend_unable_to_decrypt": "🔒 No se puede descifrar este mensaje",
  "backend_verification_step_failed":
      "No se pudo completar este paso. Inténtalo de nuevo o cancela.",
  "room_media_could_not_load_room_details":
      "No se pudieron cargar los detalles de la sala. Comprueba tu conexión y vuelve a intentarlo.",
  "room_media_invitations_sent":
      "{count, plural, one{{count} invitación enviada.} other{{count} invitaciones enviadas.}}",
  "room_media_could_not_open_sharing": "No se pudo abrir el menú de compartir.",
  "room_media_could_not_update_favourites":
      "No se pudieron actualizar los favoritos. Inténtalo de nuevo.",
  "room_media_failed_unmuting_room":
      "No se pudo reactivar el sonido de esta sala. Inténtalo de nuevo.",
  "room_media_failed_muting_room":
      "No se pudo silenciar esta sala. Inténtalo de nuevo.",
  "room_media_space_settings": "Ajustes del espacio",
  "room_media_room_info": "Información de la sala",
  "room_media_back_to_room": "Volver a la sala",
  "room_media_edit_details": "Editar detalles",
  "room_media_refresh_room_details": "Actualizar detalles de la sala",
  "room_media_room_details_unavailable": "Detalles de la sala no disponibles",
  "room_media_people_count":
      "{count, plural, one{{count} persona} other{{count} personas}}",
  "room_media_badge_space": "Espacio",
  "room_media_encrypted": "Cifrada",
  "room_media_not_encrypted": "Sin cifrar",
  "room_media_public_space": "Espacio público",
  "room_media_public_room": "Sala pública",
  "room_media_unfavourite": "Quitar de favoritos",
  "room_media_favourite": "Favorito",
  "room_media_unmute": "Reactivar sonido",
  "room_media_mute": "Silenciar",
  "room_media_call": "Llamar",
  "room_media_invite": "Invitar",
  "room_media_topic": "Tema",
  "room_media_add_topic": "Añadir tema",
  "room_media_people": "Personas",
  "room_media_requests_to_join": "Solicitudes para unirse",
  "room_media_roles_permissions": "Roles y permisos",
  "room_media_notifications_default": "Predeterminado · {mode}",
  "room_media_notifications_custom": "Personalizado · {mode}",
  "room_media_security_privacy": "Seguridad y privacidad",
  "room_media_message_encryption_enabled": "Cifrado de mensajes activado",
  "room_media_message_encryption_subtitle":
      "Los mensajes están protegidos con candados. Solo tú y los destinatarios tenéis las claves únicas para abrirlos.",
  "room_media_report_room": "Denunciar sala",
  "room_media_leave_space": "Salir del espacio",
  "room_media_leave_conversation": "Salir de la conversación",
  "room_media_leave_room": "Salir de la sala",
  "room_media_account_changed": "La cuenta ha cambiado",
  "room_media_joining_room": "Uniéndote a la sala…",
  "room_media_join_not_confirmed": "Unión no confirmada",
  "room_media_join_account_changed_body":
      "Cierra esta ventana y vuelve a abrir la sala con tu cuenta actual.",
  "room_media_join_waiting_body":
      "Esperando hasta 30 segundos a la entrega y la sincronización de la sala. Puedes dejar de esperar.",
  "room_media_join_unconfirmed_body":
      "Es posible que la solicitud ya haya llegado a tu servidor. Comprueba de nuevo para recuperar la unión existente. Si el servidor la rechaza, puede que necesites una invitación.",
  "room_media_stop_waiting": "Dejar de esperar",
  "room_media_chat_picture_subtitle":
      "Imagen del chat · solo se muestra en este teléfono",
  "room_media_change_picture": "Cambiar imagen",
  "room_media_choose_picture": "Elegir imagen",
  "room_media_remove_picture": "Quitar imagen",
  "room_media_app_logo_ellipsis": "Logotipo de la aplicación…",
  "room_media_app_logo_menu_subtitle":
      "Qué logotipo de aplicación se muestra cuando el chat no tiene imagen",
  "room_media_invalid_picture_file":
      "Ese archivo no es una imagen que la aplicación pueda leer.",
  "room_media_could_not_update_picture":
      "No se pudo actualizar la imagen de este chat.",
  "room_media_logo_automatic": "Automático",
  "room_media_logo_none": "Sin logotipo — mostrar la letra",
  "room_media_app_logo": "Logotipo de la aplicación",
  "room_media_app_logo_picker_subtitle":
      "Se usa cuando este chat no tiene imagen y la opción Logotipos de aplicaciones está activada en Ajustes → Apariencia.",
  "room_media_logo_nothing_detected": "No se ha detectado nada para este chat",
  "room_media_logo_detected": "Detectado: {network}",
  "room_media_sync_issue_network":
      "No se puede conectar con tu servidor base. Comprueba tu conexión y vuelve a intentarlo.",
  "room_media_sync_issue_homeserver":
      "Tu servidor base rechazó la sincronización de las salas. Inténtalo de nuevo.",
  "room_media_sync_issue_processing":
      "No se pudieron procesar las actualizaciones de las salas. Inténtalo de nuevo.",
  "room_media_sync_large_accounts":
      "Las cuentas grandes pueden tardar un poco más en cargar.",
  "room_media_sync_failed": "No se pudieron sincronizar tus salas",
  "room_media_syncing_rooms": "Sincronizando tus salas…",
  "room_media_retry_sync": "Reintentar sincronización",
  "room_media_pause": "Pausar",
  "room_media_play": "Reproducir",
  "room_media_session_ended": "Esta sesión multimedia ha terminado.",
  "room_media_could_not_open": "No se pudo abrir el contenido multimedia.",
  "room_media_open_failed_detail":
      "Es posible que el archivo no esté disponible, sea demasiado grande o no sea compatible con este dispositivo.",
  "room_media_attachment_fallback": "Archivo adjunto",
  "room_media_image_semantic_label": "Imagen: {name}. Pellizca para ampliar.",
  "room_media_close_media": "Cerrar multimedia",
  "room_media_reaction_to_photo_suffix": " a la foto {number}",
  "room_media_could_not_load_receipts":
      "No se pudieron cargar las confirmaciones de lectura.",
  "room_media_read_receipts": "Confirmaciones de lectura",
  "room_media_read_receipts_description":
      "Últimas confirmaciones compartidas para este mensaje. Que falte una confirmación no significa que el mensaje no se haya leído.",
  "room_media_receipts_account_changed":
      "La cuenta ha cambiado. Vuelve a abrir las confirmaciones de lectura.",
  "room_media_receipts_unavailable":
      "Las confirmaciones de lectura no están disponibles para esta cuenta.",
  "room_media_no_read_receipts":
      "No hay confirmaciones de lectura compartidas para este mensaje.",
  "room_media_file_too_large": "Elige un archivo de menos de 100 MB.",
  "room_media_send_file_title": "¿Enviar archivo?",
  "room_media_send_file_action": "Enviar archivo",
  "room_media_file_upload_failed":
      "No se pudo subir el archivo. Es posible que se haya enviado.",
  "room_media_file_saved": "Archivo guardado.",
  "room_media_could_not_save_attachment":
      "No se pudo guardar este archivo adjunto.",
  "room_media_max_photos": "Selecciona 10 fotos como máximo.",
  "room_media_photo_count":
      "{count, plural, one{{count} foto} other{{count} fotos}}",
  "room_media_photos_order_hint":
      "Las fotos se envían en orden. Toca el icono de edición para recortar, girar o dibujar sobre una foto. Si falla una subida, es posible que las fotos anteriores queden en la sala.",
  "room_media_edit_photo_number": "Editar foto {number}",
  "room_media_send_photos": "Enviar fotos",
  "room_media_photo_upload_failed":
      "No se pudieron subir las fotos. Es posible que algunas se hayan enviado.",
  "room_media_attachments_max_size":
      "Los archivos adjuntos deben ocupar 100 MB o menos.",
  "room_media_attachment_empty": "El archivo adjunto seleccionado está vacío.",
  "room_media_no_recording_produced":
      "El micrófono no produjo ninguna grabación.",
  "room_media_voice_preview_size":
      "Las vistas previas de voz deben ocupar entre 1 byte y 100 MB.",
  "room_media_tap_to_open_image": "Toca para abrir la imagen",
  "room_media_image_unavailable": "Imagen no disponible",
  "room_media_loading_image": "Cargando imagen…",
};
