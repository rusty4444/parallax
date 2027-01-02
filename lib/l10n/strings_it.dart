// Italian UI strings for Parallax.
const stringsIt = <String, String>{
  "account": "Account",
  "notifications": "Notifiche",
  "appearance": "Aspetto",
  "chats": "Chat",
  "media": "Media",
  "privacy": "Privacy",
  "security": "Sicurezza",
  "advanced": "Avanzate",
  "about": "Informazioni e aiuto",
  "signOut": "Esci",
  "language": "Lingua",
  "systemDefault": "Predefinito di sistema",
  "search": "Cerca",
  "newChat": "Nuova chat",
  "settings": "Impostazioni",
  "rooms": "Stanze",
  "common_cancel": "Annulla",
  "common_back": "Indietro",
  "common_retry": "Riprova",
  "common_save": "Salva",
  "common_saving": "Salvataggio…",
  "common_close": "Chiudi",
  "common_try_again": "Riprova",
  "common_delete": "Elimina",
  "common_accept": "Accetta",
  "common_decline": "Rifiuta",
  "common_reject": "Respingi",
  "common_done": "Fatto",
  "common_refresh": "Aggiorna",
  "common_share": "Condividi",
  "common_clear": "Cancella",
  "common_copy": "Copia",
  "common_remove": "Rimuovi",
  "common_add": "Aggiungi",
  "common_create": "Crea",
  "common_continue": "Continua",
  "common_ok": "OK",
  "common_got_it": "Ho capito",
  "common_open": "Apri",
  "common_leave": "Abbandona",
  "common_join": "Entra",
  "common_send": "Invia",
  "common_reply": "Rispondi",
  "common_forward": "Inoltra",
  "common_reset": "Reimposta",
  "common_apply": "Applica",
  "common_skip": "Salta",
  "common_no": "No",
  "common_off": "Disattivato",
  "common_loading": "Caricamento…",
  "common_load_more": "Carica altro",
  "common_check_again": "Controlla di nuovo",
  "common_password": "Password",
  "common_message": "Messaggio",
  "common_messages": "Messaggi",
  "common_message_removed": "Messaggio rimosso",
  "common_emoji": "Emoji",
  "common_could_not_save_setting": "Impossibile salvare questa impostazione.",
  "common_something_went_wrong": "Qualcosa è andato storto.",
  "common_dismiss": "Ignora",
  "core_push_unavailable":
      "Le notifiche push non sono disponibili: impossibile svuotare l’archivio locale delle notifiche. Le notifiche push restano disattivate. Riprova per abilitare le impostazioni delle notifiche.",
  "core_startup_storage_error":
      "Impossibile inizializzare l’archivio locale o la crittografia di Matrix. Riprova; se il problema persiste, controlla lo spazio di archiviazione e le autorizzazioni del dispositivo.",
  "core_push_cleanup_failed":
      "Pulizia delle notifiche push non riuscita. Riprova prima di attivarle o di uscire; potresti dover rimuovere il pusher di questo dispositivo dal tuo homeserver.",
  "core_push_room_unavailable":
      "Non sei nella stanza di questa notifica oppure la stanza non è disponibile.",
  "core_push_room_open_failed":
      "Impossibile aprire la stanza della notifica. Riprova.",
  "core_push_room_resolve_failed":
      "Impossibile trovare la stanza della notifica. Aggiorna e riprova.",
  "core_retry_notifications": "Riprova con le notifiche",
  "core_could_not_start": "Impossibile avviare Parallax",
  "login_error_invalid_provider":
      "Inserisci un ID Matrix, il nome di un server o un URL HTTPS.",
  "login_error_discover_failed":
      "Impossibile trovare le opzioni di accesso. Controlla il provider e la connessione.",
  "login_error_browser_failed":
      "L’accesso dal browser non è stato completato. Puoi riprovare.",
  "login_error_provider_mismatch":
      "Questo ID Matrix appartiene a {domain}. Scegli Altro e inserisci quel provider per accedere.",
  "login_error_sign_in_failed":
      "Impossibile accedere. Controlla il server, le credenziali e la connessione.",
  "login_eyebrow": "Messaggistica Matrix, in profondità",
  "login_headline_wide": "Ogni angolazione\ndella conversazione.",
  "login_headline": "Ogni\nangolazione della\nconversazione.",
  "login_tagline":
      "Parallax tiene vicine le tue conversazioni: crittografate, veloci e calorose.",
  "login_panel_heading": "ACCEDI A MATRIX",
  "login_account_provider": "Provider dell’account",
  "login_matrix_org_description":
      "Matrix.org è un grande server gratuito sulla rete pubblica Matrix per comunicazioni sicure e decentralizzate, gestito dalla Matrix.org Foundation.",
  "login_provider_other": "Altro",
  "login_provider_other_description":
      "Usa un altro provider, come il tuo server privato o un account di lavoro.",
  "login_about_to_sign_in": "Stai per accedere a {host}",
  "login_homeserver_label": "Homeserver",
  "login_homeserver_or_id_label": "URL dell’homeserver o ID Matrix",
  "login_homeserver_url_label": "URL dell’homeserver",
  "login_homeserver_helper":
      "Se il tuo account è fornito dalla tua azienda o da una community, inserisci il relativo indirizzo (esempio: nomeazienda.com).",
  "login_validate_provider": "Inserisci un ID Matrix o un homeserver HTTPS",
  "login_validate_https_url": "Inserisci l’URL HTTPS di un homeserver",
  "login_find_options": "Trova le opzioni di accesso",
  "login_continue_sso": "Continua con SSO",
  "login_continue_oidc": "Continua con OpenID Connect",
  "login_no_supported_methods":
      "Il server non offre metodi di accesso supportati.",
  "login_username_label": "ID Matrix o nome utente",
  "login_validate_username": "Inserisci il tuo nome utente",
  "login_hide_password": "Nascondi password",
  "login_show_password": "Mostra password",
  "login_validate_password": "Inserisci la tua password",
  "login_connecting": "Connessione…",
  "login_submit": "Entra in Matrix",
  "login_qr_code": "Accedi con codice QR",
  "login_footer_features":
      "Scegli uno dei metodi di accesso offerti dal tuo provider. Dopo l’accesso dal browser tornerai a questa app.",
  "login_footer_basic": "Il tuo account deve già esistere sull’homeserver.",
  "settings_connected_to_matrix": "CONNESSO A MATRIX",
  "settings_matrix_account": "Account Matrix",
  "settings_security_restore_required":
      "Recupero necessario su questo dispositivo",
  "settings_security_setup_account":
      "Configura la crittografia per questo account",
  "settings_security_finish_identity":
      "Completa la configurazione della tua identità",
  "settings_security_needs_attention": "La crittografia richiede attenzione",
  "settings_security_subtitle": "Chiavi, recupero, verifica",
  "settings_eyebrow": "Rendilo tuo",
  "settings_account_subtitle": "Profilo, dispositivi, eliminazione",
  "settings_notifications_subtitle": "Chat, menzioni e chiamate",
  "settings_appearance_theme_summary": "Tema: {theme}",
  "settings_chats_subtitle": "Annulla invio, reazioni, emoji",
  "settings_media_subtitle": "Miniature e qualità di caricamento",
  "settings_privacy_subtitle": "Blocco schermo, conferme di lettura",
  "settings_advanced_subtitle": "Chiamate, link e configurazione del server",
  "settings_about_subtitle": "Versione, licenze, feedback",
  "settings_version_footer":
      "Parallax {version} · Ogni angolazione della conversazione.",
  "settings_account_manage": "Gestisci account",
  "settings_account_profile_password": "Profilo e password",
  "settings_account_profile_password_sub":
      "Nome visualizzato, avatar e password",
  "settings_account_eyebrow": "Chi sei",
  "settings_account_profile_group": "Profilo",
  "settings_account_devices_group": "Dispositivi",
  "settings_account_devices_sub": "Questa e altre sessioni",
  "settings_account_danger_zone": "Zona pericolosa",
  "settings_account_danger_footer":
      "L’eliminazione dell’account non può essere annullata. Per cambiare account, esci invece dalla schermata principale delle Impostazioni.",
  "settings_account_delete": "Elimina account",
  "settings_account_delete_sub":
      "Disattiva definitivamente il tuo account su questo homeserver",
  "settings_chats_eyebrow": "Dillo a modo tuo",
  "settings_chats_touch_group": "Tocco",
  "settings_media_eyebrow": "Foto, video e file",
  "settings_media_in_chats_group": "Nelle chat",
  "settings_privacy_eyebrow": "Affari tuoi",
  "settings_privacy_this_device_group": "Questo dispositivo",
  "settings_privacy_screen_lock": "Blocco schermo",
  "settings_privacy_pin_biometric": "Sblocco con PIN e biometria",
  "settings_privacy_pin": "PIN",
  "settings_privacy_activity_group": "Attività",
  "settings_privacy_invites_blocking_group": "Inviti e blocchi",
  "settings_privacy_blocked_users": "Utenti bloccati",
  "settings_privacy_blocked_users_sub": "Persone di cui non vedi i messaggi",
  "settings_advanced_eyebrow": "Dietro le quinte",
  "settings_advanced_required_group": "Necessario per le funzioni avanzate",
  "settings_advanced_required_footer":
      "Aggiunte facoltative per il tuo homeserver. Le chat normali non richiedono un server personalizzato.",
  "settings_advanced_server_setup": "Configurazione di server e bridge",
  "settings_advanced_server_setup_sub":
      "Miniature dei video, compatibilità e istruzioni di configurazione",
  "appearance_could_not_save_pref":
      "Impossibile salvare questa preferenza. Riprova.",
  "appearance_double_tap_reaction": "Reazione con doppio tocco",
  "appearance_more_emoji": "Altre emoji…",
  "appearance_single_emoji_required": "Scegli una sola emoji standard.",
  "appearance_font": "Carattere",
  "appearance_text_size": "Dimensione del testo",
  "appearance_percent_semantic": "{percent} per cento",
  "appearance_compact_layout": "Layout compatto",
  "appearance_compact_layout_sub": "Riduce la spaziatura nelle conversazioni.",
  "appearance_sync_all_devices": "Stesse impostazioni su tutti i dispositivi",
  "appearance_sync_all_devices_sub":
      "Usa il tuo account Matrix. Tema, carattere, colori e sfondi delle chat e le tue impostazioni di chat, contenuti multimediali, privacy e notifiche ti seguono su ogni dispositivo. La dimensione del testo, il blocco dell’app e la modalità di ricezione delle notifiche restano specifici di ogni dispositivo. Attivando questa opzione vengono applicate le impostazioni degli altri tuoi dispositivi.",
  "appearance_show_chat_themes": "Mostra i temi delle chat",
  "appearance_show_chat_themes_sub":
      "Colori dei fumetti e sfondi che altri utenti di Parallax impostano per tutti in una chat. La tua scelta per una chat ha sempre la precedenza.",
  "appearance_chat_row_style": "Stile delle righe delle chat",
  "appearance_chat_row_style_sub":
      "Schede, un elenco semplice o righe compatte per vedere più chat.",
  "appearance_row_style_cards": "Schede",
  "appearance_row_style_list": "Elenco",
  "appearance_row_style_compact": "Compatto",
  "appearance_message_preview": "Anteprima del messaggio",
  "appearance_message_preview_sub":
      "Quanto dell’ultimo messaggio mostra ogni chat: niente, una riga o due.",
  "appearance_preview_none": "Nessuna",
  "appearance_preview_small": "Breve",
  "appearance_preview_long": "Lunga",
  "appearance_show_all_home_options":
      "Mostra tutte le opzioni della schermata Home",
  "appearance_show_all_home_options_sub":
      "Mantiene filtri, spazi e cartelle sopra le chat. Se disattivata, li trovi nel menu delle opzioni in alto.",
  "appearance_app_logos": "Loghi delle app invece delle lettere",
  "appearance_app_logos_sub":
      "Le chat senza immagine mostrano l’app da cui provengono: WhatsApp, Messenger, Google Messages, Discord, LinkedIn, Xbox o Matrix. Tieni premuta una chat per impostare un’immagine tua.",
  "appearance_double_tap_reaction_sub":
      "Tocca due volte un messaggio per reagire.",
  "appearance_haptic_feedback": "Feedback aptico",
  "appearance_haptic_feedback_sub":
      "Vibra quando tieni premuto un messaggio, invii, reagisci o scegli un filtro. Segue anche l’impostazione del feedback al tocco del telefono.",
  "appearance_show_media_timeline":
      "Mostra contenuti multimediali nella cronologia",
  "appearance_show_media_timeline_sub":
      "Puoi sempre mostrare i contenuti nascosti toccandoli. Il caricamento dei contenuti multimediali consuma dati.",
  "appearance_media_always_show": "Mostra sempre",
  "appearance_media_private_rooms": "Mostra nelle stanze private",
  "appearance_media_always_hide": "Nascondi sempre",
  "appearance_send_read_receipts": "Invia conferme di lettura",
  "appearance_send_read_receipts_sub":
      "Fai sapere agli altri quando hai letto i messaggi. Se disattivata, le conferme restano visibili solo al tuo account.",
  "appearance_send_typing": "Invia notifiche di digitazione",
  "appearance_send_typing_sub":
      "Fai vedere agli altri quando stai scrivendo. Non vengono mai inviate nelle stanze crittografate.",
  "appearance_hide_invite_avatars":
      "Nascondi gli avatar negli inviti alle stanze",
  "appearance_hide_invite_avatars_sub":
      "Non caricare le immagini delle persone e delle stanze che ti invitano finché non accetti.",
  "appearance_theme_group": "Tema",
  "appearance_match_system": "Come il sistema",
  "appearance_match_system_caption":
      "Parallax o Parallax Day, in base al dispositivo",
  "appearance_eyebrow": "Scegli la tua frequenza",
  "appearance_themes_group": "Temi",
  "appearance_reading_group": "Lettura",
  "appearance_home_screen_group": "Schermata Home",
  "theme_parallax_day_label": "Parallax Day",
  "theme_ultraviolet_label": "Ultravioletto",
  "theme_ember_label": "Crepuscolo",
  "theme_daylight_label": "Alba",
  "theme_parallax_caption": "Inchiostro brace · vermiglio · ambra",
  "theme_parallax_day_caption": "Carta calda · vermiglio · ruggine",
  "theme_ultraviolet_caption": "Viola elettrico · menta",
  "theme_ember_caption": "Inchiostro di mezzanotte · corallo caldo",
  "theme_daylight_caption": "Avorio tenue · cobalto",
  "security_restore_identity_title": "Ripristina identità crittografica",
  "security_restore_identity_desc":
      "Inserisci la tua chiave di recupero o passphrase esistente. Parallax non la salverà. Non condividerla mai.",
  "security_screen_protection_unavailable":
      "La protezione dello schermo non è disponibile.",
  "security_repair_title": "Ripara identità incompleta",
  "security_repair_desc":
      "Inserisci la chiave di recupero o passphrase esistente. La chiave attuale dell’archivio segreto viene mantenuta e mai reimpostata.",
  "security_identity_repaired": "Identità crittografica riparata.",
  "security_repair_failed":
      "Impossibile riparare l’identità. Conserva la tua chiave di recupero esistente; non è stato reimpostato nulla.",
  "security_verify_other_device": "Verifica con un altro dispositivo",
  "security_verify_other_device_sub": "Gli altri tuoi dispositivi connessi",
  "security_retry_loading_devices": "Riprova a caricare i dispositivi",
  "security_loading_other_devices": "Caricamento degli altri tuoi dispositivi…",
  "security_no_other_devices":
      "Nessun altro dispositivo trovato. Accedi prima da un secondo client.",
  "security_device_verified": "{id} · Verificato",
  "security_device_not_verified": "{id} · Non verificato",
  "security_refresh_devices": "Aggiorna dispositivi",
  "security_start_verification_failed":
      "Impossibile avviare la verifica del dispositivo. Riprova.",
  "security_identity_restored":
      "Identità crittografica ripristinata su questo dispositivo.",
  "security_recovery_failed":
      "Recupero non riuscito. Controlla la chiave o la passphrase.",
  "security_restore_history_title": "Ripristinare la cronologia dei messaggi?",
  "security_restore_history_body":
      "Il download delle chiavi crittografiche dal backup può richiedere tempo e consumare dati mobili.",
  "security_restore_action": "Ripristina",
  "security_keys_restored": "Chiavi dei messaggi ripristinate dal backup.",
  "security_keys_restore_failed":
      "Impossibile ripristinare le chiavi dal backup.",
  "security_eyebrow": "Che resti tuo",
  "security_encryption_group": "Crittografia",
  "security_status_unavailable": "Stato non disponibile",
  "security_checking_identity": "Controllo dell’identità crittografica…",
  "security_status_connected": "Identità collegata su questo dispositivo",
  "security_status_create":
      "Configura la crittografia per questo nuovo account",
  "security_status_repair":
      "Completa la configurazione della tua identità esistente",
  "security_status_other_devices": "Ci sono altri dispositivi connessi",
  "security_status_blocked":
      "L’identità esistente richiede un recupero attento",
  "security_key_backup_cross_signing":
      "Backup delle chiavi: {backup} · Firma incrociata: {crossSigning}",
  "security_state_on": "sì",
  "security_state_off": "no",
  "security_detail_create":
      "Crea l’archivio segreto, la firma incrociata e il backup delle chiavi. Prima devi salvare una frase di recupero.",
  "security_detail_repair":
      "Usa la tua credenziale di recupero esistente per completare la configurazione senza cambiare le chiavi.",
  "security_detail_other_devices":
      "Puoi configurare una nuova identità solo se questo è il tuo unico dispositivo connesso. Disconnetti gli altri dispositivi, poi aggiorna.",
  "security_detail_blocked":
      "Le chiavi o il backup esistenti non possono essere riparati qui in sicurezza. Conserva la tua frase di recupero; questa app non li cambierà automaticamente.",
  "security_detail_incomplete": "L’identità crittografica è incompleta.",
  "security_setup_button": "Configura crittografia",
  "security_repairing": "Riparazione…",
  "security_repair_button": "Ripara con la chiave esistente",
  "security_restoring": "Ripristino…",
  "security_enter_recovery_key": "Inserisci chiave di recupero",
  "security_restore_history_button": "Ripristina cronologia dal backup",
  "security_recovery_key_or_passphrase": "Chiave di recupero o passphrase",
  "push_cleanup_failed":
      "Pulizia delle notifiche push non riuscita. Riprova prima di uscire.",
  "push_sign_in_first": "Accedi prima di attivare le notifiche.",
  "push_save_config_first":
      "Salva la configurazione completa del gateway HTTPS e di Firebase e accedi prima di attivare le notifiche push.",
  "push_consent_title": "Attivare le notifiche push con i tuoi servizi?",
  "push_consent_body":
      "Il tuo homeserver Matrix invierà identificatori di eventi e stanze e un token push del dispositivo al gateway che hai configurato. Quel gateway usa il tuo progetto Firebase corrispondente e Google FCM per recapitare le notifiche.\n\nNessun contenuto dei messaggi passa attraverso questi servizi: Parallax recupera e decifra su questo dispositivo ogni messaggio notificato per mostrare mittente, testo e anteprime multimediali (puoi nascondere i contenuti in Impostazioni → Notifiche). Il tuo gateway deve inviare payload di soli dati e restituire l’ID di registrazione. Non usare mai il servizio di un amico senza autorizzazione.\n\nContinua solo se questo gateway e questo progetto Firebase sono tuoi o se hai l’autorizzazione a usarli. Android chiederà anche l’autorizzazione per le notifiche. Il recapito in condizioni reali non è verificato.",
  "push_keep_off": "Lascia disattivate",
  "push_agree_enable": "Accetto: attiva",
  "push_firebase_heading": "Configurazione del tuo gateway e di Firebase",
  "push_firebase_desc":
      "Non sono incluse credenziali di servizio. Usa un gateway che controlli o che hai l’autorizzazione a usare, configurato per lo stesso progetto Firebase. Gli identificatori client qui sotto non sono chiavi dell’account di servizio del gateway. La sola configurazione non attiva mai le notifiche push.",
  "push_gateway_url_label": "URL HTTPS del gateway Matrix",
  "push_matrix_app_id_label": "ID app del pusher Matrix",
  "push_firebase_project_id_label": "ID progetto Firebase",
  "push_firebase_sender_id_label": "ID mittente Firebase Messaging",
  "push_firebase_android_app_id_label": "ID app Android di Firebase",
  "push_firebase_api_key_label": "Chiave API client di Firebase",
  "push_save_config_keep_off": "Salva configurazione (push disattivato)",
  "push_looking_for_distributors": "Ricerca dei distributori UnifiedPush…",
  "push_no_distributor_found":
      "Nessun distributore UnifiedPush trovato. Installane uno, ad esempio ntfy, collegalo al suo server e poi aggiorna.",
  "push_find_distributor": "Trova un distributore",
  "push_built_in_heading": "Integrata in Parallax",
  "push_built_in_desc":
      "Parallax resta connesso al tuo homeserver in background e mostra direttamente i nuovi messaggi, come fa Element ma senza Google, un gateway push o un'altra app. I messaggi vengono scaricati e decifrati su questo dispositivo.",
  "push_get_ntfy_title": "Ricevi le notifiche push con ntfy",
  "push_get_ntfy_sub":
      "Installa ntfy da Google Play e aprilo una volta. Parallax lo userà automaticamente, senza notifica permanente e consumando meno batteria.",
  "push_get_ntfy_button": "Scarica ntfy",
  "push_battery_title": "Attività in background",
  "push_battery_allowed":
      "Consentita. Android non interromperà la connessione per risparmiare batteria.",
  "push_battery_restricted":
      "Android può sospendere Parallax per risparmiare batteria e ritardare le notifiche. Consenti l'attività in background per riceverle in tempo.",
  "push_battery_allow_button": "Consenti",
  "push_up_heading": "Distributore UnifiedPush",
  "push_up_desc":
      "UnifiedPush consegna le notifiche tramite un'app distributore a tua scelta, ad esempio ntfy, invece che con Google. Parallax si registra automaticamente e poi verifica se il suo server offre un gateway Matrix, come fa Element X.",
  "push_up_gateway_label": "URL del gateway Matrix (facoltativo)",
  "push_up_gateway_hint": "Lascia vuoto per usare il gateway del distributore",
  "push_up_save": "Salva impostazioni UnifiedPush",
  "push_screen_title": "Notifiche su questo dispositivo",
  "push_enable_push_notifications": "Attiva notifiche push",
  "push_on_by_default_sub":
      "Attive per impostazione predefinita. Disattivale per non ricevere più notifiche su questo dispositivo.",
  "push_off_by_default_sub":
      "Disattivate per impostazione predefinita. Richiedono servizi configurati da te e il tuo consenso.",
  "push_status_on": "Le notifiche sono attive",
  "push_status_off": "Le notifiche sono disattivate",
  "push_status_registered_unverified": "Registrato — consegna non verificata",
  "push_status_not_active": "Le notifiche push non sono attive",
  "push_how_arrive_heading": "Come arrivano le notifiche",
  "push_non_android_windows":
      "Connessione integrata: Parallax mantiene attiva la propria sincronizzazione Matrix e mostra le notifiche scaricate e decifrate su questo dispositivo. Quando chiudi la finestra, resta attivo nell'area di notifica. La consegna tramite UnifiedPush e Firebase è disponibile solo su Android.",
  "push_non_android_apple":
      "Connessione integrata: Parallax mantiene attiva la propria sincronizzazione Matrix e mostra le notifiche scaricate e decifrate su questo dispositivo. Su iPhone, iPad e Mac funziona mentre Parallax è in esecuzione; iOS non consente la connessione permanente in background usata da Android. Per ora la consegna tramite UnifiedPush e Firebase è disponibile solo su Android.",
  "push_provider_built_in": "Integrata",
  "push_retry_cleanup": "Riprova la pulizia push",
  "push_footer_windows":
      "Parallax mantiene attiva la connessione Matrix mentre l'app è aperta e resta attivo nell'area di notifica quando chiudi la finestra, così le notifiche continuano ad arrivare. Usa Esci dall'icona nell'area di notifica per chiuderlo del tutto. Le notifiche mostrano contenuti scaricati e decifrati su questo dispositivo; puoi nasconderli in Impostazioni → Notifiche.",
  "push_footer_apple":
      "Le notifiche mostrano contenuti scaricati e decifrati su questo dispositivo; puoi nasconderli in Impostazioni → Notifiche. Se Parallax è chiuso, i nuovi messaggi compaiono alla prossima apertura.",
  "push_footer_in_app":
      "Android mostra una piccola notifica “Parallax è connesso” mentre la connessione è attiva; puoi nasconderla nelle impostazioni di notifica di Android senza interromperla. Alcuni produttori di telefoni chiudono comunque le app in background. Le notifiche mostrano contenuti scaricati e decifrati su questo dispositivo; puoi nasconderli in Impostazioni → Notifiche.",
  "push_footer_unified_push":
      "Parallax usa automaticamente UnifiedPush quando è installata un'app distributore come ntfy; altrimenti, o se UnifiedPush non si avvia, usa la connessione integrata. Il tuo homeserver invia solo gli ID di stanze ed eventi tramite il server del distributore e il suo gateway Matrix (o il gateway pubblico del progetto UnifiedPush, se non ne ha uno); Parallax scarica e decifra ogni messaggio su questo dispositivo.",
  "push_footer_firebase":
      "Solo Android. L'autorizzazione non garantisce la consegna. Serve comunque una prova reale con il tuo progetto Firebase, il tuo gateway e il tuo account Matrix. La configurazione resta valida per questa sessione dell'app; dopo un riavvio in primo piano o un cambio di account devi attivare di nuovo le notifiche push. Le notifiche mostrano contenuti scaricati su questo dispositivo, oppure un avviso generico se non possono essere decifrati in tempo; i tocchi su notifiche non più valide vengono ignorati.",
  "crypto_setup_screen_protection_unavailable":
      "La protezione dello schermo non è disponibile. La configurazione non è stata avviata.",
  "crypto_setup_stopped":
      "Configurazione interrotta. Conserva la frase salvata. Torna indietro e aggiorna lo stato dell'identità. Ripara solo se ti viene proposto; altrimenti non reimpostare le chiavi esistenti.",
  "crypto_setup_leave_title": "Uscire dalla configurazione incompleta?",
  "crypto_setup_leave_body":
      "Conserva la frase che hai salvato. Aggiorna le Impostazioni prima di riprovare; un'identità parziale va riparata, non reimpostata.",
  "crypto_setup_stay": "Resta",
  "crypto_setup_title_setup": "Configura la tua identità",
  "crypto_setup_title_save_key": "Salva la chiave di recupero",
  "crypto_setup_phrase_instructions":
      "Prima di continuare, salva questa frase generata fuori da Parallax. Può aiutare a riparare una configurazione parziale e può ripristinare un'identità completa su un altro dispositivo. Alcuni errori non si possono riparare senza un altro client attendibile. Non condividerla mai. Resta disconnesso dagli altri client Matrix durante la configurazione; una configurazione simultanea su un altro dispositivo può creare conflitti.",
  "crypto_setup_saved_phrase_check": "Ho salvato questa frase fuori dall'app",
  "crypto_setup_confirm_phrase_label": "Reinserisci la frase per confermare",
  "crypto_setup_setting_up": "Configurazione in corso…",
  "crypto_setup_create_button": "Crea identità di crittografia",
  "crypto_setup_creating_progress":
      "Creazione di archivio segreto, firma incrociata e backup delle chiavi in corso. Tieni aperta l'app; può volerci un po'.",
  "crypto_setup_ready_message":
      "Archivio segreto, firma incrociata e backup delle chiavi sono collegati.",
  "crypto_setup_unconfirmed_message":
      "L'identità è stata creata, ma non è stato possibile confermare il completamento. Conserva entrambe le credenziali e aggiorna le Impostazioni.",
  "crypto_setup_recovery_key_heading":
      "Chiave di recupero (alternativa alla frase salvata):",
  "crypto_setup_saved_credentials_check":
      "Ho salvato le mie credenziali di recupero",
  "crypto_setup_finish_button": "Completa configurazione",
  "security_overlay_step_failed":
      "Questo passaggio non è riuscito. Riprova o annulla.",
  "security_overlay_verify_identity": "Verifica identità",
  "security_overlay_device_id": "Dispositivo: {id}",
  "security_overlay_stage_accept":
      "Questo dispositivo ha ricevuto una richiesta di verifica. Accettala solo se l'hai avviata su un altro dispositivo o se stai parlando con questa persona in questo momento.",
  "security_overlay_stage_waiting":
      "In attesa dell'altro dispositivo. Tieni aperti entrambi i client. Non confermare finché non puoi confrontare i codici su entrambi gli schermi.",
  "security_overlay_stage_choose":
      "Avvia il confronto di una breve stringa di autenticazione su entrambi i dispositivi.",
  "security_overlay_stage_secret":
      "Sblocca la chiave di recupero o la passphrase esistente per firmare le chiavi verificate. Non viene inviata all'altro dispositivo.",
  "security_overlay_stage_done_skipped":
      "Il confronto è completato, ma la firma è stata saltata. Alcune chiavi potrebbero restare non verificate su altri dispositivi.",
  "security_overlay_stage_done":
      "Verifica completata. Le chiavi dei dispositivi corrispondono.",
  "security_overlay_stage_error":
      "La verifica non è stata completata. Non considerare verificato questo dispositivo.",
  "security_overlay_stage_error_detail":
      "La verifica non è stata completata: {error} Non considerare verificato questo dispositivo.",
  "security_overlay_accept_request": "Accetta richiesta",
  "security_overlay_compare_button": "Confronta emoji o numeri",
  "security_overlay_match": "Corrispondono esattamente",
  "security_overlay_no_match": "Non corrispondono",
  "security_overlay_unlock_sign": "Sblocca e firma",
  "security_overlay_skip_signing": "Continua senza firmare",
  "security_overlay_cancel_verification": "Annulla verifica",
  "security_overlay_compare_instructions":
      "Confrontali su ENTRAMBI i dispositivi, nello stesso ordine. Se anche solo uno è diverso, scegli “Non corrispondono”. Non confermare mai basandoti solo su uno screenshot o un messaggio.",
  "security_overlay_no_code":
      "Nessun codice di confronto disponibile. Annulla e riprova.",
  "security_overlay_show_emoji": "Mostra invece le emoji",
  "security_overlay_show_numbers": "Mostra invece i numeri",
  "security_overlay_unverified_recipients": "Destinatari non verificati",
  "security_overlay_room_id": "Stanza: {roomId}",
  "security_overlay_unverified_body":
      "Questa stanza cifrata include identità che non hai verificato. La crittografia da sola non dimostra chi controlla le loro chiavi. Per verificare prima, scegli Non inviare, verifica un partecipante dalla stanza e poi riprova. Se continui, ti fidi delle chiavi mostrate al primo utilizzo; le chiavi mancanti non possono essere ritenute attendibili e ti verrà chiesto di nuovo.",
  "security_overlay_no_master_key":
      "Nessuna chiave principale di firma incrociata disponibile",
  "security_overlay_do_not_send": "Non inviare",
  "security_overlay_send_without_verification": "Invia senza verifica",
  "directory_search_failed":
      "Impossibile cercare tra le stanze pubbliche di questo server.",
  "directory_load_more_failed": "Impossibile caricare altre stanze.",
  "directory_join_failed": "Impossibile entrare in questa stanza.",
  "directory_explore_rooms": "Esplora stanze",
  "directory_eyebrow": "Elenco delle stanze pubbliche",
  "directory_search_hint": "Cerca stanze pubblicate",
  "directory_privacy_note":
      "Cerca tra le stanze pubbliche del tuo homeserver. Le stanze private e i messaggi cifrati non sono indicizzati qui.",
  "directory_empty": "Nessuna stanza pubblica trovata.",
  "directory_members_count": "{count} membri",
  "directory_join_tooltip": "Entra in {name}",
  "space_browser_load_failed": "Impossibile caricare questo spazio. Riprova.",
  "space_browser_load_more_failed":
      "Impossibile caricare altre stanze. Riprova.",
  "space_browser_already_open":
      "Questo spazio è già aperto nel percorso attuale.",
  "space_browser_join_invite_required":
      "Impossibile entrare in questa stanza. Il tuo server potrebbe richiedere un invito.",
  "space_browser_space_label": "Spazio",
  "space_browser_leave_title": "Uscire da questo spazio?",
  "space_browser_leave_body":
      "Uscirai solo dallo spazio. Le stanze in cui sei entrato tramite lo spazio restano nell'elenco delle chat finché non esci anche da quelle.",
  "space_browser_leave_space": "Esci dallo spazio",
  "space_browser_leave_failed": "Impossibile uscire da questo spazio.",
  "space_browser_title_spaces": "Spazi",
  "space_browser_title_browse": "Sfoglia spazio",
  "space_browser_new_space": "Nuovo spazio",
  "space_browser_manage_rooms": "Gestisci stanze",
  "space_browser_space_settings": "Impostazioni dello spazio",
  "space_browser_account_changed": "Account cambiato. Riapri Spazi.",
  "space_browser_unavailable":
      "Gli spazi non sono disponibili per questo account.",
  "space_browser_empty_admin":
      "Non fai ancora parte di nessuno spazio. Creane uno o entra in uno spazio dall'elenco delle stanze per sfogliarne le stanze.",
  "space_browser_empty":
      "Non fai ancora parte di nessuno spazio. Entra in uno spazio dall'elenco delle stanze per sfogliarne le stanze.",
  "space_browser_empty_rooms": "Nessuna stanza accessibile in questo spazio.",
  "space_browser_joining": "Ingresso in corso…",
  "user_directory_search_failed":
      "Impossibile cercare nell'elenco utenti. Riprova.",
  "user_directory_title": "Trova persone",
  "user_directory_field_label": "Nome o ID utente Matrix",
  "user_directory_account_changed": "Account cambiato. Riapri l'elenco.",
  "user_directory_unavailable":
      "La ricerca utenti non è disponibile per questo account.",
  "user_directory_empty_prompt": "Cerca nell'elenco utenti del tuo server.",
  "user_directory_no_results":
      "Nessuna persona trovata. Prova con un ID utente Matrix completo.",
  "home_app_lock_allow_biometric": "Consenti sblocco biometrico",
  "home_app_lock_biometric_confirm_reason":
      "Conferma i dati biometrici per sbloccare Parallax",
  "home_app_lock_biometric_not_confirmed":
      "Lo sblocco biometrico non è stato confermato.",
  "home_app_lock_biometric_prompt_body":
      "Risparmia tempo e usa lo sblocco biometrico per aprire l'app ogni volta.",
  "home_app_lock_biometric_unlock_reason": "Sblocca Parallax",
  "home_app_lock_change_pin": "Cambia PIN",
  "home_app_lock_choose_pin": "Scegli PIN",
  "home_app_lock_choose_pin_subtitle":
      "Blocca Parallax per proteggere ancora di più le tue chat.",
  "home_app_lock_confirm_pin": "Conferma PIN",
  "home_app_lock_confirm_pin_subtitle": "Inserisci di nuovo lo stesso PIN.",
  "home_app_lock_delete_digit": "Elimina cifra",
  "home_app_lock_device_removing": "Rimozione di questo dispositivo in corso",
  "home_app_lock_digits_entered": "{entered} cifre inserite su {total}",
  "home_app_lock_enter_current_pin": "Inserisci il PIN attuale",
  "home_app_lock_enter_pin": "Inserisci il PIN per sbloccare Parallax",
  "home_app_lock_entry_subtitle": "Il PIN mantiene privato Parallax.",
  "home_app_lock_eyebrow": "Privacy e sicurezza",
  "home_app_lock_footer":
      "{count, plural, one{Parallax si blocca dopo due minuti in background. Dopo {count} PIN errato verrai disconnesso.} other{Parallax si blocca dopo due minuti in background. Dopo {count} PIN errati verrai disconnesso.}}",
  "home_app_lock_forgot_pin": "PIN dimenticato?",
  "home_app_lock_forgot_pin_body":
      "Per continuare dovrai accedere di nuovo e creare un nuovo PIN. Assicurati di avere la chiave di recupero, così potrai poi leggere la cronologia cifrata.",
  "home_app_lock_forgot_pin_title": "Hai dimenticato il PIN?",
  "home_app_lock_load_error":
      "Impossibile leggere le impostazioni del blocco schermo.",
  "home_app_lock_locked_title": "Parallax è bloccato",
  "home_app_lock_pin_forbidden":
      "Per motivi di sicurezza non puoi usare questo PIN. Scegline un altro.",
  "home_app_lock_pin_length":
      "{count, plural, one{Inserisci {count} cifra.} other{Inserisci {count} cifre.}}",
  "home_app_lock_pin_mismatch":
      "I PIN non corrispondono. Inserisci due volte lo stesso PIN.",
  "home_app_lock_pin_save_error": "Impossibile salvare il PIN. Riprova.",
  "home_app_lock_prefer_pin": "Preferisco usare il PIN",
  "home_app_lock_remove_pin": "Rimuovi PIN",
  "home_app_lock_remove_pin_body": "Vuoi davvero rimuovere il PIN?",
  "home_app_lock_remove_pin_title": "Rimuovere il PIN?",
  "home_app_lock_set_up_pin": "Configura PIN",
  "home_app_lock_setup_intro":
      "Blocca Parallax per proteggere ancora di più le tue chat. Scegli qualcosa di facile da ricordare: se dimentichi questo PIN, verrai disconnesso.",
  "home_app_lock_sign_out_error":
      "Impossibile disconnettersi. Controlla la connessione e riprova.",
  "home_app_lock_signing_out": "Disconnessione in corso…",
  "home_app_lock_title": "Blocco schermo",
  "home_app_lock_too_many_attempts":
      "Troppi tentativi errati. Devi accedere di nuovo.",
  "home_app_lock_too_many_attempts_short": "Troppi tentativi errati.",
  "home_app_lock_use_biometric": "Usa la biometria",
  "home_app_lock_wrong_pin_chances":
      "{count, plural, one{PIN errato. Hai ancora {count} tentativo} other{PIN errato. Hai ancora {count} tentativi}}",
  "home_app_lock_wrong_pin_left":
      "{count, plural, one{PIN errato. {count} tentativo rimasto} other{PIN errato. {count} tentativi rimasti}}",
  "home_blocked_empty": "Non hai utenti bloccati",
  "home_blocked_footer":
      "Gli utenti bloccati non possono scriverti e i loro messaggi sono nascosti. Puoi bloccare qualcuno dal suo profilo in una stanza.",
  "home_blocked_title": "Utenti bloccati",
  "home_blocked_unblock": "Sblocca",
  "home_blocked_unblock_body":
      "Potrai vedere di nuovo tutti i messaggi di {userId}.",
  "home_blocked_unblock_error": "Impossibile sbloccare questo utente.",
  "home_blocked_unblock_title": "Sblocca utente",
  "home_blocked_unblocking": "Sblocco in corso…",
  "home_delete_account_bullet_disable":
      "Disattiverà definitivamente il tuo account (non potrai più accedere e il tuo ID non potrà essere riutilizzato).",
  "home_delete_account_bullet_identity":
      "Eliminerà le informazioni del tuo account dal server d’identità.",
  "home_delete_account_bullet_messages":
      "Renderà i tuoi messaggi invisibili ai membri futuri, se scegli di eliminarli. I membri attuali potranno ancora vederli.",
  "home_delete_account_bullet_rooms": "Ti rimuoverà da tutte le stanze.",
  "home_delete_account_confirm_body":
      "Conferma di voler eliminare il tuo account. Questa azione non può essere annullata.",
  "home_delete_account_delegated_footer":
      "Il tuo account è gestito dal tuo provider, quindi devi eliminarlo da lì.",
  "home_delete_account_deleting": "Eliminazione…",
  "home_delete_account_erase_subtitle":
      "Attenzione: gli utenti futuri potrebbero vedere conversazioni incomplete.",
  "home_delete_account_erase_title": "Elimina tutti i miei messaggi",
  "home_delete_account_error":
      "Impossibile eliminare il tuo account. Controlla la password.",
  "home_delete_account_eyebrow": "Zona pericolosa",
  "home_delete_account_intro": "L’eliminazione del tuo account è {emphasis}:",
  "home_delete_account_irreversible_word": "irreversibile",
  "home_delete_account_open_page": "Apri la pagina dell’account",
  "home_delete_account_title": "Elimina account",
  "home_delete_account_unsupported_auth":
      "Il tuo homeserver richiede un passaggio di conferma diverso. Elimina il tuo account dalla pagina dell’account del tuo provider.",
  "home_empty_deselect_filters":
      "Puoi deselezionare i filtri per vedere le altre chat",
  "home_empty_favourites_subtitle":
      "Puoi aggiungere una chat ai preferiti dal menu che si apre tenendola premuta.",
  "home_empty_favourites_title": "Non hai ancora chat preferite",
  "home_empty_invites_title": "Non hai inviti in sospeso",
  "home_empty_low_priority_title": "Non hai ancora chat a bassa priorità",
  "home_empty_people_title": "Non hai ancora messaggi diretti",
  "home_empty_rooms_title": "Non sei ancora in nessuna stanza",
  "home_empty_selection_title": "Non hai chat per questa selezione",
  "home_empty_space_subtitle":
      "Le chat a cui ti unisci in questo spazio appariranno qui.",
  "home_empty_space_title": "Ancora nessuna chat in questo spazio",
  "home_empty_unread_title": "Complimenti! Non hai messaggi da leggere!",
  "home_external_no_email_app":
      "Nessuna app email trovata. Scrivi a {address}.",
  "home_external_open_error": "Impossibile aprire {target}.",
  "home_filter_favourites": "Preferiti",
  "home_filter_invites": "Inviti",
  "home_filter_low_priority": "Bassa priorità",
  "home_filter_people": "Persone",
  "home_filter_unread": "Non letti",
  "home_leave_dm_confirm_body":
      "Vuoi davvero abbandonare questa conversazione? Non è pubblica e non potrai rientrare senza un invito.",
  "home_leave_room_confirm_body":
      "Non vedrai più i nuovi messaggi in questa stanza. Per rientrare potrebbe servirti un altro invito.",
  "home_leave_room_confirm_title": "Abbandonare {name}?",
  "home_notif_account_rules_footer":
      "Queste regole sono salvate nel tuo account, quindi valgono su tutti i tuoi dispositivi.",
  "home_notif_additional_settings": "Impostazioni aggiuntive",
  "home_notif_all_messages": "Tutti i messaggi",
  "home_notif_calls": "Chiamate audio e video",
  "home_notif_delivery_in_app_on":
      "Attive · integrate, senza Google né servizi push",
  "home_notif_delivery_provider_off": "{provider} · disattivato",
  "home_notif_delivery_provider_on": "{provider} · attivo",
  "home_notif_direct_chats": "Chat dirette",
  "home_notif_direct_sheet_title": "Nelle chat dirette, avvisami per",
  "home_notif_enable_device": "Attiva le notifiche su questo dispositivo",
  "home_notif_eyebrow": "Resta al passo",
  "home_notif_group_chats": "Chat di gruppo",
  "home_notif_group_sheet_title": "Nelle chat di gruppo, avvisami per",
  "home_notif_invitations": "Inviti",
  "home_notif_load_error":
      "Impossibile caricare le impostazioni delle notifiche.",
  "home_notif_mentions_and_keywords": "Menzioni e parole chiave",
  "home_notif_mentions_encrypted_hint":
      "Nelle chat crittografate il tuo homeserver non può vedere le menzioni, quindi potresti non ricevere la notifica di alcune.",
  "home_notif_mentions_only": "Solo menzioni e parole chiave",
  "home_notif_mentions_section": "Menzioni",
  "home_notif_mismatch_body":
      "Le chat crittografate e quelle non crittografate usano al momento impostazioni diverse. La modalità che scegli qui sotto si applica a entrambe.",
  "home_notif_mismatch_title": "Configurazione non uniforme",
  "home_notif_notify_me_for": "Avvisami per",
  "home_notif_push_unavailable":
      "La configurazione push non è al momento disponibile",
  "home_notif_room_mentions": "Menzioni di @room",
  "home_notif_update_error":
      "Si è verificato un errore durante l’aggiornamento delle impostazioni delle notifiche.",
  "home_profile_avatar_remove_error": "Impossibile rimuovere il tuo avatar.",
  "home_profile_avatar_too_large": "Scegli un’immagine inferiore a 10 MB.",
  "home_profile_avatar_update_error": "Impossibile aggiornare il tuo avatar.",
  "home_profile_change_password": "Cambia password",
  "home_profile_change_photo": "Cambia foto",
  "home_profile_confirm_new_password": "Conferma nuova password",
  "home_profile_copy_matrix_id": "Copia ID Matrix",
  "home_profile_current_password": "Password attuale",
  "home_profile_delegated_footer":
      "Il tuo account è gestito dal tuo provider. Cambia lì password, email e sessioni.",
  "home_profile_display_name": "Nome visualizzato",
  "home_profile_load_error":
      "Impossibile caricare il tuo profilo. Controlla la connessione.",
  "home_profile_manage_account": "Gestisci account",
  "home_profile_matrix_id": "ID Matrix",
  "home_profile_matrix_id_copied": "ID Matrix copiato",
  "home_profile_name_error": "Impossibile aggiornare il nome visualizzato.",
  "home_profile_new_password": "Nuova password",
  "home_profile_other_sessions_stay": "Le altre tue sessioni restano connesse.",
  "home_profile_password_change_error":
      "Impossibile cambiare la password. Controlla la password attuale.",
  "home_profile_password_changed": "Password cambiata.",
  "home_profile_password_disallowed_footer":
      "Il tuo homeserver non consente di cambiare la password qui.",
  "home_profile_password_too_short": "Usa almeno 8 caratteri.",
  "home_profile_passwords_mismatch": "Le password non corrispondono.",
  "home_profile_photos_error": "Impossibile aprire le tue foto.",
  "home_profile_remove_photo": "Rimuovi foto",
  "home_profile_save_display_name": "Salva nome visualizzato",
  "home_profile_title": "Profilo",
  "home_profile_unavailable": "Profilo non disponibile",
  "home_room_menu_add_favourite": "Aggiungi ai preferiti",
  "home_room_menu_add_to_folder": "Aggiungi a cartella…",
  "home_room_menu_chat_picture": "Immagine della chat…",
  "home_room_menu_copy_link": "Copia link della stanza",
  "home_room_menu_leave_conversation": "Abbandona conversazione",
  "home_room_menu_leave_room": "Abbandona stanza",
  "home_room_menu_lock_chat": "Blocca chat",
  "home_room_menu_mark_low_priority": "Segna come bassa priorità",
  "home_room_menu_mark_read": "Segna come letta",
  "home_room_menu_mark_unread": "Segna come non letta",
  "home_room_menu_mute": "Silenzia notifiche",
  "home_room_menu_pin": "Fissa in alto",
  "home_room_menu_remove_favourite": "Rimuovi dai preferiti",
  "home_room_menu_remove_low_priority": "Rimuovi da bassa priorità",
  "home_room_menu_subtitle": "Azioni della stanza",
  "home_room_menu_unlock_chat": "Sblocca chat",
  "home_room_menu_unmute": "Riattiva notifiche",
  "home_room_menu_unpin": "Non fissare più in alto",
  "home_sessions_confirm_password_body":
      "Inserisci la password dell’account per disconnettere le sessioni.",
  "home_sessions_confirm_password_title": "Conferma la tua identità",
  "home_sessions_current_section": "Sessione attuale",
  "home_sessions_delegated_footer":
      "Le disconnessioni sono gestite dal provider del tuo account; verrà aperta la sua pagina.",
  "home_sessions_last_active_days": "Ultima attività {count} giorni fa",
  "home_sessions_last_active_hours": "Ultima attività {count} h fa",
  "home_sessions_last_active_inactive":
      "Ultima attività oltre 90 giorni fa (inattiva)",
  "home_sessions_last_active_just_now": "Attiva poco fa",
  "home_sessions_last_active_minutes": "Ultima attività {count} min fa",
  "home_sessions_last_activity_unknown": "Ultima attività sconosciuta",
  "home_sessions_load_error": "Impossibile caricare le tue sessioni.",
  "home_sessions_no_others": "Nessun’altra sessione",
  "home_sessions_not_verified": "Non verificata",
  "home_sessions_options_tooltip": "Opzioni della sessione",
  "home_sessions_other_footer": "Disconnetti le sessioni che non riconosci.",
  "home_sessions_other_section": "Altre sessioni",
  "home_sessions_refresh_tooltip": "Aggiorna sessioni",
  "home_sessions_rename": "Rinomina",
  "home_sessions_rename_error": "Impossibile rinominare la sessione.",
  "home_sessions_rename_label": "Nome della sessione",
  "home_sessions_rename_title": "Rinomina sessione",
  "home_sessions_sign_out_all_others": "Disconnetti tutte le altre sessioni",
  "home_sessions_sign_out_error":
      "Impossibile disconnettere. Controlla la password e riprova.",
  "home_sessions_sign_out_one_body":
      "Questa sessione verrà disconnessa e perderà l’accesso ai messaggi crittografati, a meno che le sue chiavi non siano nel backup.",
  "home_sessions_sign_out_one_title": "Disconnettere {name}?",
  "home_sessions_sign_out_others_body":
      "{count, plural, one{{count} altra sessione verrà disconnessa.} other{Tutte le altre {count} sessioni verranno disconnesse.}}",
  "home_sessions_sign_out_others_title": "Disconnettere le altre?",
  "home_sessions_signed_out_one": "Sessione disconnessa.",
  "home_sessions_signed_out_others": "Altre sessioni disconnesse.",
  "home_sessions_title": "Dispositivi",
  "home_sessions_unsupported_auth":
      "Il tuo homeserver richiede un passaggio di accesso diverso. Usa un altro client o la pagina del tuo account.",
  "home_sessions_verified": "Verificata",
  "home_sign_out_anyway": "Esci comunque",
  "home_sign_out_backup_ok_body":
      "Assicurati di avere sempre accesso a un altro dispositivo verificato o alla tua chiave di recupero, per non perdere la cronologia delle chat crittografate.",
  "home_sign_out_checking_backup": "Controllo del backup delle chiavi…",
  "home_sign_out_error": "Impossibile uscire. Riprova.",
  "home_sign_out_no_backup_body":
      "Il backup delle chiavi non è attivo. Se esci, al prossimo accesso ti servirà una chiave di recupero per confermare la tua identità digitale e ripristinare le chat crittografate. Configura prima il recupero in Impostazioni → Sicurezza.",
  "home_sign_out_no_backup_title":
      "Stai per perdere l’accesso alle tue chat crittografate",
  "home_sign_out_title": "Uscire?",
  "home_sign_out_unknown_backup_body":
      "Parallax non è riuscito a controllare il backup delle chiavi. Prima di uscire, assicurati di avere la tua chiave di recupero, altrimenti potresti perdere l’accesso alla cronologia crittografata.",
  "home_spaces_all_chats": "Tutte le chat",
  "home_spaces_new_space": "Nuovo spazio",
  "home_spaces_options_tooltip": "Tieni premuto per le opzioni dello spazio",
  "home_this_device": "Questo dispositivo",
  "home_tile_broadcast_tooltip": "Canale broadcast",
  "home_tile_copy_code_button": "Copia “{code}”",
  "home_tile_copy_code_semantic": "Copia codice {code}",
  "home_tile_failed_send_tooltip": "Messaggio non inviato",
  "home_tile_invite_badge": "INVITO",
  "home_tile_invited_dm": "Ti ha invitato a chattare",
  "home_tile_invited_room": "Ti ha invitato a entrare",
  "home_tile_locked_chat": "Chat bloccata",
  "home_tile_mentioned_tooltip": "Menzione",
  "home_tile_muted_tooltip": "Notifiche silenziate",
  "home_tile_no_messages": "Ancora nessun messaggio",
  "home_time_yesterday": "Ieri",
  "home_unavailable": "Non disponibile",
  "home_weekday_fri": "Ven",
  "home_weekday_mon": "Lun",
  "home_weekday_sat": "Sab",
  "home_weekday_sun": "Dom",
  "home_weekday_thu": "Gio",
  "home_weekday_tue": "Mar",
  "home_weekday_wed": "Mer",
  "home_whats_new_title": "Novità di {version}",
  "inbox_decline_invite_title": "Rifiutare l’invito a {name}?",
  "inbox_decline_invite_body":
      "Potrai entrare solo se riceverai un nuovo invito.",
  "inbox_decline_invite_action": "Rifiuta invito",
  "inbox_decline_invite_failed": "Impossibile rifiutare questo invito.",
  "inbox_app_lock_pin_required":
      "Configura prima un PIN di blocco dell’app in Impostazioni → Sicurezza.",
  "inbox_room_link_copied": "Link della stanza copiato",
  "inbox_copy_link_failed": "Impossibile copiare il link.",
  "inbox_leave_room_failed": "Impossibile abbandonare questa stanza.",
  "inbox_update_favourites_failed": "Impossibile aggiornare i preferiti.",
  "inbox_update_low_priority_failed":
      "Impossibile aggiornare la bassa priorità.",
  "inbox_pin_note_failed":
      "Impossibile modificare il fissaggio di Note personali.",
  "inbox_change_notifications_failed":
      "Impossibile modificare le notifiche di questa stanza.",
  "inbox_update_unread_failed":
      "Impossibile aggiornare lo stato di lettura di questa stanza.",
  "inbox_dismiss_suggestion_failed":
      "Impossibile ignorare questo suggerimento. Riprova.",
  "inbox_explore_space_rooms": "Esplora le stanze di questo spazio",
  "inbox_leave_space_title": "Abbandonare {name}?",
  "inbox_start_chat_failed":
      "Impossibile avviare questa conversazione. Riprova.",
  "inbox_new_conversation": "Nuova conversazione",
  "inbox_matrix_user_id_label": "ID utente Matrix",
  "inbox_start_chat": "Avvia chat",
  "inbox_invalid_user_id":
      "Inserisci un ID utente Matrix completo, come @alex:example.org.",
  "inbox_room_creation_unconfirmed_snack":
      "La creazione della stanza non è stata confermata. Controlla l’elenco delle chat prima di riprovare.",
  "inbox_room_created_sync_wait":
      "Stanza creata. La sincronizzazione non è ancora pronta; ricontrolla la stanza creata.",
  "inbox_copy_code_failed": "Impossibile copiare il codice.",
  "inbox_code_copied": "Codice copiato",
  "inbox_search_local_failed":
      "Impossibile cercare nella cronologia di questo dispositivo.",
  "inbox_search_server_failed":
      "Impossibile cercare i messaggi su questo server.",
  "inbox_load_more_matches_failed": "Impossibile caricare altri risultati.",
  "inbox_jump_to_message_failed":
      "Impossibile passare a quel messaggio. Verrà aperta la stanza.",
  "inbox_no_matches_title": "Ancora nessun risultato",
  "inbox_no_matches_sub": "Prova un’altra ricerca.",
  "inbox_show_all_chats": "Mostra tutte le {count} chat",
  "inbox_message_matches": "Risultati nei messaggi",
  "inbox_search_min_chars":
      "Digita almeno due caratteri per cercare nei messaggi.",
  "inbox_no_matching_messages": "Nessun messaggio corrispondente.",
  "inbox_load_more_messages": "Carica altri messaggi",
  "inbox_opening": "Apertura…",
  "inbox_in_thread": "In un thread",
  "inbox_select_conversation": "Seleziona una conversazione",
  "inbox_select_conversation_sub":
      "Scegli una chat dall’elenco per iniziare a leggere.",
  "inbox_tagline": "IL TUO POSTO PER RESTARE IN CONTATTO",
  "inbox_hide_search": "Nascondi ricerca conversazioni",
  "inbox_search_conversations": "Cerca conversazioni",
  "inbox_create_room": "Crea stanza",
  "inbox_hide_options": "Nascondi opzioni",
  "inbox_show_options": "Mostra opzioni",
  "inbox_rooms_pill": "{count} STANZE",
  "inbox_syncing_pill": "SINCRONIZZAZIONE",
  "inbox_sync_error_pill": "ERRORE DI SINCRONIZZAZIONE",
  "inbox_zero_rooms_pill": "0 STANZE",
  "inbox_folder_empty_title": "Ancora nessuna chat in questa cartella",
  "inbox_folder_empty_sub":
      "Tieni premuta una chat e scegli Aggiungi a cartella…, oppure tieni premuta la scheda della cartella per modificarla.",
  "inbox_room_not_created": "Stanza non creata",
  "inbox_room_creation_not_confirmed": "Creazione della stanza non confermata",
  "inbox_waiting_room_ack": "In attesa di conferma della stanza…",
  "inbox_room_creation_uncertain_body":
      "La richiesta potrebbe aver già creato una stanza. Controlla l’elenco delle chat; non verrà inviata una seconda richiesta. Un’eventuale conferma in ritardo verrà conservata.",
  "inbox_waiting_room_sync": "In attesa della sincronizzazione della stanza…",
  "inbox_room_created": "Stanza creata",
  "inbox_open_created_room": "Apri la stanza creata",
  "inbox_saved_messages": "Messaggi salvati",
  "inbox_search_hint": "Cerca persone, stanze e messaggi",
  "inbox_clear_search": "Cancella ricerca",
  "inbox_clear_filters": "Rimuovi filtri",
  "inbox_expanded_eyebrow": "Il meglio",
  "inbox_showing_narrowing": "Visualizzazione: {filters}",
  "inbox_no_rooms_title": "Nessuna stanza trovata",
  "inbox_no_rooms_sub":
      "Sincronizzato come {account}. Non sono stati trovati inviti né stanze di cui fai parte.",
  "inbox_this_account": "questo account",
  "inbox_refresh_rooms": "Aggiorna stanze",
  "inbox_edit_folder": "Modifica cartella",
  "inbox_room_name_label": "Nome della stanza",
  "inbox_encrypted_room": "Stanza crittografata",
  "inbox_encrypted_room_on_sub":
      "Stanza privata. La crittografia non potrà essere disattivata in seguito.",
  "inbox_encrypted_room_off_sub":
      "Stanza privata senza crittografia end-to-end.",
  "inbox_message_requests_count":
      "{count, plural, one{{count} richiesta di messaggio} other{{count} richieste di messaggi}}",
  "inbox_searching": "Ricerca…",
  "file_preview_opening_preview": "Apertura dell’anteprima…",
  "file_preview_load_failed": "Impossibile caricare questo file.",
  "file_preview_check_connection": "Controlla la connessione e riprova.",
  "file_preview_truncated_note":
      "Questa anteprima mostra solo l’inizio del file. Salvalo o condividilo per vedere il resto.",
  "file_preview_slide_number": "Diapositiva {number}",
  "file_preview_more_rows": "Altre {count} righe",
  "file_preview_showing_rows": "{shown} righe visualizzate su {total}",
  "file_preview_row_count":
      "{count, plural, one{{count} riga} other{{count} righe}}",
  "file_preview_column_count":
      "{count, plural, one{{count} colonna} other{{count} colonne}}",
  "file_preview_start_of_sheet": "inizio del foglio",
  "file_preview_sheet_number": "Foglio {number}",
  "file_preview_cell_ref": "Cella {cell}",
  "file_preview_sheet_empty": "Questo foglio è vuoto.",
  "file_preview_loading_preview": "Caricamento anteprima",
  "file_preview_preview_of": "Anteprima di {name}",
  "file_preview_opening_pdf": "Apertura PDF…",
  "file_preview_pdf_locked_title": "Questo PDF è protetto da password.",
  "file_preview_pdf_locked_detail":
      "Salvalo o condividilo per aprirlo in un'altra app.",
  "file_preview_page_number": "Pagina {page}",
  "file_preview_page_of_total": "Pagina {page} di {total}",
  "file_preview_page_draw_failed":
      "Impossibile visualizzare la pagina {page}. Tocca per riprovare.",
  "media_editor_edit_failed": "Impossibile modificare questa immagine.",
  "media_editor_cancel_tooltip": "Annulla modifica immagine",
  "media_editor_title": "Modifica immagine",
  "media_editor_unsupported_format":
      "Questo formato immagine non può essere modificato.",
  "media_editor_markup_colour_tooltip": "Colore annotazione {colour}",
  "media_editor_crop_tooltip": "Ritaglia immagine",
  "media_editor_draw_tooltip": "Disegna sull'immagine",
  "media_editor_rotate_tooltip": "Ruota immagine",
  "media_editor_undo_tooltip": "Annulla annotazione",
  "media_editor_reset_crop_tooltip": "Ripristina ritaglio",
  "media_editor_crop_hint":
      "Trascina gli angoli del ritaglio o sposta la selezione",
  "media_editor_draw_hint": "Disegna all'interno del ritaglio selezionato",
  "media_preparing_to_share": "Preparazione alla condivisione…",
  "media_share_failed": "Impossibile condividere questo file.",
  "media_delete_file_title": "Eliminare il file?",
  "media_delete_file_body":
      "Questo file verrà rimosso dalla stanza e i membri non potranno più accedervi.",
  "media_delete_failed": "Impossibile eliminare questo file.",
  "media_month_1": "gennaio",
  "media_month_2": "febbraio",
  "media_month_3": "marzo",
  "media_month_4": "aprile",
  "media_month_5": "maggio",
  "media_month_6": "giugno",
  "media_month_7": "luglio",
  "media_month_8": "agosto",
  "media_month_9": "settembre",
  "media_month_10": "ottobre",
  "media_month_11": "novembre",
  "media_month_12": "dicembre",
  "media_am": "AM",
  "media_pm": "PM",
  "media_uploaded_date_format":
      "{day} {month} {year}, {hour}:{minute} {period}",
  "media_gallery_month_year": "{month} {year}",
  "media_file_info": "Informazioni sul file",
  "media_info_name": "Nome",
  "media_info_uploaded_by": "Caricato da",
  "media_info_uploaded_on": "Caricato il",
  "media_info_format": "Formato",
  "media_info_size": "Dimensione",
  "media_info_dimensions": "Risoluzione",
  "media_info_duration": "Durata",
  "media_info_caption": "Didascalia",
  "media_video_play_failed": "Impossibile riprodurre questo video.",
  "media_pause_video": "Metti in pausa il video",
  "media_play_video": "Riproduci video",
  "media_fullscreen_video": "Video a schermo intero",
  "media_pause": "Pausa",
  "media_play": "Riproduci",
  "media_voice_message": "Messaggio vocale",
  "media_voice_message_semantics": "Messaggio vocale, {duration}",
  "media_playback_speed_semantics":
      "Velocità di riproduzione {speed}. Tocca per cambiarla.",
  "media_sticker_semantics": "Sticker: {description}",
  "media_save_file_tooltip": "Salva {name}",
  "media_attachment_fallback": "Allegato",
  "media_file_type_fallback": "FILE",
  "media_and_files": "Contenuti multimediali e file",
  "media_and_files_subtitle": "Immagini, video, file e messaggi vocali",
  "media_save_image": "Salva immagine",
  "media_gallery_tab_files": "File",
  "media_gallery_loading_media": "Caricamento contenuti multimediali…",
  "media_gallery_loading_files": "Caricamento file…",
  "media_gallery_load_failed": "Controlla la connessione a Internet e riprova.",
  "media_gallery_empty_media_title": "Nessun contenuto multimediale caricato",
  "media_gallery_empty_files_title": "Nessun file caricato",
  "media_gallery_empty_media_body":
      "Le immagini e i video caricati in questa stanza appariranno qui.",
  "media_gallery_empty_files_body":
      "I documenti, i file audio e i messaggi vocali caricati in questa stanza appariranno qui.",
  "media_gallery_no_more_media": "Nessun altro contenuto multimediale",
  "media_gallery_no_more_files": "Nessun altro file",
  "media_gallery_video_semantics": "Video: {name}",
  "media_gallery_image_semantics": "Immagine: {name}",
  "media_gallery_more_options_for": "Altre opzioni per {name}",
  "media_settings_uploads": "Caricamenti",
  "media_settings_optimise_images_title":
      "Ottimizza la qualità delle immagini caricate",
  "media_settings_optimise_images_subtitle":
      "Ottimizza automaticamente le immagini per caricarle più velocemente e ridurne le dimensioni.",
  "media_settings_video_quality_title": "Qualità dei video caricati",
  "media_settings_video_quality_subtitle":
      "I video fino a 100 MB e 1080p vengono inviati come registrati. Quelli più grandi vengono compressi a 720p per rientrare nel limite (fino a circa 20 minuti).",
  "media_viewer_close_tooltip": "Chiudi contenuto",
  "media_viewer_sender_position": "{sender} · {current} di {total}",
  "media_viewer_session_ended": "Questa sessione multimediale è terminata.",
  "media_viewer_cannot_preview":
      "Non è possibile vedere l'anteprima di questo file. Salvalo o condividilo per aprirlo in un'altra app.",
  "media_thumbnails_signed_out_error":
      "Al momento non è possibile salvare le miniature. Controlla di aver effettuato l'accesso.",
  "media_thumbnails_stopped_signed_out":
      "Interrotto perché ti sei disconnesso.",
  "media_thumbnails_clear_title": "Cancellare le miniature salvate?",
  "media_thumbnails_clear_body":
      "Le immagini e le anteprime verranno scaricate di nuovo quando apri le chat o alla prossima sincronizzazione delle miniature.",
  "media_thumbnails_clear_failed":
      "Impossibile cancellare le miniature salvate.",
  "media_thumbnails_section": "Miniature offline",
  "media_thumbnails_sync_title": "Sincronizza miniature",
  "media_thumbnails_sync_subtitle":
      "Salva su questo dispositivo le immagini delle chat e dei profili e le anteprime di foto, sticker e video di ogni chat, così appaiono subito, anche offline. Consuma dati; meglio con il Wi-Fi.",
  "media_thumbnails_saved_on_device": "Salvate su questo dispositivo",
  "media_thumbnails_checking": "Controllo in corso…",
  "media_thumbnails_nothing_saved": "Ancora niente di salvato",
  "media_thumbnails_usage":
      "{size} · {count, plural, one{{formattedCount} file} other{{formattedCount} file}}",
  "media_thumbnails_footnote":
      "Anche le immagini che visualizzi vengono salvate automaticamente. Le anteprime delle chat cifrate restano cifrate sul dispositivo e tutto ciò che è salvato viene eliminato quando ti disconnetti.",
  "media_thumbnails_finding_chats": "Ricerca delle tue chat…",
  "media_thumbnails_progress_chats": "{done} di {total} chat · {counts}",
  "media_thumbnails_stop": "Interrompi",
  "media_thumbnails_sync_again": "Sincronizza di nuovo",
  "media_thumbnails_start_sync": "Avvia sincronizzazione",
  "media_thumbnails_count_saved": "{count} salvate",
  "media_thumbnails_count_already_saved": "{count} già salvate",
  "media_thumbnails_count_failed": "{count} non riuscite",
  "media_thumbnails_error_with_counts": "{error} {counts}.",
  "media_thumbnails_stopped_summary":
      "Interrotto dopo {done} di {total} chat: {counts}.",
  "media_thumbnails_done": "Fatto: {counts}.",
  "media_thumbnails_done_with_failures":
      "Fatto: {counts}. Quelle non riuscite verranno ritentate la prossima volta.",
  "media_video_note_record_failed": "Impossibile registrare la videonota.",
  "media_video_note": "Videonota",
  "media_video_compression_failed": "Compressione video non riuscita",
  "media_video_compression_unavailable":
      "La compressione video non è disponibile qui",
  "media_room_limit": "Questa chat accetta allegati fino a {max}.",
  "media_minutes_count":
      "{count, plural, one{{count} minuto} other{{count} minuti}}",
  "media_video_too_large_no_compress":
      "Questo video supera i 100 MB e non può essere compresso qui.",
  "media_video_too_long":
      "Questo video è troppo lungo da inviare. I video possono durare fino a circa {maxLength}.",
  "accounts_add": "Aggiungi account",
  "accounts_count_on_device":
      "{count, plural, one{{count} account su questo dispositivo} other{{count} account su questo dispositivo}}",
  "accounts_new_account": "Nuovo account",
  "accounts_sign_in_another": "Accedi a un altro account Matrix",
  "accounts_switch_or_add": "Cambia o aggiungi account",
  "accounts_title": "Account",
  "app_fonts_desc_atkinson": "Pensato per chi ha problemi di vista",
  "app_fonts_desc_bitter": "Slab serif robusto",
  "app_fonts_desc_caveat": "Scritto a mano",
  "app_fonts_desc_comicneue": "Informale, stile fumetto",
  "app_fonts_desc_figtree": "Pulito e amichevole",
  "app_fonts_desc_jetbrainsmono": "A larghezza fissa, come il codice",
  "app_fonts_desc_josefinsans": "Elegante e vintage",
  "app_fonts_desc_karla": "Grottesco originale",
  "app_fonts_desc_lexend": "Largo e facile da leggere",
  "app_fonts_desc_librebaskerville": "Classico serif da libro",
  "app_fonts_desc_lora": "Serif calligrafico",
  "app_fonts_desc_manrope": "Nitido e aperto",
  "app_fonts_desc_nunito": "Morbido e arrotondato",
  "app_fonts_desc_outfit": "Geometrico e moderno",
  "app_fonts_desc_quicksand": "Leggero e arrotondato",
  "app_fonts_desc_spacegrotesk": "Il carattere di Parallax",
  "app_fonts_desc_system": "Il carattere del tuo dispositivo",
  "app_fonts_subtitle":
      "Usato in ogni schermata di Parallax. I messaggi inviati con un carattere specifico lo mantengono.",
  "app_fonts_system_label": "Sistema",
  "app_fonts_title": "Carattere",
  "auto_self_name": "Io",
  "bug_report_copied": "Segnalazione copiata negli appunti.",
  "bug_report_copy": "Copia segnalazione",
  "bug_report_description_hint":
      "Descrivi il problema e i passaggi per riprodurlo…",
  "bug_report_description_label": "Cosa è andato storto?",
  "bug_report_hide_logs":
      "{count, plural, one{Nascondi {count} riga di log} other{Nascondi {count} righe di log}}",
  "bug_report_include_logs": "Includi log diagnostici",
  "bug_report_include_logs_subtitle":
      "Ripuliti sul tuo dispositivo: token, password e chiavi vengono oscurati.",
  "bug_report_no_logs": "(nessun log ancora acquisito)",
  "bug_report_prepare_error": "Impossibile preparare la segnalazione.",
  "bug_report_preparing": "Preparazione…",
  "bug_report_preview_logs":
      "{count, plural, one{Anteprima di {count} riga di log} other{Anteprima di {count} righe di log}}",
  "bug_report_row_subtitle": "Descrivi un problema e allega i log ripuliti",
  "bug_report_shake_subtitle":
      "Apri la schermata di segnalazione quando scuoti il telefono",
  "bug_report_shake_title": "Scuoti per segnalare un problema",
  "bug_report_share": "Condividi segnalazione",
  "bug_report_share_subject": "Segnalazione di un problema di Parallax",
  "bug_report_title": "Segnala un problema",
  "catch_up_banner":
      "{count, plural, one{Recupera {count} messaggio non letto} other{Recupera {count} messaggi non letti}}",
  "catch_up_empty_highlights":
      "Nessuna menzione, domanda o sondaggio: solo conversazione.",
  "catch_up_media_and_links":
      "{media} contenuti multimediali · {links, plural, one{{links} link} other{{links} link}} condivisi",
  "catch_up_most_active": "Più attivi: {senders}",
  "catch_up_privacy_note":
      "Riepilogo creato sul tuo dispositivo. Non è stato inviato nulla a un server.",
  "catch_up_section_mentions": "Ti hanno menzionato",
  "catch_up_section_polls": "Sondaggi",
  "catch_up_section_questions": "Domande",
  "catch_up_section_threads": "Conversazioni attive",
  "catch_up_sheet_title": "Riepilogo · {room}",
  "catch_up_summary_counts":
      "{messages, plural, one{{messages} messaggio non letto} other{{messages} messaggi non letti}} da {senders, plural, one{{senders} persona} other{{senders} persone}}.",
  "catch_up_thread_replies":
      "{snippet} ({count, plural, one{{count} risposta} other{{count} risposte}})",
  "chat_export_confirm_action": "Esporta",
  "chat_export_confirm_body":
      "Il file esportato è in chiaro e non è più protetto dalla crittografia end-to-end. Chiunque lo ottenga può leggerlo. Continuare?",
  "chat_export_confirm_title": "L'esportazione non è cifrata",
  "chat_export_error": "Impossibile esportare la chat. Riprova.",
  "chat_export_exporting": "Esportazione…",
  "chat_export_format_heading": "Formato",
  "chat_export_format_html": "HTML con stile (.html)",
  "chat_export_format_text": "Solo testo (.txt)",
  "chat_export_format_zip": "ZIP con contenuti multimediali (.zip)",
  "chat_export_format_zip_subtitle": "Include fino a 50 foto, video e file",
  "chat_export_html_meta":
      "Esportato: {time} · {count, plural, one{{count} messaggio} other{{count} messaggi}}",
  "chat_export_html_title": "{room} — esportazione Parallax",
  "chat_export_html_warning":
      "Questa esportazione è in chiaro e non cifrata. Conservala al sicuro.",
  "chat_export_intro": "Esporta {room} in un file da salvare o condividere.",
  "chat_export_last_n": "Ultimi {count}",
  "chat_export_no_messages": "Nessun messaggio da esportare.",
  "chat_export_text_exported": "Esportato: {time}",
  "chat_export_text_header": "Esportazione chat di Parallax",
  "chat_export_text_messages": "Messaggi: {count}",
  "chat_export_text_room": "Stanza: {room}",
  "chat_export_text_warning":
      "NOTA: questa esportazione è in chiaro e non cifrata. Conservala al sicuro.",
  "chat_export_this_room": "questa stanza",
  "chat_export_tile_subtitle": "Salva la conversazione come testo, HTML o ZIP",
  "chat_export_title": "Esporta chat",
  "chat_export_warning":
      "Le esportazioni sono in chiaro e non cifrate. Conserva il file al sicuro: chiunque lo ottenga può leggere la conversazione.",
  "chat_lock_biometric_failed": "Sblocco biometrico non riuscito. Usa il PIN.",
  "chat_lock_biometric_reason": "Sblocca chat",
  "chat_lock_chat_locked": "Chat bloccata",
  "chat_lock_lock_chat": "Blocca chat",
  "chat_lock_locked_row_subtitle": "Anteprima nascosta; sblocca per leggere",
  "chat_lock_locked_subtitle": "Questa chat è bloccata",
  "chat_lock_pin_label": "PIN",
  "chat_lock_setup_first":
      "Configura prima un PIN di blocco dell'app in Impostazioni → Sicurezza.",
  "chat_lock_setup_hint":
      "Per bloccare le chat, configura un PIN di blocco dell'app in Impostazioni → Sicurezza.",
  "chat_lock_unlock": "Sblocca",
  "chat_lock_unlock_biometrics": "Sblocca con la biometria",
  "chat_lock_unlocked_row_subtitle":
      "Richiedi la biometria o il PIN per aprire",
  "chat_lock_unlocking": "Sblocco…",
  "chat_lock_wrong_pin": "PIN errato. Riprova.",
  "gif_animated_emoji": "Emoji animate",
  "gif_catalog_unavailable":
      "Il catalogo GIF non è disponibile in questa build.",
  "gif_clear_search": "Cancella ricerca",
  "gif_footer_hint": "Tocca per inviare · funziona offline",
  "gif_licenses_title": "Licenze delle grafiche GIF",
  "gif_no_matches": "Nessuna reazione corrisponde a “{query}”.",
  "gif_reactions_count":
      "{count, plural, one{{count} reazione} other{{count} reazioni}}",
  "gif_search_hint": "Cerca emoji animate",
  "gif_semantics_label": "GIF: {label}",
  "gif_send_error": "Impossibile inviare questa GIF.",
  "link_preview_close_fullscreen": "Chiudi video a schermo intero",
  "link_preview_encrypted_subtitle":
      "Disattivata per impostazione predefinita. Se la attivi, il tuo homeserver potrà vedere i link nei tuoi messaggi cifrati.",
  "link_preview_encrypted_title": "Anteprima dei link nelle chat cifrate",
  "link_preview_fullscreen_video": "Video a schermo intero",
  "link_preview_pause_video": "Metti in pausa il video",
  "link_preview_play_video": "Riproduci video",
  "link_preview_semantics": "Anteprima link: {title}",
  "link_preview_settings_title": "Anteprime dei link",
  "link_preview_show_subtitle":
      "Mostra titolo e immagine della pagina per i link nei messaggi. L'anteprima viene scaricata dal tuo homeserver, non dal telefono.",
  "link_preview_show_title": "Mostra anteprime dei link",
  "link_preview_video_error":
      "Impossibile riprodurre questo video. Apri invece il link.",
  "theme_custom_automatic": "Automatico",
  "theme_custom_automatic_note":
      "Automatico sceglie il nero o il bianco, in base a quale si legge meglio.",
  "theme_custom_brightness": "Luminosità",
  "theme_custom_bubble_colours_title": "Colori dei fumetti",
  "theme_custom_bubble_heading": "Fumetto",
  "theme_custom_hex_colour": "Colore esadecimale",
  "theme_custom_hex_error": "Usa #RRGGBB",
  "theme_custom_hue": "Tonalità",
  "theme_custom_preview_incoming": "Confermato per sabato?",
  "theme_custom_preview_outgoing": "Sì! Ci vediamo alle 10 👋",
  "theme_custom_preview_time": "9:41",
  "theme_custom_room_sync_note":
      "Per {room}. I colori si sincronizzano su tutti i tuoi dispositivi.",
  "theme_custom_saturation": "Saturazione",
  "theme_custom_save_colours_error": "Impossibile salvare i colori. Riprova.",
  "theme_custom_sender_changed_background":
      "{sender} ha cambiato lo sfondo della chat",
  "theme_custom_sender_changed_colours":
      "{sender} ha cambiato i colori della chat",
  "theme_custom_sender_changed_theme":
      "{sender} ha cambiato il tema della chat",
  "theme_custom_sender_removed_theme": "{sender} ha rimosso il tema della chat",
  "theme_custom_text_heading": "Testo",
  "theme_custom_their_messages": "Messaggi degli altri",
  "theme_custom_theme_colour": "Colore del tema",
  "theme_custom_you_changed_background": "Hai cambiato lo sfondo della chat",
  "theme_custom_you_changed_colours": "Hai cambiato i colori della chat",
  "theme_custom_you_changed_theme": "Hai cambiato il tema della chat",
  "theme_custom_you_removed_theme": "Hai rimosso il tema della chat",
  "theme_custom_your_messages": "I tuoi messaggi",
  "msg_fonts_default": "Predefinito",
  "msg_fonts_title": "Carattere dei messaggi",
  "msg_fonts_description":
      "I tuoi messaggi vengono inviati con questo carattere. Chi usa Parallax lo vede; le altre app mostrano quello predefinito.",
  "msg_history_removed_by": "Rimosso da {remover}",
  "msg_history_removed": "Rimosso",
  "msg_history_deleted_title": "Messaggio eliminato",
  "msg_history_edit_title": "Cronologia delle modifiche",
  "msg_history_empty":
      "Nessuna versione precedente disponibile su questo dispositivo.",
  "msg_history_original": "Originale",
  "msg_history_edited": "Modificato",
  "msg_requests_separate_title": "Richieste di messaggi separate",
  "msg_requests_separate_subtitle":
      "Esamina gli inviti di mittenti sconosciuti in una sezione a parte",
  "msg_requests_accept_error": "Impossibile accettare l’invito.",
  "msg_requests_decline_error": "Impossibile rifiutare l’invito.",
  "msg_requests_title": "Richieste di messaggi",
  "msg_requests_empty_title": "Nessuna richiesta di messaggi",
  "msg_requests_empty_body":
      "Qui appariranno gli inviti di persone con cui non condividi una stanza.",
  "msg_requests_invited_chat": "Ti ha invitato a chattare",
  "msg_requests_invited_join": "Ti ha invitato a entrare",
  "msg_requests_from_sender": "Da {sender}",
  "msg_requests_from_unknown": "Da un mittente sconosciuto",
  "msg_requests_hidden_hint":
      "Avatar e mittente nascosti. Tocca l’avatar per mostrarli.",
  "msg_requests_decline_block": "Rifiuta e blocca",
  "reminders_notification_title": "Promemoria",
  "reminders_notification_default_body": "Hai chiesto un promemoria",
  "reminders_title": "Promemoria",
  "reminders_channel_description": "Promemoria dei messaggi che hai impostato",
  "reminders_action_remind_me": "Ricordamelo…",
  "reminders_pending_summary":
      "{count, plural, =0{Nessun promemoria in attesa} one{{count} in attesa} other{{count} in attesa}}",
  "reminders_sheet_title": "Ricordami questo messaggio",
  "reminders_in_20_min": "Tra 20 minuti",
  "reminders_in_1_hour": "Tra 1 ora",
  "reminders_in_3_hours": "Tra 3 ore",
  "reminders_tomorrow_morning": "Domani mattina",
  "reminders_pick_date_time": "Scegli data e ora…",
  "reminders_set_confirmation": "Promemoria impostato.",
  "reminders_due_now": "In scadenza ora",
  "reminders_in_minutes":
      "{count, plural, one{Tra {count} min} other{Tra {count} min}}",
  "reminders_in_hours":
      "{count, plural, one{Tra {count} h} other{Tra {count} h}}",
  "reminders_empty":
      "Ancora nessun promemoria.\nTieni premuto un messaggio e scegli “Ricordamelo”.",
  "reminders_fallback_title": "Promemoria del messaggio",
  "retention_this_room": "questa stanza",
  "retention_title": "Messaggi effimeri",
  "retention_subtitle_after": "I messaggi scompaiono dopo {duration}",
  "retention_banner_text": "Messaggi effimeri: {duration}",
  "retention_duration_days":
      "{count, plural, one{{count} giorno} other{{count} giorni}}",
  "retention_duration_hours":
      "{count, plural, one{{count} ora} other{{count} ore}}",
  "retention_duration_minutes":
      "{count, plural, one{{count} minuto} other{{count} minuti}}",
  "retention_load_error": "Impossibile leggere l’impostazione attuale.",
  "retention_custom_hours_error": "Inserisci un numero di ore tra 1 e 8760.",
  "retention_save_error":
      "Impossibile salvare. Controlla le tue autorizzazioni e riprova.",
  "retention_room_intro":
      "I messaggi in {room} scompaiono dopo il tempo scelto.",
  "retention_custom": "Personalizzato",
  "retention_hours_label": "Ore",
  "retention_hours_suffix": "ore",
  "retention_disclaimer":
      "La scomparsa dei messaggi non è garantita. Il tuo homeserver elimina gli eventi vecchi e Parallax li nasconde qui, ma altri client, server federati e screenshot possono conservarne delle copie. Non farci affidamento per informazioni riservate.",
  "stories_not_signed_in": "Accesso non effettuato",
  "stories_encryption_required":
      "Configura la crittografia prima di pubblicare una storia.",
  "stories_my_story_room_name": "La mia storia",
  "stories_session_changed": "Sessione cambiata",
  "stories_story_label": "Storia",
  "stories_write_first": "Scrivi prima una storia.",
  "stories_your_story": "La tua storia",
  "stories_pick_photo_error": "Impossibile selezionare quella foto.",
  "stories_empty_post_error": "Scrivi prima una storia o aggiungi una foto.",
  "stories_post_error": "Impossibile pubblicare la tua storia. Riprova.",
  "stories_new_title": "Nuova storia",
  "stories_hint": "Condividi un momento…",
  "stories_remove_photo": "Rimuovi foto",
  "stories_add_photo": "Aggiungi foto",
  "stories_privacy_note":
      "Le storie scompaiono dopo 24 ore. Sono crittografate end-to-end e visibili solo alle persone con cui le condividi.",
  "stories_posting": "Pubblicazione…",
  "stories_post_button": "Pubblica storia",
  "stories_add_story": "Aggiungi storia",
  "stories_title": "Storie",
  "stories_toggle_subtitle":
      "Mostra aggiornamenti di 24 ore con foto e testo in cima all’elenco delle chat",
  "stories_load_error": "Impossibile caricare le storie.",
  "stories_no_active": "Nessuna storia attiva",
  "transcription_unavailable":
      "La trascrizione sul dispositivo non è disponibile qui.",
  "transcription_mic_permission_needed":
      "Il riconoscimento vocale di Android richiede l’accesso al microfono, anche se non viene registrato nulla.",
  "transcription_no_recognizer":
      "Questo dispositivo non dispone di un riconoscimento vocale locale.",
  "transcription_no_speech": "Nessuna voce riconosciuta.",
  "transcription_language_unavailable": "{reason}. Riprova tra poco.",
  "transcription_language_fallback": "Questa lingua non è disponibile",
  "transcription_failed": "Impossibile trascrivere questo messaggio.",
  "transcription_transcribe": "Trascrivi",
  "transcription_working": "Trascrizione…",
  "transcription_semantics_label": "Trascrizione: {text}",
  "translation_unavailable":
      "La traduzione sul dispositivo non è disponibile qui.",
  "translation_detect_failed": "Rilevamento della lingua non riuscito.",
  "translation_no_result": "Nessuna traduzione ricevuta.",
  "translation_failed": "Traduzione non riuscita.",
  "translation_lang_en": "Inglese",
  "translation_lang_es": "Spagnolo",
  "translation_lang_fr": "Francese",
  "translation_lang_de": "Tedesco",
  "translation_lang_pt": "Portoghese",
  "translation_lang_it": "Italiano",
  "translation_lang_nl": "Olandese",
  "translation_lang_ja": "Giapponese",
  "translation_lang_zh": "Cinese",
  "translation_lang_ru": "Russo",
  "translation_lang_ar": "Arabo",
  "translation_lang_hi": "Hindi",
  "translation_translate": "Traduci",
  "translation_consent_title": "Traduzione sul dispositivo",
  "translation_consent_body":
      "La traduzione avviene interamente sul tuo telefono. La prima volta che traduci in una lingua viene scaricato un piccolo modello (~30 MB). I tuoi messaggi non lasciano mai il dispositivo.",
  "translation_failed_retry": "Traduzione non riuscita. Riprova.",
  "translation_into": "In",
  "translation_working": "Traduzione…",
  "user_status_expiry_never": "Non cancellare",
  "user_status_expiry_1_hour": "1 ora",
  "user_status_expiry_4_hours": "4 ore",
  "user_status_expiry_today": "Oggi",
  "user_status_label": "Stato",
  "user_status_set_prompt": "Imposta uno stato o una nota",
  "user_status_title": "Il tuo stato",
  "user_status_hint": "Che succede?",
  "user_status_clear_after": "Cancella dopo",
  "user_status_save": "Salva stato",
  "widgets_host_title": "App e widget",
  "widgets_host_count_summary":
      "{count, plural, =0{Integrazioni e widget personalizzati} one{{count} widget} other{{count} widget}}",
  "widgets_host_this_room": "questa stanza",
  "widgets_host_add_title": "Aggiungi widget",
  "widgets_host_name_label": "Nome",
  "widgets_host_url_label": "URL HTTPS",
  "widgets_host_personal_title": "Solo per me",
  "widgets_host_personal_subtitle":
      "Altrimenti viene aggiunto per tutti nella stanza",
  "widgets_host_invalid_input": "Inserisci un nome e un URL HTTPS valido.",
  "widgets_host_add_error":
      "Impossibile aggiungere il widget. Controlla le tue autorizzazioni.",
  "widgets_host_remove_error": "Impossibile rimuovere il widget.",
  "widgets_host_empty":
      "Ancora nessun widget.\nAggiungi un’integrazione o un widget personalizzato con il pulsante +.",
  "widgets_host_host_personal": "{host} · solo per me",
  "widgets_host_load_error": "Impossibile caricare il widget.",
  "widgets_host_consent_room_title":
      "Consentire a questo widget di leggere le informazioni della stanza?",
  "widgets_host_consent_room_body":
      "Il widget “{name}” vuole interagire con questa stanza. Concedi l’accesso solo ai widget di cui ti fidi.",
  "widgets_host_consent_openid_title":
      "Condividere il token del tuo account con questo widget?",
  "widgets_host_consent_openid_body":
      "Il widget “{name}” richiede un token OpenID che identifica il tuo account. Approva solo i widget attendibili.",
  "widgets_host_deny": "Nega",
  "widgets_host_allow": "Consenti",
  "widgets_host_sandbox_banner":
      "Widget in sandbox: l’accesso è negato finché non lo approvi.",
  "live_loc_am": "AM",
  "live_loc_background_note":
      "Parallax continua a condividere la posizione in background e mostra una notifica finché non interrompi o il tempo non scade.",
  "live_loc_card_live_ends": "Posizione in tempo reale · termina: {time}",
  "live_loc_choose_duration":
      "Scegli per quanto tempo condividere la tua posizione in tempo reale.",
  "live_loc_date_time": "{day}/{month} {time}",
  "live_loc_disclaimer":
      "La cronologia della tua posizione in tempo reale verrà conservata nella stanza e sarà visibile ai membri anche al termine della sessione.",
  "live_loc_duration_15m": "15 minuti",
  "live_loc_duration_1h": "1 ora",
  "live_loc_duration_8h": "8 ore",
  "live_loc_ended": "Posizione in tempo reale terminata",
  "live_loc_ends_at": "Termina: {time}",
  "live_loc_first_and_others":
      "{count, plural, one{{name} e un’altra persona} other{{name} e altre {count} persone}}",
  "live_loc_gps_disabled":
      "Attiva il GPS per usare le funzioni basate sulla posizione.",
  "live_loc_marker_last": "Ultima posizione nota di {name}",
  "live_loc_marker_live": "Posizione in tempo reale di {name}",
  "live_loc_name_you": "{name} (tu)",
  "live_loc_no_maps_app": "Nessuna app è in grado di aprire questa posizione.",
  "live_loc_no_permission":
      "Non hai l’autorizzazione per condividere la tua posizione in tempo reale in questa stanza",
  "live_loc_nobody_sharing": "Nessuno sta condividendo la propria posizione",
  "live_loc_notif_channel": "Condivisione della posizione in tempo reale",
  "live_loc_notif_text": "Apri Parallax per interrompere la condivisione.",
  "live_loc_notif_title":
      "Parallax sta condividendo la tua posizione in tempo reale",
  "live_loc_on_the_map": "Sulla mappa",
  "live_loc_open_in_maps": "Apri in Mappe",
  "live_loc_open_settings": "Apri impostazioni",
  "live_loc_others_sharing":
      "{count, plural, one{Un’altra persona sta condividendo} other{Altre {count} persone stanno condividendo}}",
  "live_loc_people_count":
      "{count, plural, one{1 persona} other{{count} persone}}",
  "live_loc_people_sharing":
      "{count, plural, one{1 persona sta condividendo la posizione in tempo reale} other{{count} persone stanno condividendo la posizione in tempo reale}}",
  "live_loc_permission_denied":
      "Parallax deve accedere alla tua posizione per condividerla in tempo reale. Consenti l’accesso alla posizione quando richiesto, poi riprova.",
  "live_loc_permission_denied_forever":
      "Parallax non è autorizzato ad accedere alla tua posizione. Puoi consentire l’accesso nelle Impostazioni.",
  "live_loc_permission_unavailable":
      "Parallax non è riuscito ad accedere alla tua posizione. Riprova più tardi.",
  "live_loc_pm": "PM",
  "live_loc_send_retrying":
      "Impossibile inviare la tua posizione. Nuovo tentativo…",
  "live_loc_share_action": "Condividi posizione in tempo reale",
  "live_loc_shared_other_device": "Condivisa da un altro dispositivo",
  "live_loc_show_on_map": "Mostra la posizione in tempo reale sulla mappa",
  "live_loc_start_error":
      "Impossibile avviare la condivisione della posizione in tempo reale. Controlla la connessione e riprova.",
  "live_loc_starting": "Avvio della posizione in tempo reale…",
  "live_loc_stop": "Interrompi",
  "live_loc_stop_error":
      "Impossibile interrompere la condivisione della posizione in tempo reale. Controlla la connessione e riprova.",
  "live_loc_stop_sharing": "Interrompi condivisione",
  "live_loc_title": "Posizione in tempo reale",
  "live_loc_tomorrow_time": "domani {time}",
  "live_loc_two_sharers": "{first} e {second}",
  "live_loc_until_time": "Fino a: {time}",
  "live_loc_updated_and_ends": "{updated} · termina: {time}",
  "live_loc_updated_days_ago": "Aggiornata {count} g fa",
  "live_loc_updated_hours_ago": "Aggiornata {count} h fa",
  "live_loc_updated_just_now": "Aggiornata poco fa",
  "live_loc_updated_min_ago": "Aggiornata {count} min fa",
  "live_loc_waiting": "In attesa della posizione in tempo reale…",
  "live_loc_you_are_sharing":
      "Stai condividendo la tua posizione in tempo reale",
  "notifs_audio": "Audio",
  "notifs_call_started": "Chiamata avviata",
  "notifs_channel_calls": "Chiamate",
  "notifs_channel_calls_desc": "Chiamate in arrivo",
  "notifs_channel_messages_desc": "Messaggi e menzioni",
  "notifs_check_battery_error":
      "Impossibile leggere lo stato dell’ottimizzazione della batteria.",
  "notifs_check_battery_exempt":
      "Parallax è escluso dall’ottimizzazione della batteria.",
  "notifs_check_battery_fix": "Escludi",
  "notifs_check_battery_na":
      "Nessuna ottimizzazione della batteria su questa piattaforma.",
  "notifs_check_battery_restricted":
      "Android potrebbe arrestare Parallax in background.",
  "notifs_check_battery_title": "Ottimizzazione della batteria",
  "notifs_check_connection_fix": "Avvia",
  "notifs_check_connection_na": "Non applicabile su questa piattaforma.",
  "notifs_check_connection_running": "La connessione in background è attiva.",
  "notifs_check_connection_stopped":
      "La connessione in background non è attiva.",
  "notifs_check_connection_title": "Connessione in background",
  "notifs_check_permission_allowed": "Le notifiche sono consentite.",
  "notifs_check_permission_blocked": "Le notifiche sono bloccate per Parallax.",
  "notifs_check_permission_error":
      "Impossibile leggere lo stato dell’autorizzazione.",
  "notifs_check_permission_fix": "Consenti",
  "notifs_check_permission_platform":
      "Gestita dalla piattaforma su questo dispositivo.",
  "notifs_check_permission_title": "Autorizzazione per le notifiche",
  "notifs_check_pushers_count":
      "{count, plural, one{1 pusher registrato sul tuo homeserver.} other{{count} pusher registrati sul tuo homeserver.}}",
  "notifs_check_pushers_error":
      "Impossibile contattare l’homeserver per ottenere l’elenco dei pusher.",
  "notifs_check_pushers_none":
      "Nessun pusher registrato: le notifiche arrivano tramite la connessione integrata.",
  "notifs_check_pushers_signed_out": "Accedi per controllare i pusher.",
  "notifs_check_pushers_title": "Pusher dell’homeserver",
  "notifs_conversation": "Conversazione",
  "notifs_copy_code": "Copia codice",
  "notifs_copy_number": "Copia numero",
  "notifs_file": "File",
  "notifs_image": "Immagine",
  "notifs_incoming_call": "Chiamata in arrivo",
  "notifs_invited_chat": "{sender} ti ha invitato a chattare",
  "notifs_invited_room": "{sender} ti ha invitato in {room}",
  "notifs_location": "📍 Posizione",
  "notifs_locked_chat": "Chat bloccata",
  "notifs_mark_as_read": "Segna come letto",
  "notifs_me": "Io",
  "notifs_missed_call": "Chiamata persa",
  "notifs_poll": "Sondaggio",
  "notifs_poll_ended": "Sondaggio terminato",
  "notifs_poll_question": "Sondaggio: {question}",
  "notifs_privacy_note":
      "Le notifiche push contengono solo gli ID di stanze ed eventi. Parallax recupera e decifra ogni messaggio su questo dispositivo prima di mostrarlo. Se nelle impostazioni di sistema scegli di nascondere le notifiche sensibili, Android ne nasconde il contenuto nella schermata di blocco protetta.",
  "notifs_quick_reply": "Risposta rapida",
  "notifs_quick_reply_failed":
      "Impossibile inviare la tua risposta. Apri la stanza per riprovare.",
  "notifs_quick_reply_pending":
      "Risposta non ancora inviata. Apri Parallax per inviarla.",
  "notifs_reacted_with": "Ha reagito con {reaction}",
  "notifs_save_error": "Impossibile salvare le impostazioni delle notifiche.",
  "notifs_show_content_subtitle":
      "Mittente, testo del messaggio e nome della stanza. Se disattivata, le notifiche dicono solo che hai un nuovo messaggio.",
  "notifs_show_content_title": "Mostra il contenuto dei messaggi",
  "notifs_show_media_subtitle":
      "Foto, sticker e miniature dei video, scaricati e decifrati su questo dispositivo.",
  "notifs_show_media_title": "Mostra anteprime multimediali nelle notifiche",
  "notifs_someone": "Qualcuno",
  "notifs_started_live_location":
      "Ha iniziato a condividere la posizione in tempo reale",
  "notifs_sticker": "Sticker",
  "notifs_summary_count":
      "{count, plural, one{1 notifica} other{{count} notifiche}}",
  "notifs_test_body": "Se vedi questo messaggio, le notifiche funzionano.",
  "notifs_test_channel_desc":
      "Notifiche di prova dalla schermata di risoluzione dei problemi",
  "notifs_test_channel_name": "Prova per la risoluzione dei problemi",
  "notifs_test_title": "Notifica di prova di Parallax",
  "notifs_troubleshoot_intro":
      "Controlli in tempo reale su come questo dispositivo riceve le notifiche.",
  "notifs_troubleshoot_rerun": "Ripeti i controlli",
  "notifs_troubleshoot_send_test": "Invia notifica di prova",
  "notifs_troubleshoot_sending": "Invio…",
  "notifs_troubleshoot_subtitle":
      "Controlla autorizzazioni, sincronizzazione in background e pusher",
  "notifs_troubleshoot_title": "Risolvi i problemi delle notifiche",
  "notifs_unavailable_note":
      "Le impostazioni delle notifiche non sono disponibili su questo dispositivo.",
  "notifs_verification_request": "Richiesta di verifica",
  "notifs_video": "Video",
  "notifs_voice_message": "Messaggio vocale",
  "platform_accept_invitation": "Accetta invito",
  "platform_cant_open_link": "Parallax non può aprire quel link.",
  "platform_chat_unavailable": "Quella chat non è più disponibile.",
  "platform_direct_chat": "Chat diretta",
  "platform_encrypted": "Crittografata",
  "platform_files_unreadable": "Impossibile leggere quei file.",
  "platform_invalid_matrix_link":
      "Inserisci un link matrix.to o un link matrix: a una stanza o a una persona.",
  "platform_invite_accept_error": "Impossibile accettare l’invito. Riprova.",
  "platform_join_error":
      "Impossibile entrare in questa stanza. Controlla la connessione e riprova.",
  "platform_join_forbidden":
      "Non puoi entrare in questa stanza. Potrebbe servire un invito.",
  "platform_join_not_found": "Il tuo server non ha trovato questa stanza.",
  "platform_join_room": "Entra nella stanza",
  "platform_join_space": "Entra nello spazio",
  "platform_join_timeout":
      "L'ingresso richiede più tempo del previsto. La stanza apparirà nell'elenco quando il tuo server lo confermerà.",
  "platform_link_label": "Link",
  "platform_link_own_account": "Quel link porta al tuo account.",
  "platform_link_points_to_message":
      "Questo link porta a un messaggio in questa stanza.",
  "platform_links_and_sharing": "Link e condivisione",
  "platform_mark_read_error":
      "Impossibile segnare la conversazione come letta.",
  "platform_marked_as_read": "Segnata come letta.",
  "platform_matrix_user": "Utente Matrix",
  "platform_member_count":
      "{count, plural, one{1 membro} other{{count} membri}}",
  "platform_no_rooms_match": "Nessuna stanza corrisponde a “{query}”.",
  "platform_no_rooms_yet":
      "Ancora nessuna stanza. Prima entra in una stanza o inizia una conversazione.",
  "platform_open_matrix_link": "Apri un link Matrix",
  "platform_open_matrix_link_subtitle":
      "Incolla il link a una stanza, un messaggio o un utente",
  "platform_room_alias_unsupported":
      "Gli indirizzi delle stanze non possono essere aperti in questa sessione.",
  "platform_room_fallback": "Stanza",
  "platform_room_invite_only":
      "Questa stanza è solo su invito, quindi potresti non riuscire a entrare senza.",
  "platform_room_invited": "Hai ricevuto un invito a questa stanza.",
  "platform_room_link": "Link alla stanza",
  "platform_room_not_found":
      "Impossibile trovare {room}. Controlla l'indirizzo o riprova più tardi.",
  "platform_search_rooms": "Cerca stanze",
  "platform_send_another_room": "Oppure invia a un'altra stanza",
  "platform_send_to_room": "Invia a una stanza",
  "platform_send_to_target": "Invia a {room}",
  "platform_share_dropped_size":
      "{count, plural, one{1 elemento escluso: i file non possono superare i 100 MB, fino a {max} alla volta.} other{{count} elementi esclusi: i file non possono superare i 100 MB, fino a {max} alla volta.}}",
  "platform_share_dropped_unreadable":
      "{count, plural, one{Impossibile leggere 1 elemento, che verrà escluso.} other{Impossibile leggere {count} elementi, che verranno esclusi.}}",
  "platform_share_files": "{count, plural, one{1 file} other{{count} file}}",
  "platform_share_partial_error": "Impossibile condividere alcuni elementi.",
  "platform_share_photos": "{count, plural, one{1 foto} other{{count} foto}}",
  "platform_share_room_error": "Impossibile condividere con {room}. Riprova.",
  "platform_share_too_large":
      "Per essere condivisi, i file non possono superare i 100 MB.",
  "platform_share_unreadable": "Impossibile leggere i contenuti condivisi.",
  "platform_share_videos": "{count, plural, one{1 video} other{{count} video}}",
  "platform_sharing_desc_android":
      "Condividi foto, video, file e testo con Parallax da altre app. Il menu di condivisione di Android suggerisce le chat più recenti, a meno che non sia impostato un PIN per il blocco schermo. Qui si aprono anche i link matrix.to e matrix:.",
  "platform_sharing_desc_apple":
      "Su iPhone e iPad, condividi foto, video, file e testo con Parallax dal menu di condivisione. Su Mac, la condivisione tramite trascinamento non è ancora disponibile. I link matrix.to e matrix: si aprono qui su entrambi.",
  "platform_sharing_desc_windows":
      "Condividi foto, video, file e testo con Parallax trascinandoli nella finestra o aprendoli con Parallax. Le chat più recenti appaiono nella jump list della barra delle applicazioni, a meno che non sia impostato un PIN per il blocco schermo. Qui si aprono anche i link matrix.to e matrix:.",
  "platform_space_link": "Link allo spazio",
  "platform_start_dm_error":
      "Impossibile iniziare questa conversazione. Riprova.",
  "platform_up_android_only": "UnifiedPush è disponibile solo su Android.",
  "platform_up_choose_distributor":
      "Scegli quale distributore UnifiedPush usare, poi attiva di nuovo le notifiche push.",
  "platform_up_distributor_removed":
      "Il distributore UnifiedPush scelto non è più installato. Scegline un altro.",
  "platform_up_endpoint_timeout":
      "Il distributore non ha fornito un endpoint push entro 30 secondi. Aprilo, verifica che sia connesso e riprova.",
  "platform_up_fcm_distributor": "Distributore FCM",
  "platform_up_gateway_unreachable":
      "Impossibile raggiungere {host} per verificare il gateway Matrix. Controlla la connessione o inserisci manualmente l'URL di un gateway.",
  "platform_up_invalid_endpoint":
      "Il distributore ha restituito un endpoint non valido.",
  "platform_up_no_distributor":
      "Nessun distributore UnifiedPush installato. Installane uno, ad esempio ntfy, e riprova.",
  "platform_up_no_gateway":
      "Il server del distributore non offre un gateway Matrix. Inserisci l'URL di un gateway Matrix (ad esempio https://matrix.gateway.unifiedpush.org/_matrix/push/v1/notify) e riprova.",
  "platform_up_non_https":
      "Il distributore ha fornito un endpoint non HTTPS. Inserisci manualmente l'URL HTTPS di un gateway Matrix.",
  "platform_up_reg_action_required":
      "Il distributore richiede un tuo intervento (ad esempio l'accesso). Aprilo e riprova.",
  "platform_up_reg_failed":
      "Il distributore non è riuscito a registrare Parallax. Riprova.",
  "platform_up_reg_network":
      "Il distributore non è riuscito a completare la registrazione: non ha una connessione di rete. Riprova quando sei online.",
  "platform_up_reg_vapid":
      "Questo distributore richiede chiavi VAPID, che i gateway Matrix non usano. Scegli un altro distributore.",
  "platform_up_turned_off": "Le notifiche push sono state disattivate.",
  "platform_up_unregistered":
      "Il distributore UnifiedPush ha rimosso la registrazione di Parallax. Attiva di nuovo le notifiche push per registrarti.",
  "platform_window_maximize": "Ingrandisci",
  "platform_window_minimize": "Riduci a icona",
  "platform_window_restore": "Ripristina",
  "scheduled_am": "AM",
  "scheduled_cancel_dialog_body": "Non verrà inviato.",
  "scheduled_cancel_dialog_title": "Annullare questo messaggio programmato?",
  "scheduled_cancel_message": "Annulla messaggio",
  "scheduled_cancelled": "Messaggio programmato annullato.",
  "scheduled_count":
      "{count, plural, one{1 messaggio programmato} other{{count} messaggi programmati}}",
  "scheduled_date_time": "{weekday} {day} {month}, {time}",
  "scheduled_date_year_time": "{weekday} {day} {month} {year}, {time}",
  "scheduled_duration_days":
      "{count, plural, one{1 giorno} other{{count} giorni}}",
  "scheduled_duration_hours": "{count, plural, one{1 ora} other{{count} ore}}",
  "scheduled_duration_minutes":
      "{count, plural, one{1 minuto} other{{count} minuti}}",
  "scheduled_duration_seconds":
      "{count, plural, one{1 secondo} other{{count} secondi}}",
  "scheduled_empty": "Nessun messaggio programmato in questa stanza.",
  "scheduled_encrypted_list_note":
      "I messaggi cifrati sono stati cifrati quando li hai programmati. Chi è entrato dopo non potrà leggerli.",
  "scheduled_encrypted_note":
      "Cifrato ora. Chi entra nella stanza dopo la programmazione non potrà leggerlo.",
  "scheduled_err_cant_reschedule":
      "Questo messaggio non può essere riprogrammato da questo dispositivo.",
  "scheduled_err_empty": "Scrivi prima un messaggio.",
  "scheduled_err_encryption_unavailable":
      "La crittografia non è disponibile al momento, quindi non è stato programmato nulla.",
  "scheduled_err_future": "Scegli un orario futuro.",
  "scheduled_err_generic": "Impossibile programmare questo messaggio. Riprova.",
  "scheduled_err_invalid_response":
      "Il tuo homeserver ha dato una risposta inattesa. Controlla l'elenco dei messaggi programmati prima di riprovare.",
  "scheduled_err_limited":
      "Al momento il tuo homeserver non accetta altri messaggi programmati. Riprova più tardi o annullane uno che non ti serve più.",
  "scheduled_err_max_delay":
      "Il tuo homeserver consente di programmare messaggi solo fino a {duration} in anticipo.",
  "scheduled_err_no_edits": "Le modifiche non possono essere programmate.",
  "scheduled_err_not_found":
      "Questo messaggio è già stato inviato o annullato.",
  "scheduled_err_not_in_room": "Non fai più parte di questa stanza.",
  "scheduled_err_probe_failed":
      "Impossibile verificare se il tuo homeserver supporta i messaggi programmati.",
  "scheduled_err_reply_unavailable":
      "Il messaggio a cui stai rispondendo non è più disponibile.",
  "scheduled_err_reschedule_both":
      "L'originale è già stato inviato e la nuova copia è ancora programmata. Annullala dall'elenco.",
  "scheduled_err_reschedule_original_remaining":
      "Riprogrammato, ma l'originale è ancora programmato. Annullalo dall'elenco.",
  "scheduled_err_sent_immediately":
      "Il tuo homeserver ha inviato subito questo messaggio invece di programmarlo.",
  "scheduled_err_too_far":
      "È troppo in anticipo rispetto a quanto consente il tuo homeserver. Scegli un orario precedente.",
  "scheduled_err_unsupported":
      "Il tuo homeserver non supporta i messaggi programmati.",
  "scheduled_err_within_year": "Scegli un orario entro il prossimo anno.",
  "scheduled_keep": "Mantieni",
  "scheduled_message_fallback": "Messaggio programmato",
  "scheduled_month_apr": "apr",
  "scheduled_month_aug": "ago",
  "scheduled_month_dec": "dic",
  "scheduled_month_feb": "feb",
  "scheduled_month_jan": "gen",
  "scheduled_month_jul": "lug",
  "scheduled_month_jun": "giu",
  "scheduled_month_mar": "mar",
  "scheduled_month_may": "mag",
  "scheduled_month_nov": "nov",
  "scheduled_month_oct": "ott",
  "scheduled_month_sep": "set",
  "scheduled_next": "Prossimo: {time}",
  "scheduled_pick_date_time": "Scegli data e ora…",
  "scheduled_pm": "PM",
  "scheduled_preset_30m": "Tra 30 minuti",
  "scheduled_preset_monday": "Lunedì, ore 9",
  "scheduled_preset_tomorrow": "Domani, ore 9",
  "scheduled_preset_tonight": "Stasera, ore 18",
  "scheduled_preset_too_far": "Oltre il limite consentito dal tuo homeserver",
  "scheduled_preview_unavailable":
      "L'anteprima del messaggio non è disponibile su questo dispositivo.",
  "scheduled_refresh_failed":
      "Impossibile aggiornare dal tuo homeserver. Vengono mostrati i dati salvati su questo dispositivo.",
  "scheduled_reschedule": "Riprogramma",
  "scheduled_rescheduled_for": "Riprogrammato per {time}.",
  "scheduled_scheduled_for": "Programmato per {time}.",
  "scheduled_send_at": "Invia alle",
  "scheduled_send_later": "Invia più tardi",
  "scheduled_send_later_ellipsis": "Invia più tardi…",
  "scheduled_send_now": "Invia ora",
  "scheduled_send_on": "Invia il",
  "scheduled_sending_eyebrow": "Invio",
  "scheduled_sent": "Messaggio inviato.",
  "scheduled_title": "Messaggi programmati",
  "scheduled_today_time": "Oggi, {time}",
  "scheduled_tomorrow_time": "Domani, {time}",
  "scheduled_unconfirmed": "Non ancora confermato dal tuo homeserver.",
  "scheduled_undo_seconds_short": "{seconds} s",
  "scheduled_undo_send_off_desc": "I messaggi vengono inviati subito.",
  "scheduled_undo_send_on_desc":
      "{seconds, plural, one{I messaggi attendono 1 secondo prima dell'invio, così puoi annullarli. Se esci dall'app, vengono inviati subito.} other{I messaggi attendono {seconds} secondi prima dell'invio, così puoi annullarli. Se esci dall'app, vengono inviati subito.}}",
  "scheduled_undo_send_title": "Annulla invio",
  "scheduled_weekday_fri": "ven",
  "scheduled_weekday_mon": "lun",
  "scheduled_weekday_sat": "sab",
  "scheduled_weekday_sun": "dom",
  "scheduled_weekday_thu": "gio",
  "scheduled_weekday_tue": "mar",
  "scheduled_weekday_wed": "mer",
  "threads_account_changed": "Account cambiato. Riapri questa stanza.",
  "threads_browse_subtitle": "Sfoglia tutte le conversazioni di questa stanza",
  "threads_empty_all":
      "Ancora nessuna conversazione in questa stanza. Iniziane una da qualsiasi messaggio.",
  "threads_empty_mine":
      "Non hai ancora partecipato a nessuna conversazione in questa stanza.",
  "threads_filter_all": "Tutte le conversazioni",
  "threads_filter_mine": "Le mie conversazioni",
  "threads_in_room_semantics": "Conversazioni in {room}",
  "threads_jump_to_latest": "Vai ai più recenti",
  "threads_jump_to_latest_error": "Impossibile caricare gli ultimi messaggi.",
  "threads_jumped_to_message": "Sei passato a questo messaggio",
  "threads_load_error": "Impossibile caricare le conversazioni. Riprova.",
  "threads_load_more": "Carica altre conversazioni",
  "threads_load_more_error": "Impossibile caricare altre conversazioni.",
  "threads_open_semantics": "Apri conversazione, {count}",
  "threads_preview_audio": "Audio",
  "threads_preview_file": "File",
  "threads_preview_image": "Immagine",
  "threads_preview_location": "Posizione",
  "threads_preview_poll": "Sondaggio",
  "threads_preview_sticker": "Sticker",
  "threads_preview_video": "Video",
  "threads_preview_voice": "Messaggio vocale",
  "threads_reply_count":
      "{count, plural, one{1 risposta} other{{count} risposte}}",
  "threads_search_clear_body":
      "I messaggi già indicizzati su questo dispositivo vengono eliminati. I nuovi messaggi verranno indicizzati di nuovo finché la ricerca sul dispositivo è attiva.",
  "threads_search_clear_button": "Cancella indice di ricerca",
  "threads_search_clear_error": "Impossibile cancellare l'indice di ricerca.",
  "threads_search_clear_title":
      "Cancellare l'indice di ricerca del dispositivo?",
  "threads_search_eyebrow": "Ricerca messaggi",
  "threads_search_off_body":
      "Verrà eliminato l'indice di ricerca salvato su questo dispositivo. I messaggi cifrati non appariranno più nella ricerca.",
  "threads_search_off_title": "Disattivare la ricerca sul dispositivo?",
  "threads_search_privacy_note":
      "I messaggi cifrati non possono essere cercati sul server, quindi Parallax conserva un indice di ricerca dei messaggi decifrati da questo dispositivo. L'indice non lascia mai il dispositivo. Come l'archivio dei messaggi di Parallax, è conservato non cifrato nella memoria privata dell'app e viene eliminato quando ti disconnetti o disattivi questa opzione. Vengono indicizzati solo i messaggi ricevuti mentre è attiva.",
  "threads_search_toggle_error":
      "Impossibile modificare la ricerca sul dispositivo.",
  "threads_search_toggle_subtitle":
      "Includi le stanze cifrate nella ricerca dei messaggi",
  "threads_search_toggle_title": "Cerca nella cronologia di questo dispositivo",
  "threads_search_turn_off": "Disattiva",
  "threads_title": "Conversazioni",
  "threads_unable_to_decrypt": "🔒 Impossibile decifrare questo messaggio",
  "threads_unavailable":
      "Le conversazioni non sono disponibili per questo account.",
  "threads_unread_replies": "Risposte non lette",
  "threads_unsupported":
      "Questo homeserver non fornisce un elenco delle conversazioni. Apri una conversazione dal suo messaggio nella stanza.",
  "threads_weekday_fri": "ven",
  "threads_weekday_mon": "lun",
  "threads_weekday_sat": "sab",
  "threads_weekday_sun": "dom",
  "threads_weekday_thu": "gio",
  "threads_weekday_tue": "mar",
  "threads_weekday_wed": "mer",
  "threads_yesterday": "Ieri",
  "composer_chat_effects": "Effetti chat",
  "composer_create_link": "Crea un link",
  "composer_edit_link": "Modifica link",
  "composer_effect_confetti_desc": "Invia il messaggio con i coriandoli",
  "composer_effect_fireworks_desc":
      "Invia il messaggio con i fuochi d'artificio",
  "composer_effect_hearts_desc": "Invia il messaggio con i cuori",
  "composer_effect_rainfall_desc": "Invia il messaggio con la pioggia",
  "composer_effect_snowfall_desc": "Invia il messaggio con la neve",
  "composer_effect_space_invaders_desc":
      "Invia il messaggio con un effetto a tema spaziale",
  "composer_format_bold": "Applica grassetto",
  "composer_format_bullet_list": "Attiva/disattiva elenco puntato",
  "composer_format_code_block": "Attiva/disattiva blocco di codice",
  "composer_format_indent": "Aumenta rientro",
  "composer_format_inline_code": "Applica formato codice in linea",
  "composer_format_italic": "Applica corsivo",
  "composer_format_link": "Imposta link",
  "composer_format_numbered_list": "Attiva/disattiva elenco numerato",
  "composer_format_quote": "Attiva/disattiva citazione",
  "composer_format_strikethrough": "Applica barrato",
  "composer_format_underline": "Applica sottolineato",
  "composer_format_unindent": "Riduci rientro",
  "composer_link_invalid":
      "Inserisci un link valido che inizi con https://, http:// o mailto:.",
  "composer_link_text_label": "Testo",
  "composer_link_url_label": "Link",
  "composer_remove_link": "Rimuovi link",
  "composer_show_chat_effects": "Mostra effetti chat",
  "composer_show_chat_effects_subtitle":
      "Riproduci animazioni come i coriandoli quando arriva un messaggio come /confetti o 🎉. Disattivati se sul dispositivo è attiva la riduzione del movimento.",
  "composer_slash_arg_message": "<messaggio>",
  "composer_slash_me_desc": "Mostra un'azione",
  "composer_slash_plain_desc":
      "Invia un messaggio come testo semplice, senza interpretarlo come markdown",
  "composer_slash_prepend_emoticon_desc":
      "Antepone {emoticon} a un messaggio di testo semplice",
  "composer_slash_spoiler_desc": "Invia il messaggio come spoiler",
  "composer_slash_unrecognised":
      "Comando non riconosciuto: /{command}. Inizia il messaggio con // per farlo cominciare con una barra.",
  "composer_slash_usage": "Uso: /{command} {args}",
  "reactions_account_changed_reopen_message":
      "Account cambiato. Riapri questo messaggio.",
  "reactions_account_changed_reopen_room":
      "Account cambiato. Riapri questa stanza.",
  "reactions_add_reaction": "Aggiungi una reazione",
  "reactions_block_user": "Blocca utente",
  "reactions_block_user_subtitle":
      "Nascondi i futuri messaggi di questa persona. Quelli già presenti su questo dispositivo potrebbero restare visibili finché la stanza non viene ricaricata.",
  "reactions_choose_rooms": "Scegli stanze",
  "reactions_could_not_load_message_retry":
      "Impossibile caricare questo messaggio. Tocca per riprovare.",
  "reactions_could_not_pin": "Impossibile fissare questo messaggio.",
  "reactions_could_not_remove_message":
      "Impossibile rimuovere questo messaggio.",
  "reactions_could_not_unpin": "Impossibile non fissare più questo messaggio.",
  "reactions_encrypted": "Cifrata",
  "reactions_enter_reason": "Inserisci un motivo…",
  "reactions_forward_account_changed":
      "Account cambiato. Inoltra di nuovo dal messaggio.",
  "reactions_forward_all_rooms": "Tutte le stanze",
  "reactions_forward_failed": "Impossibile inoltrare a {rooms}. Riprova.",
  "reactions_forward_max_rooms":
      "Puoi inoltrare a un massimo di {max} stanze alla volta.",
  "reactions_forward_more_count": "+{count} altre",
  "reactions_forward_no_matches": "Nessuna stanza corrisponde alla ricerca.",
  "reactions_forward_no_rooms": "Ancora nessuna stanza in cui puoi scrivere.",
  "reactions_forward_partial_failed":
      "{sentCount, plural, one{Impossibile inoltrare a {rooms}. Inviato a {sentCount} altra stanza. Riprova.} other{Impossibile inoltrare a {rooms}. Inviato ad altre {sentCount} stanze. Riprova.}}",
  "reactions_forward_suggestions": "Suggerimenti",
  "reactions_forward_title":
      "{count, plural, one{Inoltra messaggio} other{Inoltra {count} messaggi}}",
  "reactions_forward_to_rooms":
      "{count, plural, one{Inoltra a {count} stanza} other{Inoltra a {count} stanze}}",
  "reactions_forwarded": "Inoltrato",
  "reactions_forwarded_count":
      "{count, plural, one{{count} messaggio inoltrato} other{{count} messaggi inoltrati}}",
  "reactions_forwarding": "Inoltro…",
  "reactions_load_failed":
      "Impossibile caricare chi ha reagito. I conteggi qui sopra provengono da questo dispositivo.",
  "reactions_loading_message": "Caricamento del messaggio…",
  "reactions_message_from": "Messaggio di {sender}",
  "reactions_message_not_available": "Messaggio non disponibile",
  "reactions_no_details": "Ancora nessun dettaglio per questa reazione.",
  "reactions_not_encrypted": "Non crittografato",
  "reactions_pin": "Fissa",
  "reactions_pinned_empty_subtitle":
      "Tieni premuto un messaggio e scegli “Fissa” per aggiungerlo qui.",
  "reactions_pinned_empty_title":
      "Fissa i messaggi importanti per trovarli facilmente",
  "reactions_pinned_message": "Messaggio fissato",
  "reactions_pinned_message_of": "Messaggio fissato · {current} di {total}",
  "reactions_pinned_messages": "Messaggi fissati",
  "reactions_pinned_messages_title":
      "{count, plural, =0{Messaggi fissati} one{{count} messaggio fissato} other{{count} messaggi fissati}}",
  "reactions_pinned_options": "Opzioni dei messaggi fissati",
  "reactions_preview_audio": "Audio",
  "reactions_preview_file": "File",
  "reactions_preview_image": "Immagine",
  "reactions_preview_location": "Posizione",
  "reactions_preview_poll": "Sondaggio",
  "reactions_preview_sticker": "Sticker",
  "reactions_preview_undecryptable": "Impossibile decifrare questo messaggio",
  "reactions_preview_video": "Video",
  "reactions_preview_voice": "Messaggio vocale",
  "reactions_quick_mode_manual": "Manuale",
  "reactions_quick_mode_manual_desc": "Un elenco che scegli tu.",
  "reactions_quick_mode_most_used": "Più usate",
  "reactions_quick_mode_most_used_desc":
      "Le reazioni che usi di più, da sinistra a destra.",
  "reactions_quick_mode_recent": "Recenti",
  "reactions_quick_mode_recent_desc": "Prima le reazioni usate più di recente.",
  "reactions_quick_reactions": "Reazioni rapide",
  "reactions_quick_reactions_footer":
      "La riga di emoji mostrata quando tieni premuto un messaggio.",
  "reactions_reason_optional": "Motivo (facoltativo)",
  "reactions_remove_message_body":
      "Il messaggio verrà rimosso per tutti nella stanza.",
  "reactions_remove_message_title": "Rimuovere il messaggio?",
  "reactions_report_content": "Segnala contenuto",
  "reactions_report_helper":
      "Questo messaggio verrà segnalato al provider del tuo account. Il provider non potrà leggere i messaggi crittografati.",
  "reactions_report_reason_hint":
      "Motivo della segnalazione di questo contenuto",
  "reactions_report_send_failed":
      "Impossibile inviare questa segnalazione. Riprova.",
  "reactions_report_submitted": "Segnalazione inviata",
  "reactions_report_submitted_block_failed":
      "Segnalazione inviata, ma non è stato possibile bloccare questo utente.",
  "reactions_report_submitted_blocked":
      "Segnalazione inviata. Utente bloccato.",
  "reactions_search_emoji": "Cerca emoji",
  "reactions_search_rooms": "Cerca stanze",
  "reactions_select_messages": "Seleziona messaggi",
  "reactions_selected_of_max": "{selected} selezionati su un massimo di {max}",
  "reactions_send_report": "Invia segnalazione",
  "reactions_sender_you": "{name} (tu)",
  "reactions_sending": "Invio…",
  "reactions_title": "Reazioni",
  "reactions_unable_to_decrypt_lock":
      "🔒 Impossibile decifrare questo messaggio",
  "reactions_unpin": "Non fissare più",
  "reactions_view_all": "Mostra tutti",
  "rich_timeline_call": "Chiamata",
  "rich_timeline_check_link_body":
      "Il link {text} ti porta su un altro sito: {target}\n\nVuoi davvero continuare?",
  "rich_timeline_check_link_title": "Controlla bene questo link",
  "rich_timeline_copy_kind_code": "Codice",
  "rich_timeline_copy_kind_ip": "Indirizzo IP",
  "rich_timeline_copy_kind_phone": "Numero di telefono",
  "rich_timeline_copy_link": "Copia link al messaggio",
  "rich_timeline_copy_text": "Copia testo",
  "rich_timeline_could_not_open_link": "Impossibile aprire questo link.",
  "rich_timeline_could_not_start_call": "Impossibile avviare la chiamata.",
  "rich_timeline_date_day_month": "{day} {month}",
  "rich_timeline_date_day_month_year": "{day} {month} {year}",
  "rich_timeline_date_weekday_day_month": "{weekday} {day} {month}",
  "rich_timeline_decrypted_source_note":
      "È mostrato il contenuto decifrato, con le modifiche applicate.",
  "rich_timeline_details_summary": "Dettagli",
  "rich_timeline_jump_to_latest": "Vai ai messaggi più recenti",
  "rich_timeline_link_copied": "Link copiato",
  "rich_timeline_mention_everyone": "Tutti",
  "rich_timeline_message_copied": "Messaggio copiato",
  "rich_timeline_month_apr": "aprile",
  "rich_timeline_month_aug": "agosto",
  "rich_timeline_month_dec": "dicembre",
  "rich_timeline_month_feb": "febbraio",
  "rich_timeline_month_jan": "gennaio",
  "rich_timeline_month_jul": "luglio",
  "rich_timeline_month_jun": "giugno",
  "rich_timeline_month_mar": "marzo",
  "rich_timeline_month_may": "maggio",
  "rich_timeline_month_nov": "novembre",
  "rich_timeline_month_oct": "ottobre",
  "rich_timeline_month_sep": "settembre",
  "rich_timeline_read_by_many":
      "{others, plural, one{Letto da {first}, {second} e {others} altra persona} other{Letto da {first}, {second} e altre {others} persone}}",
  "rich_timeline_read_by_one": "Letto da {name}",
  "rich_timeline_read_by_two": "Letto da {first} e {second}",
  "rich_timeline_removed_messages":
      "{count, plural, one{{count} messaggio rimosso} other{{count} messaggi rimossi}}",
  "rich_timeline_role_admin": "amministratore",
  "rich_timeline_role_member": "membro",
  "rich_timeline_role_moderator": "moderatore",
  "rich_timeline_room_changes":
      "{count, plural, one{{count} modifica alla stanza} other{{count} modifiche alla stanza}}",
  "rich_timeline_room_pill_fallback": "Stanza",
  "rich_timeline_sent": "Inviato",
  "rich_timeline_show_read_receipts": "Mostra tutte le conferme di lettura",
  "rich_timeline_state_accepted_invite": "{target} ha accettato l’invito",
  "rich_timeline_state_allowed_guests":
      "{sender} ha consentito agli ospiti di entrare nella stanza",
  "rich_timeline_state_avatar_changed_too":
      "{change} (è cambiato anche l’avatar)",
  "rich_timeline_state_banned": "{sender} ha bandito {target}",
  "rich_timeline_state_cancelled_knock":
      "{sender} non è più interessato a entrare",
  "rich_timeline_state_changed_avatar":
      "{sender} ha cambiato il proprio avatar",
  "rich_timeline_state_changed_display_name":
      "{sender} ha cambiato il proprio nome visualizzato da {oldName} a {newName}",
  "rich_timeline_state_changed_permissions":
      "{sender} ha cambiato le autorizzazioni della stanza",
  "rich_timeline_state_changed_pins": "{sender} ha cambiato i messaggi fissati",
  "rich_timeline_state_changed_room_avatar":
      "{sender} ha cambiato l’avatar della stanza",
  "rich_timeline_state_changed_room_name":
      "{sender} ha cambiato il nome della stanza in: {name}",
  "rich_timeline_state_changed_server_acl":
      "{sender} ha cambiato le regole di accesso dei server per questa stanza",
  "rich_timeline_state_changed_topic":
      "{sender} ha cambiato l’argomento in: {topic}",
  "rich_timeline_state_created_room": "{sender} ha creato la stanza",
  "rich_timeline_state_demoted": "Il ruolo di {name} è stato ridotto a {role}",
  "rich_timeline_state_encryption_enabled": "Crittografia attivata",
  "rich_timeline_state_granted_access":
      "{sender} ha concesso l’accesso a {target}",
  "rich_timeline_state_history_changed":
      "{sender} ha cambiato chi può leggere la cronologia della stanza",
  "rich_timeline_state_history_invited":
      "{sender} ha reso la cronologia futura della stanza visibile a tutti i membri, dal momento dell’invito",
  "rich_timeline_state_history_joined":
      "{sender} ha reso la cronologia futura della stanza visibile a tutti i membri, dal momento del loro ingresso",
  "rich_timeline_state_history_shared":
      "{sender} ha reso la cronologia futura della stanza visibile a tutti i membri",
  "rich_timeline_state_history_world":
      "{sender} ha reso la cronologia futura della stanza visibile a chiunque",
  "rich_timeline_state_invited": "{sender} ha invitato {target}",
  "rich_timeline_state_invited_you": "{sender} ti ha invitato",
  "rich_timeline_state_join_changed":
      "{sender} ha cambiato chi può entrare in questa stanza",
  "rich_timeline_state_join_invite":
      "{sender} ha reso la stanza accessibile solo su invito",
  "rich_timeline_state_join_knock":
      "{sender} ha impostato la stanza su ingresso a richiesta",
  "rich_timeline_state_join_public":
      "{sender} ha reso la stanza pubblica per chiunque conosca il link",
  "rich_timeline_state_join_restricted":
      "{sender} ha limitato chi può entrare in questa stanza",
  "rich_timeline_state_joined": "{sender} è entrato nella stanza",
  "rich_timeline_state_left": "{sender} ha abbandonato la stanza",
  "rich_timeline_state_no_changes": "{sender} non ha apportato modifiche",
  "rich_timeline_state_pinned": "{sender} ha fissato un messaggio",
  "rich_timeline_state_power_level_changed":
      "Il livello di autorizzazione di {name} è stato cambiato in {level}",
  "rich_timeline_state_prevented_guests":
      "{sender} ha impedito agli ospiti di entrare nella stanza",
  "rich_timeline_state_promoted": "{name} è stato promosso a {role}",
  "rich_timeline_state_rejected_invite": "{target} ha rifiutato l’invito",
  "rich_timeline_state_rejected_knock":
      "{sender} ha rifiutato la richiesta di ingresso di {target}",
  "rich_timeline_state_rejected_your_knock":
      "{sender} ha rifiutato la tua richiesta di ingresso",
  "rich_timeline_state_removed_alias":
      "{sender} ha rimosso l’indirizzo principale di questa stanza",
  "rich_timeline_state_removed_display_name":
      "{sender} ha rimosso il proprio nome visualizzato (era {oldName})",
  "rich_timeline_state_removed_member": "{sender} ha rimosso {target}",
  "rich_timeline_state_removed_room_avatar":
      "{sender} ha rimosso l’avatar della stanza",
  "rich_timeline_state_removed_room_name":
      "{sender} ha rimosso il nome della stanza",
  "rich_timeline_state_removed_topic":
      "{sender} ha rimosso l’argomento della stanza",
  "rich_timeline_state_requested_join": "{sender} chiede di entrare",
  "rich_timeline_state_revoked_invite":
      "{sender} ha revocato l’invito di {target} a entrare nella stanza",
  "rich_timeline_state_room_replaced":
      "Questa stanza è stata sostituita e non è più attiva",
  "rich_timeline_state_set_alias":
      "{sender} ha impostato l’indirizzo principale di questa stanza su {alias}",
  "rich_timeline_state_set_display_name":
      "{sender} ha impostato il proprio nome visualizzato su {newName}",
  "rich_timeline_state_unbanned": "{sender} ha riammesso {target}",
  "rich_timeline_state_unpinned":
      "{sender} ha rimosso un messaggio da quelli fissati",
  "rich_timeline_state_you_accepted_invite": "Hai accettato l’invito",
  "rich_timeline_state_you_allowed_guests":
      "Hai consentito agli ospiti di entrare nella stanza",
  "rich_timeline_state_you_allowed_join":
      "Hai consentito a {target} di entrare",
  "rich_timeline_state_you_banned": "Hai bandito {target}",
  "rich_timeline_state_you_cancelled_knock":
      "Hai annullato la tua richiesta di ingresso",
  "rich_timeline_state_you_changed_avatar": "Hai cambiato il tuo avatar",
  "rich_timeline_state_you_changed_display_name":
      "Hai cambiato il tuo nome visualizzato da {oldName} a {newName}",
  "rich_timeline_state_you_changed_permissions":
      "Hai cambiato le autorizzazioni della stanza",
  "rich_timeline_state_you_changed_pins": "Hai cambiato i messaggi fissati",
  "rich_timeline_state_you_changed_room_avatar":
      "Hai cambiato l’avatar della stanza",
  "rich_timeline_state_you_changed_room_name":
      "Hai cambiato il nome della stanza in: {name}",
  "rich_timeline_state_you_changed_server_acl":
      "Hai cambiato le regole di accesso dei server per questa stanza",
  "rich_timeline_state_you_changed_topic":
      "Hai cambiato l’argomento in: {topic}",
  "rich_timeline_state_you_created_room": "Hai creato la stanza",
  "rich_timeline_state_you_history_changed":
      "Hai cambiato chi può leggere la cronologia della stanza",
  "rich_timeline_state_you_history_invited":
      "Hai reso la cronologia futura della stanza visibile a tutti i membri, dal momento dell’invito",
  "rich_timeline_state_you_history_joined":
      "Hai reso la cronologia futura della stanza visibile a tutti i membri, dal momento del loro ingresso",
  "rich_timeline_state_you_history_shared":
      "Hai reso la cronologia futura della stanza visibile a tutti i membri",
  "rich_timeline_state_you_history_world":
      "Hai reso la cronologia futura della stanza visibile a chiunque",
  "rich_timeline_state_you_invited": "Hai invitato {target}",
  "rich_timeline_state_you_join_changed":
      "Hai cambiato chi può entrare in questa stanza",
  "rich_timeline_state_you_join_invite":
      "Hai reso la stanza accessibile solo su invito",
  "rich_timeline_state_you_join_knock":
      "Hai impostato la stanza su ingresso a richiesta",
  "rich_timeline_state_you_join_public":
      "Hai reso la stanza pubblica per chiunque conosca il link",
  "rich_timeline_state_you_join_restricted":
      "Hai limitato chi può entrare in questa stanza",
  "rich_timeline_state_you_joined": "Sei entrato nella stanza",
  "rich_timeline_state_you_left": "Hai abbandonato la stanza",
  "rich_timeline_state_you_no_changes": "Non hai apportato modifiche",
  "rich_timeline_state_you_pinned": "Hai fissato un messaggio",
  "rich_timeline_state_you_prevented_guests":
      "Hai impedito agli ospiti di entrare nella stanza",
  "rich_timeline_state_you_rejected_invite": "Hai rifiutato l’invito",
  "rich_timeline_state_you_rejected_knock":
      "Hai rifiutato la richiesta di ingresso di {target}",
  "rich_timeline_state_you_removed_alias":
      "Hai rimosso l’indirizzo principale di questa stanza",
  "rich_timeline_state_you_removed_display_name":
      "Hai rimosso il tuo nome visualizzato (era {oldName})",
  "rich_timeline_state_you_removed_member": "Hai rimosso {target}",
  "rich_timeline_state_you_removed_room_avatar":
      "Hai rimosso l’avatar della stanza",
  "rich_timeline_state_you_removed_room_name":
      "Hai rimosso il nome della stanza",
  "rich_timeline_state_you_removed_topic":
      "Hai rimosso l’argomento della stanza",
  "rich_timeline_state_you_requested_join": "Hai chiesto di entrare",
  "rich_timeline_state_you_revoked_invite":
      "Hai revocato l’invito di {target} a entrare nella stanza",
  "rich_timeline_state_you_set_alias":
      "Hai impostato l’indirizzo principale di questa stanza su {alias}",
  "rich_timeline_state_you_set_display_name":
      "Hai impostato il tuo nome visualizzato su {newName}",
  "rich_timeline_state_you_unbanned": "Hai riammesso {target}",
  "rich_timeline_state_you_unpinned":
      "Hai rimosso un messaggio da quelli fissati",
  "rich_timeline_today": "Oggi",
  "rich_timeline_unable_to_decrypt_detail":
      "Impossibile decifrare. Questo dispositivo non ha ancora la chiave: può arrivare dagli altri tuoi dispositivi o dal backup delle chiavi dopo la verifica di questo dispositivo.",
  "rich_timeline_user_removed_messages":
      "{count, plural, one{{who} ha rimosso {count} messaggio} other{{who} ha rimosso {count} messaggi}}",
  "rich_timeline_view_source": "Mostra sorgente",
  "rich_timeline_waiting_for_message": "In attesa di questo messaggio",
  "rich_timeline_weekday_fri": "venerdì",
  "rich_timeline_weekday_mon": "lunedì",
  "rich_timeline_weekday_sat": "sabato",
  "rich_timeline_weekday_sun": "domenica",
  "rich_timeline_weekday_thu": "giovedì",
  "rich_timeline_weekday_tue": "martedì",
  "rich_timeline_weekday_wed": "mercoledì",
  "rich_timeline_yesterday": "Ieri",
  "rich_timeline_you_removed_messages":
      "{count, plural, one{Hai rimosso {count} messaggio} other{Hai rimosso {count} messaggi}}",
  "timeline_action_failed": "Azione non riuscita: {action}.",
  "timeline_close_message_actions": "Chiudi azioni del messaggio",
  "timeline_could_not_jump": "Impossibile passare a quel messaggio.",
  "timeline_edited": "(modificato)",
  "timeline_in_reply_to_earlier": "In risposta a un messaggio precedente",
  "timeline_list_and": "{first} e {last}",
  "timeline_load_earlier_messages": "Carica messaggi precedenti",
  "timeline_reacted_count":
      "{count, plural, one{{count} persona ha reagito con {emoji}{suffix}} other{{count} persone hanno reagito con {emoji}{suffix}}}",
  "timeline_reacted_with": "Reazione {emoji} di {who}{suffix}",
  "timeline_reaction_others":
      "{count, plural, one{{count} altra persona} other{altre {count} persone}}",
  "timeline_reply_to_message": "Rispondi al messaggio",
  "timeline_you": "Tu",
  "room_default_name": "Chat",
  "room_draft_save_failed": "Impossibile salvare questa bozza sul dispositivo.",
  "room_chat_theme_title": "Tema della chat per tutti",
  "room_chat_theme_desc":
      "Lo vedono gli altri utenti di Parallax in questa chat, che mostra anche chi lo ha cambiato. Le altre app non mostrano i temi delle chat. I colori e lo sfondo che hai scelto per questa chat diventano il tema della chat.",
  "room_chat_theme_share_colours": "Condividi i miei colori dei fumetti",
  "room_chat_theme_share_background": "Condividi il mio sfondo",
  "room_chat_theme_share_both": "Condividi entrambi",
  "room_chat_theme_remove": "Rimuovi il tema della chat",
  "room_chat_theme_empty_hint":
      "Scegli prima i colori dei fumetti o uno sfondo per questa chat, poi condividili qui.",
  "room_chat_theme_set_failed":
      "Impossibile impostare il tema della chat. Controlla di essere online e di poter inviare messaggi qui.",
  "room_background_update_failed":
      "Impossibile aggiornare lo sfondo di questa stanza.",
  "room_background_fallback_to_chat_theme":
      "Il tema di questa chat ha uno sfondo, che ora viene mostrato. Rimuovilo in “Tema della chat per tutti…”.",
  "room_load_failed": "Impossibile caricare questa stanza.",
  "room_send_failed": "Messaggio non inviato. Riprova.",
  "room_react_not_allowed": "Non puoi reagire ai messaggi in questa stanza.",
  "room_react_failed": "Impossibile reagire a questo messaggio.",
  "room_action_add_reaction": "Aggiungi reazione",
  "room_action_open_thread": "Apri thread",
  "room_action_edit_message": "Modifica messaggio",
  "room_action_more_actions": "Altre azioni",
  "room_action_more": "Altro",
  "room_action_verify_sender": "Verifica mittente",
  "room_action_read_receipts": "Conferme di lettura",
  "room_action_open_media": "Apri contenuto multimediale",
  "room_action_save_attachment": "Salva allegato",
  "room_action_discard_unsent": "Scarta messaggio non inviato",
  "room_action_delete_message": "Elimina messaggio",
  "room_action_less": "Meno",
  "room_action_hook_failed": "Azione non riuscita: {action}.",
  "room_start_verification_failed": "Impossibile avviare la verifica.",
  "room_discard_unsent_title": "Scartare il messaggio non inviato?",
  "room_delete_message_title": "Eliminare questo messaggio?",
  "room_discard_unsent_body":
      "Il messaggio non inviato verrà rimosso solo da questo dispositivo.",
  "room_delete_message_body":
      "Il messaggio verrà rimosso per tutti nella stanza.",
  "room_discard_action": "Scarta",
  "room_discard_unsent_failed":
      "Impossibile scartare questo messaggio non inviato.",
  "room_delete_message_failed": "Impossibile eliminare questo messaggio.",
  "room_load_older_failed": "Impossibile caricare i messaggi meno recenti.",
  "room_pending_update_failed":
      "Impossibile aggiornare questo messaggio in attesa.",
  "room_why_not_sent_title": "Perché non è stato inviato",
  "room_no_error_recorded": "Nessun errore registrato.",
  "room_undo_too_late":
      "Troppo tardi per annullare. L’invio di questo messaggio è già in corso.",
  "room_undo_failed": "Impossibile annullare questo messaggio.",
  "room_undo_attachment_removed":
      "Allegato rimosso. Allegalo di nuovo per inviarlo.",
  "room_undo_attachment_removed_caption":
      "Allegato rimosso. La didascalia è di nuovo nel campo di testo.",
  "room_channel_read_only":
      "Solo gli amministratori del canale possono pubblicare qui",
  "room_sending_in_seconds": "Invio tra {seconds} s ·",
  "room_undo_action": "Annulla",
  "room_not_sent_reason": "Non inviato: {reason}",
  "room_delivery_queued": "In coda",
  "room_delivery_sending": "Invio in corso…",
  "room_delivery_failed": "Non inviato",
  "room_delivery_sent": "Inviato",
  "room_back_to_rooms": "Torna alle stanze",
  "room_encryption_not_enabled": "Crittografia non attiva",
  "room_details_tooltip": "Dettagli stanza",
  "room_background_tooltip": "Sfondo della stanza",
  "room_this_room": "questa stanza",
  "room_menu_bubble_colours": "Colori dei fumetti…",
  "room_menu_choose_background": "Scegli sfondo",
  "room_menu_remove_background": "Rimuovi sfondo",
  "room_menu_chat_theme": "Tema della chat per tutti…",
  "room_menu_background_device_only": "Sfondo solo su questo dispositivo",
  "room_empty_title": "Inizia qualcosa di bello.",
  "room_empty_sub": "I messaggi di questa stanza appariranno qui.",
  "room_load_earlier_messages": "Carica messaggi precedenti",
  "room_draft_unavailable":
      "Bozza salvata non disponibile. I dati salvati non verranno sovrascritti.",
  "room_retry_draft": "Riprova a caricare la bozza",
  "room_typing_users": "{users} sta scrivendo…",
  "room_photo_gallery": "Galleria foto",
  "room_editing_preview": "Modifica: {body}",
  "room_replying_preview": "Risposta a {sender}: {body}",
  "room_attach_file": "Allega file",
  "room_attach_photos": "Allega foto",
  "room_cancel_reply_or_edit": "Annulla risposta o modifica",
  "room_write_message": "Scrivi un messaggio…",
  "room_send_message": "Invia messaggio",
  "room_react_emoji_tooltip": "Reagisci con {emoji}",
  "room_more_reactions_tooltip": "Altre reazioni",
  "invite_accept_failed": "Impossibile accettare l’invito.",
  "invite_reject_failed": "Impossibile rifiutare l’invito.",
  "invite_default_title": "Invito",
  "invite_direct_subtitle": "Ti ha invitato a chattare",
  "invite_room_subtitle": "Ti ha invitato a entrare",
  "invite_unavailable": "Questo invito non è più disponibile.",
  "composer_attachment_empty": "L’allegato selezionato è vuoto.",
  "composer_attachments_total_too_large":
      "Insieme, questi allegati superano i 200 MB. Inviane prima una parte.",
  "composer_attachment_too_large":
      "Gli allegati non possono superare i 100 MB.",
  "composer_finish_voice_before_attach":
      "Termina o elimina la registrazione vocale prima di allegare contenuti multimediali.",
  "composer_too_many_images": "Puoi allegare fino a {max} immagini alla volta.",
  "composer_too_many_attachments":
      "Puoi aggiungere fino a {max} allegati alla volta.",
  "composer_pick_photo_dialog": "Allega una foto",
  "composer_pick_photo_video_dialog": "Allega una foto o un video",
  "composer_pick_video_dialog": "Allega un video",
  "composer_pick_file_dialog": "Allega un file",
  "composer_pick_any_dialog": "Allega una foto, un video o un file",
  "composer_attach_media": "Allega contenuti multimediali",
  "composer_attach_media_sub":
      "Un allegato · fino a 100 MB · i video più lunghi vengono compressi",
  "composer_source_any": "Foto, video o file",
  "composer_source_photo_or_video": "Foto o video",
  "composer_source_take_photo": "Scatta foto",
  "composer_source_record_video": "Registra video",
  "composer_source_file": "File",
  "composer_open_attachment_failed": "Impossibile aprire l’allegato: {error}",
  "composer_attach_file_failed": "Impossibile allegare {name}: {error}",
  "composer_keyboard_images_only":
      "Dalla tastiera si possono inserire solo immagini, GIF e sticker.",
  "composer_keyboard_no_bytes":
      "La tastiera non ha fornito i dati dell’immagine. Prova ad allegarla dalla galleria.",
  "composer_save_font_failed": "Impossibile salvare il carattere dei messaggi.",
  "composer_send_failed_detail":
      "Invio non riuscito. La bozza è stata conservata; riprova. {error}",
  "composer_send_options": "Opzioni di invio",
  "composer_voice_preview_failed":
      "Impossibile riprodurre l’anteprima vocale: {error}",
  "composer_mic_permission":
      "Per registrare un messaggio vocale serve l’autorizzazione al microfono. Attivala nelle impostazioni dell’app.",
  "composer_voice_record_failed": "Impossibile registrare l’audio: {error}",
  "composer_voice_finish_failed":
      "Impossibile completare la registrazione vocale: {error}",
  "composer_voice_discard_failed":
      "Impossibile eliminare la registrazione vocale: {error}",
  "composer_voice_discarded_background":
      "La registrazione vocale è stata eliminata quando l’app è passata in background.",
  "composer_remove_image_n": "Rimuovi immagine {index}",
  "composer_remove_attachment_n": "Rimuovi allegato {index}",
  "composer_staged_images_count": "{count} immagini",
  "composer_staged_attachments_count": "{count} allegati",
  "composer_remove_all_images": "Rimuovi tutte le immagini",
  "composer_remove_all_attachments": "Rimuovi tutti gli allegati",
  "composer_voice_duration": "Messaggio vocale · {duration}",
  "composer_attachment_kb_mime": "{kb} KB · {mime}",
  "composer_stop_voice_preview": "Interrompi anteprima vocale",
  "composer_play_voice_preview": "Riproduci anteprima vocale",
  "composer_edit_image": "Modifica immagine",
  "composer_replace_attachment": "Sostituisci allegato",
  "composer_remove_attachment": "Rimuovi allegato",
  "composer_dismiss_error": "Chiudi errore",
  "composer_preparing_video": "Preparazione del video…",
  "composer_preparing_mic": "Preparazione del microfono…",
  "composer_recording_time": "Registrazione {duration}",
  "composer_finishing_voice": "Completamento della registrazione vocale…",
  "composer_stop_recording": "Interrompi registrazione",
  "composer_discard_recording": "Elimina registrazione",
  "composer_close_formatting": "Chiudi formattazione testo",
  "composer_text_formatting": "Formattazione testo",
  "composer_message_font": "Carattere dei messaggi",
  "composer_record_voice": "Registra messaggio vocale",
  "composer_add_caption": "Aggiungi una didascalia…",
  "composer_add_message": "Aggiungi un messaggio…",
  "thread_load_failed": "Impossibile caricare questa conversazione. Riprova.",
  "thread_load_older_failed":
      "Impossibile caricare le risposte precedenti. Riprova.",
  "thread_send_reply_failed":
      "Impossibile inviare questa risposta. La bozza è stata conservata; tocca Invia per riprovare.",
  "thread_quote_in_reply": "Cita nella risposta",
  "thread_copy_text": "Copia testo",
  "thread_jump_failed": "Impossibile passare a quel messaggio.",
  "thread_in_reply_to_earlier": "In risposta a un messaggio precedente",
  "thread_replies_label": "Risposte",
  "thread_title": "Conversazione",
  "thread_account_changed": "Account cambiato. Riapri questa conversazione.",
  "thread_unavailable":
      "Le conversazioni non sono disponibili per questo account.",
  "thread_load_older_replies": "Carica risposte precedenti",
  "thread_empty": "Ancora nessuna risposta. Inizia tu.",
  "thread_cancel_reply": "Annulla risposta",
  "thread_reply_label": "Rispondi nella conversazione",
  "thread_send_reply": "Invia risposta",
  "rooms_admin_accept_all": "Accetta tutte",
  "rooms_admin_accept_all_requests_message":
      "Vuoi davvero accettare tutte le richieste di accesso?",
  "rooms_admin_accept_all_requests_title": "Accetta tutte le richieste",
  "rooms_admin_accept_invite": "Accetta invito",
  "rooms_admin_access": "Accesso",
  "rooms_admin_access_anyone": "Chiunque",
  "rooms_admin_access_ask_everyone_desc": "Tutti devono richiedere l’accesso.",
  "rooms_admin_access_ask_space_members":
      "Su richiesta (i membri dello spazio entrano direttamente)",
  "rooms_admin_access_ask_to_join": "Chiedi di entrare",
  "rooms_admin_access_ask_to_join_desc":
      "Chiunque può chiedere di entrare, ma un amministratore o un moderatore deve accettare la richiesta.",
  "rooms_admin_access_invite_only": "Solo su invito",
  "rooms_admin_access_invite_only_desc":
      "Possono entrare solo le persone invitate.",
  "rooms_admin_access_private": "Privata",
  "rooms_admin_access_private_desc":
      "Possono entrare solo le persone invitate. I messaggi sono cifrati end-to-end.",
  "rooms_admin_access_public": "Pubblica",
  "rooms_admin_access_public_desc":
      "Chiunque può entrare, anche persone esterne alla tua organizzazione.",
  "rooms_admin_access_space_members": "Membri dello spazio",
  "rooms_admin_add_address": "Aggiungi indirizzo",
  "rooms_admin_add_admin": "Aggiungi amministratore",
  "rooms_admin_add_admin_message":
      "Non potrai annullare questa azione. Stai assegnando all’utente il tuo stesso livello di autorizzazione.",
  "rooms_admin_add_admin_title": "Aggiungere amministratore?",
  "rooms_admin_add_description_hint": "Aggiungi descrizione…",
  "rooms_admin_add_name_hint": "Aggiungi nome…",
  "rooms_admin_address": "Indirizzo",
  "rooms_admin_address_example": "es. #nome-stanza:matrix.org",
  "rooms_admin_address_example_server": "es. #nome-stanza:{server}",
  "rooms_admin_admins": "Amministratori",
  "rooms_admin_admins_auto_moderator":
      "Gli amministratori hanno automaticamente i privilegi di moderatore.",
  "rooms_admin_already_a_member": "Fa già parte della stanza",
  "rooms_admin_authorised_spaces_count":
      "{count, plural, one{{count} spazio autorizzato} other{{count} spazi autorizzati}}",
  "rooms_admin_ban": "Banna",
  "rooms_admin_ban_from_room": "Banna dalla stanza",
  "rooms_admin_ban_user": "Banna utente",
  "rooms_admin_banned": "Bannati",
  "rooms_admin_banned_from_room": "Hai ricevuto un ban da questa stanza.",
  "rooms_admin_banning_member": "Ban di {name} in corso…",
  "rooms_admin_block": "Blocca",
  "rooms_admin_block_inviter_desc":
      "Non vedrai messaggi né inviti a stanze da {userId}.",
  "rooms_admin_block_user": "Blocca utente",
  "rooms_admin_block_user_message":
      "Gli utenti bloccati non potranno inviarti messaggi e tutti i loro messaggi saranno nascosti. Puoi sbloccarli in qualsiasi momento.",
  "rooms_admin_blocked": "Bloccato",
  "rooms_admin_broadcast_channel": "Canale broadcast",
  "rooms_admin_broadcast_channel_footer":
      "In un canale broadcast possono pubblicare solo gli amministratori; tutti gli altri leggono gli annunci.",
  "rooms_admin_broadcast_channel_subtitle":
      "Gli amministratori pubblicano, i membri leggono",
  "rooms_admin_call": "Chiama",
  "rooms_admin_cancel_join_request_message":
      "Vuoi davvero annullare la richiesta di entrare in questa stanza?",
  "rooms_admin_cancel_join_request_title": "Annulla richiesta di accesso",
  "rooms_admin_cancel_request": "Annulla richiesta",
  "rooms_admin_change_avatar": "Cambia avatar",
  "rooms_admin_change_my_role": "Cambia il mio ruolo",
  "rooms_admin_channel": "Canale",
  "rooms_admin_check_spelling_or_search":
      "Controlla l’ortografia o prova una nuova ricerca",
  "rooms_admin_choose_admins": "Scegli amministratori",
  "rooms_admin_choose_photo": "Scegli una foto",
  "rooms_admin_choose_room_avatar": "Scegli avatar della stanza",
  "rooms_admin_confirm_ban_member_message":
      "Non potrà rientrare, neanche con un invito.",
  "rooms_admin_confirm_ban_member_title": "Vuoi davvero bannare questo membro?",
  "rooms_admin_confirm_remove_member_message":
      "Potrà rientrare in questa stanza con un invito.",
  "rooms_admin_confirm_remove_member_title":
      "Vuoi davvero rimuovere questo membro?",
  "rooms_admin_confirm_unban_member_message": "Potrà rientrare con un invito.",
  "rooms_admin_confirm_unban_member_title":
      "Vuoi davvero revocare il ban di questo membro?",
  "rooms_admin_could_not_accept_all_knocks":
      "Impossibile accettare tutte le richieste. Riprova.",
  "rooms_admin_could_not_accept_knock":
      "Impossibile accettare questa richiesta. Riprova.",
  "rooms_admin_could_not_accept_knock_retry":
      "Impossibile accettare questa richiesta. Vuoi riprovare?",
  "rooms_admin_could_not_ban_member":
      "Impossibile bannare {name}. Le tue autorizzazioni o la stanza potrebbero essere cambiate.",
  "rooms_admin_could_not_block_user": "Impossibile bloccare questo utente.",
  "rooms_admin_could_not_cancel_request": "Impossibile annullare la richiesta.",
  "rooms_admin_could_not_change_directory":
      "Impossibile modificare la presenza nell’elenco.",
  "rooms_admin_could_not_change_history":
      "Impossibile modificare chi può leggere la cronologia.",
  "rooms_admin_could_not_change_join_rule":
      "Impossibile modificare chi può entrare.",
  "rooms_admin_could_not_change_own_role": "Impossibile cambiare il tuo ruolo.",
  "rooms_admin_could_not_change_role": "Impossibile cambiare il ruolo.",
  "rooms_admin_could_not_check_directory": "Impossibile controllare l’elenco.",
  "rooms_admin_could_not_decline_and_ban_knock":
      "Impossibile rifiutare la richiesta e bannare. Riprova.",
  "rooms_admin_could_not_decline_knock":
      "Impossibile rifiutare questa richiesta. Riprova.",
  "rooms_admin_could_not_enable_encryption":
      "Impossibile attivare la crittografia.",
  "rooms_admin_could_not_invite_people":
      "{count, plural, one{Impossibile invitare {count} persona. Riprova.} other{Impossibile invitare {count} persone. Riprova.}}",
  "rooms_admin_could_not_invite_user":
      "Impossibile invitare {userId}. Controlla l’ID e le tue autorizzazioni, poi riprova.",
  "rooms_admin_could_not_leave_room":
      "Impossibile uscire da questa stanza. Riprova.",
  "rooms_admin_could_not_load_knocks":
      "Impossibile caricare le richieste di accesso. Controlla la connessione.",
  "rooms_admin_could_not_load_people":
      "Impossibile caricare le persone. Controlla la connessione e riprova.",
  "rooms_admin_could_not_load_roles":
      "Impossibile caricare i ruoli. Controlla la connessione e riprova.",
  "rooms_admin_could_not_load_room_settings":
      "Impossibile caricare le impostazioni della stanza. Controlla la connessione.",
  "rooms_admin_could_not_open_sharing": "Impossibile aprire la condivisione.",
  "rooms_admin_could_not_remove_address": "Impossibile rimuovere l’indirizzo.",
  "rooms_admin_could_not_remove_member":
      "Impossibile rimuovere {name}. Le tue autorizzazioni o la stanza potrebbero essere cambiate.",
  "rooms_admin_could_not_remove_message":
      "Impossibile rimuovere questo messaggio. Le tue autorizzazioni potrebbero essere cambiate.",
  "rooms_admin_could_not_reset_permissions":
      "Impossibile ripristinare le autorizzazioni.",
  "rooms_admin_could_not_save_role_changes":
      "Impossibile salvare le modifiche ai ruoli.",
  "rooms_admin_could_not_search_directory":
      "Impossibile cercare nell’elenco utenti. Riprova.",
  "rooms_admin_could_not_send_report":
      "Impossibile inviare la segnalazione. Controlla la connessione e riprova.",
  "rooms_admin_could_not_send_request":
      "Impossibile inviare la richiesta. Riprova.",
  "rooms_admin_could_not_set_address":
      "Impossibile impostare questo indirizzo. Potrebbe essere già in uso.",
  "rooms_admin_could_not_start_verification":
      "Impossibile avviare la verifica.",
  "rooms_admin_could_not_unban_member":
      "Impossibile revocare il ban di {name}. Le tue autorizzazioni o la stanza potrebbero essere cambiate.",
  "rooms_admin_could_not_unblock_user": "Impossibile sbloccare questo utente.",
  "rooms_admin_could_not_update_permission":
      "Impossibile aggiornare questa autorizzazione.",
  "rooms_admin_could_not_use_image":
      "Impossibile usare questa immagine. Provane un’altra.",
  "rooms_admin_create_room": "Crea stanza",
  "rooms_admin_creating": "Creazione…",
  "rooms_admin_decline_access_message":
      "Vuoi davvero rifiutare la richiesta di {name} di entrare in questa stanza?",
  "rooms_admin_decline_access_title": "Rifiuta accesso",
  "rooms_admin_decline_and_ban": "Rifiuta e banna",
  "rooms_admin_decline_and_ban_message":
      "Vuoi davvero rifiutare la richiesta e bannare {name}? Questo utente non potrà più chiedere di entrare in questa stanza.",
  "rooms_admin_decline_and_ban_title": "Rifiuta e banna dall’accesso",
  "rooms_admin_decline_and_block": "Rifiuta e blocca",
  "rooms_admin_decline_error": "Qualcosa è andato storto. Riprova.",
  "rooms_admin_decline_error_blocked":
      "Qualcosa è andato storto. L’utente è bloccato. Riprova.",
  "rooms_admin_decline_error_reported":
      "Qualcosa è andato storto. La segnalazione è stata inviata. Riprova.",
  "rooms_admin_decline_error_reported_and_blocked":
      "Qualcosa è andato storto. La segnalazione è stata inviata. L’utente è bloccato. Riprova.",
  "rooms_admin_demote": "Retrocedi",
  "rooms_admin_demote_yourself_message":
      "Non potrai annullare questa modifica perché stai riducendo i tuoi privilegi. Se nessun altro nella stanza ha privilegi, sarà impossibile recuperarli.",
  "rooms_admin_demote_yourself_title": "Ridurre i tuoi privilegi?",
  "rooms_admin_describe_report_reason":
      "Descrivi il motivo della segnalazione…",
  "rooms_admin_edit_address": "Modifica indirizzo",
  "rooms_admin_edit_admins": "Modifica amministratori",
  "rooms_admin_edit_details": "Modifica dettagli",
  "rooms_admin_edit_moderators": "Modifica moderatori",
  "rooms_admin_enable_e2ee": "Attiva la crittografia end-to-end",
  "rooms_admin_enable_encryption_message":
      "Una volta attivata, la crittografia di una stanza non può essere disattivata. La cronologia sarà visibile ai membri solo da quando sono stati invitati o sono entrati. Nessuno, a parte i membri della stanza, potrà leggere i messaggi. Bot e bridge potrebbero non funzionare correttamente.",
  "rooms_admin_enable_encryption_title": "Attivare la crittografia?",
  "rooms_admin_encryption": "Crittografia",
  "rooms_admin_encryption_footer":
      "Una volta attivata, la crittografia non può essere disattivata.",
  "rooms_admin_enter_address_hint": "Inserisci indirizzo…",
  "rooms_admin_enter_full_matrix_id":
      "Inserisci un ID Matrix completo, come @alex:example.org.",
  "rooms_admin_err_avatar_too_large":
      "Questa immagine è troppo grande per l’avatar della stanza. Scegline una più piccola.",
  "rooms_admin_err_avatar_upload_failed":
      "Impossibile caricare l’avatar della stanza. Riprova o rimuovilo.",
  "rooms_admin_err_encryption_unavailable":
      "La crittografia non è disponibile. Configurala prima di creare una stanza privata, poi riprova.",
  "rooms_admin_err_name_length":
      "Il nome della stanza deve avere da 1 a 255 caratteri. Riprova.",
  "rooms_admin_err_public_address_invalid":
      "Le stanze pubbliche richiedono un indirizzo valido. Controllalo e riprova.",
  "rooms_admin_err_session_changed": "La tua sessione è cambiata. Riprova.",
  "rooms_admin_err_sign_in_before_create":
      "Accedi e connettiti prima di creare una stanza, poi riprova.",
  "rooms_admin_filter_count": "{label} ({count})",
  "rooms_admin_history_footer":
      "Le modifiche valgono solo per i nuovi messaggi, non per quelli passati.",
  "rooms_admin_history_invited": "Membri, dal momento dell’invito",
  "rooms_admin_history_joined": "Membri, dal momento dell’ingresso",
  "rooms_admin_history_shared": "Membri (cronologia completa)",
  "rooms_admin_history_world_readable": "Chiunque (la cronologia è pubblica)",
  "rooms_admin_in_this_room": "In questa stanza",
  "rooms_admin_invalid_address": "Indirizzo non valido",
  "rooms_admin_invitations_sent":
      "{count, plural, one{Invito inviato.} other{{count} inviti inviati.}}",
  "rooms_admin_invite": "Invita",
  "rooms_admin_invite_count": "Invita ({count})",
  "rooms_admin_invite_people": "Invita persone",
  "rooms_admin_invite_people_to_parallax": "Invita persone su Parallax",
  "rooms_admin_invite_required_to_join": "Per entrare ti serve un invito.",
  "rooms_admin_invite_share_subject": "Chatta con me su Parallax",
  "rooms_admin_invite_share_text": "Ehi, scrivimi su Parallax: {link}",
  "rooms_admin_invited": "Invitati",
  "rooms_admin_inviter_unknown": "Non si sa chi ti ha invitato.",
  "rooms_admin_join_room_by_address": "Entra in una stanza tramite indirizzo",
  "rooms_admin_joining_failed":
      "Accesso non riuscito. Potrebbe servirti un invito oppure l’accesso potrebbe essere limitato.",
  "rooms_admin_knock_instructions":
      "Tocca il pulsante qui sotto per avvisare un amministratore della stanza. Potrai entrare nella chat una volta approvata la richiesta.",
  "rooms_admin_leave_anyway": "Esci comunque",
  "rooms_admin_leave_conversation": "Esci dalla chat",
  "rooms_admin_leave_room": "Esci dalla stanza",
  "rooms_admin_leave_warning_conversation":
      "Vuoi davvero uscire da questa chat? Non è pubblica e non potrai rientrare senza un invito.",
  "rooms_admin_leave_warning_empty":
      "Vuoi davvero uscire da questa stanza? Non c’è nessun altro qui. Se esci, in futuro nessuno potrà più entrare, neanche tu.",
  "rooms_admin_leave_warning_last_admin":
      "Non ci sono altri amministratori in questa stanza. Se esci, nessuno potrà modificarne le impostazioni o moderarla. Promuovi prima qualcuno o esci comunque.",
  "rooms_admin_leave_warning_plain": "Vuoi davvero abbandonare la stanza?",
  "rooms_admin_leave_warning_private":
      "Vuoi davvero abbandonare questa stanza? Non è pubblica e non potrai rientrare senza un invito.",
  "rooms_admin_leaving": "Uscita in corso…",
  "rooms_admin_looking_up_room": "Ricerca della stanza…",
  "rooms_admin_manage_spaces": "Gestisci spazi",
  "rooms_admin_matching_room_found": "Stanza corrispondente trovata",
  "rooms_admin_member_count":
      "{count, plural, one{{count} membro} other{{count} membri}}",
  "rooms_admin_member_id_pending": "{userId} · In attesa",
  "rooms_admin_member_pending": "{name} (in attesa)",
  "rooms_admin_member_you": "{name} (tu)",
  "rooms_admin_members": "Membri",
  "rooms_admin_message_optional": "Messaggio (facoltativo)",
  "rooms_admin_moderate_user_tooltip": "Modera {userId}",
  "rooms_admin_moderators": "Moderatori",
  "rooms_admin_needs_newer_room_version":
      "Richiede una versione della stanza più recente.",
  "rooms_admin_new_room": "Nuova stanza",
  "rooms_admin_new_space": "Nuovo spazio",
  "rooms_admin_no_banned_users": "Non ci sono utenti banditi.",
  "rooms_admin_no_members": "Nessun membro.",
  "rooms_admin_no_pending_invitations": "Nessun invito in attesa.",
  "rooms_admin_no_pending_knocks": "Nessuna richiesta di accesso in attesa",
  "rooms_admin_no_pending_knocks_desc":
      "Quando qualcuno chiederà di entrare nella stanza, vedrai qui la sua richiesta.",
  "rooms_admin_no_people_found": "Nessuna persona trovata",
  "rooms_admin_no_results_for_query": "Nessun risultato per “{query}”",
  "rooms_admin_not_verified": "Non verificato",
  "rooms_admin_notif_all_messages": "Tutti i messaggi",
  "rooms_admin_notif_allow_custom": "Consenti impostazione personalizzata",
  "rooms_admin_notif_custom_footer":
      "Se attivi questa opzione, la tua impostazione predefinita verrà sostituita.",
  "rooms_admin_notif_default_footer":
      "Puoi cambiare l'impostazione predefinita nelle impostazioni globali delle notifiche.",
  "rooms_admin_notif_default_setting": "Impostazione predefinita",
  "rooms_admin_notif_load_error":
      "Si è verificato un errore durante il caricamento delle impostazioni di notifica.",
  "rooms_admin_notif_mentions_and_keywords": "Solo menzioni e parole chiave",
  "rooms_admin_notif_mute": "Silenzia",
  "rooms_admin_notif_notify_me_for": "In questa stanza, avvisami per",
  "rooms_admin_notif_remove_custom": "Rimuovi impostazione personalizzata",
  "rooms_admin_notif_restore_default_error":
      "Impossibile ripristinare la modalità predefinita, riprova.",
  "rooms_admin_notif_set_mode_error":
      "Impossibile impostare la modalità, riprova.",
  "rooms_admin_notif_unavailable_desc":
      "Le impostazioni di notifica non sono disponibili.",
  "rooms_admin_notif_unavailable_title":
      "Impostazioni di notifica non disponibili",
  "rooms_admin_open_room": "Apri stanza",
  "rooms_admin_owners": "Proprietari",
  "rooms_admin_owners_auto_admin":
      "I proprietari hanno automaticamente i privilegi di amministratore.",
  "rooms_admin_people": "Persone",
  "rooms_admin_people_unavailable": "Persone non disponibili",
  "rooms_admin_people_want_to_join":
      "{count, plural, one{{count} persona vuole entrare in questa stanza} other{{count} persone vogliono entrare in questa stanza}}",
  "rooms_admin_perm_ban_people": "Bandire persone",
  "rooms_admin_perm_change_avatar": "Cambiare avatar",
  "rooms_admin_perm_change_name": "Cambiare nome",
  "rooms_admin_perm_change_topic": "Cambiare argomento",
  "rooms_admin_perm_remove_messages": "Rimuovere messaggi",
  "rooms_admin_perm_remove_people": "Rimuovere persone",
  "rooms_admin_perm_section_members": "Gestione dei membri",
  "rooms_admin_perm_section_messages": "Messaggi e contenuti",
  "rooms_admin_perm_send_messages": "Inviare messaggi",
  "rooms_admin_preparing_invitations":
      "Preparazione degli inviti… Non chiudere l'app finché non è terminata.",
  "rooms_admin_preview_unavailable":
      "L'anteprima non è disponibile. Potresti comunque riuscire a entrare.",
  "rooms_admin_profile": "Profilo",
  "rooms_admin_public_address_footer":
      "Per rendere visibile la stanza nell'elenco pubblico serve un indirizzo. Le stanze pubbliche non sono crittografate end-to-end.",
  "rooms_admin_reason": "Motivo",
  "rooms_admin_reason_optional": "Motivo (facoltativo)",
  "rooms_admin_recent": "Recenti",
  "rooms_admin_remove_address": "Rimuovi indirizzo",
  "rooms_admin_remove_address_message":
      "Non sarà più possibile trovare questa stanza o entrarvi tramite il suo indirizzo. Inoltre, la stanza ha bisogno di un indirizzo per restare nell'elenco pubblico.",
  "rooms_admin_remove_address_title": "Rimuovere l'indirizzo?",
  "rooms_admin_remove_avatar": "Rimuovi avatar",
  "rooms_admin_remove_ellipsis": "Rimuovi…",
  "rooms_admin_remove_from_room": "Rimuovi dalla stanza",
  "rooms_admin_remove_message_desc":
      "Il messaggio verrà rimosso per tutti nella stanza. Puoi aggiungere un motivo, visibile agli altri.",
  "rooms_admin_remove_message_title": "Rimuovere il messaggio?",
  "rooms_admin_remove_user": "Rimuovi utente",
  "rooms_admin_remove_user_tooltip": "Rimuovi {userId}",
  "rooms_admin_removing_member": "Rimozione di {name}…",
  "rooms_admin_report": "Segnala",
  "rooms_admin_report_room": "Segnala stanza",
  "rooms_admin_report_room_encryption_note":
      "Segnala questa chat al fornitore del tuo account. Se i messaggi sono crittografati, il fornitore non potrà leggerli.",
  "rooms_admin_report_room_to_provider":
      "Segnala questa stanza al fornitore del tuo account.",
  "rooms_admin_report_room_unsupported":
      "Il fornitore del tuo account non supporta ancora la segnalazione delle stanze. Puoi comunque abbandonare la stanza o bloccare chi ne fa parte.",
  "rooms_admin_report_sent": "Segnalazione inviata.",
  "rooms_admin_report_sent_and_left":
      "Segnalazione inviata. Hai abbandonato la stanza.",
  "rooms_admin_report_sent_leave_failed":
      "La segnalazione è stata inviata, ma si è verificato un problema durante l'uscita dalla stanza. Riprova.",
  "rooms_admin_report_unsupported_decline_block":
      "Il fornitore del tuo account non supporta la segnalazione delle stanze. Disattiva “Segnala stanza” per rifiutare e bloccare.",
  "rooms_admin_request_to_join_sent": "Richiesta di accesso inviata",
  "rooms_admin_request_to_join_sent_desc":
      "Se la tua richiesta viene accettata, riceverai un invito a entrare nella stanza.",
  "rooms_admin_requests_to_join": "Richieste di accesso",
  "rooms_admin_requests_unavailable": "Richieste non disponibili",
  "rooms_admin_reset_permissions": "Reimposta autorizzazioni",
  "rooms_admin_reset_permissions_message":
      "Se reimposti le autorizzazioni, perderai le impostazioni attuali.",
  "rooms_admin_reset_permissions_title": "Reimpostare le autorizzazioni?",
  "rooms_admin_role": "Ruolo",
  "rooms_admin_role_admin": "Amministratore",
  "rooms_admin_role_admin_desc": "Controllo completo della stanza.",
  "rooms_admin_role_custom": "Personalizzato ({level})",
  "rooms_admin_role_for_user": "Ruolo di {name}",
  "rooms_admin_role_member": "Membro",
  "rooms_admin_role_member_desc": "Può chattare e partecipare.",
  "rooms_admin_role_moderator": "Moderatore",
  "rooms_admin_role_moderator_desc": "Può rimuovere persone e messaggi.",
  "rooms_admin_roles": "Ruoli",
  "rooms_admin_roles_and_permissions": "Ruoli e autorizzazioni",
  "rooms_admin_roles_unavailable": "Ruoli non disponibili",
  "rooms_admin_room_address": "Indirizzo della stanza",
  "rooms_admin_room_created": "Stanza creata",
  "rooms_admin_room_creation_not_confirmed":
      "Creazione della stanza non confermata",
  "rooms_admin_room_creation_uncertain_desc":
      "La richiesta potrebbe essere già arrivata al tuo server. Controlla le tue stanze prima di riprovare.",
  "rooms_admin_room_directory": "Elenco delle stanze",
  "rooms_admin_room_name": "Nome della stanza",
  "rooms_admin_room_not_created": "Stanza non creata",
  "rooms_admin_room_not_found": "Stanza non trovata",
  "rooms_admin_room_still_creating":
      "È ancora in corso la creazione di una stanza",
  "rooms_admin_search_for_someone": "Cerca qualcuno",
  "rooms_admin_search_people": "Cerca persone",
  "rooms_admin_search_people_to_invite": "Cerca persone da invitare",
  "rooms_admin_search_user_hint": "Nome o @user:server",
  "rooms_admin_searching": "Ricerca in corso…",
  "rooms_admin_security_and_privacy": "Sicurezza e privacy",
  "rooms_admin_send_request_to_join": "Invia richiesta di accesso",
  "rooms_admin_settings_unavailable": "Impostazioni non disponibili",
  "rooms_admin_space_members_multi":
      "Chiunque faccia parte degli spazi autorizzati può entrare.",
  "rooms_admin_space_members_multi_ask":
      "Chiunque faccia parte degli spazi autorizzati può entrare, tutti gli altri devono richiedere l'accesso.",
  "rooms_admin_space_members_single":
      "Chiunque faccia parte di {space} può entrare.",
  "rooms_admin_space_members_single_ask":
      "Chiunque faccia parte di {space} può entrare, tutti gli altri devono richiedere l'accesso.",
  "rooms_admin_space_name": "Nome dello spazio",
  "rooms_admin_start_chat": "Avvia chat",
  "rooms_admin_start_chat_confirm": "Avviare una chat con {name}?",
  "rooms_admin_start_chat_error":
      "Si è verificato un errore durante l'avvio della chat.",
  "rooms_admin_sync_not_ready":
      "La sincronizzazione non è ancora pronta. Ricontrolla tra un attimo.",
  "rooms_admin_the_authorised_space": "lo spazio autorizzato",
  "rooms_admin_topic": "Argomento",
  "rooms_admin_topic_optional": "Argomento (facoltativo)",
  "rooms_admin_try_full_matrix_id":
      "Prova con un ID Matrix completo, come @alex:example.org.",
  "rooms_admin_unable_to_update_room":
      "Impossibile aggiornare la stanza. Si è verificato un errore sconosciuto e non è stato possibile modificare le informazioni.",
  "rooms_admin_unban": "Revoca ban",
  "rooms_admin_unban_user": "Revoca ban all'utente",
  "rooms_admin_unbanning_member": "Revoca del ban a {name}…",
  "rooms_admin_unblock": "Sblocca",
  "rooms_admin_unblock_user": "Sblocca utente",
  "rooms_admin_unblock_user_message":
      "Potrai vedere di nuovo tutti i suoi messaggi.",
  "rooms_admin_user_wants_to_join": "{name} vuole entrare in questa stanza",
  "rooms_admin_verification_request_sent":
      "Richiesta di verifica inviata. Segui le istruzioni per confrontare le emoji.",
  "rooms_admin_verified": "Verificato",
  "rooms_admin_verify_user": "Verifica {name}",
  "rooms_admin_verify_user_subtitle":
      "Confronta le emoji per confermare che si tratti davvero di questa persona.",
  "rooms_admin_view": "Vedi",
  "rooms_admin_view_all": "Vedi tutto",
  "rooms_admin_view_profile": "Vedi profilo",
  "rooms_admin_visibility": "Visibilità",
  "rooms_admin_visibility_footer":
      "Gli indirizzi servono a trovare le stanze e ad accedervi. Per rendere visibile la stanza nell'elenco pubblico serve un indirizzo.",
  "rooms_admin_visible_in_public_directory": "Visibile nell'elenco pubblico",
  "rooms_admin_visible_in_public_directory_desc":
      "Consenti di trovare la stanza cercando nell'elenco pubblico.",
  "rooms_admin_voice_room": "Stanza vocale",
  "rooms_admin_voice_room_subtitle": "Audio aperto a cui chiunque può unirsi",
  "rooms_admin_wait_previous_request":
      "Attendi il completamento della richiesta precedente.",
  "rooms_admin_who_can_read_history": "Chi può leggere la cronologia",
  "rooms_admin_who_has_access": "Chi ha accesso",
  "rooms_admin_yes_accept_all": "Sì, accetta tutte",
  "rooms_admin_yes_cancel": "Sì, annulla",
  "rooms_admin_yes_decline": "Sì, rifiuta",
  "rooms_admin_yes_decline_and_ban": "Sì, rifiuta e bandisci",
  "rooms_admin_yes_enable_encryption": "Sì, attiva la crittografia",
  "rooms_admin_your_server": "il tuo server",
  "packs_add_image": "Aggiungi immagine",
  "packs_added_image": ":{shortcode}: aggiunta",
  "packs_cannot_edit_pack":
      "Solo chi può cambiare le impostazioni della stanza può modificare questo pacchetto.",
  "packs_change_avatar": "Cambia avatar del pacchetto",
  "packs_create_pack": "Crea pacchetto",
  "packs_custom_emoji": "emoji personalizzata",
  "packs_default_title": "Pacchetto",
  "packs_delete_image_message": "Non sarà più disponibile in questo pacchetto.",
  "packs_delete_image_title": "Eliminare :{shortcode}:?",
  "packs_delete_pack": "Elimina pacchetto",
  "packs_delete_pack_message":
      "Le emoji personalizzate e gli sticker del pacchetto non saranno più disponibili per nessuno in questa stanza. I messaggi che li usano già continueranno a mostrarli.",
  "packs_delete_pack_title": "Eliminare questo pacchetto?",
  "packs_description_label": "Descrizione (facoltativa)",
  "packs_edit_image": "Modifica :{shortcode}:",
  "packs_error_image_empty": "L'immagine è vuota.",
  "packs_error_image_too_large": "Le immagini non devono superare i 2 MB.",
  "packs_error_image_type": "Usa un'immagine PNG, GIF, WebP o JPEG.",
  "packs_error_image_unreadable": "Impossibile leggere questa immagine.",
  "packs_error_save_pack":
      "Impossibile salvare il pacchetto. Controlla la connessione e le autorizzazioni, poi riprova.",
  "packs_error_send_sticker": "Impossibile inviare questo sticker.",
  "packs_error_shortcode_used":
      "Questo codice breve è già usato in questo pacchetto.",
  "packs_global_pack_count":
      "{count, plural, one{{count} pacchetto di stanza ovunque} other{{count} pacchetti di stanza ovunque}}",
  "packs_global_section_footer":
      "Attiva “Usa in tutte le stanze” nel pacchetto di una stanza per aggiungerlo qui.",
  "packs_global_section_title": "Pacchetti di stanza in tutte le stanze",
  "packs_image_count":
      "{count, plural, one{{count} immagine} other{{count} immagini}}",
  "packs_images_footer":
      "Scrivi :shortcode: in un messaggio per usare un'emoji. Gli sticker si inviano dal menu degli allegati.",
  "packs_images_section": "Immagini",
  "packs_in_all_your_rooms": "In tutte le tue stanze",
  "packs_name_label": "Nome",
  "packs_no_images_subtitle":
      "Aggiungi immagini PNG, GIF, WebP o JPEG fino a 2 MB.",
  "packs_no_images_yet": "Ancora nessuna immagine",
  "packs_no_packs_can_edit":
      "Crea un pacchetto per aggiungere emoji personalizzate e sticker.",
  "packs_no_packs_cannot_edit":
      "Solo chi può cambiare le impostazioni della stanza può aggiungere pacchetti.",
  "packs_no_packs_yet": "Ancora nessun pacchetto",
  "packs_no_sticker_packs":
      "Ancora nessun pacchetto di sticker. Aggiungi sticker al tuo pacchetto in Impostazioni, o ai pacchetti di questa stanza in Dettagli stanza › Emoji e sticker.",
  "packs_none_yet": "Ancora nessuno",
  "packs_none_yet_subtitle":
      "I pacchetti di stanza che usi ovunque appaiono qui.",
  "packs_pack_count":
      "{count, plural, one{{count} pacchetto} other{{count} pacchetti}}",
  "packs_pack_name": "Nome del pacchetto",
  "packs_personal_image_count":
      "{count, plural, one{{count} immagine nel tuo pacchetto} other{{count} immagini nel tuo pacchetto}}",
  "packs_room_details_empty": "Pacchetti di emoji personalizzate e sticker",
  "packs_room_section_footer":
      "Tutti in questa stanza possono usare queste emoji personalizzate e questi sticker. Le immagini dei pacchetti vengono caricate senza crittografia, così l'app di ogni membro può mostrarle.",
  "packs_room_section_title": "Pacchetti in questa stanza",
  "packs_settings_tile_title": "Emoji personalizzate e sticker",
  "packs_shortcode_already_used": "Già usato in questo pacchetto",
  "packs_shortcode_invalid": "Usa lettere, numeri, _ - + o .",
  "packs_shortcode_label": "Codice breve",
  "packs_sticker_semantic": "Sticker: {description}",
  "packs_stickers_heading": "Sticker",
  "packs_title": "Emoji e sticker",
  "packs_usage_both": "Emoji e sticker",
  "packs_usage_both_short": "Entrambi",
  "packs_usage_not_shown": "Non mostrato",
  "packs_usage_sticker": "Sticker",
  "packs_use_as": "Usa come",
  "packs_use_in_all_rooms": "Usa in tutte le stanze",
  "packs_use_in_all_rooms_subtitle":
      "Rendi questo pacchetto disponibile per te in ogni stanza.",
  "packs_your_emoji": "Le tue emoji",
  "packs_your_pack_footer":
      "Le tue emoji personalizzate e i tuoi sticker, disponibili in ogni stanza. Sono salvati nel tuo account, così possono usarli anche le altre tue app Matrix che supportano i pacchetti.",
  "packs_your_pack_section": "Il tuo pacchetto",
  "polls_add_option": "Aggiungi opzione",
  "polls_cannot_display": "Impossibile mostrare questo sondaggio.",
  "polls_choose_up_to": "Scegli fino a {count} opzioni",
  "polls_create_poll": "Crea sondaggio",
  "polls_decrease_votes": "Riduci i voti consentiti per persona",
  "polls_delete_confirm": "Vuoi davvero eliminare questo sondaggio?",
  "polls_delete_option": "Elimina opzione {number}",
  "polls_delete_poll": "Elimina sondaggio",
  "polls_discard_message":
      "Le modifiche non sono state salvate. Vuoi davvero tornare indietro?",
  "polls_edit_poll": "Modifica sondaggio",
  "polls_edited_tag": "(modificato)",
  "polls_end_confirm": "Vuoi davvero terminare questo sondaggio?",
  "polls_end_poll": "Termina sondaggio",
  "polls_ended_poll": "Sondaggio terminato",
  "polls_error_create":
      "Impossibile creare questo sondaggio. Controlla la connessione e riprova.",
  "polls_error_delete": "Impossibile eliminare questo sondaggio. Riprova.",
  "polls_error_end": "Impossibile terminare questo sondaggio. Riprova.",
  "polls_error_load_older": "Impossibile caricare i sondaggi meno recenti.",
  "polls_error_load_votes": "Impossibile caricare tutti i voti. Riprova",
  "polls_error_open_location": "Nessuna app ha potuto aprire questa posizione.",
  "polls_error_save":
      "Impossibile salvare questo sondaggio. Controlla la connessione e riprova.",
  "polls_error_share_location":
      "Impossibile condividere questa posizione. Controlla la connessione e riprova.",
  "polls_error_vote": "Impossibile inviare il tuo voto. Riprova.",
  "polls_filter_ongoing": "In corso",
  "polls_filter_past": "Passati",
  "polls_final_results":
      "Risultati finali basati su {count, plural, one{{count} voto} other{{count} voti}}",
  "polls_hide_votes": "Nascondi voti",
  "polls_hide_votes_subtitle":
      "Mostra i risultati solo al termine del sondaggio",
  "polls_increase_votes": "Aumenta i voti consentiti per persona",
  "polls_location_denied":
      "Parallax non è autorizzata ad accedere alla tua posizione. Puoi comunque posizionare un segnaposto spostando la mappa.",
  "polls_location_denied_forever":
      "Parallax non è autorizzata ad accedere alla tua posizione. Puoi consentire l'accesso in Impostazioni.",
  "polls_location_gps_disabled":
      "Attiva il GPS per usare le funzioni basate sulla posizione.",
  "polls_location_sharing_title": "Condivisione della posizione",
  "polls_location_title": "Posizione",
  "polls_location_unavailable":
      "Parallax non è riuscita ad accedere alla tua posizione. Riprova più tardi.",
  "polls_marker_me": "Io",
  "polls_move_map_to_my_location": "Sposta la mappa sulla mia posizione",
  "polls_move_map_to_place_pin":
      "Sposta la mappa per posizionare il segnaposto",
  "polls_no_ongoing": "Nessun sondaggio in corso trovato.",
  "polls_no_past": "Nessun sondaggio passato trovato.",
  "polls_on_the_map": "Sulla mappa",
  "polls_open_in_maps": "Apri in Mappe",
  "polls_open_room_to_browse": "Apri questa stanza per sfogliarne i sondaggi.",
  "polls_open_settings": "Apri impostazioni",
  "polls_option_label": "Opzione {number}",
  "polls_options_section": "Opzioni",
  "polls_osm_attribution": "© Collaboratori di OpenStreetMap",
  "polls_percent_of_votes": "{percent} percento dei voti totali",
  "polls_pinned_location": "Posizione contrassegnata",
  "polls_poll": "Sondaggio",
  "polls_question_hint": "Qual è l’argomento del sondaggio?",
  "polls_question_label": "Domanda",
  "polls_question_section": "Domanda o argomento",
  "polls_results_after_end":
      "I risultati saranno visibili al termine del sondaggio",
  "polls_room_details_subtitle": "Sondaggi in corso e passati di questa stanza",
  "polls_sender_location": "Posizione del mittente",
  "polls_sender_location_caption": "Posizione di {sender}",
  "polls_share_location": "Condividi posizione",
  "polls_share_my_location": "Condividi la mia posizione",
  "polls_share_selected_location": "Condividi posizione selezionata",
  "polls_shared_at_coords": "Condivisa {when} · {lat}, {lon}",
  "polls_shared_location": "Posizione condivisa",
  "polls_show_location_on_map": "Mostra posizione sulla mappa",
  "polls_title": "Sondaggi",
  "polls_total_votes": "Voti totali: {count}",
  "polls_vote_count": "{count, plural, one{{count} voto} other{{count} voti}}",
  "polls_votes_per_person": "Voti consentiti per persona",
  "polls_winning_answer": "Questa è la risposta vincente",
  "polls_your_current_location": "La tua posizione attuale",
  "saved_add_chats": "Aggiungi chat",
  "saved_add_icon": "Aggiungi un’icona",
  "saved_add_to_folder_title": "Aggiungi “{room}” a una cartella",
  "saved_all_rooms": "Tutte le stanze",
  "saved_change_icon": "Cambia icona",
  "saved_chat_count": "{count, plural, one{{count} chat} other{{count} chat}}",
  "saved_chat_direct": "Chat diretta",
  "saved_chat_folder_singular": "Cartella di chat",
  "saved_chat_folders": "Cartelle di chat",
  "saved_chat_invitation": "Invito",
  "saved_chat_room": "Stanza",
  "saved_chat_types": "Tipi di chat",
  "saved_chat_types_footer":
      "Le chat di questi tipi compaiono automaticamente nella cartella.",
  "saved_create_folder": "Crea cartella",
  "saved_delete_folder": "Elimina cartella",
  "saved_delete_folder_message":
      "La cartella viene rimossa da tutti i tuoi dispositivi. Le chat che contiene non cambiano.",
  "saved_delete_folder_title": "Eliminare “{name}”?",
  "saved_done_count": "Fine ({count})",
  "saved_edit_folder": "Modifica cartella",
  "saved_exclude_chats": "Escludi chat",
  "saved_excluded_chats": "Chat escluse",
  "saved_excluded_chats_footer":
      "Mai mostrate in questa cartella, anche se corrispondono a un tipo di chat.",
  "saved_eyebrow": "Salvati",
  "saved_find_chat_hint": "Trova una chat",
  "saved_folder_all": "Tutte",
  "saved_folder_count":
      "{count, plural, one{{count} cartella} other{{count} cartelle}}",
  "saved_folder_delete_error":
      "Impossibile eliminare questa cartella. Riprova.",
  "saved_folder_empty": "Vuota",
  "saved_folder_full": "Questa cartella non può contenere altre chat.",
  "saved_folder_name_hint": "Lavoro, Famiglia, Progetti…",
  "saved_folder_name_label": "Nome della cartella",
  "saved_folder_save_error": "Impossibile salvare questa cartella. Riprova.",
  "saved_folder_sync_footer":
      "Le cartelle si sincronizzano tra i tuoi dispositivi. Sul tuo homeserver vengono salvati solo i nomi delle cartelle e gli ID delle chat.",
  "saved_folder_tab_unread": "{label}, {count} da leggere",
  "saved_folder_too_large":
      "Hai troppe cartelle o troppe chat nelle cartelle. Rimuovine alcune e riprova.",
  "saved_folder_update_error":
      "Impossibile aggiornare questa cartella. Riprova.",
  "saved_folder_validation_hint":
      "Scegli almeno un tipo di chat o aggiungi una chat.",
  "saved_folders_reorder_error": "Impossibile riordinare le cartelle. Riprova.",
  "saved_folders_screen_footer":
      "Le cartelle appaiono come schede sopra le chat. Tieni premuta una scheda per modificarla. Le cartelle si sincronizzano tra i tuoi dispositivi; sul tuo homeserver vengono salvati solo i nomi delle cartelle e gli ID delle chat.",
  "saved_folders_sync_short":
      "Le cartelle si sincronizzano tra i tuoi dispositivi.",
  "saved_folders_update_error": "Impossibile aggiornare le cartelle. Riprova.",
  "saved_go_to_message": "Vai al messaggio",
  "saved_group_chats_into_tabs": "Raggruppa le chat in schede",
  "saved_icon_subtitle":
      "Emoji facoltativa mostrata sulla scheda della cartella",
  "saved_included_chats": "Chat incluse",
  "saved_included_chats_footer": "Sempre mostrate in questa cartella.",
  "saved_jump_failed":
      "Impossibile passare a quel messaggio. Verrà aperta la stanza.",
  "saved_load_failed_subtitle": "Tocca per riprovare.",
  "saved_load_failed_title": "Impossibile caricare questo messaggio",
  "saved_message_count":
      "{count, plural, one{{count} messaggio} other{{count} messaggi}}",
  "saved_message_saved": "Messaggio salvato",
  "saved_message_unavailable_subtitle":
      "Questo messaggio potrebbe essere stato eliminato.",
  "saved_message_unavailable_title": "Messaggio non disponibile",
  "saved_messages_footer":
      "I messaggi salvati si sincronizzano tra i tuoi dispositivi. Sul tuo homeserver vengono salvati solo i link, mai il testo. Scorri su un messaggio per rimuoverlo.",
  "saved_messages_title": "Messaggi salvati",
  "saved_move_left": "Sposta a sinistra",
  "saved_move_right": "Sposta a destra",
  "saved_new_folder": "Nuova cartella",
  "saved_new_folder_ellipsis": "Nuova cartella…",
  "saved_no_chats_found": "Nessuna chat trovata",
  "saved_no_folders_subtitle":
      "Raggruppa le chat in schede come Lavoro o Famiglia.",
  "saved_no_folders_yet": "Ancora nessuna cartella",
  "saved_no_longer_in_room": "Non fai più parte di questa stanza.",
  "saved_no_saved_messages": "Ancora nessun messaggio salvato",
  "saved_no_saved_messages_body":
      "Tieni premuto un messaggio e scegli Salva per conservarlo qui. I messaggi salvati si sincronizzano tra i tuoi dispositivi; vengono salvati solo i link, mai il testo.",
  "saved_note_to_self": "Note personali",
  "saved_note_to_self_empty_preview": "Note, link e file solo per te",
  "saved_note_to_self_encryption_unavailable":
      "La crittografia non è ancora disponibile su questo dispositivo, quindi la chat delle note personali non è stata creata. Configura la crittografia e riprova.",
  "saved_note_to_self_not_synced":
      "Le note personali sono pronte ma non ancora sincronizzate. Riprova tra un attimo.",
  "saved_note_to_self_open_error":
      "Impossibile aprire le note personali. Riprova.",
  "saved_note_to_self_subtitle_exists": "Le tue note private e cifrate",
  "saved_note_to_self_subtitle_new":
      "Inizia una chat privata e cifrata solo con te",
  "saved_nothing_saved_yet": "Ancora niente di salvato",
  "saved_pinned": "Fissati",
  "saved_remove_error": "Impossibile rimuovere questo messaggio salvato.",
  "saved_remove_from_saved": "Rimuovi dai salvati",
  "saved_remove_icon": "Rimuovi icona",
  "saved_removed_from_saved": "Rimosso dai messaggi salvati",
  "saved_reorder_folders": "Riordina cartelle",
  "saved_restore_error": "Impossibile ripristinare questo messaggio salvato.",
  "saved_room_unavailable_subtitle":
      "Non fai più parte di questa stanza. Rientra per vedere questo messaggio oppure rimuovilo dai messaggi salvati.",
  "saved_room_unavailable_title": "Stanza non disponibile",
  "saved_save_changes": "Salva modifiche",
  "saved_settings_footer":
      "I messaggi salvati e le cartelle si sincronizzano tra i tuoi dispositivi tramite il tuo account. Vengono salvati solo gli ID di chat e messaggi e i nomi delle cartelle, mai il testo dei messaggi.",
  "saved_start_note_to_self": "Inizia le tue note personali",
  "saved_start_note_to_self_subtitle":
      "Una chat privata e cifrata solo per te, sincronizzata tra i tuoi dispositivi.",
  "saved_type_favourites": "Preferiti",
  "saved_type_favourites_subtitle": "Chat che hai segnato come preferite",
  "saved_type_invites": "Inviti",
  "saved_type_invites_subtitle": "Inviti in sospeso",
  "saved_type_people": "Persone",
  "saved_type_people_subtitle": "Chat dirette",
  "saved_type_rooms_subtitle": "Chat di gruppo",
  "saved_type_unread": "Da leggere",
  "saved_type_unread_subtitle": "Chat con messaggi da leggere",
  "saved_undo": "Annulla",
  "saved_unknown_room": "Stanza sconosciuta",
  "saved_update_error": "Impossibile aggiornare i messaggi salvati.",
  "saved_view": "Vedi",
  "sec_account_password": "Password dell’account",
  "sec_account_password_helper":
      "Lascia vuoto se accedi tramite browser; ti verrà chiesto di approvare lì il ripristino.",
  "sec_action_failed": "Non ha funzionato. Controlla la connessione e riprova.",
  "sec_allow_key_storage": "Consenti archivio chiavi",
  "sec_approve_reset_body":
      "Il fornitore del tuo account richiede di confermare il ripristino nel browser ({host}). Approvalo lì, poi torna qui e continua.",
  "sec_approve_reset_title": "Approva il ripristino",
  "sec_cancel_reset": "Annulla ripristino",
  "sec_cant_confirm": "Non puoi confermare?",
  "sec_change": "Cambia",
  "sec_change_recovery_key": "Cambia chiave di recupero",
  "sec_change_recovery_key_failed":
      "La chiave di recupero non è stata cambiata. Controlla la chiave o la passphrase attuale e la connessione; la vecchia chiave funziona ancora.",
  "sec_change_recovery_key_intro":
      "Dopo il cambio, la vecchia chiave di recupero non funzionerà più. Ogni segreto viene copiato nella nuova chiave e controllato prima del passaggio, quindi in caso di interruzione la chiave attuale continua a funzionare. Evita che altri client Matrix modifichino il recupero nello stesso momento.",
  "sec_change_recovery_key_question": "Cambiare la chiave di recupero?",
  "sec_changing": "Modifica in corso…",
  "sec_checking_security": "Controllo della sicurezza…",
  "sec_choose_file": "Scegli file",
  "sec_choose_how_to_verify":
      "Scegli come verificare per configurare la messaggistica sicura.",
  "sec_choose_room_key_file": "Scegli un file di chiavi delle stanze",
  "sec_confirm_digital_identity": "Conferma la tua identità digitale",
  "sec_confirm_later_body":
      "Element X richiede questo passaggio; per ora Parallax ti lascia continuare. Finché non confermi, questo dispositivo non può leggere la cronologia cifrata dagli altri tuoi dispositivi o dall’archivio chiavi, e le persone con cui chatti potrebbero vederlo come non verificato. Ti verrà chiesto di nuovo alla prossima apertura di Parallax, oppure puoi confermare quando vuoi in Impostazioni → Sicurezza.",
  "sec_confirm_later_title": "Confermare più tardi?",
  "sec_confirm_passphrase": "Conferma passphrase",
  "sec_continue_without_confirming": "Continua senza confermare",
  "sec_could_not_check_identity":
      "Impossibile controllare la tua identità. Riprova.",
  "sec_could_not_open_file": "Impossibile aprire quel file.",
  "sec_could_not_start_verification":
      "Impossibile avviare la verifica. Riprova.",
  "sec_could_not_update_identity":
      "Impossibile aggiornare questa identità. Controllala di nuovo.",
  "sec_current_recovery_key_label": "Chiave di recupero o passphrase attuale",
  "sec_delete_key_storage": "Elimina archivio chiavi",
  "sec_delete_key_storage_dialog_body":
      "Se rimuovi tutti i tuoi dispositivi, perderai la cronologia delle chat cifrate.",
  "sec_delete_key_storage_dialog_title":
      "Vuoi davvero eliminare l’archivio chiavi?",
  "sec_delete_key_storage_failed":
      "L’archivio chiavi non è stato eliminato del tutto. Controlla la connessione e riprova.",
  "sec_deleting": "Eliminazione…",
  "sec_device_is_verified": "Questo dispositivo è verificato",
  "sec_device_not_verified": "Questo dispositivo non è verificato",
  "sec_device_unverified_subtitle":
      "Confermalo per leggere la cronologia cifrata e perché le persone con cui chatti possano fidarsi.",
  "sec_device_verified": "Dispositivo verificato",
  "sec_device_verified_body":
      "Ora puoi leggere e inviare messaggi in modo sicuro, e chiunque chatti con te può fidarsi di questo dispositivo.",
  "sec_device_verified_subtitle": "Firmato dalla tua identità digitale.",
  "sec_digital_identity": "Identità digitale",
  "sec_disable_key_storage_bullet_history":
      "Non avrai la cronologia dei messaggi cifrati sui nuovi dispositivi",
  "sec_disable_key_storage_bullet_recovery":
      "La chiave di recupero continuerà a confermare la tua identità digitale sui nuovi dispositivi",
  "sec_disable_key_storage_bullet_signed_out":
      "Perderai l’accesso ai messaggi cifrati se esci da Parallax su tutti i dispositivi",
  "sec_disable_key_storage_intro":
      "Eliminando l’archivio chiavi, le chiavi dei tuoi messaggi vengono rimosse dal server e si disattivano queste funzioni di sicurezza:",
  "sec_disable_key_storage_title":
      "Vuoi davvero disattivare l’archivio chiavi ed eliminarlo?",
  "sec_encrypted_keys_count":
      "{count, plural, one{La tua {count} chiave è cifrata} other{Le tue {count} chiavi sono cifrate}}",
  "sec_encryption": "Crittografia",
  "sec_enter_passphrase": "Inserisci passphrase",
  "sec_enter_recovery_key_desc":
      "Assicurati che nessuno possa vedere questo schermo. Funziona anche una chiave di sicurezza o una frase di sicurezza.",
  "sec_enter_recovery_key_title": "Inserisci la chiave di recupero",
  "sec_export": "Esporta",
  "sec_export_room_keys": "Esporta chiavi delle stanze",
  "sec_export_room_keys_subtitle": "Salvale in un file cifrato",
  "sec_exported_keys_count":
      "{count, plural, one{{count} chiave esportata} other{{count} chiavi esportate}}",
  "sec_exporting": "Esportazione…",
  "sec_finish_turning_off_key_storage":
      "Completa la disattivazione dell’archivio chiavi",
  "sec_go_back": "Indietro",
  "sec_identity_reset":
      "L’identità digitale di {name} {userId} è stata reimpostata. ",
  "sec_identity_verified_reset":
      "L’identità digitale verificata di {name} {userId} è stata reimpostata. ",
  "sec_import": "Importa",
  "sec_import_room_keys": "Importa chiavi delle stanze",
  "sec_import_room_keys_subtitle": "Ripristina le chiavi da un file esportato",
  "sec_imported_keys_count":
      "{total, plural, one{Importate {imported} di {total} chiave} other{Importate {imported} di {total} chiavi}}",
  "sec_importing": "Importazione…",
  "sec_incorrect_recovery_key":
      "Chiave di recupero errata oppure impossibile confermare l’identità. Riprova.",
  "sec_ive_approved_it": "L’ho approvato",
  "sec_key_error_bad_passphrase":
      "Impossibile decifrare questo file. Controlla la passphrase e riprova. Se è corretta, il file potrebbe essere stato modificato.",
  "sec_key_error_damaged": "Questo file di chiavi è incompleto o danneggiato.",
  "sec_key_error_export_generic":
      "Impossibile esportare le chiavi. Non è stato salvato nulla.",
  "sec_key_error_import_generic":
      "Impossibile importare le chiavi da questo file.",
  "sec_key_error_interrupted":
      "L’importazione si è interrotta prima del termine. {kept} Riprova per importare il resto.",
  "sec_key_error_invalid_content":
      "Il file è stato decifrato, ma non contiene chiavi delle stanze.",
  "sec_key_error_no_keys":
      "Su questo dispositivo non ci sono ancora chiavi delle stanze da esportare.",
  "sec_key_error_not_key_file":
      "Questo non è un file di chiavi delle stanze. Scegli un file esportato da Parallax, Element o un’altra app Matrix.",
  "sec_key_error_session_changed_export":
      "Hai effettuato la disconnessione o cambiato account, quindi non è stato esportato nulla.",
  "sec_key_error_session_changed_import":
      "Hai effettuato la disconnessione o cambiato account, quindi l’importazione si è interrotta. {kept}",
  "sec_key_error_too_large":
      "Questo file è troppo grande per essere un file di chiavi.",
  "sec_key_error_unavailable":
      "La crittografia è occupata o non disponibile. Completa eventuali verifiche o modifiche all’archivio chiavi, poi riprova.",
  "sec_key_error_unreadable": "Impossibile leggere questo file di chiavi.",
  "sec_key_error_unsupported":
      "Questo file di chiavi usa un formato non supportato da Parallax.",
  "sec_key_export_intro":
      "Questa procedura ti permette di esportare in un file locale le chiavi dei messaggi ricevuti nelle stanze cifrate. In futuro potrai importare il file in un altro client Matrix, che potrà così decifrare questi messaggi.",
  "sec_key_export_not_saved":
      "Il file non è stato salvato. Scegli dove salvarlo per completare.",
  "sec_key_export_save_failed":
      "Impossibile salvare il file. Prova un’altra posizione.",
  "sec_key_export_save_prompt": "Salva il file per completare l’esportazione.",
  "sec_key_export_saved_body":
      "Salvato come {fileName}. Conserva il file e la passphrase in un luogo sicuro ed elimina il file dopo averlo importato.",
  "sec_key_export_warning":
      "Chiunque possa leggere il file esportato potrà decifrare tutti i messaggi cifrati che puoi vedere, quindi conservalo con cura. Inserisci qui sotto una passphrase unica; serve solo a cifrare questo file e sarà necessaria per importarlo.",
  "sec_key_import_intro":
      "Questa procedura ti permette di importare le chiavi di crittografia esportate in precedenza da un altro client Matrix. Potrai poi decifrare tutti i messaggi che l’altro client poteva decifrare.",
  "sec_key_import_passphrase_hint":
      "Il file di esportazione è protetto da una passphrase. Inseriscila qui per decifrare il file.",
  "sec_key_import_skipped":
      "Le chiavi che avevi già o che non potevano essere usate sono state ignorate.",
  "sec_key_import_unlocked_note":
      "I messaggi sbloccati da queste chiavi vengono decifrati al caricamento. Le chiavi importate sono trattate come chiavi condivise da un altro dispositivo, non come verificate.",
  "sec_key_storage": "Archivio chiavi",
  "sec_key_storage_and_recovery": "Archivio chiavi e recupero",
  "sec_key_storage_deleted": "Archivio chiavi eliminato.",
  "sec_key_storage_incomplete_desc":
      "L’archivio chiavi è configurato solo in parte, ad esempio dopo una modifica interrotta.",
  "sec_key_storage_off_desc":
      "L’archivio chiavi è disattivato. I nuovi dispositivi non potranno leggere la cronologia cifrata.",
  "sec_key_storage_on": "L’archivio chiavi è attivo.",
  "sec_key_storage_on_desc":
      "Le chiavi dei messaggi sono salvate in un backup con crittografia end-to-end, così i nuovi dispositivi possono leggere la cronologia delle chat.",
  "sec_keys_kept":
      "{count, plural, =0{Nessuna chiave è stata importata.} one{{count} chiave importata finora viene conservata.} other{{count} chiavi importate finora vengono conservate.}}",
  "sec_later": "Più tardi",
  "sec_learn_more": "Scopri di più",
  "sec_new_recovery_key_active": "La tua nuova chiave di recupero è attiva",
  "sec_new_recovery_phrase_warning":
      "La tua nuova frase di recupero. Non condividerla con nessuno!",
  "sec_no_file_chosen": "Nessun file scelto",
  "sec_no_other_device_or_key":
      "Non hai accesso ad altri dispositivi verificati né a una chiave di recupero, quindi dovrai reimpostare la tua identità digitale per usare la messaggistica sicura su questo dispositivo.",
  "sec_old_recovery_key_partial":
      "La nuova chiave è attiva, ma alcuni segreti sono ancora leggibili anche con la vecchia. Cambia di nuovo la chiave più tardi per dismettere del tutto quella vecchia.",
  "sec_old_recovery_key_retired":
      "La tua vecchia chiave di recupero non funziona più.",
  "sec_open_browser": "Apri browser",
  "sec_other_identities_changed":
      "{count, plural, one{È cambiata anche l'identità di {count} altra persona.} other{Sono cambiate anche le identità di altre {count} persone.}}",
  "sec_passphrase_fair": "Discreta: una passphrase più lunga è più sicura",
  "sec_passphrase_strong": "Passphrase sicura",
  "sec_passphrase_weak": "Troppo debole: usa una passphrase più lunga e varia",
  "sec_passphrases_must_match": "Le passphrase devono coincidere",
  "sec_progress_collecting": "Raccolta delle chiavi…",
  "sec_progress_collecting_count": "Raccolta delle chiavi… {done} di {total}",
  "sec_progress_decrypting": "Controllo della passphrase e decifratura…",
  "sec_progress_encrypting": "Crittografia del file…",
  "sec_progress_importing": "Importazione delle chiavi…",
  "sec_progress_importing_count":
      "Importazione delle chiavi… {done} di {total}",
  "sec_progress_starting": "Avvio…",
  "sec_recovery": "Recupero",
  "sec_recovery_cannot_be_changed":
      "Non puoi modificare il recupero finché la tua identità non è completa in questo account.",
  "sec_recovery_key_confirmed_syncing":
      "Chiave di recupero confermata. In attesa della sincronizzazione della nuova firma di questo dispositivo…",
  "sec_recovery_key_instead_of_phrase":
      "Chiave di recupero (funziona al posto della frase che hai salvato):",
  "sec_recovery_key_or_passphrase_label": "Chiave di recupero o passphrase",
  "sec_recovery_not_setup_desc":
      "Configura il recupero per conservare la tua identità digitale e la cronologia delle chat se perdi tutti i dispositivi.",
  "sec_recovery_setup_desc":
      "La chiave di recupero ripristina la tua identità digitale e l'archivio delle chiavi se perdi l'accesso a tutti i dispositivi.",
  "sec_reenter_phrase_label": "Reinserisci la frase per confermare",
  "sec_reset_bullet_devices":
      "Tutti i dispositivi su cui hai effettuato l'accesso dovranno essere riconfermati",
  "sec_reset_bullet_history":
      "Perderai la cronologia dei messaggi memorizzata solo sul server",
  "sec_reset_bullet_kept":
      "I dati dell'account, i contatti, le preferenze e l'elenco delle chat verranno conservati",
  "sec_reset_bullet_others":
      "Gli altri utenti vedranno che la tua identità digitale è stata reimpostata",
  "sec_reset_confirm_dialog_body": "Questa operazione è irreversibile.",
  "sec_reset_confirm_dialog_title":
      "Vuoi davvero reimpostare la tua identità digitale?",
  "sec_reset_digital_identity": "Reimposta identità digitale",
  "sec_reset_digital_identity_subtitle":
      "Solo se hai perso la chiave di recupero e tutti i dispositivi verificati.",
  "sec_reset_done_body":
      "Sono stati configurati nuove chiavi di firma incrociata, un nuovo archivio segreto e un nuovo archivio delle chiavi. Verifica di nuovo gli altri tuoi dispositivi; le persone con cui chatti vedranno che la tua identità è stata reimpostata.",
  "sec_reset_done_title": "La tua identità digitale è stata reimpostata",
  "sec_reset_explain_note":
      "Reimposta la tua identità digitale solo se non hai accesso a un altro dispositivo verificato e non hai la chiave di recupero.",
  "sec_reset_explain_title":
      "Non riesci a confermare? Dovrai reimpostare la tua identità digitale.",
  "sec_reset_failed":
      "La reimpostazione non è stata completata. Controlla la password dell'account e la connessione, poi riprova. Conserva la nuova frase che hai salvato: se il server ha accettato parte della reimpostazione, servirà.",
  "sec_reset_form_title": "Reimposta la tua identità digitale",
  "sec_reset_in_progress_note":
      "Creazione di nuove chiavi di firma incrociata, dell'archivio segreto e dell'archivio delle chiavi. Tieni aperta Parallax.",
  "sec_reset_step_1":
      "1. Salva una nuova frase di recupero. Sostituisce la vecchia chiave di recupero e viene mostrata prima di qualsiasi modifica.",
  "sec_reset_step_2":
      "2. Digita {word} per confermare di aver capito che l'operazione non può essere annullata.",
  "sec_reset_step_3": "3. Inserisci la password dell'account per continuare.",
  "sec_resetting": "Reimpostazione…",
  "sec_room_keys": "Chiavi della stanza",
  "sec_room_keys_desc":
      "Conserva una copia delle chiavi dei messaggi protetta da passphrase, oppure importa chiavi esportate da Element o da un'altra app Matrix.",
  "sec_save_file": "Salva file",
  "sec_saved_phrase_outside_parallax":
      "Ho salvato questa frase fuori da Parallax",
  "sec_saved_recovery_credentials": "Ho salvato le mie credenziali di recupero",
  "sec_screen_protection_step_blocked":
      "La protezione dello schermo non è disponibile, quindi questo passaggio non è stato avviato.",
  "sec_screen_protection_unavailable":
      "La protezione dello schermo non è disponibile.",
  "sec_secure_messaging": "Messaggistica sicura",
  "sec_setup_desc_blocked":
      "Non è possibile completare qui in modo sicuro le chiavi esistenti. Conserva tutte le frasi di recupero che hai. Se non puoi recuperare nessun dispositivo o chiave, puoi reimpostare la tua identità digitale.",
  "sec_setup_desc_create":
      "Il tuo account non ha ancora un'identità digitale. Creane una per verificare i tuoi dispositivi e fare il backup delle chiavi dei messaggi. Per prima cosa salverai una frase di recupero.",
  "sec_setup_desc_repair":
      "Parte della tua identità esiste già. Inserisci la chiave di recupero o la passphrase per completare la configurazione senza sostituirla.",
  "sec_setup_desc_single_device":
      "Ci sono altri dispositivi connessi al tuo account. Puoi creare una nuova identità solo quando questo è l'unico dispositivo connesso. Disconnetti gli altri, poi ricontrolla.",
  "sec_setup_encryption": "Configura crittografia",
  "sec_setup_recovery": "Configura recupero",
  "sec_setup_secure_messaging": "Configura messaggistica sicura",
  "sec_status_unavailable": "Stato della sicurezza non disponibile",
  "sec_turn_on": "Attiva",
  "sec_turn_on_key_storage_desc":
      "Inserisci la chiave di recupero o la passphrase. Viene creato un nuovo backup, protetto dalla tua chiave di recupero attuale.",
  "sec_turn_on_key_storage_failed":
      "Impossibile attivare l'archivio delle chiavi. Controlla la chiave di recupero; non è stato reimpostato nulla.",
  "sec_turn_on_key_storage_title": "Attiva archivio delle chiavi",
  "sec_type_word_label": "Digita {word}",
  "sec_use_another_device": "Usa un altro dispositivo",
  "sec_use_recovery_key": "Usa chiave di recupero",
  "sec_verify": "Verifica",
  "sec_verify_again": "Verifica di nuovo",
  "sec_verify_this_device": "Verifica questo dispositivo",
  "sec_waiting_for_other_device":
      "Apri l'app su un altro dispositivo verificato e accetta la richiesta. Tieni aperti entrambi i dispositivi mentre confronti le emoji.",
  "sec_withdraw_verification": "Ritira verifica",
  "sec_yes_reset_now": "Sì, reimposta ora",
  "spaces_admin_add_rooms_title": "Aggiungi stanze",
  "spaces_admin_add_rooms_failed":
      "{count, plural, one{Impossibile aggiungere {count} stanza. Controlla le tue autorizzazioni e riprova.} other{Impossibile aggiungere {count} stanze. Controlla le tue autorizzazioni e riprova.}}",
  "spaces_admin_search_rooms_hint": "Cerca stanze",
  "spaces_admin_no_rooms_to_add": "Nessuna stanza da aggiungere",
  "spaces_admin_no_rooms_found": "Nessuna stanza trovata",
  "spaces_admin_no_rooms_to_add_message":
      "Qui appaiono le stanze di cui fai parte e che non sono ancora in questo spazio. Non è possibile aggiungere chat dirette e spazi.",
  "spaces_admin_add_room_access_footer":
      "L'aggiunta di una stanza non ne modifica l'accesso. Per cambiarlo, vai in Info stanza › Sicurezza e privacy.",
  "spaces_admin_member_count":
      "{count, plural, one{{count} membro} other{{count} membri}}",
  "spaces_admin_suggest_to_members": "Suggerisci ai membri dello spazio",
  "spaces_admin_add_rooms_button":
      "{count, plural, one{Aggiungi {count} stanza} other{Aggiungi {count} stanze}}",
  "spaces_admin_avatar_pick_failed":
      "Impossibile usare questa immagine. Provane un'altra.",
  "spaces_admin_the_space_fallback": "lo spazio",
  "spaces_admin_access_space_members": "Membri dello spazio",
  "spaces_admin_access_space_members_desc":
      "Chiunque faccia parte di {space} può entrare.",
  "spaces_admin_access_ask_to_join": "Accesso su richiesta",
  "spaces_admin_access_ask_to_join_space_desc":
      "Chiunque faccia parte di {space} può entrare, tutti gli altri devono richiedere l'accesso.",
  "spaces_admin_access_private": "Privato",
  "spaces_admin_access_private_room_desc":
      "Solo le persone invitate possono entrare. I messaggi sono crittografati end-to-end.",
  "spaces_admin_access_public": "Pubblico",
  "spaces_admin_access_public_desc":
      "Chiunque può entrare, comprese le persone esterne alla tua organizzazione.",
  "spaces_admin_access_private_space_desc":
      "Solo le persone invitate possono entrare.",
  "spaces_admin_access_ask_to_join_space_root_desc":
      "Chiunque può chiedere di entrare, ma un amministratore o un moderatore deve accettare la richiesta.",
  "spaces_admin_your_server_fallback": "il tuo server",
  "spaces_admin_new_room_title": "Nuova stanza",
  "spaces_admin_new_space_title": "Nuovo spazio",
  "spaces_admin_spaces_unavailable":
      "Gli spazi non sono disponibili per questo account.",
  "spaces_admin_choose_room_avatar": "Scegli avatar della stanza",
  "spaces_admin_choose_space_avatar": "Scegli avatar dello spazio",
  "spaces_admin_room_name_label": "Nome della stanza",
  "spaces_admin_space_name_label": "Nome dello spazio",
  "spaces_admin_add_name_hint": "Aggiungi nome…",
  "spaces_admin_topic_label": "Argomento (facoltativo)",
  "spaces_admin_add_description_hint": "Aggiungi descrizione…",
  "spaces_admin_who_has_access": "Chi ha accesso",
  "spaces_admin_address_section": "Indirizzo",
  "spaces_admin_address_footer":
      "Per la visibilità nell'elenco pubblico serve un indirizzo.",
  "spaces_admin_room_address_label": "Indirizzo della stanza",
  "spaces_admin_space_address_label": "Indirizzo dello spazio",
  "spaces_admin_invalid_address": "Indirizzo non valido",
  "spaces_admin_room_not_created": "Stanza non creata",
  "spaces_admin_space_not_created": "Spazio non creato",
  "spaces_admin_creation_not_confirmed": "Creazione non confermata",
  "spaces_admin_creation_not_confirmed_message":
      "La richiesta potrebbe essere già arrivata al tuo server. Controlla le tue stanze prima di riprovare.",
  "spaces_admin_room_created": "Stanza creata",
  "spaces_admin_space_created": "Spazio creato",
  "spaces_admin_sync_not_ready":
      "La sincronizzazione non è ancora pronta. Ricontrolla tra un attimo.",
  "spaces_admin_room_link_failed":
      "Non è stato ancora possibile aggiungerla allo spazio.",
  "spaces_admin_creation_in_progress":
      "È ancora in corso la creazione di una stanza",
  "spaces_admin_creation_in_progress_message":
      "Attendi il completamento della richiesta precedente.",
  "spaces_admin_creating": "Creazione…",
  "spaces_admin_create_room": "Crea stanza",
  "spaces_admin_create_space": "Crea spazio",
  "spaces_admin_leave_load_error":
      "Impossibile caricare le stanze di questo spazio. Controlla la connessione.",
  "spaces_admin_leave_anyway_title": "Abbandonare comunque?",
  "spaces_admin_leave_anyway_message":
      "Sei l'unico amministratore di {spaceName}. Se abbandoni, nessuno potrà cambiarne le impostazioni o gestirne le stanze.",
  "spaces_admin_leave_anyway": "Abbandona comunque",
  "spaces_admin_leave_room_failed": "Impossibile abbandonare {name}. Riprova.",
  "spaces_admin_leave_space_failed":
      "Impossibile abbandonare lo spazio. Riprova.",
  "spaces_admin_leave_space_title": "Abbandona spazio",
  "spaces_admin_leave_prepare_failed": "Impossibile preparare l'uscita",
  "spaces_admin_leave_only_admin_heading":
      "Sei l'unico amministratore di {spaceName}",
  "spaces_admin_leave_space_heading": "Abbandonare {spaceName}?",
  "spaces_admin_leave_assign_admin_warning":
      "Prima di abbandonare questo spazio devi nominare un altro amministratore.",
  "spaces_admin_leave_assign_admin_subtitle":
      "Altrimenti nessuno potrà gestirlo.",
  "spaces_admin_choose_admins": "Scegli amministratori",
  "spaces_admin_leave_select_rooms_footer":
      "Seleziona le stanze che vuoi abbandonare e di cui non sei l'unico amministratore.",
  "spaces_admin_rooms_selected_count":
      "{count, plural, one{{count} stanza selezionata} other{{count} stanze selezionate}}",
  "spaces_admin_deselect_all": "Deseleziona tutto",
  "spaces_admin_select_all": "Seleziona tutto",
  "spaces_admin_space_label": "Spazio",
  "spaces_admin_rooms_stay_in_title": "Stanze in cui resterai",
  "spaces_admin_rooms_stay_in_footer":
      "Non verrai rimosso da queste stanze perché sei l'unico amministratore.",
  "spaces_admin_room_admin_suffix": "{name} (amministratore)",
  "spaces_admin_leave_rooms_and_space":
      "{count, plural, one{Abbandona {count} stanza e lo spazio} other{Abbandona {count} stanze e lo spazio}}",
  "spaces_admin_manage_spaces_title": "Gestisci spazi",
  "spaces_admin_authorised_spaces_intro":
      "Spazi i cui membri possono entrare nella stanza senza invito.",
  "spaces_admin_your_spaces": "I tuoi spazi",
  "spaces_admin_other_spaces_not_member": "Altri spazi di cui non fai parte",
  "spaces_admin_unknown_space": "(Spazio sconosciuto)",
  "spaces_admin_no_spaces_to_choose": "Nessuno spazio tra cui scegliere",
  "spaces_admin_no_spaces_to_choose_message":
      "Aggiungi questa stanza a uno spazio di cui fai parte, poi riprova.",
  "spaces_admin_load_space_error":
      "Impossibile caricare questo spazio. Controlla la connessione.",
  "spaces_admin_update_suggestion_failed":
      "Impossibile aggiornare il suggerimento. Riprova.",
  "spaces_admin_move_room_failed": "Impossibile spostare la stanza. Riprova.",
  "spaces_admin_remove_room_confirm_title":
      "Rimuovere {roomName} da {spaceName}?",
  "spaces_admin_remove_room_confirm_message":
      "La rimozione di una stanza non ne modifica l'accesso. Per cambiarlo, vai in Info stanza › Sicurezza e privacy.",
  "spaces_admin_remove_room_failed":
      "Impossibile rimuovere la stanza. Riprova.",
  "spaces_admin_space_settings": "Impostazioni dello spazio",
  "spaces_admin_space_unavailable": "Spazio non disponibile",
  "spaces_admin_add_existing_rooms": "Aggiungi stanze esistenti",
  "spaces_admin_create_new_room": "Crea una nuova stanza",
  "spaces_admin_add_first_room": "Aggiungi la tua prima stanza",
  "spaces_admin_no_rooms_in_space": "Ancora nessuna stanza in questo spazio",
  "spaces_admin_manage_rooms_admin_footer":
      "Le stanze suggerite sono messe in evidenza ai membri dello spazio. Usa il menu per riordinare o rimuovere le stanze.",
  "spaces_admin_manage_rooms_readonly_footer":
      "Solo gli amministratori dello spazio possono aggiungere, rimuovere o riordinare le stanze.",
  "spaces_admin_room_count":
      "{count, plural, one{{count} stanza} other{{count} stanze}}",
  "spaces_admin_suggested_badge": "Suggerita",
  "spaces_admin_not_joined_badge": "Non ne fai parte",
  "spaces_admin_options_for_room": "Opzioni per {name}",
  "spaces_admin_remove_suggestion": "Rimuovi suggerimento",
  "spaces_admin_mark_as_suggested": "Segna come suggerita",
  "spaces_admin_move_up": "Sposta su",
  "spaces_admin_move_down": "Sposta giù",
  "spaces_admin_remove_from_space": "Rimuovi dallo spazio",
  "spaces_admin_error_name_length":
      "Il nome deve contenere da 1 a 255 caratteri. Riprova.",
  "spaces_admin_error_address_required":
      "L'accesso pubblico e quello su richiesta richiedono un indirizzo valido. Controllalo e riprova.",
  "spaces_admin_error_offline": "Accedi e connettiti, poi riprova.",
  "spaces_admin_error_encryption_unavailable":
      "La crittografia non è disponibile. Configurala prima di creare una stanza privata, poi riprova.",
  "spaces_admin_error_avatar_too_large":
      "Questa immagine è troppo grande per un avatar. Scegline una più piccola.",
  "spaces_admin_error_avatar_upload":
      "Impossibile caricare l'avatar. Riprova o rimuovilo.",
  "spaces_admin_error_session_changed": "La tua sessione è cambiata. Riprova.",
  "spaces_admin_error_choose_access":
      "Scegli chi può entrare nello spazio, poi riprova.",
  "spaces_admin_error_join_space_first":
      "Entra nello spazio prima di crearvi stanze.",
  "spaces_admin_error_no_add_permission":
      "Non hai l'autorizzazione per aggiungere stanze a questo spazio.",
  "spaces_admin_error_access_not_supported":
      "Il tuo server non supporta questo tipo di accesso. Scegline un altro.",
  "spaces_admin_explore_rooms": "Esplora stanze",
  "spaces_admin_manage_rooms": "Gestisci stanze",
  "spaces_admin_manage_rooms_subtitle":
      "Aggiungi, rimuovi, suggerisci e riordina le stanze di questo spazio",
  "spaces_admin_add_to_space": "Aggiungi a uno spazio",
  "spaces_admin_add_room_access_note":
      "L'aggiunta di una stanza non ne modifica l'accesso.",
  "spaces_admin_added_to_space": "Aggiunta a {spaceName}.",
  "spaces_admin_add_to_space_failed":
      "Impossibile aggiungere la stanza a {spaceName}. Riprova.",
  "qr_login_link_recovery_description":
      "Parallax condivide le tue chiavi di crittografia con il nuovo dispositivo, che risulta così subito verificato. Assicurati che nessuno possa vedere questo schermo.",
  "qr_login_enter_2_digit_code": "Inserisci il codice a 2 cifre",
  "qr_login_link_new_device": "Collega nuovo dispositivo",
  "qr_login_link_new_device_subtitle":
      "Accedi su un altro telefono con un codice QR",
  "qr_login_new_device_linked": "Nuovo dispositivo collegato.",
  "qr_login_link_intro_subtitle":
      "Accedi su un altro telefono scansionando un codice QR mostrato qui. Il nuovo dispositivo è verificato e può leggere la cronologia dei messaggi.",
  "qr_login_link_step_1": "Apri Parallax o Element X sull'altro dispositivo",
  "qr_login_link_step_2": "Seleziona “Accedi con codice QR”",
  "qr_login_link_step_3":
      "Scansiona il codice QR mostrato qui con l'altro dispositivo",
  "qr_login_show_qr_code": "Mostra codice QR",
  "qr_login_loading_qr_code": "Caricamento del codice QR…",
  "qr_login_qr_semantics_label": "Codice QR di accesso",
  "qr_login_enter_number_title":
      "Inserisci il numero mostrato sull’altro dispositivo",
  "qr_login_enter_number_subtitle":
      "Serve a verificare che la connessione all’altro dispositivo sia sicura.",
  "qr_login_finish_in_browser_title": "Completa nel browser",
  "qr_login_finish_in_browser_subtitle":
      "Conferma il nuovo accesso presso il fornitore del tuo account. Se mostra un codice, controlla che corrisponda a quello sull’altro dispositivo.",
  "qr_login_open_browser_again": "Riapri il browser",
  "qr_login_sharing_encryption_keys":
      "Condivisione delle chiavi di crittografia",
  "qr_login_secrets_error_title":
      "Impossibile leggere le chiavi di crittografia",
  "qr_login_secrets_error_subtitle":
      "Controlla la chiave di recupero e riprova. Per collegare un dispositivo, il recupero deve essere configurato in Impostazioni → Sicurezza.",
  "qr_login_error_cancelled_title": "Richiesta di accesso annullata",
  "qr_login_error_cancelled_subtitle":
      "L’accesso è stato annullato sull’altro dispositivo.",
  "qr_login_error_declined_title": "Accesso rifiutato",
  "qr_login_error_declined_subtitle":
      "L’accesso è stato rifiutato sull’altro dispositivo.",
  "qr_login_error_expired_title": "L’accesso non è stato completato in tempo",
  "qr_login_error_expired_subtitle": "Accesso scaduto. Riprova.",
  "qr_login_error_unsupported_title": "Codice QR non supportato",
  "qr_login_error_provider_unsupported_subtitle":
      "Il fornitore del tuo account non supporta l’accesso a un nuovo dispositivo con un codice QR.",
  "qr_login_error_linking_unsupported_subtitle":
      "L’altro dispositivo non supporta l’accesso a Parallax con un codice QR.",
  "qr_login_error_insecure_title": "Connessione non sicura",
  "qr_login_error_insecure_subtitle":
      "Non è stato possibile stabilire una connessione sicura con il nuovo dispositivo. I tuoi dispositivi esistenti sono ancora al sicuro, non devi preoccuparti.",
  "qr_login_error_check_code_title": "I numeri non corrispondono",
  "qr_login_error_check_code_subtitle":
      "Riprova e assicurati di inserire correttamente il codice a 2 cifre. Se i numeri continuano a non corrispondere, contatta il fornitore del tuo account.",
  "qr_login_error_something_went_wrong": "Qualcosa è andato storto",
  "qr_login_error_connection_lost_subtitle":
      "Potrebbe dipendere da problemi di rete o del server. Controlla la connessione a Internet.",
  "qr_login_error_unexpected_subtitle":
      "Si è verificato un errore imprevisto. Riprova.",
  "qr_login_error_other_not_signed_in_title":
      "Accesso non effettuato sull’altro dispositivo",
  "qr_login_error_other_not_signed_in_subtitle":
      "Accedi sull’altro dispositivo e riprova, oppure usa un dispositivo su cui hai già effettuato l’accesso.",
  "qr_login_windows_scanner_unavailable":
      "La scansione dei codici QR con la fotocamera non è ancora disponibile su Windows. Accedi con la password o la chiave di recupero, oppure scansiona questo codice dal telefono.",
  "qr_login_intro_title":
      "Apri Element o Parallax su un altro dispositivo per ottenere il codice QR",
  "qr_login_intro_subtitle":
      "Disponibile solo se il fornitore del tuo account lo supporta.",
  "qr_login_intro_step_1":
      "Apri Element su un computer oppure Parallax su un altro telefono",
  "qr_login_intro_step_2":
      "Fai clic sul tuo avatar (in Parallax, apri Impostazioni)",
  "qr_login_intro_step_3": "Seleziona “Collega nuovo dispositivo”",
  "qr_login_intro_step_4": "Scansiona il codice QR con questo dispositivo",
  "qr_login_ready_to_scan": "Inizia la scansione",
  "qr_login_camera_permission_title":
      "Consenti l’accesso alla fotocamera per scansionare il codice QR",
  "qr_login_camera_permission_subtitle":
      "Per continuare devi autorizzare Parallax a usare la fotocamera del dispositivo.",
  "qr_login_check_code_title":
      "Inserisci il numero qui sotto sull’altro dispositivo",
  "qr_login_check_code_subtitle":
      "Ti verrà chiesto di inserire le due cifre mostrate su questo dispositivo.",
  "qr_login_verification_code_title": "Il tuo codice di verifica",
  "qr_login_verification_code_subtitle":
      "Il fornitore del tuo account potrebbe chiedere questo codice per verificare l’accesso.",
  "qr_login_scan_title": "Scansiona il codice QR",
  "qr_login_establishing_connection": "Creazione di una connessione sicura",
  "qr_login_wrong_qr_code_title": "Codice QR errato",
  "qr_login_wrong_qr_code_subtitle":
      "Usa il codice QR mostrato sull’altro dispositivo.",
  "qr_login_what_now": "E adesso?",
  "qr_login_insecure_step_1":
      "Prova ad accedere di nuovo con un codice QR, nel caso fosse un problema di rete",
  "qr_login_insecure_step_2":
      "Se il problema si ripresenta, prova un’altra rete Wi-Fi o usa i dati mobili al posto del Wi-Fi",
  "qr_login_insecure_step_3": "Se non funziona, accedi manualmente",
  "qr_login_waiting_other_device": "In attesa dell’altro dispositivo",
  "backend_error_init_storage":
      "Impossibile inizializzare l’archivio locale di Matrix o la crittografia.",
  "backend_error_outbox_open_failed":
      "Impossibile aprire la posta in uscita cifrata. Nessun messaggio salvato è stato sostituito.",
  "backend_error_reauthenticate":
      "Accedi di nuovo per ricollegare la sessione Matrix esistente.",
  "backend_failure_account_reconnecting": "l’account si stava riconnettendo",
  "backend_failure_cannot_edit": "quel messaggio non può più essere modificato",
  "backend_failure_devices_unapproved":
      "i nuovi dispositivi non sono stati approvati",
  "backend_failure_encryption_recipients":
      "impossibile confermare chi può leggerlo (crittografia)",
  "backend_failure_no_connection": "nessuna connessione al server",
  "backend_failure_not_acknowledged": "il server non l’ha confermato",
  "backend_failure_not_in_room": "non fai più parte di questa stanza",
  "backend_failure_rate_limited": "il server ha chiesto di rallentare",
  "backend_failure_reconnecting": "riconnessione all’account ancora in corso",
  "backend_failure_reply_unavailable":
      "il messaggio a cui hai risposto non è disponibile",
  "backend_failure_server_refused": "il server l’ha rifiutato",
  "backend_failure_sign_in_again": "devi accedere di nuovo",
  "backend_failure_still_sending":
      "era ancora in corso l’invio di un altro messaggio",
  "backend_failure_timeout": "il server ha impiegato troppo tempo",
  "backend_failure_too_large": "troppo grande per il server",
  "backend_failure_undo_save_failed": "impossibile salvare l’annullamento",
  "backend_failure_unknown": "errore sconosciuto",
  "backend_preview_chat_theme_changed": "Tema della chat cambiato",
  "backend_preview_deleted_message": "Messaggio eliminato",
  "backend_preview_encrypted_message": "Messaggio cifrato",
  "backend_preview_file": "File",
  "backend_preview_photo": "Foto",
  "backend_preview_sender_you": "Tu",
  "backend_preview_sent_file": "{sender} ha inviato un file",
  "backend_preview_sent_photo": "{sender} ha inviato una foto",
  "backend_preview_sent_video": "{sender} ha inviato un video",
  "backend_preview_video": "Video",
  "backend_push_action_mark_as_read": "Segna come letto",
  "backend_push_active_firebase":
      "Dispositivo registrato. La consegna delle notifiche push non è stata verificata.",
  "backend_push_active_in_app_android_foreground":
      "Le notifiche sono attive, ma Android non ha consentito la connessione in background, quindi arrivano solo mentre Parallax è in esecuzione.",
  "backend_push_active_in_app_apple_foreground":
      "Le notifiche sono attive. Arrivano mentre Parallax è in esecuzione; iPhone, iPad e Mac non consentono la connessione permanente in background usata da Android.",
  "backend_push_active_in_app_background":
      "Le notifiche sono attive. Parallax resta connesso al tuo homeserver in background.",
  "backend_push_active_unified_push":
      "Le notifiche sono attive tramite UnifiedPush con {host}.",
  "backend_push_channel_description":
      "Avvisi generici dei messaggi di Parallax",
  "backend_push_cleanup_failed":
      "Le notifiche push sono disattivate su questo dispositivo, ma la pulizia non è riuscita. Riprova prima di uscire dall’account; se necessario, rimuovi il pusher di questo dispositivo dalle impostazioni del tuo homeserver.",
  "backend_push_error_firebase_start":
      "Impossibile avviare le notifiche push. Controlla l’app Android di Firebase, l’abbinamento tra gateway e progetto, l’autorizzazione e la connessione all’homeserver. Nessuna consegna confermata.",
  "backend_push_error_in_app_start":
      "Impossibile avviare le notifiche. Consenti le notifiche per Parallax in {settings}, poi riprova.",
  "backend_push_error_no_gateway":
      "Nessun gateway push Matrix utilizzabile trovato per questo endpoint.",
  "backend_push_error_setup_unconfirmed":
      "{message} Nessuna consegna confermata.",
  "backend_push_error_stopped":
      "Le notifiche push si sono interrotte dopo un errore di registrazione o di notifica. Riprova la pulizia, controlla la configurazione e riattivale.",
  "backend_push_error_unified_push_start":
      "Impossibile avviare UnifiedPush. Controlla l’app distributore (ad esempio ntfy), il suo gateway Matrix, l’autorizzazione alle notifiche e la connessione all’homeserver. Nessuna consegna confermata.",
  "backend_push_issue_app_id":
      "Imposta un ID app del pusher Matrix in formato DNS inverso che corrisponda al tuo gateway (massimo 64 caratteri).",
  "backend_push_issue_choose_distributor":
      "Scegli un distributore UnifiedPush installato.",
  "backend_push_issue_firebase_app_id":
      "L’ID app Android di Firebase deve appartenere all’ID mittente di messaggistica indicato. Usa lo stesso progetto Firebase del tuo gateway.",
  "backend_push_issue_firebase_options":
      "Inserisci le tue FirebaseOptions: chiave API, ID app Android, ID mittente di messaggistica e ID progetto.",
  "backend_push_issue_gateway_path":
      "L’URL del gateway deve terminare con /_matrix/push/v1/notify.",
  "backend_push_issue_gateway_url":
      "Imposta l’URL HTTPS del tuo gateway push Matrix (senza credenziali, query o frammento).",
  "backend_push_notification_body": "Apri Parallax per leggere i messaggi.",
  "backend_push_notification_title": "Nuovo messaggio",
  "backend_push_provider_built_in": "Integrato",
  "backend_push_status_blocked_android":
      "Le notifiche sono bloccate. Consentile nelle impostazioni dell’app su Android, poi riattiva le notifiche push.",
  "backend_push_status_blocked_in_app":
      "Le notifiche sono bloccate. Consentile per Parallax in {settings}, poi riattivale.",
  "backend_push_status_configured_off":
      "Configurate ma disattivate. Rivedi il consenso per attivare le notifiche push.",
  "backend_push_status_disabled":
      "Le notifiche push sono disattivate. Non sono consentite nuove registrazioni o navigazioni.",
  "backend_push_status_off":
      "Le notifiche push sono disattivate. Usa solo il tuo gateway e il tuo progetto Firebase.",
  "backend_push_status_registering_device":
      "Richiesta dell’autorizzazione alle notifiche e registrazione del dispositivo…",
  "backend_push_status_registering_unified_push":
      "Richiesta dell’autorizzazione alle notifiche e registrazione con il distributore UnifiedPush…",
  "backend_push_status_signed_out":
      "Accedi a un account Matrix prima di attivare le notifiche push.",
  "backend_push_status_turning_on": "Attivazione delle notifiche…",
  "backend_push_status_updating": "Aggiornamento della registrazione push…",
  "backend_room_address_in_use":
      "Questo indirizzo della stanza è già in uso. Scegline un altro.",
  "backend_room_creation_encryption_unavailable":
      "La crittografia non è disponibile. Configurala o disattiva esplicitamente “Stanza cifrata”, poi riprova.",
  "backend_room_creation_invalid_name":
      "Il nome della stanza deve avere da 1 a 255 caratteri. Riprova.",
  "backend_room_creation_rejected":
      "Il server ha rifiutato questa richiesta. Controlla le impostazioni o le autorizzazioni, poi riprova.",
  "backend_room_creation_sign_in_first":
      "Accedi e connettiti prima di creare una stanza, poi riprova.",
  "backend_room_details_unavailable": "Dettagli della stanza non disponibili",
  "backend_system_settings_android": "Impostazioni di Android",
  "backend_system_settings_browser": "le impostazioni del browser",
  "backend_system_settings_ios": "l’app Impostazioni",
  "backend_system_settings_macos": "Impostazioni di Sistema",
  "backend_system_settings_windows": "Impostazioni di Windows",
  "backend_unable_to_decrypt": "🔒 Impossibile decifrare questo messaggio",
  "backend_verification_step_failed":
      "Impossibile completare questo passaggio. Riprova o annulla.",
  "room_media_could_not_load_room_details":
      "Impossibile caricare i dettagli della stanza. Controlla la connessione e riprova.",
  "room_media_invitations_sent":
      "{count, plural, one{Invito inviato.} other{{count} inviti inviati.}}",
  "room_media_could_not_open_sharing": "Impossibile aprire la condivisione.",
  "room_media_could_not_update_favourites":
      "Impossibile aggiornare i preferiti. Riprova.",
  "room_media_failed_unmuting_room":
      "Impossibile riattivare l’audio di questa stanza. Riprova.",
  "room_media_failed_muting_room":
      "Impossibile silenziare questa stanza. Riprova.",
  "room_media_space_settings": "Impostazioni dello spazio",
  "room_media_room_info": "Info stanza",
  "room_media_back_to_room": "Torna alla stanza",
  "room_media_edit_details": "Modifica dettagli",
  "room_media_refresh_room_details": "Aggiorna dettagli della stanza",
  "room_media_room_details_unavailable":
      "Dettagli della stanza non disponibili",
  "room_media_people_count":
      "{count, plural, one{{count} persona} other{{count} persone}}",
  "room_media_badge_space": "Spazio",
  "room_media_encrypted": "Cifrata",
  "room_media_not_encrypted": "Non cifrata",
  "room_media_public_space": "Spazio pubblico",
  "room_media_public_room": "Stanza pubblica",
  "room_media_unfavourite": "Togli dai preferiti",
  "room_media_favourite": "Preferita",
  "room_media_unmute": "Riattiva audio",
  "room_media_mute": "Silenzia",
  "room_media_call": "Chiama",
  "room_media_invite": "Invita",
  "room_media_topic": "Argomento",
  "room_media_add_topic": "Aggiungi argomento",
  "room_media_people": "Persone",
  "room_media_requests_to_join": "Richieste di accesso",
  "room_media_roles_permissions": "Ruoli e autorizzazioni",
  "room_media_notifications_default": "Predefinita · {mode}",
  "room_media_notifications_custom": "Personalizzata · {mode}",
  "room_media_security_privacy": "Sicurezza e privacy",
  "room_media_message_encryption_enabled": "Crittografia dei messaggi attiva",
  "room_media_message_encryption_subtitle":
      "I messaggi sono protetti da lucchetti. Solo tu e i destinatari avete le chiavi uniche per aprirli.",
  "room_media_report_room": "Segnala stanza",
  "room_media_leave_space": "Esci dallo spazio",
  "room_media_leave_conversation": "Esci dalla chat",
  "room_media_leave_room": "Esci dalla stanza",
  "room_media_account_changed": "Account cambiato",
  "room_media_joining_room": "Ingresso nella stanza…",
  "room_media_join_not_confirmed": "Ingresso non confermato",
  "room_media_join_account_changed_body":
      "Chiudi questa finestra e riapri la stanza con il tuo account attuale.",
  "room_media_join_waiting_body":
      "In attesa della consegna e della sincronizzazione della stanza, fino a 30 secondi. Puoi interrompere l’attesa.",
  "room_media_join_unconfirmed_body":
      "La richiesta potrebbe aver già raggiunto il server. Controlla di nuovo per recuperare l’ingresso esistente. Se il server l’ha rifiutata, potrebbe servire un invito.",
  "room_media_stop_waiting": "Interrompi attesa",
  "room_media_chat_picture_subtitle":
      "Immagine della chat · visibile solo su questo telefono",
  "room_media_change_picture": "Cambia immagine",
  "room_media_choose_picture": "Scegli immagine",
  "room_media_remove_picture": "Rimuovi immagine",
  "room_media_app_logo_ellipsis": "Logo dell’app…",
  "room_media_app_logo_menu_subtitle":
      "Quale logo mostrare quando la chat non ha un’immagine",
  "room_media_invalid_picture_file":
      "Questo file non è un’immagine leggibile dall’app.",
  "room_media_could_not_update_picture":
      "Impossibile aggiornare l’immagine di questa chat.",
  "room_media_logo_automatic": "Automatico",
  "room_media_logo_none": "Nessun logo — mostra la lettera",
  "room_media_app_logo": "Logo dell’app",
  "room_media_app_logo_picker_subtitle":
      "Usato quando questa chat non ha un’immagine e Loghi delle app è attivo in Impostazioni → Aspetto.",
  "room_media_logo_nothing_detected": "Nessuna app rilevata per questa chat",
  "room_media_logo_detected": "Rilevata: {network}",
  "room_media_sync_issue_network":
      "Impossibile raggiungere il tuo homeserver. Controlla la connessione e riprova.",
  "room_media_sync_issue_homeserver":
      "Il tuo homeserver ha rifiutato la sincronizzazione delle stanze. Riprova.",
  "room_media_sync_issue_processing":
      "Impossibile elaborare gli aggiornamenti delle stanze. Riprova.",
  "room_media_sync_large_accounts":
      "Gli account grandi potrebbero richiedere un po’ più di tempo.",
  "room_media_sync_failed": "Impossibile sincronizzare le stanze",
  "room_media_syncing_rooms": "Sincronizzazione delle stanze…",
  "room_media_retry_sync": "Riprova a sincronizzare",
  "room_media_pause": "Pausa",
  "room_media_play": "Riproduci",
  "room_media_session_ended": "Questa sessione multimediale è terminata.",
  "room_media_could_not_open": "Impossibile aprire il contenuto.",
  "room_media_open_failed_detail":
      "Il file potrebbe non essere disponibile, essere troppo grande o non essere supportato su questo dispositivo.",
  "room_media_attachment_fallback": "Allegato",
  "room_media_image_semantic_label":
      "Immagine: {name}. Avvicina o allontana le dita per lo zoom.",
  "room_media_close_media": "Chiudi contenuto",
  "room_media_reaction_to_photo_suffix": " alla foto {number}",
  "room_media_could_not_load_receipts":
      "Impossibile caricare le conferme di lettura.",
  "room_media_read_receipts": "Conferme di lettura",
  "room_media_read_receipts_description":
      "Ultime conferme condivise per questo messaggio. Se mancano, non significa che il messaggio non sia stato letto.",
  "room_media_receipts_account_changed":
      "Account cambiato. Riapri le conferme di lettura.",
  "room_media_receipts_unavailable":
      "Le conferme di lettura non sono disponibili per questo account.",
  "room_media_no_read_receipts":
      "Nessuna conferma di lettura condivisa per questo messaggio.",
  "room_media_file_too_large": "Scegli un file inferiore a 100 MB.",
  "room_media_send_file_title": "Inviare il file?",
  "room_media_send_file_action": "Invia file",
  "room_media_file_upload_failed":
      "Caricamento del file non riuscito. Potrebbe essere stato inviato.",
  "room_media_file_saved": "File salvato.",
  "room_media_could_not_save_attachment":
      "Impossibile salvare questo allegato.",
  "room_media_max_photos": "Seleziona al massimo 10 foto.",
  "room_media_photo_count":
      "{count, plural, one{{count} foto} other{{count} foto}}",
  "room_media_photos_order_hint":
      "Le foto vengono inviate in ordine. Tocca l’icona di modifica per ritagliare, ruotare o annotare una foto. Se un caricamento non riesce, le foto precedenti possono restare nella stanza.",
  "room_media_edit_photo_number": "Modifica foto {number}",
  "room_media_send_photos": "Invia foto",
  "room_media_photo_upload_failed":
      "Caricamento delle foto non riuscito. Alcune foto potrebbero essere state inviate.",
  "room_media_attachments_max_size":
      "Gli allegati non possono superare i 100 MB.",
  "room_media_attachment_empty": "L’allegato selezionato è vuoto.",
  "room_media_no_recording_produced":
      "Il microfono non ha prodotto alcuna registrazione.",
  "room_media_voice_preview_size":
      "Le anteprime vocali devono essere comprese tra 1 byte e 100 MB.",
  "room_media_tap_to_open_image": "Tocca per aprire l’immagine",
  "room_media_image_unavailable": "Immagine non disponibile",
  "room_media_loading_image": "Caricamento immagine…",
};
