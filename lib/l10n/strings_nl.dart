// Dutch UI strings for Parallax.
const stringsNl = <String, String>{
  "account": "Account",
  "notifications": "Meldingen",
  "appearance": "Weergave",
  "chats": "Chats",
  "media": "Media",
  "privacy": "Privacy",
  "security": "Beveiliging",
  "advanced": "Geavanceerd",
  "about": "Over & hulp",
  "signOut": "Uitloggen",
  "language": "Taal",
  "systemDefault": "Systeemstandaard",
  "search": "Zoeken",
  "newChat": "Nieuwe chat",
  "settings": "Instellingen",
  "rooms": "Kamers",
  "common_cancel": "Annuleren",
  "common_back": "Terug",
  "common_retry": "Opnieuw",
  "common_save": "Opslaan",
  "common_saving": "Opslaan…",
  "common_close": "Sluiten",
  "common_try_again": "Probeer opnieuw",
  "common_delete": "Verwijderen",
  "common_accept": "Accepteren",
  "common_decline": "Weigeren",
  "common_reject": "Afwijzen",
  "common_done": "Klaar",
  "common_refresh": "Vernieuwen",
  "common_share": "Delen",
  "common_clear": "Wissen",
  "common_copy": "Kopiëren",
  "common_remove": "Verwijderen",
  "common_add": "Toevoegen",
  "common_create": "Aanmaken",
  "common_continue": "Doorgaan",
  "common_ok": "OK",
  "common_got_it": "Begrepen",
  "common_open": "Openen",
  "common_leave": "Verlaten",
  "common_join": "Deelnemen",
  "common_send": "Versturen",
  "common_reply": "Antwoorden",
  "common_forward": "Doorsturen",
  "common_reset": "Herstellen",
  "common_apply": "Toepassen",
  "common_skip": "Overslaan",
  "common_no": "Nee",
  "common_off": "Uit",
  "common_loading": "Laden…",
  "common_load_more": "Meer laden",
  "common_check_again": "Opnieuw controleren",
  "common_password": "Wachtwoord",
  "common_message": "Bericht",
  "common_messages": "Berichten",
  "common_message_removed": "Bericht verwijderd",
  "common_emoji": "Emoji",
  "common_could_not_save_setting":
      "Deze instelling kan niet worden opgeslagen.",
  "common_something_went_wrong": "Er is iets misgegaan.",
  "common_dismiss": "Negeren",
  "core_push_unavailable":
      "Pushmeldingen zijn niet beschikbaar: de lokale opslag voor meldingen kon niet worden gewist. Push blijft uit. Probeer het opnieuw om de meldingsinstellingen in te schakelen.",
  "core_startup_storage_error":
      "De lokale Matrix-opslag of versleuteling kon niet worden gestart. Probeer het opnieuw. Blijft dit gebeuren, controleer dan de opslag en machtigingen van je apparaat.",
  "core_push_cleanup_failed":
      "Push opschonen is mislukt. Probeer het opnieuw voordat je push inschakelt of uitlogt. Mogelijk moet je de pusher van dit apparaat op je homeserver verwijderen.",
  "core_push_room_unavailable":
      "Je neemt niet deel aan de kamer van deze melding of de kamer is niet beschikbaar.",
  "core_push_room_open_failed":
      "De kamer van de melding kan niet worden geopend. Probeer het opnieuw.",
  "core_push_room_resolve_failed":
      "De kamer van de melding kan niet worden gevonden. Vernieuw en probeer het opnieuw.",
  "core_retry_notifications": "Meldingen opnieuw proberen",
  "core_could_not_start": "Parallax kan niet worden gestart",
  "login_error_invalid_provider":
      "Voer een Matrix-ID, servernaam of HTTPS-URL in.",
  "login_error_discover_failed":
      "Er zijn geen inlogopties gevonden. Controleer de provider en je verbinding.",
  "login_error_browser_failed":
      "Het inloggen via de browser is niet voltooid. Je kunt het opnieuw proberen.",
  "login_error_provider_mismatch":
      "Deze Matrix-ID hoort bij {domain}. Kies Anders en voer die provider in om daar in te loggen.",
  "login_error_sign_in_failed":
      "Inloggen is niet gelukt. Controleer je server, inloggegevens en verbinding.",
  "login_eyebrow": "Matrix-berichten, met diepgang",
  "login_headline_wide": "Elke invalshoek van\nhet gesprek.",
  "login_headline": "Elke invalshoek\nvan het\ngesprek.",
  "login_tagline":
      "Parallax houdt je gesprekken dichtbij: versleuteld, snel en warm.",
  "login_panel_heading": "INLOGGEN BIJ MATRIX",
  "login_account_provider": "Accountprovider",
  "login_matrix_org_description":
      "Matrix.org is een grote, gratis server op het openbare Matrix-netwerk voor veilige, gedecentraliseerde communicatie, beheerd door de Matrix.org Foundation.",
  "login_provider_other": "Anders",
  "login_provider_other_description":
      "Gebruik een andere accountprovider, zoals je eigen privéserver of een werkaccount.",
  "login_about_to_sign_in": "Je gaat inloggen bij {host}",
  "login_homeserver_label": "Homeserver",
  "login_homeserver_or_id_label": "Homeserver-URL of Matrix-ID",
  "login_homeserver_url_label": "Homeserver-URL",
  "login_homeserver_helper":
      "Heb je een account van je bedrijf of een community? Voer dan het adres daarvan in (voorbeeld: bedrijfsnaam.com).",
  "login_validate_provider": "Voer een Matrix-ID of HTTPS-homeserver in",
  "login_validate_https_url": "Voer een HTTPS-URL van een homeserver in",
  "login_find_options": "Inlogopties zoeken",
  "login_continue_sso": "Doorgaan met SSO",
  "login_continue_oidc": "Doorgaan met OpenID Connect",
  "login_no_supported_methods":
      "De server biedt geen ondersteunde inlogmethoden aan.",
  "login_username_label": "Matrix-ID of gebruikersnaam",
  "login_validate_username": "Voer je gebruikersnaam in",
  "login_hide_password": "Wachtwoord verbergen",
  "login_show_password": "Wachtwoord tonen",
  "login_validate_password": "Voer je wachtwoord in",
  "login_connecting": "Verbinden…",
  "login_submit": "Matrix betreden",
  "login_qr_code": "Inloggen met QR-code",
  "login_footer_features":
      "Kies een van de inlogmethoden die je provider aanbiedt. Na het inloggen in de browser kom je terug in deze app.",
  "login_footer_basic": "Je account moet al bestaan op de homeserver.",
  "settings_connected_to_matrix": "VERBONDEN MET MATRIX",
  "settings_matrix_account": "Matrix-account",
  "settings_security_restore_required": "Herstel vereist op dit apparaat",
  "settings_security_setup_account": "Stel versleuteling in voor dit account",
  "settings_security_finish_identity":
      "Rond het instellen van je identiteit af",
  "settings_security_needs_attention": "Versleuteling vraagt je aandacht",
  "settings_security_subtitle": "Sleutels, herstel, verificatie",
  "settings_eyebrow": "Maak het van jou",
  "settings_account_subtitle": "Profiel, apparaten, verwijdering",
  "settings_notifications_subtitle": "Chats, vermeldingen en oproepen",
  "settings_appearance_theme_summary": "Thema: {theme}",
  "settings_chats_subtitle": "Verzenden ongedaan maken, reacties, emoji",
  "settings_media_subtitle": "Miniaturen en uploadkwaliteit",
  "settings_privacy_subtitle": "Schermvergrendeling, leesbevestigingen",
  "settings_advanced_subtitle": "Oproepen, links en serverconfiguratie",
  "settings_about_subtitle": "Versie, licenties, feedback",
  "settings_version_footer":
      "Parallax {version} · Elke invalshoek van het gesprek.",
  "settings_account_manage": "Account beheren",
  "settings_account_profile_password": "Profiel en wachtwoord",
  "settings_account_profile_password_sub": "Weergavenaam, avatar en wachtwoord",
  "settings_account_eyebrow": "Wie je bent",
  "settings_account_profile_group": "Profiel",
  "settings_account_devices_group": "Apparaten",
  "settings_account_devices_sub": "Deze en andere sessies",
  "settings_account_danger_zone": "Gevarenzone",
  "settings_account_danger_footer":
      "Het verwijderen van je account kan niet ongedaan worden gemaakt. Wil je van account wisselen, log dan uit via het hoofdscherm van Instellingen.",
  "settings_account_delete": "Account verwijderen",
  "settings_account_delete_sub":
      "Deactiveer je account op deze homeserver definitief",
  "settings_chats_eyebrow": "Zeg het op jouw manier",
  "settings_chats_touch_group": "Aanraken",
  "settings_media_eyebrow": "Foto’s, video’s en bestanden",
  "settings_media_in_chats_group": "In chats",
  "settings_privacy_eyebrow": "Jouw zaken",
  "settings_privacy_this_device_group": "Dit apparaat",
  "settings_privacy_screen_lock": "Schermvergrendeling",
  "settings_privacy_pin_biometric": "Ontgrendelen met PIN en biometrie",
  "settings_privacy_pin": "PIN",
  "settings_privacy_activity_group": "Activiteit",
  "settings_privacy_invites_blocking_group": "Uitnodigingen en blokkeren",
  "settings_privacy_blocked_users": "Geblokkeerde gebruikers",
  "settings_privacy_blocked_users_sub":
      "Mensen van wie je de berichten niet ziet",
  "settings_advanced_eyebrow": "Onder de motorkap",
  "settings_advanced_required_group": "Vereist voor geavanceerde functies",
  "settings_advanced_required_footer":
      "Optionele toevoegingen voor je eigen homeserver. Voor gewone chats is geen eigen server nodig.",
  "settings_advanced_server_setup": "Server en bridges instellen",
  "settings_advanced_server_setup_sub":
      "Videominiaturen, compatibiliteit en installatie-instructies",
  "appearance_could_not_save_pref":
      "Deze voorkeur kan niet worden opgeslagen. Probeer het opnieuw.",
  "appearance_double_tap_reaction": "Reactie bij dubbeltikken",
  "appearance_more_emoji": "Meer emoji…",
  "appearance_single_emoji_required": "Kies één standaardemoji.",
  "appearance_font": "Lettertype",
  "appearance_text_size": "Tekstgrootte",
  "appearance_percent_semantic": "{percent} procent",
  "appearance_compact_layout": "Compacte indeling",
  "appearance_compact_layout_sub":
      "Minder ruimte tussen berichten in gesprekken.",
  "appearance_sync_all_devices": "Dezelfde instellingen op alle apparaten",
  "appearance_sync_all_devices_sub":
      "Gebruikt je Matrix-account. Je thema, lettertype, chatkleuren en achtergronden, en je instellingen voor chats, media, privacy en meldingen gelden op al je apparaten. Tekstgrootte, app-vergrendeling en hoe meldingen binnenkomen blijven per apparaat ingesteld. Als je dit inschakelt, worden de instellingen van je andere apparaten overgenomen.",
  "appearance_show_chat_themes": "Chatthema’s tonen",
  "appearance_show_chat_themes_sub":
      "Ballonkleuren en achtergronden die andere Parallax-gebruikers voor iedereen in een chat instellen. Je eigen keuze voor een chat gaat altijd voor.",
  "appearance_chat_row_style": "Stijl van chatrijen",
  "appearance_chat_row_style_sub":
      "Kaarten, een eenvoudige lijst of compacte rijen waarin meer chats passen.",
  "appearance_row_style_cards": "Kaarten",
  "appearance_row_style_list": "Lijst",
  "appearance_row_style_compact": "Compact",
  "appearance_message_preview": "Berichtvoorbeeld",
  "appearance_message_preview_sub":
      "Hoeveel elke chat van het laatste bericht toont: niets, één regel of twee.",
  "appearance_preview_none": "Geen",
  "appearance_preview_small": "Kort",
  "appearance_preview_long": "Lang",
  "appearance_show_all_home_options": "Alle opties op het startscherm tonen",
  "appearance_show_all_home_options_sub":
      "Houd filters, spaces en mappen boven je chats. Als dit uit staat, vind je ze bovenaan in het optiemenu.",
  "appearance_app_logos": "App-logo’s in plaats van letters",
  "appearance_app_logos_sub":
      "Chats zonder afbeelding tonen de app waar ze vandaan komen: WhatsApp, Messenger, Google Messages, Discord, LinkedIn, Xbox of Matrix. Houd een chat ingedrukt om je eigen afbeelding in te stellen.",
  "appearance_double_tap_reaction_sub":
      "Dubbeltik op een bericht om te reageren.",
  "appearance_haptic_feedback": "Haptische feedback",
  "appearance_haptic_feedback_sub":
      "Trilt als je een bericht ingedrukt houdt, iets verstuurt, reageert of een filter kiest. Volgt ook de instelling voor aanraakfeedback van je telefoon.",
  "appearance_show_media_timeline": "Media in tijdlijn tonen",
  "appearance_show_media_timeline_sub":
      "Je kunt verborgen media altijd tonen door erop te tikken. Het laden van media verbruikt data.",
  "appearance_media_always_show": "Altijd tonen",
  "appearance_media_private_rooms": "Tonen in privékamers",
  "appearance_media_always_hide": "Altijd verbergen",
  "appearance_send_read_receipts": "Leesbevestigingen versturen",
  "appearance_send_read_receipts_sub":
      "Laat anderen weten wanneer je berichten hebt gelezen. Als dit uit staat, zijn bevestigingen alleen zichtbaar voor je eigen account.",
  "appearance_send_typing": "Typmeldingen versturen",
  "appearance_send_typing_sub":
      "Laat anderen zien wanneer je typt. Wordt nooit verstuurd in versleutelde kamers.",
  "appearance_hide_invite_avatars": "Avatars verbergen in kameruitnodigingen",
  "appearance_hide_invite_avatars_sub":
      "Laad geen afbeeldingen van mensen en kamers die je uitnodigen totdat je accepteert.",
  "appearance_theme_group": "Thema",
  "appearance_match_system": "Systeem volgen",
  "appearance_match_system_caption":
      "Parallax of Parallax Day, afhankelijk van je apparaat",
  "appearance_eyebrow": "Kies je frequentie",
  "appearance_themes_group": "Thema’s",
  "appearance_reading_group": "Lezen",
  "appearance_home_screen_group": "Startscherm",
  "theme_parallax_day_label": "Parallax Day",
  "theme_ultraviolet_label": "Ultraviolet",
  "theme_ember_label": "Avondgloed",
  "theme_daylight_label": "Dageraad",
  "theme_parallax_caption": "Gloeiende inkt · vermiljoen · amber",
  "theme_parallax_day_caption": "Warm papier · vermiljoen · roest",
  "theme_ultraviolet_caption": "Elektrisch violet · mint",
  "theme_ember_caption": "Middernachtinkt · warm koraal",
  "theme_daylight_caption": "Zacht ivoor · kobalt",
  "security_restore_identity_title": "Versleutelingsidentiteit herstellen",
  "security_restore_identity_desc":
      "Voer je bestaande herstelsleutel of wachtwoordzin in. Parallax slaat deze niet op. Deel deze nooit.",
  "security_screen_protection_unavailable":
      "Schermbeveiliging is niet beschikbaar.",
  "security_repair_title": "Onvolledige identiteit repareren",
  "security_repair_desc":
      "Voer de bestaande herstelsleutel of wachtwoordzin in. De huidige sleutel van de geheime opslag blijft behouden en wordt nooit opnieuw ingesteld.",
  "security_identity_repaired": "Versleutelingsidentiteit gerepareerd.",
  "security_repair_failed":
      "De identiteit kan niet worden gerepareerd. Bewaar je bestaande herstelsleutel; er is niets opnieuw ingesteld.",
  "security_verify_other_device": "Verifiëren met een ander apparaat",
  "security_verify_other_device_sub": "Je andere ingelogde apparaten",
  "security_retry_loading_devices": "Apparaten opnieuw laden",
  "security_loading_other_devices": "Je andere apparaten laden…",
  "security_no_other_devices":
      "Geen ander apparaat gevonden. Log eerst in op een tweede client.",
  "security_device_verified": "{id} · Geverifieerd",
  "security_device_not_verified": "{id} · Niet geverifieerd",
  "security_refresh_devices": "Apparaten vernieuwen",
  "security_start_verification_failed":
      "De apparaatverificatie kan niet worden gestart. Probeer het opnieuw.",
  "security_identity_restored":
      "Versleutelingsidentiteit hersteld op dit apparaat.",
  "security_recovery_failed":
      "Herstel mislukt. Controleer je sleutel of wachtwoordzin.",
  "security_restore_history_title": "Berichtgeschiedenis herstellen?",
  "security_restore_history_body":
      "Het downloaden van versleutelingssleutels uit de back-up kan even duren en mobiele data verbruiken.",
  "security_restore_action": "Herstellen",
  "security_keys_restored": "Berichtsleutels uit de back-up hersteld.",
  "security_keys_restore_failed":
      "De sleutels uit de back-up kunnen niet worden hersteld.",
  "security_eyebrow": "Houd het van jou",
  "security_encryption_group": "Versleuteling",
  "security_status_unavailable": "Status niet beschikbaar",
  "security_checking_identity": "Versleutelingsidentiteit controleren…",
  "security_status_connected": "Identiteit verbonden op dit apparaat",
  "security_status_create": "Stel versleuteling in voor dit nieuwe account",
  "security_status_repair": "Rond het instellen van je bestaande identiteit af",
  "security_status_other_devices": "Er zijn andere apparaten ingelogd",
  "security_status_blocked":
      "Bestaande identiteit moet zorgvuldig worden hersteld",
  "security_key_backup_cross_signing":
      "Sleutelback-up: {backup} · Kruisondertekening: {crossSigning}",
  "security_state_on": "aan",
  "security_state_off": "uit",
  "security_detail_create":
      "Maak geheime opslag, kruisondertekening en een sleutelback-up aan. Je moet eerst een herstelzin opslaan.",
  "security_detail_repair":
      "Gebruik je bestaande herstelsleutel of wachtwoordzin om de installatie af te ronden zonder sleutels te wijzigen.",
  "security_detail_other_devices":
      "Je kunt alleen een nieuwe identiteit instellen als dit je enige ingelogde apparaat is. Log uit op andere apparaten en vernieuw daarna.",
  "security_detail_blocked":
      "Bestaande sleutels of de back-up kunnen hier niet veilig worden gerepareerd. Bewaar je herstelzin; deze app wijzigt de sleutels niet automatisch.",
  "security_detail_incomplete": "De versleutelingsidentiteit is onvolledig.",
  "security_setup_button": "Versleuteling instellen",
  "security_repairing": "Repareren…",
  "security_repair_button": "Repareren met bestaande sleutel",
  "security_restoring": "Herstellen…",
  "security_enter_recovery_key": "Herstelsleutel invoeren",
  "security_restore_history_button": "Geschiedenis uit back-up herstellen",
  "security_recovery_key_or_passphrase": "Herstelsleutel of wachtwoordzin",
  "push_cleanup_failed":
      "Push opschonen is mislukt. Probeer het opnieuw voordat je uitlogt.",
  "push_sign_in_first": "Log in voordat je meldingen inschakelt.",
  "push_save_config_first":
      "Sla je volledige HTTPS-gateway- en Firebase-configuratie op en log in voordat je push inschakelt.",
  "push_consent_title": "Push inschakelen met je eigen diensten?",
  "push_consent_body":
      "Je Matrix-homeserver stuurt gebeurtenis- en kamer-ID’s en een pushtoken van je apparaat naar de gateway die je hebt ingesteld. Die gateway gebruikt je bijbehorende Firebase-project en Google FCM om meldingen te bezorgen.\n\nEr gaat geen berichtinhoud via deze diensten: Parallax haalt elk gemeld bericht op dit apparaat op en ontsleutelt het om de afzender, tekst en mediavoorbeelden te tonen (inhoud verberg je via Instellingen → Meldingen). Je gateway moet payloads met alleen data versturen en de registratie-ID teruggeven. Gebruik nooit zonder toestemming de dienst van een vriend.\n\nGa alleen door als deze gateway en dit Firebase-project van jou zijn of als je ze mag gebruiken. Android vraagt ook om toestemming voor meldingen. Bezorging in de praktijk is niet geverifieerd.",
  "push_keep_off": "Uit laten",
  "push_agree_enable": "Akkoord: inschakelen",
  "push_firebase_heading": "Configuratie van je gateway en Firebase",
  "push_firebase_desc":
      "Er worden geen inloggegevens voor diensten meegeleverd. Gebruik een gateway die je beheert of mag gebruiken en die is ingesteld voor hetzelfde Firebase-project. De client-ID’s hieronder zijn geen serviceaccountsleutels van de gateway. Alleen configureren schakelt push nooit in.",
  "push_gateway_url_label": "HTTPS-URL van Matrix-gateway",
  "push_matrix_app_id_label": "App-ID van Matrix-pusher",
  "push_firebase_project_id_label": "Firebase-project-ID",
  "push_firebase_sender_id_label": "Afzender-ID van Firebase Messaging",
  "push_firebase_android_app_id_label": "Firebase-app-ID voor Android",
  "push_firebase_api_key_label": "Client-API-sleutel van Firebase",
  "push_save_config_keep_off": "Configuratie opslaan (push blijft uit)",
  "push_looking_for_distributors": "UnifiedPush-distributeurs zoeken…",
  "push_no_distributor_found":
      "Geen UnifiedPush-distributeur gevonden. Installeer er een, zoals ntfy, verbind die met de bijbehorende server en vernieuw daarna.",
  "push_find_distributor": "Distributeur zoeken",
  "push_built_in_heading": "Ingebouwd in Parallax",
  "push_built_in_desc":
      "Parallax blijft op de achtergrond verbonden met je homeserver en toont nieuwe berichten zelf, net als Element maar dan zonder Google, een pushgateway of een andere app. Berichten worden op dit apparaat opgehaald en ontsleuteld.",
  "push_get_ntfy_title": "Pushmeldingen via ntfy",
  "push_get_ntfy_sub":
      "Installeer ntfy via Google Play en open het één keer. Parallax gebruikt het daarna automatisch, zonder doorlopende melding en met minder batterijverbruik.",
  "push_get_ntfy_button": "ntfy downloaden",
  "push_battery_title": "Achtergrondactiviteit",
  "push_battery_allowed":
      "Toegestaan. Android verbreekt de verbinding niet om batterij te besparen.",
  "push_battery_restricted":
      "Android kan Parallax pauzeren om batterij te besparen, waardoor meldingen later kunnen aankomen. Sta achtergrondactiviteit toe om ze op tijd te krijgen.",
  "push_battery_allow_button": "Toestaan",
  "push_up_heading": "UnifiedPush-distributeur",
  "push_up_desc":
      "UnifiedPush bezorgt meldingen via een distributeur-app die je zelf kiest, zoals ntfy, in plaats van via Google. Parallax registreert zich daar automatisch en controleert vervolgens of de server een Matrix-gateway heeft, net als Element X.",
  "push_up_gateway_label": "URL van Matrix-gateway (optioneel)",
  "push_up_gateway_hint":
      "Laat leeg om de gateway van je distributeur te gebruiken",
  "push_up_save": "UnifiedPush-instellingen opslaan",
  "push_screen_title": "Meldingen op dit apparaat",
  "push_enable_push_notifications": "Pushmeldingen inschakelen",
  "push_on_by_default_sub":
      "Standaard aan. Zet dit uit om op dit apparaat geen meldingen meer te krijgen.",
  "push_off_by_default_sub":
      "Standaard uit. Vereist je eigen ingestelde diensten en je toestemming.",
  "push_status_on": "Meldingen staan aan",
  "push_status_off": "Meldingen staan uit",
  "push_status_registered_unverified":
      "Geregistreerd — bezorging niet gecontroleerd",
  "push_status_not_active": "Push is niet actief",
  "push_how_arrive_heading": "Hoe meldingen aankomen",
  "push_non_android_windows":
      "Ingebouwde verbinding: Parallax houdt zijn eigen Matrix-synchronisatie actief en toont meldingen die op dit apparaat zijn opgehaald en ontsleuteld. Als je het venster sluit, blijft het actief in het systeemvak. Bezorging via UnifiedPush en Firebase is alleen beschikbaar op Android.",
  "push_non_android_apple":
      "Ingebouwde verbinding: Parallax houdt zijn eigen Matrix-synchronisatie actief en toont meldingen die op dit apparaat zijn opgehaald en ontsleuteld. Op iPhone, iPad en Mac werkt dit zolang Parallax actief is; iOS staat de permanente achtergrondverbinding die Android gebruikt niet toe. Bezorging via UnifiedPush en Firebase is voorlopig alleen beschikbaar op Android.",
  "push_provider_built_in": "Ingebouwd",
  "push_retry_cleanup": "Push opnieuw opschonen",
  "push_footer_windows":
      "Parallax houdt de Matrix-verbinding actief zolang de app open is en blijft actief in het systeemvak als je het venster sluit, zodat meldingen blijven aankomen. Kies Afsluiten via het pictogram in het systeemvak om het helemaal te stoppen. Meldingen tonen inhoud die op dit apparaat is opgehaald en ontsleuteld; je kunt die verbergen via Instellingen → Meldingen.",
  "push_footer_apple":
      "Meldingen tonen inhoud die op dit apparaat is opgehaald en ontsleuteld; je kunt die verbergen via Instellingen → Meldingen. Als Parallax gesloten is, zie je nieuwe berichten zodra je de app weer opent.",
  "push_footer_in_app":
      "Android toont een kleine melding “Parallax is verbonden” zolang de verbinding actief is; je kunt die verbergen in de meldingsinstellingen van Android zonder de verbinding te stoppen. Sommige telefoonfabrikanten stoppen achtergrondapps toch. Meldingen tonen inhoud die op dit apparaat is opgehaald en ontsleuteld; je kunt die verbergen via Instellingen → Meldingen.",
  "push_footer_unified_push":
      "Parallax gebruikt automatisch UnifiedPush als er een distributeur-app zoals ntfy is geïnstalleerd, en anders, of als UnifiedPush niet kan starten, de ingebouwde verbinding. Je homeserver stuurt alleen kamer- en gebeurtenis-ID's via de server van je distributeur en de bijbehorende Matrix-gateway (of via de openbare gateway van het UnifiedPush-project als die er niet is); Parallax haalt elk bericht op dit apparaat op en ontsleutelt het.",
  "push_footer_firebase":
      "Alleen Android. Toestemming is geen bewijs van bezorging. Een echte test met je eigen Firebase-project, gateway en Matrix-account blijft nodig. De configuratie wordt bewaard voor deze app-sessie; na een herstart op de voorgrond of een accountwissel moet je push opnieuw inschakelen. Meldingen tonen inhoud die op dit apparaat is opgehaald, of een algemene melding als die niet op tijd kan worden ontsleuteld; tikken op verouderde meldingen worden genegeerd.",
  "crypto_setup_screen_protection_unavailable":
      "Schermbeveiliging is niet beschikbaar. De installatie is niet gestart.",
  "crypto_setup_stopped":
      "Installatie gestopt. Bewaar je opgeslagen zin. Ga terug en vernieuw de identiteitsstatus. Herstel alleen als dat wordt aangeboden; reset bestaande sleutels anders niet.",
  "crypto_setup_leave_title": "Onvoltooide installatie verlaten?",
  "crypto_setup_leave_body":
      "Bewaar de zin die je hebt opgeslagen. Vernieuw Instellingen voordat je het opnieuw probeert; een onvolledige identiteit moet worden hersteld, niet gereset.",
  "crypto_setup_stay": "Blijven",
  "crypto_setup_title_setup": "Stel je identiteit in",
  "crypto_setup_title_save_key": "Sla je herstelsleutel op",
  "crypto_setup_phrase_instructions":
      "Sla deze gegenereerde zin buiten Parallax op voordat je verdergaat. De zin kan helpen om een gedeeltelijk voltooide installatie te herstellen en kan een voltooide identiteit op een ander apparaat herstellen. Sommige fouten zijn niet te herstellen zonder een andere vertrouwde client. Deel de zin nooit. Blijf tijdens de installatie uitgelogd bij andere Matrix-clients; gelijktijdig instellen op een ander apparaat kan conflicten geven.",
  "crypto_setup_saved_phrase_check": "Ik heb deze zin buiten de app opgeslagen",
  "crypto_setup_confirm_phrase_label": "Voer de zin opnieuw in ter bevestiging",
  "crypto_setup_setting_up": "Bezig met instellen…",
  "crypto_setup_create_button": "Versleutelingsidentiteit maken",
  "crypto_setup_creating_progress":
      "Geheime opslag, kruisondertekening en sleutelback-up worden gemaakt. Houd de app open; dit kan even duren.",
  "crypto_setup_ready_message":
      "Geheime opslag, kruisondertekening en sleutelback-up zijn verbonden.",
  "crypto_setup_unconfirmed_message":
      "De identiteit is gemaakt, maar de voltooiing kon niet worden bevestigd. Bewaar beide herstelgegevens en vernieuw Instellingen.",
  "crypto_setup_recovery_key_heading":
      "Herstelsleutel (alternatief voor de zin die je hebt opgeslagen):",
  "crypto_setup_saved_credentials_check":
      "Ik heb mijn herstelgegevens opgeslagen",
  "crypto_setup_finish_button": "Installatie voltooien",
  "security_overlay_step_failed":
      "Deze stap is mislukt. Probeer het opnieuw of annuleer.",
  "security_overlay_verify_identity": "Identiteit verifiëren",
  "security_overlay_device_id": "Apparaat: {id}",
  "security_overlay_stage_accept":
      "Dit apparaat heeft een verificatieverzoek ontvangen. Accepteer het alleen als je het op een ander apparaat hebt gestart of nu met deze persoon praat.",
  "security_overlay_stage_waiting":
      "Wachten op het andere apparaat. Houd beide clients open. Bevestig pas als je de codes op beide schermen kunt vergelijken.",
  "security_overlay_stage_choose":
      "Start op beide apparaten de vergelijking van een korte authenticatiecode.",
  "security_overlay_stage_secret":
      "Ontgrendel je bestaande herstelsleutel of wachtwoordzin om de geverifieerde sleutels te ondertekenen. Dit wordt niet naar het andere apparaat gestuurd.",
  "security_overlay_stage_done_skipped":
      "De vergelijking is voltooid, maar het ondertekenen is overgeslagen. Sommige sleutels blijven op andere apparaten mogelijk niet geverifieerd.",
  "security_overlay_stage_done":
      "Verificatie voltooid. De sleutels van de apparaten komen overeen.",
  "security_overlay_stage_error":
      "De verificatie is niet voltooid. Beschouw dit apparaat niet als geverifieerd.",
  "security_overlay_stage_error_detail":
      "De verificatie is niet voltooid: {error} Beschouw dit apparaat niet als geverifieerd.",
  "security_overlay_accept_request": "Verzoek accepteren",
  "security_overlay_compare_button": "Emoji's of cijfers vergelijken",
  "security_overlay_match": "Ze komen precies overeen",
  "security_overlay_no_match": "Ze komen niet overeen",
  "security_overlay_unlock_sign": "Ontgrendelen en ondertekenen",
  "security_overlay_skip_signing": "Doorgaan zonder ondertekenen",
  "security_overlay_cancel_verification": "Verificatie annuleren",
  "security_overlay_compare_instructions":
      "Vergelijk deze op BEIDE apparaten, in dezelfde volgorde. Als er ook maar één verschilt, kies je “Ze komen niet overeen”. Bevestig nooit alleen op basis van een screenshot of bericht.",
  "security_overlay_no_code":
      "Geen vergelijkingscode beschikbaar. Annuleer en probeer het opnieuw.",
  "security_overlay_show_emoji": "Toon emoji's",
  "security_overlay_show_numbers": "Toon cijfers",
  "security_overlay_unverified_recipients": "Niet-geverifieerde ontvangers",
  "security_overlay_room_id": "Kamer: {roomId}",
  "security_overlay_unverified_body":
      "In deze versleutelde kamer zitten identiteiten die je niet hebt geverifieerd. Versleuteling alleen bewijst niet wie hun sleutels beheert. Wil je eerst verifiëren, kies dan Niet versturen, verifieer een deelnemer vanuit de kamer en probeer het opnieuw. Als je doorgaat, vertrouw je de getoonde sleutels bij het eerste gebruik; ontbrekende sleutels kunnen niet worden vertrouwd en leiden opnieuw tot deze vraag.",
  "security_overlay_no_master_key":
      "Geen hoofdsleutel voor kruisondertekening beschikbaar",
  "security_overlay_do_not_send": "Niet versturen",
  "security_overlay_send_without_verification": "Versturen zonder verificatie",
  "directory_search_failed":
      "Kan niet zoeken in de openbare kamers van deze server.",
  "directory_load_more_failed": "Kan niet meer kamers laden.",
  "directory_join_failed": "Kan niet deelnemen aan deze kamer.",
  "directory_explore_rooms": "Kamers ontdekken",
  "directory_eyebrow": "Openbare kamergids",
  "directory_search_hint": "Gepubliceerde kamers zoeken",
  "directory_privacy_note":
      "Zoekt in openbare kamers op je homeserver. Privékamers en versleutelde berichten zijn hier niet geïndexeerd.",
  "directory_empty": "Geen openbare kamers gevonden.",
  "directory_members_count": "{count} leden",
  "directory_join_tooltip": "Deelnemen aan {name}",
  "space_browser_load_failed":
      "Kan deze space niet laden. Probeer het opnieuw.",
  "space_browser_load_more_failed":
      "Kan niet meer kamers laden. Probeer het opnieuw.",
  "space_browser_already_open": "Deze space is al geopend in het huidige pad.",
  "space_browser_join_invite_required":
      "Kan niet deelnemen aan deze kamer. Je server vereist mogelijk een uitnodiging.",
  "space_browser_space_label": "Space",
  "space_browser_leave_title": "Deze space verlaten?",
  "space_browser_leave_body":
      "Je verlaat alleen de space zelf. Kamers waaraan je via de space deelneemt, blijven in je chatlijst staan tot je die ook verlaat.",
  "space_browser_leave_space": "Space verlaten",
  "space_browser_leave_failed": "Kan deze space niet verlaten.",
  "space_browser_title_spaces": "Spaces",
  "space_browser_title_browse": "Door space bladeren",
  "space_browser_new_space": "Nieuwe space",
  "space_browser_manage_rooms": "Kamers beheren",
  "space_browser_space_settings": "Space-instellingen",
  "space_browser_account_changed": "Account gewijzigd. Open Spaces opnieuw.",
  "space_browser_unavailable": "Spaces zijn niet beschikbaar voor dit account.",
  "space_browser_empty_admin":
      "Je neemt nog niet deel aan een space. Maak er een, of neem via de kamergids deel aan een space om de kamers te bekijken.",
  "space_browser_empty":
      "Je neemt nog niet deel aan een space. Neem via de kamergids deel aan een space om de kamers te bekijken.",
  "space_browser_empty_rooms": "Geen toegankelijke kamers in deze space.",
  "space_browser_joining": "Bezig met deelnemen…",
  "user_directory_search_failed":
      "Kan niet zoeken in de gebruikersgids. Probeer het opnieuw.",
  "user_directory_title": "Mensen zoeken",
  "user_directory_field_label": "Naam of Matrix-gebruikers-ID",
  "user_directory_account_changed": "Account gewijzigd. Open de gids opnieuw.",
  "user_directory_unavailable":
      "Gebruikers zoeken is niet beschikbaar voor dit account.",
  "user_directory_empty_prompt": "Zoek in de gebruikersgids van je server.",
  "user_directory_no_results":
      "Niemand gevonden. Probeer een volledige Matrix-gebruikers-ID.",
  "home_app_lock_allow_biometric": "Biometrisch ontgrendelen toestaan",
  "home_app_lock_biometric_confirm_reason":
      "Bevestig je biometrie om Parallax te ontgrendelen",
  "home_app_lock_biometric_not_confirmed":
      "Biometrisch ontgrendelen is niet bevestigd.",
  "home_app_lock_biometric_prompt_body":
      "Bespaar tijd en open de app elke keer met biometrische ontgrendeling.",
  "home_app_lock_biometric_unlock_reason": "Parallax ontgrendelen",
  "home_app_lock_change_pin": "PIN wijzigen",
  "home_app_lock_choose_pin": "PIN kiezen",
  "home_app_lock_choose_pin_subtitle":
      "Vergrendel Parallax om je chats extra te beveiligen.",
  "home_app_lock_confirm_pin": "PIN bevestigen",
  "home_app_lock_confirm_pin_subtitle": "Voer dezelfde PIN nog een keer in.",
  "home_app_lock_delete_digit": "Cijfer verwijderen",
  "home_app_lock_device_removing": "Dit apparaat wordt verwijderd",
  "home_app_lock_digits_entered": "{entered} van {total} cijfers ingevoerd",
  "home_app_lock_enter_current_pin": "Voer je huidige PIN in",
  "home_app_lock_enter_pin": "Voer je PIN in om Parallax te ontgrendelen",
  "home_app_lock_entry_subtitle": "Je PIN houdt Parallax privé.",
  "home_app_lock_eyebrow": "Privacy en beveiliging",
  "home_app_lock_footer":
      "{count, plural, one{Parallax wordt na twee minuten op de achtergrond vergrendeld. Na {count} onjuiste PIN word je uitgelogd.} other{Parallax wordt na twee minuten op de achtergrond vergrendeld. Na {count} onjuiste PINs word je uitgelogd.}}",
  "home_app_lock_forgot_pin": "PIN vergeten?",
  "home_app_lock_forgot_pin_body":
      "Je moet opnieuw inloggen en een nieuwe PIN maken om door te gaan. Zorg dat je je herstelsleutel hebt, zodat je daarna de versleutelde geschiedenis kunt lezen.",
  "home_app_lock_forgot_pin_title": "PIN vergeten?",
  "home_app_lock_load_error":
      "De instellingen voor schermvergrendeling konden niet worden gelezen.",
  "home_app_lock_locked_title": "Parallax is vergrendeld",
  "home_app_lock_pin_forbidden":
      "Deze PIN kun je om veiligheidsredenen niet gebruiken. Kies een andere PIN.",
  "home_app_lock_pin_length":
      "{count, plural, one{Voer {count} cijfer in.} other{Voer {count} cijfers in.}}",
  "home_app_lock_pin_mismatch":
      "De PINs komen niet overeen. Voer twee keer dezelfde PIN in.",
  "home_app_lock_pin_save_error":
      "Kan je PIN niet opslaan. Probeer het opnieuw.",
  "home_app_lock_prefer_pin": "Ik gebruik liever een PIN",
  "home_app_lock_remove_pin": "PIN verwijderen",
  "home_app_lock_remove_pin_body":
      "Weet je zeker dat je de PIN wilt verwijderen?",
  "home_app_lock_remove_pin_title": "PIN verwijderen?",
  "home_app_lock_set_up_pin": "PIN instellen",
  "home_app_lock_setup_intro":
      "Vergrendel Parallax om je chats extra te beveiligen. Kies iets dat je goed onthoudt: als je deze PIN vergeet, word je uitgelogd.",
  "home_app_lock_sign_out_error":
      "Uitloggen is mislukt. Controleer je verbinding en probeer het opnieuw.",
  "home_app_lock_signing_out": "Bezig met uitloggen…",
  "home_app_lock_title": "Schermvergrendeling",
  "home_app_lock_too_many_attempts":
      "Te veel onjuiste pogingen. Je moet opnieuw inloggen.",
  "home_app_lock_too_many_attempts_short": "Te veel onjuiste pogingen.",
  "home_app_lock_use_biometric": "Biometrie gebruiken",
  "home_app_lock_wrong_pin_chances":
      "{count, plural, one{Onjuiste PIN. Je hebt nog {count} poging} other{Onjuiste PIN. Je hebt nog {count} pogingen}}",
  "home_app_lock_wrong_pin_left":
      "{count, plural, one{Onjuiste PIN. Nog {count} poging} other{Onjuiste PIN. Nog {count} pogingen}}",
  "home_blocked_empty": "Je hebt geen geblokkeerde gebruikers",
  "home_blocked_footer":
      "Geblokkeerde gebruikers kunnen je geen berichten sturen en hun berichten zijn verborgen. Blokkeer iemand via het profiel in een kamer.",
  "home_blocked_title": "Geblokkeerde gebruikers",
  "home_blocked_unblock": "Deblokkeren",
  "home_blocked_unblock_body":
      "Je kunt dan weer alle berichten van {userId} zien.",
  "home_blocked_unblock_error": "Deze gebruiker kan niet worden gedeblokkeerd.",
  "home_blocked_unblock_title": "Gebruiker deblokkeren",
  "home_blocked_unblocking": "Deblokkeren…",
  "home_delete_account_bullet_disable":
      "Je account definitief uitschakelen (je kunt niet meer inloggen en je ID kan niet opnieuw worden gebruikt).",
  "home_delete_account_bullet_identity":
      "Je accountgegevens van je identiteitsserver verwijderen.",
  "home_delete_account_bullet_messages":
      "Je berichten onzichtbaar maken voor toekomstige leden als je ervoor kiest ze te verwijderen. Bestaande leden kunnen ze nog steeds zien.",
  "home_delete_account_bullet_rooms": "Je uit alle chatkamers verwijderen.",
  "home_delete_account_confirm_body":
      "Bevestig dat je je account wilt verwijderen. Dit kan niet ongedaan worden gemaakt.",
  "home_delete_account_delegated_footer":
      "Je account wordt beheerd door je provider en moet daar worden verwijderd.",
  "home_delete_account_deleting": "Verwijderen…",
  "home_delete_account_erase_subtitle":
      "Waarschuwing: toekomstige gebruikers kunnen onvolledige gesprekken zien.",
  "home_delete_account_erase_title": "Al mijn berichten verwijderen",
  "home_delete_account_error":
      "Je account kan niet worden verwijderd. Controleer je wachtwoord.",
  "home_delete_account_eyebrow": "Gevarenzone",
  "home_delete_account_intro":
      "Het verwijderen van je account is {emphasis} en zal:",
  "home_delete_account_irreversible_word": "onomkeerbaar",
  "home_delete_account_open_page": "Accountpagina openen",
  "home_delete_account_title": "Account verwijderen",
  "home_delete_account_unsupported_auth":
      "Je homeserver vereist een andere bevestigingsstap. Verwijder je account via de accountpagina van je provider.",
  "home_empty_deselect_filters": "Zet filters uit om je andere chats te zien",
  "home_empty_favourites_subtitle":
      "Houd een chat ingedrukt om deze via het menu aan je favorieten toe te voegen.",
  "home_empty_favourites_title": "Je hebt nog geen favoriete chats",
  "home_empty_invites_title": "Je hebt geen openstaande uitnodigingen",
  "home_empty_low_priority_title": "Je hebt nog geen chats met lage prioriteit",
  "home_empty_people_title": "Je hebt nog geen privéberichten",
  "home_empty_rooms_title": "Je neemt nog niet deel aan een kamer",
  "home_empty_selection_title": "Je hebt geen chats voor deze selectie",
  "home_empty_space_subtitle":
      "Chats waaraan je in deze space deelneemt, verschijnen hier.",
  "home_empty_space_title": "Nog geen chats in deze space",
  "home_empty_unread_title": "Gefeliciteerd! Je hebt geen ongelezen berichten!",
  "home_external_no_email_app":
      "Geen e-mailapp gevonden. Schrijf naar {address}.",
  "home_external_open_error": "{target} kan niet worden geopend.",
  "home_filter_favourites": "Favorieten",
  "home_filter_invites": "Uitnodigingen",
  "home_filter_low_priority": "Lage prioriteit",
  "home_filter_people": "Personen",
  "home_filter_unread": "Ongelezen",
  "home_leave_dm_confirm_body":
      "Weet je zeker dat je dit gesprek wilt verlaten? Het is niet openbaar en je kunt niet opnieuw deelnemen zonder uitnodiging.",
  "home_leave_room_confirm_body":
      "Je ziet geen nieuwe berichten meer in deze kamer. Mogelijk heb je een nieuwe uitnodiging nodig om weer deel te nemen.",
  "home_leave_room_confirm_title": "{name} verlaten?",
  "home_notif_account_rules_footer":
      "Deze regels worden in je account opgeslagen en gelden dus op al je apparaten.",
  "home_notif_additional_settings": "Aanvullende instellingen",
  "home_notif_all_messages": "Alle berichten",
  "home_notif_calls": "Audio- en video-oproepen",
  "home_notif_delivery_in_app_on":
      "Aan · ingebouwd, zonder Google of pushdienst",
  "home_notif_delivery_provider_off": "{provider} · uit",
  "home_notif_delivery_provider_on": "{provider} · aan",
  "home_notif_direct_chats": "Directe chats",
  "home_notif_direct_sheet_title": "Geef in directe chats een melding voor",
  "home_notif_enable_device": "Meldingen op dit apparaat inschakelen",
  "home_notif_eyebrow": "Blijf op de hoogte",
  "home_notif_group_chats": "Groepschats",
  "home_notif_group_sheet_title": "Geef in groepschats een melding voor",
  "home_notif_invitations": "Uitnodigingen",
  "home_notif_load_error":
      "De meldingsinstellingen kunnen niet worden geladen.",
  "home_notif_mentions_and_keywords": "Vermeldingen en trefwoorden",
  "home_notif_mentions_encrypted_hint":
      "In versleutelde chats kan je homeserver geen vermeldingen zien. Daardoor krijg je mogelijk niet voor elke vermelding een melding.",
  "home_notif_mentions_only": "Alleen vermeldingen en trefwoorden",
  "home_notif_mentions_section": "Vermeldingen",
  "home_notif_mismatch_body":
      "Versleutelde en onversleutelde chats gebruiken nu verschillende instellingen. De modus die je hieronder kiest, geldt voor beide.",
  "home_notif_mismatch_title": "Instellingen komen niet overeen",
  "home_notif_notify_me_for": "Geef een melding voor",
  "home_notif_push_unavailable": "Push instellen is nu niet beschikbaar",
  "home_notif_room_mentions": "Vermeldingen van @room",
  "home_notif_update_error":
      "Er is een fout opgetreden bij het wijzigen van de meldingsinstelling.",
  "home_profile_avatar_remove_error": "Je avatar kan niet worden verwijderd.",
  "home_profile_avatar_too_large":
      "Kies een afbeelding die kleiner is dan 10 MB.",
  "home_profile_avatar_update_error": "Je avatar kan niet worden bijgewerkt.",
  "home_profile_change_password": "Wachtwoord wijzigen",
  "home_profile_change_photo": "Foto wijzigen",
  "home_profile_confirm_new_password": "Nieuw wachtwoord bevestigen",
  "home_profile_copy_matrix_id": "Matrix-ID kopiëren",
  "home_profile_current_password": "Huidig wachtwoord",
  "home_profile_delegated_footer":
      "Je account wordt beheerd door je provider. Wijzig daar je wachtwoord, e-mailadres en sessies.",
  "home_profile_display_name": "Weergavenaam",
  "home_profile_load_error":
      "Je profiel kan niet worden geladen. Controleer je verbinding.",
  "home_profile_manage_account": "Account beheren",
  "home_profile_matrix_id": "Matrix-ID",
  "home_profile_matrix_id_copied": "Matrix-ID gekopieerd",
  "home_profile_name_error": "Je weergavenaam kan niet worden bijgewerkt.",
  "home_profile_new_password": "Nieuw wachtwoord",
  "home_profile_other_sessions_stay": "Je andere sessies blijven ingelogd.",
  "home_profile_password_change_error":
      "Je wachtwoord kan niet worden gewijzigd. Controleer je huidige wachtwoord.",
  "home_profile_password_changed": "Wachtwoord gewijzigd.",
  "home_profile_password_disallowed_footer":
      "Op je homeserver kun je hier je wachtwoord niet wijzigen.",
  "home_profile_password_too_short": "Gebruik minstens 8 tekens.",
  "home_profile_passwords_mismatch": "De wachtwoorden komen niet overeen.",
  "home_profile_photos_error": "Je foto’s kunnen niet worden geopend.",
  "home_profile_remove_photo": "Foto verwijderen",
  "home_profile_save_display_name": "Weergavenaam opslaan",
  "home_profile_title": "Profiel",
  "home_profile_unavailable": "Profiel niet beschikbaar",
  "home_room_menu_add_favourite": "Aan favorieten toevoegen",
  "home_room_menu_add_to_folder": "Aan map toevoegen…",
  "home_room_menu_chat_picture": "Chatafbeelding…",
  "home_room_menu_copy_link": "Kamerlink kopiëren",
  "home_room_menu_leave_conversation": "Gesprek verlaten",
  "home_room_menu_leave_room": "Kamer verlaten",
  "home_room_menu_lock_chat": "Chat vergrendelen",
  "home_room_menu_mark_low_priority": "Markeren als lage prioriteit",
  "home_room_menu_mark_read": "Markeren als gelezen",
  "home_room_menu_mark_unread": "Markeren als ongelezen",
  "home_room_menu_mute": "Meldingen dempen",
  "home_room_menu_pin": "Bovenaan vastzetten",
  "home_room_menu_remove_favourite": "Uit favorieten verwijderen",
  "home_room_menu_remove_low_priority": "Uit lage prioriteit verwijderen",
  "home_room_menu_subtitle": "Kameracties",
  "home_room_menu_unlock_chat": "Chat ontgrendelen",
  "home_room_menu_unmute": "Meldingen niet meer dempen",
  "home_room_menu_unpin": "Bovenaan losmaken",
  "home_sessions_confirm_password_body":
      "Voer je accountwachtwoord in om sessies uit te loggen.",
  "home_sessions_confirm_password_title": "Bevestig dat jij het bent",
  "home_sessions_current_section": "Huidige sessie",
  "home_sessions_delegated_footer":
      "Je accountprovider beheert het uitloggen; je wordt naar de pagina van je provider gebracht.",
  "home_sessions_last_active_days": "Laatst actief: {count} dagen geleden",
  "home_sessions_last_active_hours": "Laatst actief: {count} u geleden",
  "home_sessions_last_active_inactive":
      "Laatst actief: meer dan 90 dagen geleden (inactief)",
  "home_sessions_last_active_just_now": "Zojuist nog actief",
  "home_sessions_last_active_minutes": "Laatst actief: {count} min geleden",
  "home_sessions_last_activity_unknown": "Laatste activiteit onbekend",
  "home_sessions_load_error": "Je sessies kunnen niet worden geladen.",
  "home_sessions_no_others": "Geen andere sessies",
  "home_sessions_not_verified": "Niet geverifieerd",
  "home_sessions_options_tooltip": "Sessieopties",
  "home_sessions_other_footer": "Log sessies uit die je niet herkent.",
  "home_sessions_other_section": "Andere sessies",
  "home_sessions_refresh_tooltip": "Sessies vernieuwen",
  "home_sessions_rename": "Naam wijzigen",
  "home_sessions_rename_error":
      "De naam van de sessie kan niet worden gewijzigd.",
  "home_sessions_rename_label": "Sessienaam",
  "home_sessions_rename_title": "Sessienaam wijzigen",
  "home_sessions_sign_out_all_others": "Alle andere sessies uitloggen",
  "home_sessions_sign_out_error":
      "Uitloggen is niet gelukt. Controleer je wachtwoord en probeer het opnieuw.",
  "home_sessions_sign_out_one_body":
      "Deze sessie wordt uitgelogd en verliest de toegang tot versleutelde berichten, tenzij er een back-up van de sleutels is.",
  "home_sessions_sign_out_one_title": "{name} uitloggen?",
  "home_sessions_sign_out_others_body":
      "{count, plural, one{{count} andere sessie wordt uitgelogd.} other{Alle {count} andere sessies worden uitgelogd.}}",
  "home_sessions_sign_out_others_title": "Andere uitloggen?",
  "home_sessions_signed_out_one": "Sessie uitgelogd.",
  "home_sessions_signed_out_others": "Andere sessies uitgelogd.",
  "home_sessions_title": "Apparaten",
  "home_sessions_unsupported_auth":
      "Je homeserver vereist een andere inlogstap. Gebruik een andere client of je accountpagina.",
  "home_sessions_verified": "Geverifieerd",
  "home_sign_out_anyway": "Toch uitloggen",
  "home_sign_out_backup_ok_body":
      "Zorg dat je altijd toegang hebt tot een ander geverifieerd apparaat of je herstelsleutel, zodat je je versleutelde chatgeschiedenis niet kwijtraakt.",
  "home_sign_out_checking_backup": "Je sleutelback-up controleren…",
  "home_sign_out_error": "Uitloggen is niet gelukt. Probeer het opnieuw.",
  "home_sign_out_no_backup_body":
      "De sleutelback-up staat niet aan. Als je uitlogt, heb je de volgende keer dat je inlogt een herstelsleutel nodig om je digitale identiteit te bevestigen en je versleutelde chats te herstellen. Stel eerst herstel in via Instellingen → Beveiliging.",
  "home_sign_out_no_backup_title":
      "Je staat op het punt de toegang tot je versleutelde chats te verliezen",
  "home_sign_out_title": "Uitloggen?",
  "home_sign_out_unknown_backup_body":
      "Parallax kan je sleutelback-up niet controleren. Zorg dat je je herstelsleutel hebt voordat je uitlogt, anders verlies je mogelijk de toegang tot je versleutelde geschiedenis.",
  "home_spaces_all_chats": "Alle chats",
  "home_spaces_new_space": "Nieuwe space",
  "home_spaces_options_tooltip": "Houd ingedrukt voor space-opties",
  "home_this_device": "Dit apparaat",
  "home_tile_broadcast_tooltip": "Uitzendkanaal",
  "home_tile_copy_code_button": "‘{code}’ kopiëren",
  "home_tile_copy_code_semantic": "Code {code} kopiëren",
  "home_tile_failed_send_tooltip": "Bericht niet verstuurd",
  "home_tile_invite_badge": "UITNODIGING",
  "home_tile_invited_dm": "Heeft je uitgenodigd om te chatten",
  "home_tile_invited_room": "Heeft je uitgenodigd om deel te nemen",
  "home_tile_locked_chat": "Vergrendelde chat",
  "home_tile_mentioned_tooltip": "Vermeld",
  "home_tile_muted_tooltip": "Meldingen gedempt",
  "home_tile_no_messages": "Nog geen berichten",
  "home_time_yesterday": "Gisteren",
  "home_unavailable": "Niet beschikbaar",
  "home_weekday_fri": "vr",
  "home_weekday_mon": "ma",
  "home_weekday_sat": "za",
  "home_weekday_sun": "zo",
  "home_weekday_thu": "do",
  "home_weekday_tue": "di",
  "home_weekday_wed": "wo",
  "home_whats_new_title": "Nieuw in {version}",
  "inbox_decline_invite_title": "Uitnodiging voor {name} weigeren?",
  "inbox_decline_invite_body":
      "Je kunt pas deelnemen als je opnieuw wordt uitgenodigd.",
  "inbox_decline_invite_action": "Uitnodiging weigeren",
  "inbox_decline_invite_failed": "Deze uitnodiging kan niet worden geweigerd.",
  "inbox_app_lock_pin_required":
      "Stel eerst een PIN voor app-vergrendeling in via Instellingen → Beveiliging.",
  "inbox_room_link_copied": "Kamerlink gekopieerd",
  "inbox_copy_link_failed": "De link kan niet worden gekopieerd.",
  "inbox_leave_room_failed": "Deze kamer kan niet worden verlaten.",
  "inbox_update_favourites_failed":
      "De favorieten kunnen niet worden bijgewerkt.",
  "inbox_update_low_priority_failed":
      "De lage prioriteit kan niet worden bijgewerkt.",
  "inbox_pin_note_failed":
      "Het vastzetten van Notitie aan mezelf kan niet worden gewijzigd.",
  "inbox_change_notifications_failed":
      "De meldingen voor deze kamer kunnen niet worden gewijzigd.",
  "inbox_update_unread_failed":
      "De ongelezen-status van deze kamer kan niet worden bijgewerkt.",
  "inbox_dismiss_suggestion_failed":
      "Deze suggestie kan niet worden genegeerd. Probeer het opnieuw.",
  "inbox_explore_space_rooms": "Kamers in deze space verkennen",
  "inbox_leave_space_title": "{name} verlaten?",
  "inbox_start_chat_failed":
      "Dit gesprek kan niet worden gestart. Probeer het opnieuw.",
  "inbox_new_conversation": "Nieuw gesprek",
  "inbox_matrix_user_id_label": "Matrix-gebruikers-ID",
  "inbox_start_chat": "Chat starten",
  "inbox_invalid_user_id":
      "Voer een volledige Matrix-gebruikers-ID in, zoals @alex:example.org.",
  "inbox_room_creation_unconfirmed_snack":
      "Het aanmaken van de kamer is niet bevestigd. Controleer je inbox voordat je het opnieuw probeert.",
  "inbox_room_created_sync_wait":
      "Kamer aangemaakt. De synchronisatie is nog niet klaar; controleer de aangemaakte kamer later opnieuw.",
  "inbox_copy_code_failed": "De code kan niet worden gekopieerd.",
  "inbox_code_copied": "Code gekopieerd",
  "inbox_search_local_failed":
      "De geschiedenis op dit apparaat kan niet worden doorzocht.",
  "inbox_search_server_failed":
      "De berichten op deze server kunnen niet worden doorzocht.",
  "inbox_load_more_matches_failed":
      "Er kunnen niet meer resultaten worden geladen.",
  "inbox_jump_to_message_failed":
      "Dat bericht kan niet worden geopend. In plaats daarvan wordt de kamer geopend.",
  "inbox_no_matches_title": "Nog geen resultaten",
  "inbox_no_matches_sub": "Probeer een andere zoekopdracht.",
  "inbox_show_all_chats": "Alle {count} chats tonen",
  "inbox_message_matches": "Resultaten in berichten",
  "inbox_search_min_chars":
      "Typ minstens twee tekens om in berichten te zoeken.",
  "inbox_no_matching_messages": "Geen overeenkomende berichten.",
  "inbox_load_more_messages": "Meer berichten laden",
  "inbox_opening": "Openen…",
  "inbox_in_thread": "In een thread",
  "inbox_select_conversation": "Selecteer een gesprek",
  "inbox_select_conversation_sub":
      "Kies een chat uit de lijst om te beginnen met lezen.",
  "inbox_tagline": "JOUW PLEK VOOR CONTACT",
  "inbox_hide_search": "Zoeken in gesprekken verbergen",
  "inbox_search_conversations": "Gesprekken zoeken",
  "inbox_create_room": "Kamer aanmaken",
  "inbox_hide_options": "Opties verbergen",
  "inbox_show_options": "Opties tonen",
  "inbox_rooms_pill": "{count} KAMERS",
  "inbox_syncing_pill": "SYNCHRONISEREN",
  "inbox_sync_error_pill": "SYNCHRONISATIEFOUT",
  "inbox_zero_rooms_pill": "0 KAMERS",
  "inbox_folder_empty_title": "Nog geen chats in deze map",
  "inbox_folder_empty_sub":
      "Houd een chat ingedrukt en kies Aan map toevoegen…, of houd het tabblad van de map ingedrukt om de map te bewerken.",
  "inbox_room_not_created": "Kamer niet aangemaakt",
  "inbox_room_creation_not_confirmed": "Aanmaken van kamer niet bevestigd",
  "inbox_waiting_room_ack": "Wachten op bevestiging van de kamer…",
  "inbox_room_creation_uncertain_body":
      "Mogelijk heeft het verzoek al een kamer aangemaakt. Controleer je inbox; er wordt geen tweede verzoek verstuurd. Een late bevestiging wordt bewaard.",
  "inbox_waiting_room_sync": "Wachten op synchronisatie van de kamer…",
  "inbox_room_created": "Kamer aangemaakt",
  "inbox_open_created_room": "Aangemaakte kamer openen",
  "inbox_saved_messages": "Opgeslagen berichten",
  "inbox_search_hint": "Zoek personen, kamers en berichten",
  "inbox_clear_search": "Zoekopdracht wissen",
  "inbox_clear_filters": "Filters wissen",
  "inbox_expanded_eyebrow": "Het leukste",
  "inbox_showing_narrowing": "Getoond: {filters}",
  "inbox_no_rooms_title": "Geen kamers gevonden",
  "inbox_no_rooms_sub":
      "Gesynchroniseerd als {account}. Er zijn geen uitnodigingen of kamers waaraan je deelneemt gevonden.",
  "inbox_this_account": "dit account",
  "inbox_refresh_rooms": "Kamers vernieuwen",
  "inbox_edit_folder": "Map bewerken",
  "inbox_room_name_label": "Kamernaam",
  "inbox_encrypted_room": "Versleutelde kamer",
  "inbox_encrypted_room_on_sub":
      "Privékamer. Versleuteling kan later niet worden uitgeschakeld.",
  "inbox_encrypted_room_off_sub": "Privékamer zonder end-to-end-versleuteling.",
  "inbox_message_requests_count":
      "{count, plural, one{{count} berichtverzoek} other{{count} berichtverzoeken}}",
  "inbox_searching": "Zoeken…",
  "file_preview_opening_preview": "Voorbeeld openen…",
  "file_preview_load_failed": "Dit bestand kan niet worden geladen.",
  "file_preview_check_connection":
      "Controleer je verbinding en probeer het opnieuw.",
  "file_preview_truncated_note":
      "Dit voorbeeld toont het begin van het bestand. Sla het op of deel het om de rest te zien.",
  "file_preview_slide_number": "Dia {number}",
  "file_preview_more_rows": "Nog {count} rijen",
  "file_preview_showing_rows": "{shown} van {total} rijen getoond",
  "file_preview_row_count":
      "{count, plural, one{{count} rij} other{{count} rijen}}",
  "file_preview_column_count":
      "{count, plural, one{{count} kolom} other{{count} kolommen}}",
  "file_preview_start_of_sheet": "begin van het blad",
  "file_preview_sheet_number": "Blad {number}",
  "file_preview_cell_ref": "Cel {cell}",
  "file_preview_sheet_empty": "Dit blad is leeg.",
  "file_preview_loading_preview": "Voorbeeld laden",
  "file_preview_preview_of": "Voorbeeld van {name}",
  "file_preview_opening_pdf": "PDF openen…",
  "file_preview_pdf_locked_title": "Deze PDF is beveiligd met een wachtwoord.",
  "file_preview_pdf_locked_detail":
      "Bewaar of deel de PDF om die in een andere app te openen.",
  "file_preview_page_number": "Pagina {page}",
  "file_preview_page_of_total": "Pagina {page} van {total}",
  "file_preview_page_draw_failed":
      "Kan pagina {page} niet weergeven. Tik om het opnieuw te proberen.",
  "media_editor_edit_failed": "Kan deze afbeelding niet bewerken.",
  "media_editor_cancel_tooltip": "Bewerken van afbeelding annuleren",
  "media_editor_title": "Afbeelding bewerken",
  "media_editor_unsupported_format":
      "Dit afbeeldingsformaat kan niet worden bewerkt.",
  "media_editor_markup_colour_tooltip": "Markeringskleur {colour}",
  "media_editor_crop_tooltip": "Afbeelding bijsnijden",
  "media_editor_draw_tooltip": "Op afbeelding tekenen",
  "media_editor_rotate_tooltip": "Afbeelding draaien",
  "media_editor_undo_tooltip": "Markering ongedaan maken",
  "media_editor_reset_crop_tooltip": "Bijsnijden herstellen",
  "media_editor_crop_hint": "Sleep de hoeken of verplaats de selectie",
  "media_editor_draw_hint": "Teken binnen de geselecteerde uitsnede",
  "media_preparing_to_share": "Delen voorbereiden…",
  "media_share_failed": "Kan dit bestand niet delen.",
  "media_delete_file_title": "Bestand verwijderen?",
  "media_delete_file_body":
      "Dit bestand wordt uit de kamer verwijderd en is niet meer toegankelijk voor leden.",
  "media_delete_failed": "Kan dit bestand niet verwijderen.",
  "media_month_1": "januari",
  "media_month_2": "februari",
  "media_month_3": "maart",
  "media_month_4": "april",
  "media_month_5": "mei",
  "media_month_6": "juni",
  "media_month_7": "juli",
  "media_month_8": "augustus",
  "media_month_9": "september",
  "media_month_10": "oktober",
  "media_month_11": "november",
  "media_month_12": "december",
  "media_am": "a.m.",
  "media_pm": "p.m.",
  "media_uploaded_date_format":
      "{day} {month} {year}, {hour}:{minute} {period}",
  "media_gallery_month_year": "{month} {year}",
  "media_file_info": "Bestandsinfo",
  "media_info_name": "Naam",
  "media_info_uploaded_by": "Geüpload door",
  "media_info_uploaded_on": "Geüpload op",
  "media_info_format": "Formaat",
  "media_info_size": "Grootte",
  "media_info_dimensions": "Afmetingen",
  "media_info_duration": "Duur",
  "media_info_caption": "Bijschrift",
  "media_video_play_failed": "Kan deze video niet afspelen.",
  "media_pause_video": "Video pauzeren",
  "media_play_video": "Video afspelen",
  "media_fullscreen_video": "Video op volledig scherm",
  "media_pause": "Pauzeren",
  "media_play": "Afspelen",
  "media_voice_message": "Spraakbericht",
  "media_voice_message_semantics": "Spraakbericht, {duration}",
  "media_playback_speed_semantics":
      "Afspeelsnelheid {speed}. Tik om te wijzigen.",
  "media_sticker_semantics": "Sticker: {description}",
  "media_save_file_tooltip": "{name} opslaan",
  "media_attachment_fallback": "Bijlage",
  "media_file_type_fallback": "BESTAND",
  "media_and_files": "Media en bestanden",
  "media_and_files_subtitle":
      "Afbeeldingen, video's, bestanden en spraakberichten",
  "media_save_image": "Afbeelding opslaan",
  "media_gallery_tab_files": "Bestanden",
  "media_gallery_loading_media": "Media laden…",
  "media_gallery_loading_files": "Bestanden laden…",
  "media_gallery_load_failed":
      "Controleer je internetverbinding en probeer het opnieuw.",
  "media_gallery_empty_media_title": "Nog geen media geüpload",
  "media_gallery_empty_files_title": "Nog geen bestanden geüpload",
  "media_gallery_empty_media_body":
      "Afbeeldingen en video's die in deze kamer zijn geüpload, verschijnen hier.",
  "media_gallery_empty_files_body":
      "Documenten, audiobestanden en spraakberichten die in deze kamer zijn geüpload, verschijnen hier.",
  "media_gallery_no_more_media": "Geen media meer",
  "media_gallery_no_more_files": "Geen bestanden meer",
  "media_gallery_video_semantics": "Video: {name}",
  "media_gallery_image_semantics": "Afbeelding: {name}",
  "media_gallery_more_options_for": "Meer opties voor {name}",
  "media_settings_uploads": "Uploads",
  "media_settings_optimise_images_title":
      "Uploadkwaliteit van afbeeldingen optimaliseren",
  "media_settings_optimise_images_subtitle":
      "Optimaliseer afbeeldingen automatisch voor snellere uploads en kleinere bestanden.",
  "media_settings_video_quality_title": "Uploadkwaliteit van video's",
  "media_settings_video_quality_subtitle":
      "Video's tot 100 MB en 1080p worden verstuurd zoals ze zijn opgenomen. Grotere video's worden naar 720p gecomprimeerd zodat ze passen (tot ongeveer 20 minuten).",
  "media_viewer_close_tooltip": "Media sluiten",
  "media_viewer_sender_position": "{sender} · {current} van {total}",
  "media_viewer_session_ended": "Deze mediasessie is beëindigd.",
  "media_viewer_cannot_preview":
      "Dit bestand heeft geen voorbeeldweergave. Bewaar of deel het om het in een andere app te openen.",
  "media_thumbnails_signed_out_error":
      "Miniaturen kunnen nu niet worden opgeslagen. Controleer of je bent ingelogd.",
  "media_thumbnails_stopped_signed_out": "Gestopt omdat je bent uitgelogd.",
  "media_thumbnails_clear_title": "Opgeslagen miniaturen wissen?",
  "media_thumbnails_clear_body":
      "Afbeeldingen en voorbeelden worden opnieuw gedownload als je chats opent of de volgende keer dat je miniaturen synchroniseert.",
  "media_thumbnails_clear_failed": "Kan opgeslagen miniaturen niet wissen.",
  "media_thumbnails_section": "Offline miniaturen",
  "media_thumbnails_sync_title": "Miniaturen synchroniseren",
  "media_thumbnails_sync_subtitle":
      "Sla chat- en profielfoto's en voorbeelden van foto's, stickers en video's uit alle chats op dit apparaat op, zodat je ze meteen ziet, ook offline. Verbruikt data; het best via wifi.",
  "media_thumbnails_saved_on_device": "Opgeslagen op dit apparaat",
  "media_thumbnails_checking": "Controleren…",
  "media_thumbnails_nothing_saved": "Nog niets opgeslagen",
  "media_thumbnails_usage":
      "{size} · {count, plural, one{{formattedCount} bestand} other{{formattedCount} bestanden}}",
  "media_thumbnails_footnote":
      "Afbeeldingen die je bekijkt, worden ook automatisch opgeslagen. Voorbeelden uit versleutelde chats blijven versleuteld op het apparaat en alles wat is opgeslagen, wordt verwijderd als je uitlogt.",
  "media_thumbnails_finding_chats": "Je chats zoeken…",
  "media_thumbnails_progress_chats": "{done} van {total} chats · {counts}",
  "media_thumbnails_stop": "Stoppen",
  "media_thumbnails_sync_again": "Opnieuw synchroniseren",
  "media_thumbnails_start_sync": "Synchroniseren starten",
  "media_thumbnails_count_saved": "{count} opgeslagen",
  "media_thumbnails_count_already_saved": "{count} al opgeslagen",
  "media_thumbnails_count_failed": "{count} mislukt",
  "media_thumbnails_error_with_counts": "{error} {counts}.",
  "media_thumbnails_stopped_summary":
      "Gestopt na {done} van {total} chats: {counts}.",
  "media_thumbnails_done": "Klaar: {counts}.",
  "media_thumbnails_done_with_failures":
      "Klaar: {counts}. Mislukte miniaturen worden de volgende keer opnieuw geprobeerd.",
  "media_video_note_record_failed": "Kan de videonotitie niet opnemen.",
  "media_video_note": "Videonotitie",
  "media_video_compression_failed": "Videocompressie mislukt",
  "media_video_compression_unavailable":
      "Videocompressie is hier niet beschikbaar",
  "media_room_limit": "Deze chat accepteert bijlagen tot {max}.",
  "media_minutes_count":
      "{count, plural, one{{count} minuut} other{{count} minuten}}",
  "media_video_too_large_no_compress":
      "Deze video is groter dan 100 MB en kan hier niet worden gecomprimeerd.",
  "media_video_too_long":
      "Deze video is te lang om te versturen. Video's kunnen tot ongeveer {maxLength} duren.",
  "accounts_add": "Account toevoegen",
  "accounts_count_on_device":
      "{count, plural, one{{count} account op dit apparaat} other{{count} accounts op dit apparaat}}",
  "accounts_new_account": "Nieuw account",
  "accounts_sign_in_another": "Inloggen bij een ander Matrix-account",
  "accounts_switch_or_add": "Account wisselen of toevoegen",
  "accounts_title": "Accounts",
  "app_fonts_desc_atkinson": "Gemaakt voor slechtziende lezers",
  "app_fonts_desc_bitter": "Stevige slab-serif",
  "app_fonts_desc_caveat": "Handgeschreven",
  "app_fonts_desc_comicneue": "Losse stripletters",
  "app_fonts_desc_figtree": "Strak en vriendelijk",
  "app_fonts_desc_jetbrainsmono": "Vaste breedte, zoals code",
  "app_fonts_desc_josefinsans": "Elegant en vintage",
  "app_fonts_desc_karla": "Eigenzinnige grotesk",
  "app_fonts_desc_lexend": "Breed en goed leesbaar",
  "app_fonts_desc_librebaskerville": "Klassieke boekschreef",
  "app_fonts_desc_lora": "Kalligrafische schreefletter",
  "app_fonts_desc_manrope": "Helder en open",
  "app_fonts_desc_nunito": "Zacht en afgerond",
  "app_fonts_desc_outfit": "Geometrisch en modern",
  "app_fonts_desc_quicksand": "Licht en afgerond",
  "app_fonts_desc_spacegrotesk": "Het eigen lettertype van Parallax",
  "app_fonts_desc_system": "Het eigen lettertype van je apparaat",
  "app_fonts_subtitle":
      "Wordt op elk scherm van Parallax gebruikt. Berichten met een eigen berichtlettertype behouden dat.",
  "app_fonts_system_label": "Systeem",
  "app_fonts_title": "Lettertype",
  "auto_self_name": "Ik",
  "bug_report_copied": "Rapport naar klembord gekopieerd.",
  "bug_report_copy": "Rapport kopiëren",
  "bug_report_description_hint":
      "Beschrijf het probleem en de stappen om het te reproduceren…",
  "bug_report_description_label": "Wat ging er mis?",
  "bug_report_hide_logs":
      "{count, plural, one{{count} logregel verbergen} other{{count} logregels verbergen}}",
  "bug_report_include_logs": "Diagnostische logs toevoegen",
  "bug_report_include_logs_subtitle":
      "Opgeschoond op je apparaat — tokens, wachtwoorden en sleutels worden onleesbaar gemaakt.",
  "bug_report_no_logs": "(nog geen logs vastgelegd)",
  "bug_report_prepare_error": "Kan het rapport niet voorbereiden.",
  "bug_report_preparing": "Voorbereiden…",
  "bug_report_preview_logs":
      "{count, plural, one{{count} logregel bekijken} other{{count} logregels bekijken}}",
  "bug_report_row_subtitle":
      "Beschrijf een probleem en voeg opgeschoonde logs toe",
  "bug_report_shake_subtitle":
      "Open het rapportscherm als je de telefoon schudt",
  "bug_report_shake_title": "Schudden om een probleem te melden",
  "bug_report_share": "Rapport delen",
  "bug_report_share_subject": "Probleemrapport van Parallax",
  "bug_report_title": "Een probleem melden",
  "catch_up_banner":
      "{count, plural, one{{count} ongelezen bericht bijlezen} other{{count} ongelezen berichten bijlezen}}",
  "catch_up_empty_highlights":
      "Geen vermeldingen, vragen of polls — alleen gesprek.",
  "catch_up_media_and_links":
      "{media} media · {links, plural, one{{links} link} other{{links} links}} gedeeld",
  "catch_up_most_active": "Meest actief: {senders}",
  "catch_up_privacy_note":
      "Samengevat op je apparaat. Er is niets naar een server gestuurd.",
  "catch_up_section_mentions": "Hebben je vermeld",
  "catch_up_section_polls": "Polls",
  "catch_up_section_questions": "Vragen",
  "catch_up_section_threads": "Actieve threads",
  "catch_up_sheet_title": "Bijlezen · {room}",
  "catch_up_summary_counts":
      "{messages, plural, one{{messages} ongelezen bericht} other{{messages} ongelezen berichten}} van {senders, plural, one{{senders} persoon} other{{senders} personen}}.",
  "catch_up_thread_replies":
      "{snippet} ({count, plural, one{{count} antwoord} other{{count} antwoorden}})",
  "chat_export_confirm_action": "Exporteren",
  "chat_export_confirm_body":
      "Het geëxporteerde bestand is leesbare tekst en niet meer end-to-end versleuteld. Iedereen die het bestand krijgt, kan het lezen. Doorgaan?",
  "chat_export_confirm_title": "Export is niet versleuteld",
  "chat_export_error": "Kan de chat niet exporteren. Probeer het opnieuw.",
  "chat_export_exporting": "Exporteren…",
  "chat_export_format_heading": "Formaat",
  "chat_export_format_html": "Opgemaakte HTML (.html)",
  "chat_export_format_text": "Platte tekst (.txt)",
  "chat_export_format_zip": "ZIP met media (.zip)",
  "chat_export_format_zip_subtitle":
      "Bevat maximaal 50 foto's, video's en bestanden",
  "chat_export_html_meta":
      "Geëxporteerd: {time} · {count, plural, one{{count} bericht} other{{count} berichten}}",
  "chat_export_html_title": "{room} — Parallax-export",
  "chat_export_html_warning":
      "Deze export is onversleutelde, leesbare tekst. Bewaar die veilig.",
  "chat_export_intro":
      "Exporteer {room} als bestand dat je kunt bewaren of delen.",
  "chat_export_last_n": "Laatste {count}",
  "chat_export_no_messages": "Geen berichten om te exporteren.",
  "chat_export_text_exported": "Geëxporteerd: {time}",
  "chat_export_text_header": "Chatexport van Parallax",
  "chat_export_text_messages": "Berichten: {count}",
  "chat_export_text_room": "Kamer: {room}",
  "chat_export_text_warning":
      "LET OP: deze export is onversleutelde, leesbare tekst. Bewaar die veilig.",
  "chat_export_this_room": "deze kamer",
  "chat_export_tile_subtitle": "Bewaar het gesprek als tekst, HTML of ZIP",
  "chat_export_title": "Chat exporteren",
  "chat_export_warning":
      "Exports zijn onversleutelde, leesbare tekst. Bewaar het bestand veilig — iedereen die het krijgt, kan het gesprek lezen.",
  "chat_lock_biometric_failed":
      "Biometrisch ontgrendelen is mislukt. Gebruik je PIN.",
  "chat_lock_biometric_reason": "Chat ontgrendelen",
  "chat_lock_chat_locked": "Chat vergrendeld",
  "chat_lock_lock_chat": "Chat vergrendelen",
  "chat_lock_locked_row_subtitle":
      "Voorbeeld verborgen; ontgrendel om te lezen",
  "chat_lock_locked_subtitle": "Deze chat is vergrendeld",
  "chat_lock_pin_label": "PIN",
  "chat_lock_setup_first":
      "Stel eerst een PIN voor app-vergrendeling in via Instellingen → Beveiliging.",
  "chat_lock_setup_hint":
      "Stel een PIN voor app-vergrendeling in via Instellingen → Beveiliging om chats te vergrendelen.",
  "chat_lock_unlock": "Ontgrendelen",
  "chat_lock_unlock_biometrics": "Ontgrendelen met biometrie",
  "chat_lock_unlocked_row_subtitle":
      "Vraag om biometrie of je PIN bij het openen",
  "chat_lock_unlocking": "Ontgrendelen…",
  "chat_lock_wrong_pin": "Onjuiste PIN. Probeer het opnieuw.",
  "gif_animated_emoji": "Geanimeerde emoji's",
  "gif_catalog_unavailable":
      "De GIF-catalogus is niet beschikbaar in deze build.",
  "gif_clear_search": "Zoekopdracht wissen",
  "gif_footer_hint": "Tik om te versturen · werkt offline",
  "gif_licenses_title": "Licenties van GIF-afbeeldingen",
  "gif_no_matches": "Geen reacties gevonden voor “{query}”.",
  "gif_reactions_count":
      "{count, plural, one{{count} reactie} other{{count} reacties}}",
  "gif_search_hint": "Geanimeerde emoji's zoeken",
  "gif_semantics_label": "GIF: {label}",
  "gif_send_error": "Kan deze GIF niet versturen.",
  "link_preview_close_fullscreen": "Video op volledig scherm sluiten",
  "link_preview_encrypted_subtitle":
      "Standaard uit. Als je dit aanzet, kan je homeserver de links in je versleutelde berichten zien.",
  "link_preview_encrypted_title": "Linkvoorbeelden in versleutelde chats",
  "link_preview_fullscreen_video": "Video op volledig scherm",
  "link_preview_pause_video": "Video pauzeren",
  "link_preview_play_video": "Video afspelen",
  "link_preview_semantics": "Linkvoorbeeld: {title}",
  "link_preview_settings_title": "Linkvoorbeelden",
  "link_preview_show_subtitle":
      "Toon de paginatitel en afbeelding voor links in berichten. Je homeserver haalt het voorbeeld op, niet je telefoon.",
  "link_preview_show_title": "Linkvoorbeelden tonen",
  "link_preview_video_error":
      "Kan deze video niet afspelen. Open in plaats daarvan de link.",
  "theme_custom_automatic": "Automatisch",
  "theme_custom_automatic_note":
      "Automatisch kiest zwart of wit, afhankelijk van wat het best leesbaar is.",
  "theme_custom_brightness": "Helderheid",
  "theme_custom_bubble_colours_title": "Kleuren van tekstballonnen",
  "theme_custom_bubble_heading": "Tekstballon",
  "theme_custom_hex_colour": "Hex-kleur",
  "theme_custom_hex_error": "Gebruik #RRGGBB",
  "theme_custom_hue": "Tint",
  "theme_custom_preview_incoming": "Gaat zaterdag nog door?",
  "theme_custom_preview_outgoing": "Ja! Tot 10 uur 👋",
  "theme_custom_preview_time": "9:41",
  "theme_custom_room_sync_note":
      "Voor {room}. Kleuren worden op al je apparaten gesynchroniseerd.",
  "theme_custom_saturation": "Verzadiging",
  "theme_custom_save_colours_error":
      "Kan de kleuren niet opslaan. Probeer het opnieuw.",
  "theme_custom_sender_changed_background":
      "{sender} heeft de chatachtergrond gewijzigd",
  "theme_custom_sender_changed_colours":
      "{sender} heeft de chatkleuren gewijzigd",
  "theme_custom_sender_changed_theme": "{sender} heeft het chatthema gewijzigd",
  "theme_custom_sender_removed_theme":
      "{sender} heeft het chatthema verwijderd",
  "theme_custom_text_heading": "Tekst",
  "theme_custom_their_messages": "Berichten van anderen",
  "theme_custom_theme_colour": "Themakleur",
  "theme_custom_you_changed_background": "Je hebt de chatachtergrond gewijzigd",
  "theme_custom_you_changed_colours": "Je hebt de chatkleuren gewijzigd",
  "theme_custom_you_changed_theme": "Je hebt het chatthema gewijzigd",
  "theme_custom_you_removed_theme": "Je hebt het chatthema verwijderd",
  "theme_custom_your_messages": "Jouw berichten",
  "msg_fonts_default": "Standaard",
  "msg_fonts_title": "Berichtlettertype",
  "msg_fonts_description":
      "Je berichten worden in dit lettertype verstuurd. Mensen die Parallax gebruiken zien het; andere apps tonen het standaardlettertype.",
  "msg_history_removed_by": "Verwijderd door {remover}",
  "msg_history_removed": "Verwijderd",
  "msg_history_deleted_title": "Verwijderd bericht",
  "msg_history_edit_title": "Bewerkingsgeschiedenis",
  "msg_history_empty": "Er is geen eerdere versie beschikbaar op dit apparaat.",
  "msg_history_original": "Origineel",
  "msg_history_edited": "Bewerkt",
  "msg_requests_separate_title": "Aparte berichtverzoeken",
  "msg_requests_separate_subtitle":
      "Bekijk uitnodigingen van onbekende afzenders in een eigen inbox",
  "msg_requests_accept_error": "De uitnodiging kan niet worden geaccepteerd.",
  "msg_requests_decline_error": "De uitnodiging kan niet worden geweigerd.",
  "msg_requests_title": "Berichtverzoeken",
  "msg_requests_empty_title": "Geen berichtverzoeken",
  "msg_requests_empty_body":
      "Uitnodigingen van mensen met wie je geen kamer deelt, verschijnen hier.",
  "msg_requests_invited_chat": "Heeft je uitgenodigd om te chatten",
  "msg_requests_invited_join": "Heeft je uitgenodigd om deel te nemen",
  "msg_requests_from_sender": "Van {sender}",
  "msg_requests_from_unknown": "Van een onbekende afzender",
  "msg_requests_hidden_hint":
      "Avatar en afzender verborgen. Tik op de avatar om ze te tonen.",
  "msg_requests_decline_block": "Weigeren en blokkeren",
  "reminders_notification_title": "Herinnering",
  "reminders_notification_default_body": "Je wilde hieraan herinnerd worden",
  "reminders_title": "Herinneringen",
  "reminders_channel_description":
      "Herinneringen die je voor berichten hebt ingesteld",
  "reminders_action_remind_me": "Herinner mij…",
  "reminders_pending_summary":
      "{count, plural, =0{Geen openstaande herinneringen} one{{count} openstaand} other{{count} openstaand}}",
  "reminders_sheet_title": "Herinner mij aan dit bericht",
  "reminders_in_20_min": "Over 20 minuten",
  "reminders_in_1_hour": "Over 1 uur",
  "reminders_in_3_hours": "Over 3 uur",
  "reminders_tomorrow_morning": "Morgenochtend",
  "reminders_pick_date_time": "Datum en tijd kiezen…",
  "reminders_set_confirmation": "Herinnering ingesteld.",
  "reminders_due_now": "Nu",
  "reminders_in_minutes":
      "{count, plural, one{Over {count} min} other{Over {count} min}}",
  "reminders_in_hours":
      "{count, plural, one{Over {count} u} other{Over {count} u}}",
  "reminders_empty":
      "Nog geen herinneringen.\nHoud een bericht ingedrukt en kies ‘Herinner mij’.",
  "reminders_fallback_title": "Berichtherinnering",
  "retention_this_room": "deze kamer",
  "retention_title": "Verdwijnende berichten",
  "retention_subtitle_after": "Berichten verdwijnen na {duration}",
  "retention_banner_text": "Verdwijnende berichten: {duration}",
  "retention_duration_days":
      "{count, plural, one{{count} dag} other{{count} dagen}}",
  "retention_duration_hours":
      "{count, plural, one{{count} uur} other{{count} uur}}",
  "retention_duration_minutes":
      "{count, plural, one{{count} minuut} other{{count} minuten}}",
  "retention_load_error": "De huidige instelling kan niet worden gelezen.",
  "retention_custom_hours_error": "Voer een aantal uren tussen 1 en 8760 in.",
  "retention_save_error":
      "Opslaan is niet gelukt. Controleer je rechten en probeer het opnieuw.",
  "retention_room_intro": "Berichten in {room} verdwijnen na de gekozen tijd.",
  "retention_custom": "Aangepast",
  "retention_hours_label": "Uren",
  "retention_hours_suffix": "uur",
  "retention_disclaimer":
      "Er is geen garantie dat berichten overal verdwijnen. Je homeserver verwijdert oude gebeurtenissen en Parallax verbergt ze hier, maar andere clients, gefedereerde servers en schermafbeeldingen kunnen kopieën bewaren. Vertrouw hier niet op voor gevoelige geheimen.",
  "stories_not_signed_in": "Niet ingelogd",
  "stories_encryption_required":
      "Stel versleuteling in voordat je een verhaal plaatst.",
  "stories_my_story_room_name": "Mijn verhaal",
  "stories_session_changed": "Sessie gewijzigd",
  "stories_story_label": "Verhaal",
  "stories_write_first": "Schrijf eerst een verhaal.",
  "stories_your_story": "Je verhaal",
  "stories_pick_photo_error": "Die foto kan niet worden gekozen.",
  "stories_empty_post_error": "Schrijf eerst een verhaal of voeg een foto toe.",
  "stories_post_error":
      "Je verhaal kan niet worden geplaatst. Probeer het opnieuw.",
  "stories_new_title": "Nieuw verhaal",
  "stories_hint": "Deel een moment…",
  "stories_remove_photo": "Foto verwijderen",
  "stories_add_photo": "Foto toevoegen",
  "stories_privacy_note":
      "Verhalen verdwijnen na 24 uur. Ze zijn end-to-end-versleuteld en alleen zichtbaar voor mensen met wie je ze deelt.",
  "stories_posting": "Plaatsen…",
  "stories_post_button": "Verhaal plaatsen",
  "stories_add_story": "Verhaal toevoegen",
  "stories_title": "Verhalen",
  "stories_toggle_subtitle":
      "Toon foto- en tekstupdates van 24 uur bovenaan je inbox",
  "stories_load_error": "De verhalen kunnen niet worden geladen.",
  "stories_no_active": "Geen actieve verhalen",
  "transcription_unavailable":
      "Transcriptie op het apparaat is hier niet beschikbaar.",
  "transcription_mic_permission_needed":
      "De spraakherkenning van Android heeft toegang tot de microfoon nodig, ook al wordt er niets opgenomen.",
  "transcription_no_recognizer":
      "Dit apparaat heeft geen lokale spraakherkenning.",
  "transcription_no_speech": "Er is geen spraak herkend.",
  "transcription_language_unavailable":
      "{reason}. Probeer het over een tijdje opnieuw.",
  "transcription_language_fallback": "Deze taal is niet beschikbaar",
  "transcription_failed": "Dit bericht kan niet worden getranscribeerd.",
  "transcription_transcribe": "Transcriberen",
  "transcription_working": "Transcriberen…",
  "transcription_semantics_label": "Transcript: {text}",
  "translation_unavailable":
      "Vertalen op het apparaat is hier niet beschikbaar.",
  "translation_detect_failed": "Taalherkenning is mislukt.",
  "translation_no_result": "Geen vertaling ontvangen.",
  "translation_failed": "Vertalen is mislukt.",
  "translation_lang_en": "Engels",
  "translation_lang_es": "Spaans",
  "translation_lang_fr": "Frans",
  "translation_lang_de": "Duits",
  "translation_lang_pt": "Portugees",
  "translation_lang_it": "Italiaans",
  "translation_lang_nl": "Nederlands",
  "translation_lang_ja": "Japans",
  "translation_lang_zh": "Chinees",
  "translation_lang_ru": "Russisch",
  "translation_lang_ar": "Arabisch",
  "translation_lang_hi": "Hindi",
  "translation_translate": "Vertalen",
  "translation_consent_title": "Vertalen op het apparaat",
  "translation_consent_body":
      "Het vertalen gebeurt volledig op je telefoon. De eerste keer dat je naar een taal vertaalt, wordt een klein model (~30 MB) gedownload. Je berichten verlaten het apparaat nooit.",
  "translation_failed_retry": "Vertalen is mislukt. Probeer het opnieuw.",
  "translation_into": "Naar",
  "translation_working": "Vertalen…",
  "user_status_expiry_never": "Niet wissen",
  "user_status_expiry_1_hour": "1 uur",
  "user_status_expiry_4_hours": "4 uur",
  "user_status_expiry_today": "Vandaag",
  "user_status_label": "Status",
  "user_status_set_prompt": "Stel een status of notitie in",
  "user_status_title": "Je status",
  "user_status_hint": "Wat ben je aan het doen?",
  "user_status_clear_after": "Wissen na",
  "user_status_save": "Status opslaan",
  "widgets_host_title": "Apps en widgets",
  "widgets_host_count_summary":
      "{count, plural, =0{Integraties en eigen widgets} one{{count} widget} other{{count} widgets}}",
  "widgets_host_this_room": "deze kamer",
  "widgets_host_add_title": "Widget toevoegen",
  "widgets_host_name_label": "Naam",
  "widgets_host_url_label": "HTTPS-URL",
  "widgets_host_personal_title": "Alleen voor mij",
  "widgets_host_personal_subtitle":
      "Anders wordt de widget voor iedereen in de kamer toegevoegd",
  "widgets_host_invalid_input": "Voer een naam en een geldige HTTPS-URL in.",
  "widgets_host_add_error":
      "De widget kan niet worden toegevoegd. Controleer je rechten.",
  "widgets_host_remove_error": "De widget kan niet worden verwijderd.",
  "widgets_host_empty":
      "Nog geen widgets.\nVoeg met de knop + een integratie of eigen widget toe.",
  "widgets_host_host_personal": "{host} · alleen voor mij",
  "widgets_host_load_error": "De widget kan niet worden geladen.",
  "widgets_host_consent_room_title": "Mag deze widget kamergegevens lezen?",
  "widgets_host_consent_room_body":
      "De widget ‘{name}’ wil met deze kamer communiceren. Geef alleen toegang aan widgets die je vertrouwt.",
  "widgets_host_consent_openid_title": "Je accounttoken met deze widget delen?",
  "widgets_host_consent_openid_body":
      "De widget ‘{name}’ vraagt om een OpenID-token dat je account identificeert. Sta dit alleen toe voor vertrouwde widgets.",
  "widgets_host_deny": "Weigeren",
  "widgets_host_allow": "Toestaan",
  "widgets_host_sandbox_banner":
      "Widget in sandbox: geen toegang totdat jij die goedkeurt.",
  "live_loc_am": "a.m.",
  "live_loc_background_note":
      "Parallax blijft op de achtergrond je locatie delen en toont een melding totdat je stopt of de tijd om is.",
  "live_loc_card_live_ends": "Live locatie · eindigt {time}",
  "live_loc_choose_duration": "Kies hoelang je je live locatie wilt delen.",
  "live_loc_date_time": "{day}/{month} {time}",
  "live_loc_disclaimer":
      "Je live-locatiegeschiedenis wordt in de kamer opgeslagen en blijft na afloop zichtbaar voor leden.",
  "live_loc_duration_15m": "15 minuten",
  "live_loc_duration_1h": "1 uur",
  "live_loc_duration_8h": "8 uur",
  "live_loc_ended": "Live locatie beëindigd",
  "live_loc_ends_at": "Eindigt {time}",
  "live_loc_first_and_others":
      "{count, plural, one{{name} en 1 ander} other{{name} en {count} anderen}}",
  "live_loc_gps_disabled": "Schakel je gps in om locatiefuncties te gebruiken.",
  "live_loc_marker_last": "Laatst bekende locatie van {name}",
  "live_loc_marker_live": "Live locatie van {name}",
  "live_loc_name_you": "{name} (jij)",
  "live_loc_no_maps_app": "Geen enkele app kan deze locatie openen.",
  "live_loc_no_permission":
      "Je hebt geen rechten om je live locatie in deze kamer te delen",
  "live_loc_nobody_sharing": "Niemand deelt een locatie",
  "live_loc_notif_channel": "Live locatie delen",
  "live_loc_notif_text": "Open Parallax om te stoppen met delen.",
  "live_loc_notif_title": "Parallax deelt je live locatie",
  "live_loc_on_the_map": "Op de kaart",
  "live_loc_open_in_maps": "Openen in kaarten-app",
  "live_loc_open_settings": "Instellingen openen",
  "live_loc_others_sharing":
      "{count, plural, one{1 ander deelt} other{{count} anderen delen}}",
  "live_loc_people_count":
      "{count, plural, one{1 persoon} other{{count} personen}}",
  "live_loc_people_sharing":
      "{count, plural, one{1 persoon deelt een live locatie} other{{count} personen delen een live locatie}}",
  "live_loc_permission_denied":
      "Parallax heeft toegang tot je locatie nodig om die live te delen. Geef toegang wanneer daarom wordt gevraagd en probeer het opnieuw.",
  "live_loc_permission_denied_forever":
      "Parallax heeft geen toestemming om je locatie te gebruiken. Je kunt toegang geven via Instellingen.",
  "live_loc_permission_unavailable":
      "Parallax heeft geen toegang tot je locatie gekregen. Probeer het later opnieuw.",
  "live_loc_pm": "p.m.",
  "live_loc_send_retrying":
      "Je locatie kan niet worden verstuurd. Opnieuw proberen…",
  "live_loc_share_action": "Live locatie delen",
  "live_loc_shared_other_device": "Gedeeld vanaf een ander apparaat",
  "live_loc_show_on_map": "Live locatie op de kaart tonen",
  "live_loc_start_error":
      "Het delen van je live locatie kan niet worden gestart. Controleer je verbinding en probeer het opnieuw.",
  "live_loc_starting": "Live locatie starten…",
  "live_loc_stop": "Stoppen",
  "live_loc_stop_error":
      "Het delen van je live locatie kan niet worden gestopt. Controleer je verbinding en probeer het opnieuw.",
  "live_loc_stop_sharing": "Stoppen met delen",
  "live_loc_title": "Live locatie",
  "live_loc_tomorrow_time": "morgen {time}",
  "live_loc_two_sharers": "{first} en {second}",
  "live_loc_until_time": "Tot {time}",
  "live_loc_updated_and_ends": "{updated} · eindigt {time}",
  "live_loc_updated_days_ago": "{count} d geleden bijgewerkt",
  "live_loc_updated_hours_ago": "{count} u geleden bijgewerkt",
  "live_loc_updated_just_now": "Zojuist bijgewerkt",
  "live_loc_updated_min_ago": "{count} min geleden bijgewerkt",
  "live_loc_waiting": "Wachten op live locatie…",
  "live_loc_you_are_sharing": "Je deelt je live locatie",
  "notifs_audio": "Audio",
  "notifs_call_started": "Oproep gestart",
  "notifs_channel_calls": "Oproepen",
  "notifs_channel_calls_desc": "Inkomende oproepen",
  "notifs_channel_messages_desc": "Berichten en vermeldingen",
  "notifs_check_battery_error":
      "De status van batterijoptimalisatie kan niet worden gelezen.",
  "notifs_check_battery_exempt":
      "Parallax is uitgezonderd van batterijoptimalisatie.",
  "notifs_check_battery_fix": "Uitzonderen",
  "notifs_check_battery_na": "Geen batterijoptimalisatie op dit platform.",
  "notifs_check_battery_restricted":
      "Android kan Parallax op de achtergrond stoppen.",
  "notifs_check_battery_title": "Batterijoptimalisatie",
  "notifs_check_connection_fix": "Starten",
  "notifs_check_connection_na": "Niet van toepassing op dit platform.",
  "notifs_check_connection_running": "De achtergrondverbinding is actief.",
  "notifs_check_connection_stopped": "De achtergrondverbinding is niet actief.",
  "notifs_check_connection_title": "Achtergrondverbinding",
  "notifs_check_permission_allowed": "Meldingen zijn toegestaan.",
  "notifs_check_permission_blocked":
      "Meldingen zijn geblokkeerd voor Parallax.",
  "notifs_check_permission_error":
      "De machtigingsstatus kan niet worden gelezen.",
  "notifs_check_permission_fix": "Toestaan",
  "notifs_check_permission_platform":
      "Wordt op dit apparaat door het platform beheerd.",
  "notifs_check_permission_title": "Machtiging voor meldingen",
  "notifs_check_pushers_count":
      "{count, plural, one{1 pusher geregistreerd bij je homeserver.} other{{count} pushers geregistreerd bij je homeserver.}}",
  "notifs_check_pushers_error":
      "De homeserver is niet bereikbaar om pushers op te vragen.",
  "notifs_check_pushers_none":
      "Geen pushers geregistreerd: meldingen komen binnen via de ingebouwde verbinding.",
  "notifs_check_pushers_signed_out": "Log in om pushers te controleren.",
  "notifs_check_pushers_title": "Pushers op homeserver",
  "notifs_conversation": "Gesprek",
  "notifs_copy_code": "Code kopiëren",
  "notifs_copy_number": "Nummer kopiëren",
  "notifs_file": "Bestand",
  "notifs_image": "Afbeelding",
  "notifs_incoming_call": "Inkomende oproep",
  "notifs_invited_chat": "{sender} heeft je uitgenodigd om te chatten",
  "notifs_invited_room": "{sender} heeft je uitgenodigd voor {room}",
  "notifs_location": "📍 Locatie",
  "notifs_locked_chat": "Vergrendelde chat",
  "notifs_mark_as_read": "Markeren als gelezen",
  "notifs_me": "Ik",
  "notifs_missed_call": "Gemiste oproep",
  "notifs_poll": "Peiling",
  "notifs_poll_ended": "Peiling beëindigd",
  "notifs_poll_question": "Peiling: {question}",
  "notifs_privacy_note":
      "Pushmeldingen bevatten alleen kamer- en gebeurtenis-ID’s. Parallax haalt elk bericht op dit apparaat op en ontsleutelt het voordat het wordt getoond. Op een beveiligd vergrendelscherm verbergt Android de inhoud als je er in de systeeminstellingen voor kiest gevoelige meldingen te verbergen.",
  "notifs_quick_reply": "Snel antwoord",
  "notifs_quick_reply_failed":
      "Je antwoord kan niet worden verstuurd. Open de kamer om het opnieuw te proberen.",
  "notifs_quick_reply_pending":
      "Antwoord nog niet verstuurd. Open Parallax om het te versturen.",
  "notifs_reacted_with": "Heeft gereageerd met {reaction}",
  "notifs_save_error": "De meldingsinstellingen kunnen niet worden opgeslagen.",
  "notifs_show_content_subtitle":
      "Afzender, berichttekst en kamernaam. Als dit uit staat, geven meldingen alleen aan dat je een nieuw bericht hebt.",
  "notifs_show_content_title": "Berichtinhoud tonen",
  "notifs_show_media_subtitle":
      "Foto’s, stickers en videominiaturen, gedownload en ontsleuteld op dit apparaat.",
  "notifs_show_media_title": "Mediavoorbeelden in meldingen tonen",
  "notifs_someone": "Iemand",
  "notifs_started_live_location": "Deelt nu een live locatie",
  "notifs_sticker": "Sticker",
  "notifs_summary_count":
      "{count, plural, one{1 melding} other{{count} meldingen}}",
  "notifs_test_body": "Als je dit ziet, werken meldingen.",
  "notifs_test_channel_desc":
      "Testmeldingen vanaf het scherm voor probleemoplossing",
  "notifs_test_channel_name": "Test voor probleemoplossing",
  "notifs_test_title": "Testmelding van Parallax",
  "notifs_troubleshoot_intro":
      "Actuele controles van hoe dit apparaat meldingen ontvangt.",
  "notifs_troubleshoot_rerun": "Opnieuw controleren",
  "notifs_troubleshoot_send_test": "Testmelding versturen",
  "notifs_troubleshoot_sending": "Versturen…",
  "notifs_troubleshoot_subtitle":
      "Controleer machtigingen, achtergrondsynchronisatie en pushers",
  "notifs_troubleshoot_title": "Problemen met meldingen oplossen",
  "notifs_unavailable_note":
      "Meldingsinstellingen zijn niet beschikbaar op dit apparaat.",
  "notifs_verification_request": "Verificatieverzoek",
  "notifs_video": "Video",
  "notifs_voice_message": "Spraakbericht",
  "platform_accept_invitation": "Uitnodiging accepteren",
  "platform_cant_open_link": "Parallax kan die link niet openen.",
  "platform_chat_unavailable": "Die chat is niet meer beschikbaar.",
  "platform_direct_chat": "Directe chat",
  "platform_encrypted": "Versleuteld",
  "platform_files_unreadable": "Die bestanden kunnen niet worden gelezen.",
  "platform_invalid_matrix_link":
      "Voer een matrix.to-link of een matrix:-link naar een kamer of persoon in.",
  "platform_invite_accept_error":
      "De uitnodiging kan niet worden geaccepteerd. Probeer het opnieuw.",
  "platform_join_error":
      "Deelnemen aan deze kamer is niet gelukt. Controleer je verbinding en probeer het opnieuw.",
  "platform_join_forbidden":
      "Je kunt niet deelnemen aan deze kamer. Mogelijk is een uitnodiging nodig.",
  "platform_join_not_found": "Deze kamer is niet gevonden vanaf je server.",
  "platform_join_room": "Deelnemen aan kamer",
  "platform_join_space": "Deelnemen aan space",
  "platform_join_timeout":
      "Deelnemen duurt langer dan verwacht. De kamer verschijnt in je lijst zodra je server dit bevestigt.",
  "platform_link_label": "Link",
  "platform_link_own_account": "Die link gaat naar je eigen account.",
  "platform_link_points_to_message":
      "Deze link gaat naar een bericht in deze kamer.",
  "platform_links_and_sharing": "Links en delen",
  "platform_mark_read_error": "Kan dat gesprek niet als gelezen markeren.",
  "platform_marked_as_read": "Als gelezen gemarkeerd.",
  "platform_matrix_user": "Matrix-gebruiker",
  "platform_member_count": "{count, plural, one{1 lid} other{{count} leden}}",
  "platform_no_rooms_match": "Geen kamers gevonden voor “{query}”.",
  "platform_no_rooms_yet":
      "Nog geen kamers. Neem eerst deel aan een kamer of start een gesprek.",
  "platform_open_matrix_link": "Een Matrix-link openen",
  "platform_open_matrix_link_subtitle":
      "Plak een link naar een kamer, bericht of gebruiker",
  "platform_room_alias_unsupported":
      "Kameradressen kunnen in deze sessie niet worden geopend.",
  "platform_room_fallback": "Kamer",
  "platform_room_invite_only":
      "Deze kamer is alleen op uitnodiging, dus deelnemen lukt mogelijk niet zonder uitnodiging.",
  "platform_room_invited": "Je bent uitgenodigd voor deze kamer.",
  "platform_room_link": "Kamerlink",
  "platform_room_not_found":
      "Kan {room} niet vinden. Controleer het adres of probeer het later opnieuw.",
  "platform_search_rooms": "Kamers zoeken",
  "platform_send_another_room": "Of verstuur naar een andere kamer",
  "platform_send_to_room": "Versturen naar een kamer",
  "platform_send_to_target": "Versturen naar {room}",
  "platform_share_dropped_size":
      "{count, plural, one{1 item overgeslagen: bestanden mogen maximaal 100 MB zijn, tot {max} tegelijk.} other{{count} items overgeslagen: bestanden mogen maximaal 100 MB zijn, tot {max} tegelijk.}}",
  "platform_share_dropped_unreadable":
      "{count, plural, one{1 item kon niet worden gelezen en wordt overgeslagen.} other{{count} items konden niet worden gelezen en worden overgeslagen.}}",
  "platform_share_files":
      "{count, plural, one{1 bestand} other{{count} bestanden}}",
  "platform_share_partial_error": "Sommige items konden niet worden gedeeld.",
  "platform_share_photos": "{count, plural, one{1 foto} other{{count} foto's}}",
  "platform_share_room_error":
      "Kan niet delen met {room}. Probeer het opnieuw.",
  "platform_share_too_large":
      "Bestanden mogen maximaal 100 MB zijn om te delen.",
  "platform_share_unreadable": "Niets van wat is gedeeld kon worden gelezen.",
  "platform_share_videos":
      "{count, plural, one{1 video} other{{count} video's}}",
  "platform_sharing_desc_android":
      "Deel foto's, video's, bestanden en tekst vanuit andere apps met Parallax. Het deelmenu van Android stelt je recentste chats voor, tenzij er een PIN voor schermvergrendeling is ingesteld. matrix.to- en matrix:-links worden hier ook geopend.",
  "platform_sharing_desc_apple":
      "Deel op iPhone en iPad foto's, video's, bestanden en tekst met Parallax via het deelmenu. Op Mac is delen door slepen nog niet beschikbaar. matrix.to- en matrix:-links worden op beide hier geopend.",
  "platform_sharing_desc_windows":
      "Deel foto's, video's, bestanden en tekst met Parallax door ze naar het venster te slepen of met Parallax te openen. Je recentste chats verschijnen in de snelle lijst op de taakbalk, tenzij er een PIN voor schermvergrendeling is ingesteld. matrix.to- en matrix:-links worden hier ook geopend.",
  "platform_space_link": "Space-link",
  "platform_start_dm_error":
      "Kan dit gesprek niet starten. Probeer het opnieuw.",
  "platform_up_android_only": "UnifiedPush is alleen beschikbaar op Android.",
  "platform_up_choose_distributor":
      "Kies welke UnifiedPush-distributeur je wilt gebruiken en schakel push opnieuw in.",
  "platform_up_distributor_removed":
      "De gekozen UnifiedPush-distributeur is niet meer geïnstalleerd. Kies een andere.",
  "platform_up_endpoint_timeout":
      "Je distributeur heeft niet binnen 30 seconden een push-eindpunt geleverd. Open de app, controleer de verbinding en probeer het opnieuw.",
  "platform_up_fcm_distributor": "FCM-distributeur",
  "platform_up_gateway_unreachable":
      "Kan {host} niet bereiken om de Matrix-gateway te controleren. Controleer je verbinding of voer zelf een gateway-URL in.",
  "platform_up_invalid_endpoint":
      "Je distributeur gaf een ongeldig eindpunt terug.",
  "platform_up_no_distributor":
      "Er is geen UnifiedPush-distributeur geïnstalleerd. Installeer er een, zoals ntfy, en probeer het opnieuw.",
  "platform_up_no_gateway":
      "De server van je distributeur biedt geen Matrix-gateway. Voer een URL van een Matrix-gateway in (bijvoorbeeld https://matrix.gateway.unifiedpush.org/_matrix/push/v1/notify) en probeer het opnieuw.",
  "platform_up_non_https":
      "Je distributeur gaf een eindpunt zonder HTTPS. Voer zelf een HTTPS-URL van een Matrix-gateway in.",
  "platform_up_reg_action_required":
      "Je distributeur vraagt om actie (bijvoorbeeld inloggen). Open de app en probeer het opnieuw.",
  "platform_up_reg_failed":
      "Je distributeur kon Parallax niet registreren. Probeer het opnieuw.",
  "platform_up_reg_network":
      "Je distributeur kon niet registreren: er is geen netwerkverbinding. Probeer het opnieuw als je online bent.",
  "platform_up_reg_vapid":
      "Deze distributeur vereist VAPID-sleutels, die Matrix-gateways niet gebruiken. Kies een andere distributeur.",
  "platform_up_turned_off": "Push is uitgeschakeld.",
  "platform_up_unregistered":
      "Je UnifiedPush-distributeur heeft de registratie van Parallax verwijderd. Schakel push opnieuw in om opnieuw te registreren.",
  "platform_window_maximize": "Maximaliseren",
  "platform_window_minimize": "Minimaliseren",
  "platform_window_restore": "Herstellen",
  "scheduled_am": "a.m.",
  "scheduled_cancel_dialog_body": "Het wordt niet verstuurd.",
  "scheduled_cancel_dialog_title": "Dit geplande bericht annuleren?",
  "scheduled_cancel_message": "Bericht annuleren",
  "scheduled_cancelled": "Gepland bericht geannuleerd.",
  "scheduled_count":
      "{count, plural, one{1 gepland bericht} other{{count} geplande berichten}}",
  "scheduled_date_time": "{weekday} {day} {month}, {time}",
  "scheduled_date_year_time": "{weekday} {day} {month} {year}, {time}",
  "scheduled_duration_days": "{count, plural, one{1 dag} other{{count} dagen}}",
  "scheduled_duration_hours": "{count, plural, one{1 uur} other{{count} uur}}",
  "scheduled_duration_minutes":
      "{count, plural, one{1 minuut} other{{count} minuten}}",
  "scheduled_duration_seconds":
      "{count, plural, one{1 seconde} other{{count} seconden}}",
  "scheduled_empty": "Geen geplande berichten in deze kamer.",
  "scheduled_encrypted_list_note":
      "Versleutelde berichten zijn versleuteld toen je ze inplande. Mensen die daarna zijn gaan deelnemen, kunnen ze niet lezen.",
  "scheduled_encrypted_note":
      "Wordt nu versleuteld. Mensen die na het inplannen gaan deelnemen aan de kamer, kunnen het niet lezen.",
  "scheduled_err_cant_reschedule":
      "Dit bericht kan niet vanaf dit apparaat worden verzet.",
  "scheduled_err_empty": "Schrijf eerst een bericht.",
  "scheduled_err_encryption_unavailable":
      "Versleuteling is nu niet beschikbaar, dus er is niets ingepland.",
  "scheduled_err_future": "Kies een tijdstip in de toekomst.",
  "scheduled_err_generic":
      "Kan dit bericht niet inplannen. Probeer het opnieuw.",
  "scheduled_err_invalid_response":
      "Je homeserver gaf een onverwacht antwoord. Controleer de lijst met geplande berichten voordat je het opnieuw probeert.",
  "scheduled_err_limited":
      "Je homeserver accepteert nu geen geplande berichten meer. Probeer het later opnieuw of annuleer er een die je niet meer nodig hebt.",
  "scheduled_err_max_delay":
      "Bij je homeserver kun je berichten maximaal {duration} vooruit inplannen.",
  "scheduled_err_no_edits": "Bewerkingen kunnen niet worden ingepland.",
  "scheduled_err_not_found": "Dit bericht is al verstuurd of geannuleerd.",
  "scheduled_err_not_in_room": "Je zit niet meer in deze kamer.",
  "scheduled_err_probe_failed":
      "Kan niet controleren of je homeserver geplande berichten ondersteunt.",
  "scheduled_err_reply_unavailable":
      "Het bericht waarop je antwoordt, is niet meer beschikbaar.",
  "scheduled_err_reschedule_both":
      "Het origineel is al verstuurd en de nieuwe kopie staat nog gepland. Annuleer die in de lijst.",
  "scheduled_err_reschedule_original_remaining":
      "Verzet, maar het origineel staat nog gepland. Annuleer het in de lijst.",
  "scheduled_err_sent_immediately":
      "Je homeserver heeft dit bericht meteen verstuurd in plaats van het in te plannen.",
  "scheduled_err_too_far":
      "Dat is verder vooruit dan je homeserver toestaat. Kies een eerder tijdstip.",
  "scheduled_err_unsupported":
      "Je homeserver ondersteunt geen geplande berichten.",
  "scheduled_err_within_year": "Kies een tijdstip binnen het komende jaar.",
  "scheduled_keep": "Behouden",
  "scheduled_message_fallback": "Gepland bericht",
  "scheduled_month_apr": "apr",
  "scheduled_month_aug": "aug",
  "scheduled_month_dec": "dec",
  "scheduled_month_feb": "feb",
  "scheduled_month_jan": "jan",
  "scheduled_month_jul": "jul",
  "scheduled_month_jun": "jun",
  "scheduled_month_mar": "mrt",
  "scheduled_month_may": "mei",
  "scheduled_month_nov": "nov",
  "scheduled_month_oct": "okt",
  "scheduled_month_sep": "sep",
  "scheduled_next": "Volgende: {time}",
  "scheduled_pick_date_time": "Datum en tijd kiezen…",
  "scheduled_pm": "p.m.",
  "scheduled_preset_30m": "Over 30 minuten",
  "scheduled_preset_monday": "Maandag, 9.00 uur",
  "scheduled_preset_tomorrow": "Morgen, 9.00 uur",
  "scheduled_preset_tonight": "Vanavond, 18.00 uur",
  "scheduled_preset_too_far": "Verder vooruit dan je homeserver toestaat",
  "scheduled_preview_unavailable":
      "Berichtvoorbeeld is niet beschikbaar op dit apparaat.",
  "scheduled_refresh_failed":
      "Kan niet vernieuwen vanaf je homeserver. Je ziet wat op dit apparaat is opgeslagen.",
  "scheduled_reschedule": "Verzetten",
  "scheduled_rescheduled_for": "Verzet naar {time}.",
  "scheduled_scheduled_for": "Gepland voor {time}.",
  "scheduled_send_at": "Versturen om",
  "scheduled_send_later": "Later versturen",
  "scheduled_send_later_ellipsis": "Later versturen…",
  "scheduled_send_now": "Nu versturen",
  "scheduled_send_on": "Versturen op",
  "scheduled_sending_eyebrow": "Versturen",
  "scheduled_sent": "Bericht verstuurd.",
  "scheduled_title": "Geplande berichten",
  "scheduled_today_time": "Vandaag, {time}",
  "scheduled_tomorrow_time": "Morgen, {time}",
  "scheduled_unconfirmed": "Nog niet bevestigd door je homeserver.",
  "scheduled_undo_seconds_short": "{seconds} s",
  "scheduled_undo_send_off_desc": "Berichten worden meteen verstuurd.",
  "scheduled_undo_send_on_desc":
      "{seconds, plural, one{Berichten wachten 1 seconde voordat ze worden verstuurd, zodat je ze kunt terughalen. Als je de app verlaat, worden ze meteen verstuurd.} other{Berichten wachten {seconds} seconden voordat ze worden verstuurd, zodat je ze kunt terughalen. Als je de app verlaat, worden ze meteen verstuurd.}}",
  "scheduled_undo_send_title": "Versturen ongedaan maken",
  "scheduled_weekday_fri": "vr",
  "scheduled_weekday_mon": "ma",
  "scheduled_weekday_sat": "za",
  "scheduled_weekday_sun": "zo",
  "scheduled_weekday_thu": "do",
  "scheduled_weekday_tue": "di",
  "scheduled_weekday_wed": "wo",
  "threads_account_changed": "Account gewijzigd. Open deze kamer opnieuw.",
  "threads_browse_subtitle": "Blader door alle threads in deze kamer",
  "threads_empty_all":
      "Nog geen threads in deze kamer. Start er een vanuit een bericht.",
  "threads_empty_mine":
      "Je hebt nog aan geen enkele thread in deze kamer deelgenomen.",
  "threads_filter_all": "Alle threads",
  "threads_filter_mine": "Mijn threads",
  "threads_in_room_semantics": "Threads in {room}",
  "threads_jump_to_latest": "Naar nieuwste",
  "threads_jump_to_latest_error": "Kan de nieuwste berichten niet laden.",
  "threads_jumped_to_message": "Naar dit bericht gegaan",
  "threads_load_error": "Kan threads niet laden. Probeer het opnieuw.",
  "threads_load_more": "Meer threads laden",
  "threads_load_more_error": "Kan niet meer threads laden.",
  "threads_open_semantics": "Thread openen, {count}",
  "threads_preview_audio": "Audio",
  "threads_preview_file": "Bestand",
  "threads_preview_image": "Afbeelding",
  "threads_preview_location": "Locatie",
  "threads_preview_poll": "Poll",
  "threads_preview_sticker": "Sticker",
  "threads_preview_video": "Video",
  "threads_preview_voice": "Spraakbericht",
  "threads_reply_count":
      "{count, plural, one{1 antwoord} other{{count} antwoorden}}",
  "threads_search_clear_body":
      "Berichten die al op dit apparaat zijn geïndexeerd, worden verwijderd. Nieuwe berichten worden weer geïndexeerd zolang zoeken op dit apparaat aanstaat.",
  "threads_search_clear_button": "Zoekindex wissen",
  "threads_search_clear_error": "Kan de zoekindex niet wissen.",
  "threads_search_clear_title": "Zoekindex van apparaat wissen?",
  "threads_search_eyebrow": "Berichten zoeken",
  "threads_search_off_body":
      "Hiermee wordt de zoekindex op dit apparaat verwijderd. Versleutelde berichten verschijnen dan niet meer in de zoekresultaten.",
  "threads_search_off_title": "Zoeken op dit apparaat uitzetten?",
  "threads_search_privacy_note":
      "Versleutelde berichten kunnen niet op de server worden doorzocht. Daarom houdt Parallax een zoekindex bij van de berichten die dit apparaat ontsleutelt. De index verlaat dit apparaat nooit. Net als de berichtenopslag van Parallax staat de index onversleuteld in de privéopslag van de app. De index wordt verwijderd als je uitlogt of dit uitzet. Alleen berichten die worden ontvangen terwijl dit aanstaat, worden geïndexeerd.",
  "threads_search_toggle_error": "Kan zoeken op dit apparaat niet wijzigen.",
  "threads_search_toggle_subtitle":
      "Versleutelde kamers opnemen bij het zoeken naar berichten",
  "threads_search_toggle_title": "Zoeken in de geschiedenis van dit apparaat",
  "threads_search_turn_off": "Uitzetten",
  "threads_title": "Threads",
  "threads_unable_to_decrypt": "🔒 Kan dit bericht niet ontsleutelen",
  "threads_unavailable": "Threads zijn niet beschikbaar voor dit account.",
  "threads_unread_replies": "Ongelezen antwoorden",
  "threads_unsupported":
      "Deze homeserver biedt geen lijst met threads. Open een thread vanuit het bericht in de kamer.",
  "threads_weekday_fri": "vr",
  "threads_weekday_mon": "ma",
  "threads_weekday_sat": "za",
  "threads_weekday_sun": "zo",
  "threads_weekday_thu": "do",
  "threads_weekday_tue": "di",
  "threads_weekday_wed": "wo",
  "threads_yesterday": "Gisteren",
  "composer_chat_effects": "Chateffecten",
  "composer_create_link": "Link maken",
  "composer_edit_link": "Link bewerken",
  "composer_effect_confetti_desc": "Verstuurt het bericht met confetti",
  "composer_effect_fireworks_desc": "Verstuurt het bericht met vuurwerk",
  "composer_effect_hearts_desc": "Verstuurt het bericht met hartjes",
  "composer_effect_rainfall_desc": "Verstuurt het bericht met regen",
  "composer_effect_snowfall_desc": "Verstuurt het bericht met sneeuw",
  "composer_effect_space_invaders_desc":
      "Verstuurt het bericht met een ruimte-effect",
  "composer_format_bold": "Vet maken",
  "composer_format_bullet_list": "Opsommingslijst aan/uit",
  "composer_format_code_block": "Codeblok aan/uit",
  "composer_format_indent": "Inspringen",
  "composer_format_inline_code": "Opmaken als inline code",
  "composer_format_italic": "Cursief maken",
  "composer_format_link": "Link instellen",
  "composer_format_numbered_list": "Genummerde lijst aan/uit",
  "composer_format_quote": "Citaat aan/uit",
  "composer_format_strikethrough": "Doorhalen",
  "composer_format_underline": "Onderstrepen",
  "composer_format_unindent": "Minder inspringen",
  "composer_link_invalid":
      "Voer een geldige link in die begint met https://, http:// of mailto:.",
  "composer_link_text_label": "Tekst",
  "composer_link_url_label": "Link",
  "composer_remove_link": "Link verwijderen",
  "composer_show_chat_effects": "Chateffecten tonen",
  "composer_show_chat_effects_subtitle":
      "Speel animaties zoals confetti af als er een bericht als /confetti of 🎉 binnenkomt. Uit als op je apparaat beperkte beweging is ingesteld.",
  "composer_slash_arg_message": "<bericht>",
  "composer_slash_me_desc": "Toont een actie",
  "composer_slash_plain_desc":
      "Verstuurt een bericht als platte tekst, zonder het als markdown te interpreteren",
  "composer_slash_prepend_emoticon_desc":
      "Zet {emoticon} voor een bericht in platte tekst",
  "composer_slash_spoiler_desc": "Verstuurt het bericht als spoiler",
  "composer_slash_unrecognised":
      "Onbekende opdracht: /{command}. Begin je bericht met // om het met een schuine streep te laten beginnen.",
  "composer_slash_usage": "Gebruik: /{command} {args}",
  "reactions_account_changed_reopen_message":
      "Account gewijzigd. Open dit bericht opnieuw.",
  "reactions_account_changed_reopen_room":
      "Account gewijzigd. Open deze kamer opnieuw.",
  "reactions_add_reaction": "Reactie toevoegen",
  "reactions_block_user": "Gebruiker blokkeren",
  "reactions_block_user_subtitle":
      "Verberg toekomstige berichten van deze persoon. Berichten die al op dit apparaat staan, blijven mogelijk zichtbaar tot de kamer opnieuw wordt geladen.",
  "reactions_choose_rooms": "Kamers kiezen",
  "reactions_could_not_load_message_retry":
      "Kan dit bericht niet laden. Tik om het opnieuw te proberen.",
  "reactions_could_not_pin": "Kan dit bericht niet vastmaken.",
  "reactions_could_not_remove_message": "Kan dit bericht niet verwijderen.",
  "reactions_could_not_unpin": "Kan dit bericht niet losmaken.",
  "reactions_encrypted": "Versleuteld",
  "reactions_enter_reason": "Voer een reden in…",
  "reactions_forward_account_changed":
      "Account gewijzigd. Stuur het bericht opnieuw door.",
  "reactions_forward_all_rooms": "Alle kamers",
  "reactions_forward_failed":
      "Kan niet doorsturen naar {rooms}. Probeer het opnieuw.",
  "reactions_forward_max_rooms":
      "Je kunt naar maximaal {max} kamers tegelijk doorsturen.",
  "reactions_forward_more_count": "+{count} meer",
  "reactions_forward_no_matches": "Geen kamers gevonden voor je zoekopdracht.",
  "reactions_forward_no_rooms":
      "Nog geen kamers waarin je berichten kunt plaatsen.",
  "reactions_forward_partial_failed":
      "{sentCount, plural, one{Doorsturen naar {rooms} is niet gelukt. Verstuurd naar {sentCount} andere kamer. Probeer het opnieuw.} other{Doorsturen naar {rooms} is niet gelukt. Verstuurd naar {sentCount} andere kamers. Probeer het opnieuw.}}",
  "reactions_forward_suggestions": "Suggesties",
  "reactions_forward_title":
      "{count, plural, one{Bericht doorsturen} other{{count} berichten doorsturen}}",
  "reactions_forward_to_rooms":
      "{count, plural, one{Doorsturen naar {count} kamer} other{Doorsturen naar {count} kamers}}",
  "reactions_forwarded": "Doorgestuurd",
  "reactions_forwarded_count":
      "{count, plural, one{{count} bericht doorgestuurd} other{{count} berichten doorgestuurd}}",
  "reactions_forwarding": "Doorsturen…",
  "reactions_load_failed":
      "Er kan niet worden geladen wie heeft gereageerd. De aantallen hierboven komen van dit apparaat.",
  "reactions_loading_message": "Bericht laden…",
  "reactions_message_from": "Bericht van {sender}",
  "reactions_message_not_available": "Bericht niet beschikbaar",
  "reactions_no_details": "Nog geen details over deze reactie.",
  "reactions_not_encrypted": "Niet versleuteld",
  "reactions_pin": "Vastzetten",
  "reactions_pinned_empty_subtitle":
      "Houd een bericht ingedrukt en kies ‘Vastzetten’ om het hier te tonen.",
  "reactions_pinned_empty_title":
      "Zet belangrijke berichten vast zodat ze makkelijk te vinden zijn",
  "reactions_pinned_message": "Vastgezet bericht",
  "reactions_pinned_message_of": "Vastgezet bericht · {current} van {total}",
  "reactions_pinned_messages": "Vastgezette berichten",
  "reactions_pinned_messages_title":
      "{count, plural, =0{Vastgezette berichten} one{{count} vastgezet bericht} other{{count} vastgezette berichten}}",
  "reactions_pinned_options": "Opties voor vastgezette berichten",
  "reactions_preview_audio": "Audio",
  "reactions_preview_file": "Bestand",
  "reactions_preview_image": "Afbeelding",
  "reactions_preview_location": "Locatie",
  "reactions_preview_poll": "Peiling",
  "reactions_preview_sticker": "Sticker",
  "reactions_preview_undecryptable": "Dit bericht kan niet worden ontsleuteld",
  "reactions_preview_video": "Video",
  "reactions_preview_voice": "Spraakbericht",
  "reactions_quick_mode_manual": "Handmatig",
  "reactions_quick_mode_manual_desc": "Een lijst die je zelf samenstelt.",
  "reactions_quick_mode_most_used": "Meest gebruikt",
  "reactions_quick_mode_most_used_desc":
      "Je meest gebruikte reacties, van links naar rechts.",
  "reactions_quick_mode_recent": "Recent",
  "reactions_quick_mode_recent_desc": "Je laatst gebruikte reacties eerst.",
  "reactions_quick_reactions": "Snelle reacties",
  "reactions_quick_reactions_footer":
      "De emojirij die verschijnt als je een bericht ingedrukt houdt.",
  "reactions_reason_optional": "Reden (optioneel)",
  "reactions_remove_message_body":
      "Hiermee verwijder je het bericht voor iedereen in de kamer.",
  "reactions_remove_message_title": "Bericht verwijderen?",
  "reactions_report_content": "Inhoud melden",
  "reactions_report_helper":
      "Dit bericht wordt gemeld bij je accountprovider. Die kan geen versleutelde berichten lezen.",
  "reactions_report_reason_hint": "Reden voor het melden van deze inhoud",
  "reactions_report_send_failed":
      "Deze melding kan niet worden verstuurd. Probeer het opnieuw.",
  "reactions_report_submitted": "Melding ingediend",
  "reactions_report_submitted_block_failed":
      "Melding ingediend, maar deze gebruiker kan niet worden geblokkeerd.",
  "reactions_report_submitted_blocked":
      "Melding ingediend. Gebruiker geblokkeerd.",
  "reactions_search_emoji": "Emoji zoeken",
  "reactions_search_rooms": "Kamers zoeken",
  "reactions_select_messages": "Berichten selecteren",
  "reactions_selected_of_max": "{selected} van maximaal {max} geselecteerd",
  "reactions_send_report": "Melding versturen",
  "reactions_sender_you": "{name} (jij)",
  "reactions_sending": "Versturen…",
  "reactions_title": "Reacties",
  "reactions_unable_to_decrypt_lock":
      "🔒 Dit bericht kan niet worden ontsleuteld",
  "reactions_unpin": "Losmaken",
  "reactions_view_all": "Alles bekijken",
  "rich_timeline_call": "Oproep",
  "rich_timeline_check_link_body":
      "De link {text} brengt je naar een andere site: {target}\n\nWeet je zeker dat je wilt doorgaan?",
  "rich_timeline_check_link_title": "Controleer deze link goed",
  "rich_timeline_copy_kind_code": "Code",
  "rich_timeline_copy_kind_ip": "IP-adres",
  "rich_timeline_copy_kind_phone": "Telefoonnummer",
  "rich_timeline_copy_link": "Link naar bericht kopiëren",
  "rich_timeline_copy_text": "Tekst kopiëren",
  "rich_timeline_could_not_open_link": "Deze link kan niet worden geopend.",
  "rich_timeline_could_not_start_call": "De oproep kan niet worden gestart.",
  "rich_timeline_date_day_month": "{day} {month}",
  "rich_timeline_date_day_month_year": "{day} {month} {year}",
  "rich_timeline_date_weekday_day_month": "{weekday} {day} {month}",
  "rich_timeline_decrypted_source_note":
      "Ontsleutelde inhoud wordt getoond. Bewerkingen zijn verwerkt.",
  "rich_timeline_details_summary": "Details",
  "rich_timeline_jump_to_latest": "Naar de nieuwste berichten",
  "rich_timeline_link_copied": "Link gekopieerd",
  "rich_timeline_mention_everyone": "Iedereen",
  "rich_timeline_message_copied": "Bericht gekopieerd",
  "rich_timeline_month_apr": "april",
  "rich_timeline_month_aug": "augustus",
  "rich_timeline_month_dec": "december",
  "rich_timeline_month_feb": "februari",
  "rich_timeline_month_jan": "januari",
  "rich_timeline_month_jul": "juli",
  "rich_timeline_month_jun": "juni",
  "rich_timeline_month_mar": "maart",
  "rich_timeline_month_may": "mei",
  "rich_timeline_month_nov": "november",
  "rich_timeline_month_oct": "oktober",
  "rich_timeline_month_sep": "september",
  "rich_timeline_read_by_many":
      "{others, plural, one{Gelezen door {first}, {second} en {others} ander} other{Gelezen door {first}, {second} en {others} anderen}}",
  "rich_timeline_read_by_one": "Gelezen door {name}",
  "rich_timeline_read_by_two": "Gelezen door {first} en {second}",
  "rich_timeline_removed_messages":
      "{count, plural, one{{count} verwijderd bericht} other{{count} verwijderde berichten}}",
  "rich_timeline_role_admin": "beheerder",
  "rich_timeline_role_member": "lid",
  "rich_timeline_role_moderator": "moderator",
  "rich_timeline_room_changes":
      "{count, plural, one{{count} kamerwijziging} other{{count} kamerwijzigingen}}",
  "rich_timeline_room_pill_fallback": "Kamer",
  "rich_timeline_sent": "Verstuurd",
  "rich_timeline_show_read_receipts": "Alle leesbevestigingen tonen",
  "rich_timeline_state_accepted_invite":
      "{target} heeft de uitnodiging geaccepteerd",
  "rich_timeline_state_allowed_guests":
      "{sender} heeft gasten toegestaan om deel te nemen aan de kamer",
  "rich_timeline_state_avatar_changed_too":
      "{change} (avatar is ook gewijzigd)",
  "rich_timeline_state_banned": "{sender} heeft {target} verbannen",
  "rich_timeline_state_cancelled_knock": "{sender} wil niet meer deelnemen",
  "rich_timeline_state_changed_avatar":
      "{sender} heeft een nieuwe avatar ingesteld",
  "rich_timeline_state_changed_display_name":
      "{sender} heeft de eigen weergavenaam gewijzigd van {oldName} in {newName}",
  "rich_timeline_state_changed_permissions":
      "{sender} heeft de kamerrechten gewijzigd",
  "rich_timeline_state_changed_pins":
      "{sender} heeft de vastgezette berichten gewijzigd",
  "rich_timeline_state_changed_room_avatar":
      "{sender} heeft de kameravatar gewijzigd",
  "rich_timeline_state_changed_room_name":
      "{sender} heeft de kamernaam gewijzigd in: {name}",
  "rich_timeline_state_changed_server_acl":
      "{sender} heeft de servertoegangsregels voor deze kamer gewijzigd",
  "rich_timeline_state_changed_topic":
      "{sender} heeft het onderwerp gewijzigd in: {topic}",
  "rich_timeline_state_created_room": "{sender} heeft de kamer aangemaakt",
  "rich_timeline_state_demoted": "{name} is gedegradeerd tot {role}",
  "rich_timeline_state_encryption_enabled": "Versleuteling ingeschakeld",
  "rich_timeline_state_granted_access":
      "{sender} heeft {target} toegang gegeven",
  "rich_timeline_state_history_changed":
      "{sender} heeft gewijzigd wie de kamergeschiedenis kan lezen",
  "rich_timeline_state_history_invited":
      "{sender} heeft de toekomstige kamergeschiedenis zichtbaar gemaakt voor alle leden, vanaf hun uitnodiging",
  "rich_timeline_state_history_joined":
      "{sender} heeft de toekomstige kamergeschiedenis zichtbaar gemaakt voor alle leden, vanaf hun deelname",
  "rich_timeline_state_history_shared":
      "{sender} heeft de toekomstige kamergeschiedenis zichtbaar gemaakt voor alle leden",
  "rich_timeline_state_history_world":
      "{sender} heeft de toekomstige kamergeschiedenis zichtbaar gemaakt voor iedereen",
  "rich_timeline_state_invited": "{sender} heeft {target} uitgenodigd",
  "rich_timeline_state_invited_you": "{sender} heeft je uitgenodigd",
  "rich_timeline_state_join_changed":
      "{sender} heeft gewijzigd wie aan deze kamer kan deelnemen",
  "rich_timeline_state_join_invite":
      "{sender} heeft de kamer alleen toegankelijk gemaakt op uitnodiging",
  "rich_timeline_state_join_knock":
      "{sender} heeft ingesteld dat je moet vragen om aan de kamer deel te nemen",
  "rich_timeline_state_join_public":
      "{sender} heeft de kamer openbaar gemaakt voor iedereen die de link kent",
  "rich_timeline_state_join_restricted":
      "{sender} heeft beperkt wie aan deze kamer kan deelnemen",
  "rich_timeline_state_joined": "{sender} neemt nu deel aan de kamer",
  "rich_timeline_state_left": "{sender} heeft de kamer verlaten",
  "rich_timeline_state_no_changes": "{sender} heeft niets gewijzigd",
  "rich_timeline_state_pinned": "{sender} heeft een bericht vastgezet",
  "rich_timeline_state_power_level_changed":
      "Het machtsniveau van {name} is gewijzigd in {level}",
  "rich_timeline_state_prevented_guests":
      "{sender} heeft gasten verhinderd om deel te nemen aan de kamer",
  "rich_timeline_state_promoted": "{name} is gepromoveerd tot {role}",
  "rich_timeline_state_rejected_invite":
      "{target} heeft de uitnodiging geweigerd",
  "rich_timeline_state_rejected_knock":
      "{sender} heeft het deelnameverzoek van {target} geweigerd",
  "rich_timeline_state_rejected_your_knock":
      "{sender} heeft je deelnameverzoek geweigerd",
  "rich_timeline_state_removed_alias":
      "{sender} heeft het hoofdadres van deze kamer verwijderd",
  "rich_timeline_state_removed_display_name":
      "{sender} heeft de eigen weergavenaam verwijderd (was {oldName})",
  "rich_timeline_state_removed_member": "{sender} heeft {target} verwijderd",
  "rich_timeline_state_removed_room_avatar":
      "{sender} heeft de kameravatar verwijderd",
  "rich_timeline_state_removed_room_name":
      "{sender} heeft de kamernaam verwijderd",
  "rich_timeline_state_removed_topic":
      "{sender} heeft het kameronderwerp verwijderd",
  "rich_timeline_state_requested_join": "{sender} vraagt om deel te nemen",
  "rich_timeline_state_revoked_invite":
      "{sender} heeft de uitnodiging van {target} voor de kamer ingetrokken",
  "rich_timeline_state_room_replaced":
      "Deze kamer is vervangen en niet meer actief",
  "rich_timeline_state_set_alias":
      "{sender} heeft het hoofdadres van deze kamer ingesteld op {alias}",
  "rich_timeline_state_set_display_name":
      "{sender} heeft de eigen weergavenaam ingesteld op {newName}",
  "rich_timeline_state_unbanned":
      "{sender} heeft de verbanning van {target} opgeheven",
  "rich_timeline_state_unpinned": "{sender} heeft een bericht losgemaakt",
  "rich_timeline_state_you_accepted_invite":
      "Je hebt de uitnodiging geaccepteerd",
  "rich_timeline_state_you_allowed_guests":
      "Je hebt gasten toegestaan om deel te nemen aan de kamer",
  "rich_timeline_state_you_allowed_join":
      "Je hebt {target} toegestaan om deel te nemen",
  "rich_timeline_state_you_banned": "Je hebt {target} verbannen",
  "rich_timeline_state_you_cancelled_knock":
      "Je hebt je deelnameverzoek geannuleerd",
  "rich_timeline_state_you_changed_avatar": "Je hebt je avatar gewijzigd",
  "rich_timeline_state_you_changed_display_name":
      "Je hebt je weergavenaam gewijzigd van {oldName} in {newName}",
  "rich_timeline_state_you_changed_permissions":
      "Je hebt de kamerrechten gewijzigd",
  "rich_timeline_state_you_changed_pins":
      "Je hebt de vastgezette berichten gewijzigd",
  "rich_timeline_state_you_changed_room_avatar":
      "Je hebt de kameravatar gewijzigd",
  "rich_timeline_state_you_changed_room_name":
      "Je hebt de kamernaam gewijzigd in: {name}",
  "rich_timeline_state_you_changed_server_acl":
      "Je hebt de servertoegangsregels voor deze kamer gewijzigd",
  "rich_timeline_state_you_changed_topic":
      "Je hebt het onderwerp gewijzigd in: {topic}",
  "rich_timeline_state_you_created_room": "Je hebt de kamer aangemaakt",
  "rich_timeline_state_you_history_changed":
      "Je hebt gewijzigd wie de kamergeschiedenis kan lezen",
  "rich_timeline_state_you_history_invited":
      "Je hebt de toekomstige kamergeschiedenis zichtbaar gemaakt voor alle leden, vanaf hun uitnodiging",
  "rich_timeline_state_you_history_joined":
      "Je hebt de toekomstige kamergeschiedenis zichtbaar gemaakt voor alle leden, vanaf hun deelname",
  "rich_timeline_state_you_history_shared":
      "Je hebt de toekomstige kamergeschiedenis zichtbaar gemaakt voor alle leden",
  "rich_timeline_state_you_history_world":
      "Je hebt de toekomstige kamergeschiedenis zichtbaar gemaakt voor iedereen",
  "rich_timeline_state_you_invited": "Je hebt {target} uitgenodigd",
  "rich_timeline_state_you_join_changed":
      "Je hebt gewijzigd wie aan deze kamer kan deelnemen",
  "rich_timeline_state_you_join_invite":
      "Je hebt de kamer alleen toegankelijk gemaakt op uitnodiging",
  "rich_timeline_state_you_join_knock":
      "Je hebt ingesteld dat mensen moeten vragen om aan de kamer deel te nemen",
  "rich_timeline_state_you_join_public":
      "Je hebt de kamer openbaar gemaakt voor iedereen die de link kent",
  "rich_timeline_state_you_join_restricted":
      "Je hebt beperkt wie aan deze kamer kan deelnemen",
  "rich_timeline_state_you_joined": "Je neemt nu deel aan de kamer",
  "rich_timeline_state_you_left": "Je hebt de kamer verlaten",
  "rich_timeline_state_you_no_changes": "Je hebt niets gewijzigd",
  "rich_timeline_state_you_pinned": "Je hebt een bericht vastgezet",
  "rich_timeline_state_you_prevented_guests":
      "Je hebt gasten verhinderd om deel te nemen aan de kamer",
  "rich_timeline_state_you_rejected_invite": "Je hebt de uitnodiging geweigerd",
  "rich_timeline_state_you_rejected_knock":
      "Je hebt het deelnameverzoek van {target} geweigerd",
  "rich_timeline_state_you_removed_alias":
      "Je hebt het hoofdadres van deze kamer verwijderd",
  "rich_timeline_state_you_removed_display_name":
      "Je hebt je weergavenaam verwijderd (was {oldName})",
  "rich_timeline_state_you_removed_member": "Je hebt {target} verwijderd",
  "rich_timeline_state_you_removed_room_avatar":
      "Je hebt de kameravatar verwijderd",
  "rich_timeline_state_you_removed_room_name":
      "Je hebt de kamernaam verwijderd",
  "rich_timeline_state_you_removed_topic":
      "Je hebt het kameronderwerp verwijderd",
  "rich_timeline_state_you_requested_join": "Je hebt gevraagd om deel te nemen",
  "rich_timeline_state_you_revoked_invite":
      "Je hebt de uitnodiging van {target} voor de kamer ingetrokken",
  "rich_timeline_state_you_set_alias":
      "Je hebt het hoofdadres van deze kamer ingesteld op {alias}",
  "rich_timeline_state_you_set_display_name":
      "Je hebt je weergavenaam ingesteld op {newName}",
  "rich_timeline_state_you_unbanned":
      "Je hebt de verbanning van {target} opgeheven",
  "rich_timeline_state_you_unpinned": "Je hebt een bericht losgemaakt",
  "rich_timeline_today": "Vandaag",
  "rich_timeline_unable_to_decrypt_detail":
      "Ontsleutelen is niet mogelijk. Dit apparaat heeft de sleutel nog niet. Die kan van je andere apparaten of uit de sleutelback-up komen zodra dit apparaat is geverifieerd.",
  "rich_timeline_user_removed_messages":
      "{count, plural, one{{who} heeft {count} bericht verwijderd} other{{who} heeft {count} berichten verwijderd}}",
  "rich_timeline_view_source": "Bron bekijken",
  "rich_timeline_waiting_for_message": "Wachten op dit bericht",
  "rich_timeline_weekday_fri": "vrijdag",
  "rich_timeline_weekday_mon": "maandag",
  "rich_timeline_weekday_sat": "zaterdag",
  "rich_timeline_weekday_sun": "zondag",
  "rich_timeline_weekday_thu": "donderdag",
  "rich_timeline_weekday_tue": "dinsdag",
  "rich_timeline_weekday_wed": "woensdag",
  "rich_timeline_yesterday": "Gisteren",
  "rich_timeline_you_removed_messages":
      "{count, plural, one{Je hebt {count} bericht verwijderd} other{Je hebt {count} berichten verwijderd}}",
  "timeline_action_failed": "Actie mislukt: {action}.",
  "timeline_close_message_actions": "Berichtacties sluiten",
  "timeline_could_not_jump": "Dat bericht kan niet worden geopend.",
  "timeline_edited": "(bewerkt)",
  "timeline_in_reply_to_earlier": "Als antwoord op een eerder bericht",
  "timeline_list_and": "{first} en {last}",
  "timeline_load_earlier_messages": "Eerdere berichten laden",
  "timeline_reacted_count":
      "{count, plural, one{{count} persoon heeft gereageerd met {emoji}{suffix}} other{{count} personen hebben gereageerd met {emoji}{suffix}}}",
  "timeline_reacted_with": "Reactie {emoji} van {who}{suffix}",
  "timeline_reaction_others":
      "{count, plural, one{{count} ander} other{{count} anderen}}",
  "timeline_reply_to_message": "Bericht beantwoorden",
  "timeline_you": "Jij",
  "room_default_name": "Chat",
  "room_draft_save_failed":
      "Dit concept kan niet op dit apparaat worden opgeslagen.",
  "room_chat_theme_title": "Chatthema voor iedereen",
  "room_chat_theme_desc":
      "Andere Parallax-gebruikers in deze chat zien het en de chat toont wie het heeft gewijzigd. Andere apps tonen geen chatthema’s. Je eigen kleuren en achtergrond voor deze chat worden het chatthema.",
  "room_chat_theme_share_colours": "Mijn ballonkleuren delen",
  "room_chat_theme_share_background": "Mijn achtergrond delen",
  "room_chat_theme_share_both": "Beide delen",
  "room_chat_theme_remove": "Chatthema verwijderen",
  "room_chat_theme_empty_hint":
      "Kies eerst ballonkleuren of een achtergrond voor deze chat en deel ze daarna hier.",
  "room_chat_theme_set_failed":
      "Het chatthema kan niet worden ingesteld. Controleer of je online bent en hier berichten kunt versturen.",
  "room_background_update_failed":
      "De achtergrond van deze kamer kan niet worden bijgewerkt.",
  "room_background_fallback_to_chat_theme":
      "Het thema van deze chat heeft een achtergrond, dus die wordt nu getoond. Verwijder die via ‘Chatthema voor iedereen…’.",
  "room_load_failed": "Deze kamer kan niet worden geladen.",
  "room_send_failed": "Bericht niet verstuurd. Probeer het opnieuw.",
  "room_react_not_allowed": "Je kunt in deze kamer niet op berichten reageren.",
  "room_react_failed": "Reageren op dit bericht is niet gelukt.",
  "room_action_add_reaction": "Reactie toevoegen",
  "room_action_open_thread": "Thread openen",
  "room_action_edit_message": "Bericht bewerken",
  "room_action_more_actions": "Meer acties",
  "room_action_more": "Meer",
  "room_action_verify_sender": "Afzender verifiëren",
  "room_action_read_receipts": "Leesbevestigingen",
  "room_action_open_media": "Media openen",
  "room_action_save_attachment": "Bijlage opslaan",
  "room_action_discard_unsent": "Niet-verstuurd bericht weggooien",
  "room_action_delete_message": "Bericht verwijderen",
  "room_action_less": "Minder",
  "room_action_hook_failed": "Actie mislukt: {action}.",
  "room_start_verification_failed": "De verificatie kan niet worden gestart.",
  "room_discard_unsent_title": "Niet-verstuurd bericht weggooien?",
  "room_delete_message_title": "Dit bericht verwijderen?",
  "room_discard_unsent_body":
      "Hiermee verwijder je het niet-verstuurde bericht alleen van dit apparaat.",
  "room_delete_message_body":
      "Hiermee verwijder je het bericht voor iedereen in de kamer.",
  "room_discard_action": "Weggooien",
  "room_discard_unsent_failed":
      "Dit niet-verstuurde bericht kan niet worden weggegooid.",
  "room_delete_message_failed": "Dit bericht kan niet worden verwijderd.",
  "room_load_older_failed": "Oudere berichten kunnen niet worden geladen.",
  "room_pending_update_failed":
      "Dit wachtende bericht kan niet worden bijgewerkt.",
  "room_why_not_sent_title": "Waarom het niet is verstuurd",
  "room_no_error_recorded": "Er is geen fout geregistreerd.",
  "room_undo_too_late":
      "Te laat om ongedaan te maken. Dit bericht wordt al verstuurd.",
  "room_undo_failed": "Dit bericht kan niet ongedaan worden gemaakt.",
  "room_undo_attachment_removed":
      "Bijlage verwijderd. Voeg deze opnieuw toe om te versturen.",
  "room_undo_attachment_removed_caption":
      "Bijlage verwijderd. Het bijschrift staat weer in het invoerveld.",
  "room_channel_read_only":
      "Alleen kanaalbeheerders kunnen hier berichten plaatsen",
  "room_sending_in_seconds": "Wordt verzonden over {seconds} s ·",
  "room_undo_action": "Ongedaan maken",
  "room_not_sent_reason": "Niet verzonden: {reason}",
  "room_delivery_queued": "In de wachtrij",
  "room_delivery_sending": "Verzenden…",
  "room_delivery_failed": "Niet verzonden",
  "room_delivery_sent": "Verzonden",
  "room_back_to_rooms": "Terug naar kamers",
  "room_encryption_not_enabled": "Versleuteling niet ingeschakeld",
  "room_details_tooltip": "Kamerdetails",
  "room_background_tooltip": "Kamerachtergrond",
  "room_this_room": "deze kamer",
  "room_menu_bubble_colours": "Kleuren van tekstballonnen…",
  "room_menu_choose_background": "Achtergrond kiezen",
  "room_menu_remove_background": "Achtergrond verwijderen",
  "room_menu_chat_theme": "Chatthema voor iedereen…",
  "room_menu_background_device_only": "Achtergrond alleen op dit apparaat",
  "room_empty_title": "Begin iets moois.",
  "room_empty_sub": "Berichten in deze kamer verschijnen hier.",
  "room_load_earlier_messages": "Eerdere berichten laden",
  "room_draft_unavailable":
      "Opgeslagen concept niet beschikbaar. De opslag wordt niet overschreven.",
  "room_retry_draft": "Concept opnieuw laden",
  "room_typing_users": "{users} typt…",
  "room_photo_gallery": "Fotogalerij",
  "room_editing_preview": "Bewerken: {body}",
  "room_replying_preview": "Antwoord aan {sender}: {body}",
  "room_attach_file": "Bestand toevoegen",
  "room_attach_photos": "Foto’s toevoegen",
  "room_cancel_reply_or_edit": "Antwoord of bewerking annuleren",
  "room_write_message": "Schrijf een bericht…",
  "room_send_message": "Bericht verzenden",
  "room_react_emoji_tooltip": "Reageren met {emoji}",
  "room_more_reactions_tooltip": "Meer reacties",
  "invite_accept_failed": "Kan de uitnodiging niet accepteren.",
  "invite_reject_failed": "Kan de uitnodiging niet weigeren.",
  "invite_default_title": "Uitnodiging",
  "invite_direct_subtitle": "Heeft je uitgenodigd om te chatten",
  "invite_room_subtitle": "Heeft je uitgenodigd om deel te nemen",
  "invite_unavailable": "Deze uitnodiging is niet meer beschikbaar.",
  "composer_attachment_empty": "De gekozen bijlage is leeg.",
  "composer_attachments_total_too_large":
      "Samen zijn deze bijlagen groter dan 200 MB. Verstuur er eerst een paar.",
  "composer_attachment_too_large": "Bijlagen mogen maximaal 100 MB groot zijn.",
  "composer_finish_voice_before_attach":
      "Rond de spraakopname af of verwijder die voordat je media toevoegt.",
  "composer_too_many_images":
      "Je kunt maximaal {max} afbeeldingen tegelijk toevoegen.",
  "composer_too_many_attachments":
      "Je kunt maximaal {max} bijlagen tegelijk toevoegen.",
  "composer_pick_photo_dialog": "Een foto toevoegen",
  "composer_pick_photo_video_dialog": "Een foto of video toevoegen",
  "composer_pick_video_dialog": "Een video toevoegen",
  "composer_pick_file_dialog": "Een bestand toevoegen",
  "composer_pick_any_dialog": "Een foto, video of bestand toevoegen",
  "composer_attach_media": "Media toevoegen",
  "composer_attach_media_sub":
      "Eén bijlage · maximaal 100 MB · langere video’s worden gecomprimeerd",
  "composer_source_any": "Foto, video of bestand",
  "composer_source_photo_or_video": "Foto of video",
  "composer_source_take_photo": "Foto maken",
  "composer_source_record_video": "Video opnemen",
  "composer_source_file": "Bestand",
  "composer_open_attachment_failed": "Kan de bijlage niet openen: {error}",
  "composer_attach_file_failed": "Kan {name} niet toevoegen: {error}",
  "composer_keyboard_images_only":
      "Via het toetsenbord kun je alleen afbeeldingen, GIF’s en stickers invoegen.",
  "composer_keyboard_no_bytes":
      "Het toetsenbord leverde geen afbeeldingsgegevens. Probeer de afbeelding vanuit de galerij toe te voegen.",
  "composer_save_font_failed": "Kan het berichtlettertype niet opslaan.",
  "composer_send_failed_detail":
      "Verzenden mislukt. Je concept is bewaard; probeer het opnieuw. {error}",
  "composer_send_options": "Verzendopties",
  "composer_voice_preview_failed":
      "Kan het spraakvoorbeeld niet afspelen: {error}",
  "composer_mic_permission":
      "Voor een spraakbericht is toegang tot de microfoon nodig. Schakel die in bij de app-instellingen.",
  "composer_voice_record_failed": "Kan geen spraak opnemen: {error}",
  "composer_voice_finish_failed": "Kan de spraakopname niet afronden: {error}",
  "composer_voice_discard_failed":
      "Kan de spraakopname niet verwijderen: {error}",
  "composer_voice_discarded_background":
      "De spraakopname is verwijderd toen de app naar de achtergrond ging.",
  "composer_remove_image_n": "Afbeelding {index} verwijderen",
  "composer_remove_attachment_n": "Bijlage {index} verwijderen",
  "composer_staged_images_count": "{count} afbeeldingen",
  "composer_staged_attachments_count": "{count} bijlagen",
  "composer_remove_all_images": "Alle afbeeldingen verwijderen",
  "composer_remove_all_attachments": "Alle bijlagen verwijderen",
  "composer_voice_duration": "Spraakbericht · {duration}",
  "composer_attachment_kb_mime": "{kb} KB · {mime}",
  "composer_stop_voice_preview": "Spraakvoorbeeld stoppen",
  "composer_play_voice_preview": "Spraakvoorbeeld afspelen",
  "composer_edit_image": "Afbeelding bewerken",
  "composer_replace_attachment": "Bijlage vervangen",
  "composer_remove_attachment": "Bijlage verwijderen",
  "composer_dismiss_error": "Foutmelding sluiten",
  "composer_preparing_video": "Video voorbereiden…",
  "composer_preparing_mic": "Microfoon voorbereiden…",
  "composer_recording_time": "Opname {duration}",
  "composer_finishing_voice": "Spraakopname afronden…",
  "composer_stop_recording": "Opname stoppen",
  "composer_discard_recording": "Opname verwijderen",
  "composer_close_formatting": "Tekstopmaak sluiten",
  "composer_text_formatting": "Tekstopmaak",
  "composer_message_font": "Berichtlettertype",
  "composer_record_voice": "Spraakbericht opnemen",
  "composer_add_caption": "Bijschrift toevoegen…",
  "composer_add_message": "Bericht toevoegen…",
  "thread_load_failed": "Kan deze thread niet laden. Probeer het opnieuw.",
  "thread_load_older_failed":
      "Kan oudere antwoorden niet laden. Probeer het opnieuw.",
  "thread_send_reply_failed":
      "Kan dit antwoord niet verzenden. Je concept is bewaard; tik op verzenden om het opnieuw te proberen.",
  "thread_quote_in_reply": "Citeren in antwoord",
  "thread_copy_text": "Tekst kopiëren",
  "thread_jump_failed": "Kan niet naar dat bericht springen.",
  "thread_in_reply_to_earlier": "Als antwoord op een eerder bericht",
  "thread_replies_label": "Antwoorden",
  "thread_title": "Thread",
  "thread_account_changed": "Account gewijzigd. Open deze thread opnieuw.",
  "thread_unavailable": "Threads zijn niet beschikbaar voor dit account.",
  "thread_load_older_replies": "Oudere antwoorden laden",
  "thread_empty": "Nog geen antwoorden. Begin het gesprek.",
  "thread_cancel_reply": "Antwoord annuleren",
  "thread_reply_label": "Antwoorden in thread",
  "thread_send_reply": "Antwoord verzenden",
  "rooms_admin_accept_all": "Alles accepteren",
  "rooms_admin_accept_all_requests_message":
      "Weet je zeker dat je alle deelnameverzoeken wilt accepteren?",
  "rooms_admin_accept_all_requests_title": "Alle verzoeken accepteren",
  "rooms_admin_accept_invite": "Uitnodiging accepteren",
  "rooms_admin_access": "Toegang",
  "rooms_admin_access_anyone": "Iedereen",
  "rooms_admin_access_ask_everyone_desc": "Iedereen moet toegang aanvragen.",
  "rooms_admin_access_ask_space_members":
      "Op verzoek (leden van de space nemen direct deel)",
  "rooms_admin_access_ask_to_join": "Vragen om deel te nemen",
  "rooms_admin_access_ask_to_join_desc":
      "Iedereen kan vragen om deel te nemen, maar een beheerder of moderator moet het verzoek accepteren.",
  "rooms_admin_access_invite_only": "Alleen op uitnodiging",
  "rooms_admin_access_invite_only_desc":
      "Alleen uitgenodigde personen kunnen deelnemen.",
  "rooms_admin_access_private": "Privé",
  "rooms_admin_access_private_desc":
      "Alleen uitgenodigde personen kunnen deelnemen. Berichten zijn end-to-end versleuteld.",
  "rooms_admin_access_public": "Openbaar",
  "rooms_admin_access_public_desc":
      "Iedereen kan deelnemen, ook mensen buiten je organisatie.",
  "rooms_admin_access_space_members": "Leden van de space",
  "rooms_admin_add_address": "Adres toevoegen",
  "rooms_admin_add_admin": "Beheerder toevoegen",
  "rooms_admin_add_admin_message":
      "Je kunt deze actie niet ongedaan maken. Je geeft deze gebruiker hetzelfde machtigingsniveau als jij.",
  "rooms_admin_add_admin_title": "Beheerder toevoegen?",
  "rooms_admin_add_description_hint": "Beschrijving toevoegen…",
  "rooms_admin_add_name_hint": "Naam toevoegen…",
  "rooms_admin_address": "Adres",
  "rooms_admin_address_example": "bijv. #kamernaam:matrix.org",
  "rooms_admin_address_example_server": "bijv. #kamernaam:{server}",
  "rooms_admin_admins": "Beheerders",
  "rooms_admin_admins_auto_moderator":
      "Beheerders hebben automatisch moderatorrechten.",
  "rooms_admin_already_a_member": "Al lid",
  "rooms_admin_authorised_spaces_count":
      "{count, plural, one{{count} geautoriseerde space} other{{count} geautoriseerde spaces}}",
  "rooms_admin_ban": "Verbannen",
  "rooms_admin_ban_from_room": "Verbannen uit kamer",
  "rooms_admin_ban_user": "Gebruiker verbannen",
  "rooms_admin_banned": "Verbannen",
  "rooms_admin_banned_from_room": "Je bent verbannen uit deze kamer.",
  "rooms_admin_banning_member": "{name} verbannen…",
  "rooms_admin_block": "Blokkeren",
  "rooms_admin_block_inviter_desc":
      "Je ziet geen berichten of kameruitnodigingen van {userId} meer.",
  "rooms_admin_block_user": "Gebruiker blokkeren",
  "rooms_admin_block_user_message":
      "Geblokkeerde gebruikers kunnen je geen berichten sturen en al hun berichten worden verborgen. Je kunt ze altijd deblokkeren.",
  "rooms_admin_blocked": "Geblokkeerd",
  "rooms_admin_broadcast_channel": "Omroepkanaal",
  "rooms_admin_broadcast_channel_footer":
      "In een omroepkanaal kunnen alleen beheerders berichten plaatsen; alle anderen lezen de aankondigingen.",
  "rooms_admin_broadcast_channel_subtitle": "Beheerders plaatsen, leden lezen",
  "rooms_admin_call": "Bellen",
  "rooms_admin_cancel_join_request_message":
      "Weet je zeker dat je je verzoek om deel te nemen aan deze kamer wilt annuleren?",
  "rooms_admin_cancel_join_request_title": "Deelnameverzoek annuleren",
  "rooms_admin_cancel_request": "Verzoek annuleren",
  "rooms_admin_change_avatar": "Avatar wijzigen",
  "rooms_admin_change_my_role": "Mijn rol wijzigen",
  "rooms_admin_channel": "Kanaal",
  "rooms_admin_check_spelling_or_search":
      "Controleer de spelling of probeer een nieuwe zoekopdracht",
  "rooms_admin_choose_admins": "Beheerders kiezen",
  "rooms_admin_choose_photo": "Een foto kiezen",
  "rooms_admin_choose_room_avatar": "Kameravatar kiezen",
  "rooms_admin_confirm_ban_member_message":
      "Opnieuw deelnemen kan dan niet meer, ook niet met een uitnodiging.",
  "rooms_admin_confirm_ban_member_title":
      "Weet je zeker dat je dit lid wilt verbannen?",
  "rooms_admin_confirm_remove_member_message":
      "Met een uitnodiging kan dit lid opnieuw deelnemen aan deze kamer.",
  "rooms_admin_confirm_remove_member_title":
      "Weet je zeker dat je dit lid wilt verwijderen?",
  "rooms_admin_confirm_unban_member_message":
      "Met een uitnodiging kan dit lid dan weer deelnemen.",
  "rooms_admin_confirm_unban_member_title":
      "Weet je zeker dat je de verbanning van dit lid wilt opheffen?",
  "rooms_admin_could_not_accept_all_knocks":
      "Kan niet alle verzoeken accepteren. Probeer het opnieuw.",
  "rooms_admin_could_not_accept_knock":
      "Kan dit verzoek niet accepteren. Probeer het opnieuw.",
  "rooms_admin_could_not_accept_knock_retry":
      "Kan dit verzoek niet accepteren. Wil je het opnieuw proberen?",
  "rooms_admin_could_not_ban_member":
      "Kan {name} niet verbannen. Je machtigingen of de kamer zijn mogelijk gewijzigd.",
  "rooms_admin_could_not_block_user": "Kan deze gebruiker niet blokkeren.",
  "rooms_admin_could_not_cancel_request": "Kan het verzoek niet annuleren.",
  "rooms_admin_could_not_change_directory":
      "Kan de vermelding in de gids niet wijzigen.",
  "rooms_admin_could_not_change_history":
      "Kan niet wijzigen wie de geschiedenis kan lezen.",
  "rooms_admin_could_not_change_join_rule":
      "Kan niet wijzigen wie kan deelnemen.",
  "rooms_admin_could_not_change_own_role": "Kan je rol niet wijzigen.",
  "rooms_admin_could_not_change_role": "Kan de rol niet wijzigen.",
  "rooms_admin_could_not_check_directory": "Kan de gids niet controleren.",
  "rooms_admin_could_not_decline_and_ban_knock":
      "Weigeren en verbannen is mislukt. Probeer het opnieuw.",
  "rooms_admin_could_not_decline_knock":
      "Kan dit verzoek niet weigeren. Probeer het opnieuw.",
  "rooms_admin_could_not_enable_encryption":
      "Kan versleuteling niet inschakelen.",
  "rooms_admin_could_not_invite_people":
      "{count, plural, one{Kan {count} persoon niet uitnodigen. Probeer het opnieuw.} other{Kan {count} personen niet uitnodigen. Probeer het opnieuw.}}",
  "rooms_admin_could_not_invite_user":
      "Kan {userId} niet uitnodigen. Controleer de ID en je machtigingen en probeer het opnieuw.",
  "rooms_admin_could_not_leave_room":
      "Kan deze kamer niet verlaten. Probeer het opnieuw.",
  "rooms_admin_could_not_load_knocks":
      "Kan deelnameverzoeken niet laden. Controleer je verbinding.",
  "rooms_admin_could_not_load_people":
      "Kan personen niet laden. Controleer je verbinding en probeer het opnieuw.",
  "rooms_admin_could_not_load_roles":
      "Kan rollen niet laden. Controleer je verbinding en probeer het opnieuw.",
  "rooms_admin_could_not_load_room_settings":
      "Kan de kamerinstellingen niet laden. Controleer je verbinding.",
  "rooms_admin_could_not_open_sharing": "Kan delen niet openen.",
  "rooms_admin_could_not_remove_address": "Kan het adres niet verwijderen.",
  "rooms_admin_could_not_remove_member":
      "Kan {name} niet verwijderen. Je machtigingen of de kamer zijn mogelijk gewijzigd.",
  "rooms_admin_could_not_remove_message":
      "Kan dit bericht niet verwijderen. Je machtigingen zijn mogelijk gewijzigd.",
  "rooms_admin_could_not_reset_permissions":
      "Kan de machtigingen niet herstellen.",
  "rooms_admin_could_not_save_role_changes":
      "Kan de rolwijzigingen niet opslaan.",
  "rooms_admin_could_not_search_directory":
      "Kan niet zoeken in de gebruikersgids. Probeer het opnieuw.",
  "rooms_admin_could_not_send_report":
      "Kan de melding niet verzenden. Controleer je verbinding en probeer het opnieuw.",
  "rooms_admin_could_not_send_request":
      "Kan je verzoek niet verzenden. Probeer het opnieuw.",
  "rooms_admin_could_not_set_address":
      "Kan dat adres niet instellen. Het is mogelijk al bezet.",
  "rooms_admin_could_not_start_verification":
      "Kan de verificatie niet starten.",
  "rooms_admin_could_not_unban_member":
      "Kan de verbanning van {name} niet opheffen. Je machtigingen of de kamer zijn mogelijk gewijzigd.",
  "rooms_admin_could_not_unblock_user": "Kan deze gebruiker niet deblokkeren.",
  "rooms_admin_could_not_update_permission":
      "Kan deze machtiging niet bijwerken.",
  "rooms_admin_could_not_use_image":
      "Kan die afbeelding niet gebruiken. Probeer een andere.",
  "rooms_admin_create_room": "Kamer maken",
  "rooms_admin_creating": "Maken…",
  "rooms_admin_decline_access_message":
      "Weet je zeker dat je het verzoek van {name} om deel te nemen aan deze kamer wilt weigeren?",
  "rooms_admin_decline_access_title": "Toegang weigeren",
  "rooms_admin_decline_and_ban": "Weigeren en verbannen",
  "rooms_admin_decline_and_ban_message":
      "Weet je zeker dat je {name} wilt weigeren en verbannen? Deze gebruiker kan dan geen toegang tot deze kamer meer aanvragen.",
  "rooms_admin_decline_and_ban_title": "Toegang weigeren en verbannen",
  "rooms_admin_decline_and_block": "Weigeren en blokkeren",
  "rooms_admin_decline_error": "Er is iets misgegaan. Probeer het opnieuw.",
  "rooms_admin_decline_error_blocked":
      "Er is iets misgegaan. De gebruiker is geblokkeerd. Probeer het opnieuw.",
  "rooms_admin_decline_error_reported":
      "Er is iets misgegaan. De melding is verzonden. Probeer het opnieuw.",
  "rooms_admin_decline_error_reported_and_blocked":
      "Er is iets misgegaan. De melding is verzonden. De gebruiker is geblokkeerd. Probeer het opnieuw.",
  "rooms_admin_demote": "Degraderen",
  "rooms_admin_demote_yourself_message":
      "Je kunt deze wijziging niet ongedaan maken, omdat je jezelf degradeert. Als je de laatste gebruiker met extra rechten in de kamer bent, kun je die rechten niet meer terugkrijgen.",
  "rooms_admin_demote_yourself_title": "Jezelf degraderen?",
  "rooms_admin_describe_report_reason": "Beschrijf de reden van je melding…",
  "rooms_admin_edit_address": "Adres bewerken",
  "rooms_admin_edit_admins": "Beheerders bewerken",
  "rooms_admin_edit_details": "Details bewerken",
  "rooms_admin_edit_moderators": "Moderators bewerken",
  "rooms_admin_enable_e2ee": "End-to-end-versleuteling inschakelen",
  "rooms_admin_enable_encryption_message":
      "Eenmaal ingeschakeld kan versleuteling voor een kamer niet meer worden uitgeschakeld. Leden zien de berichtgeschiedenis alleen vanaf hun uitnodiging of deelname. Niemand behalve de kamerleden kan de berichten lezen. Bots en bridges werken hierdoor mogelijk niet goed.",
  "rooms_admin_enable_encryption_title": "Versleuteling inschakelen?",
  "rooms_admin_encryption": "Versleuteling",
  "rooms_admin_encryption_footer":
      "Eenmaal ingeschakeld kan versleuteling niet meer worden uitgeschakeld.",
  "rooms_admin_enter_address_hint": "Voer een adres in…",
  "rooms_admin_enter_full_matrix_id":
      "Voer een volledige Matrix-ID in, zoals @alex:example.org.",
  "rooms_admin_err_avatar_too_large":
      "Die afbeelding is te groot voor een kameravatar. Kies een kleinere.",
  "rooms_admin_err_avatar_upload_failed":
      "Kan de kameravatar niet uploaden. Probeer het opnieuw of verwijder de avatar.",
  "rooms_admin_err_encryption_unavailable":
      "Versleuteling is niet beschikbaar. Stel versleuteling in voordat je een privékamer maakt en probeer het opnieuw.",
  "rooms_admin_err_name_length":
      "De kamernaam moet 1 tot 255 tekens lang zijn. Probeer het opnieuw.",
  "rooms_admin_err_public_address_invalid":
      "Openbare kamers hebben een geldig adres nodig. Controleer het en probeer het opnieuw.",
  "rooms_admin_err_session_changed":
      "Je sessie is gewijzigd. Probeer het opnieuw.",
  "rooms_admin_err_sign_in_before_create":
      "Log in en maak verbinding voordat je een kamer maakt en probeer het opnieuw.",
  "rooms_admin_filter_count": "{label} ({count})",
  "rooms_admin_history_footer":
      "Wijzigingen gelden alleen voor nieuwe berichten, niet voor eerdere.",
  "rooms_admin_history_invited": "Leden vanaf hun uitnodiging",
  "rooms_admin_history_joined": "Leden vanaf hun deelname",
  "rooms_admin_history_shared": "Leden (volledige geschiedenis)",
  "rooms_admin_history_world_readable": "Iedereen (geschiedenis is openbaar)",
  "rooms_admin_in_this_room": "In deze kamer",
  "rooms_admin_invalid_address": "Geen geldig adres",
  "rooms_admin_invitations_sent":
      "{count, plural, one{Uitnodiging verzonden.} other{{count} uitnodigingen verzonden.}}",
  "rooms_admin_invite": "Uitnodigen",
  "rooms_admin_invite_count": "Uitnodigen ({count})",
  "rooms_admin_invite_people": "Mensen uitnodigen",
  "rooms_admin_invite_people_to_parallax": "Mensen uitnodigen voor Parallax",
  "rooms_admin_invite_required_to_join":
      "Je hebt een uitnodiging nodig om deel te nemen.",
  "rooms_admin_invite_share_subject": "Chat met mij op Parallax",
  "rooms_admin_invite_share_text": "Hoi, chat met me op Parallax: {link}",
  "rooms_admin_invited": "Uitgenodigd",
  "rooms_admin_inviter_unknown": "Het is niet bekend wie je heeft uitgenodigd.",
  "rooms_admin_join_room_by_address": "Deelnemen aan kamer via adres",
  "rooms_admin_joining_failed":
      "Deelnemen mislukt. Je hebt een uitnodiging nodig of de toegang is mogelijk beperkt.",
  "rooms_admin_knock_instructions":
      "Tik op de knop hieronder om een kamerbeheerder te laten weten dat je wilt deelnemen. Na goedkeuring kun je deelnemen aan het gesprek.",
  "rooms_admin_leave_anyway": "Toch verlaten",
  "rooms_admin_leave_conversation": "Gesprek verlaten",
  "rooms_admin_leave_room": "Kamer verlaten",
  "rooms_admin_leave_warning_conversation":
      "Weet je zeker dat je dit gesprek wilt verlaten? Het is niet openbaar en je kunt niet opnieuw deelnemen zonder uitnodiging.",
  "rooms_admin_leave_warning_empty":
      "Weet je zeker dat je deze kamer wilt verlaten? Je bent hier de enige. Als je weggaat, kan niemand meer deelnemen, ook jij niet.",
  "rooms_admin_leave_warning_last_admin":
      "Je bent de enige beheerder van deze kamer. Als je weggaat, kan niemand de instellingen wijzigen of de kamer modereren. Promoveer eerst iemand of verlaat de kamer toch.",
  "rooms_admin_leave_warning_plain":
      "Weet je zeker dat je de kamer wilt verlaten?",
  "rooms_admin_leave_warning_private":
      "Weet je zeker dat je deze kamer wilt verlaten? De kamer is niet openbaar en je kunt zonder uitnodiging niet opnieuw deelnemen.",
  "rooms_admin_leaving": "Verlaten…",
  "rooms_admin_looking_up_room": "Kamer opzoeken…",
  "rooms_admin_manage_spaces": "Spaces beheren",
  "rooms_admin_matching_room_found": "Overeenkomende kamer gevonden",
  "rooms_admin_member_count":
      "{count, plural, one{{count} lid} other{{count} leden}}",
  "rooms_admin_member_id_pending": "{userId} · In behandeling",
  "rooms_admin_member_pending": "{name} (in behandeling)",
  "rooms_admin_member_you": "{name} (jij)",
  "rooms_admin_members": "Leden",
  "rooms_admin_message_optional": "Bericht (optioneel)",
  "rooms_admin_moderate_user_tooltip": "{userId} modereren",
  "rooms_admin_moderators": "Moderators",
  "rooms_admin_needs_newer_room_version": "Vereist een nieuwere kamerversie.",
  "rooms_admin_new_room": "Nieuwe kamer",
  "rooms_admin_new_space": "Nieuwe space",
  "rooms_admin_no_banned_users": "Er zijn geen verbannen gebruikers.",
  "rooms_admin_no_members": "Geen leden.",
  "rooms_admin_no_pending_invitations": "Geen openstaande uitnodigingen.",
  "rooms_admin_no_pending_knocks":
      "Geen openstaande verzoeken om deel te nemen",
  "rooms_admin_no_pending_knocks_desc":
      "Als iemand vraagt om aan de kamer deel te nemen, zie je het verzoek hier.",
  "rooms_admin_no_people_found": "Geen personen gevonden",
  "rooms_admin_no_results_for_query": "Geen resultaten voor ‘{query}’",
  "rooms_admin_not_verified": "Niet geverifieerd",
  "rooms_admin_notif_all_messages": "Alle berichten",
  "rooms_admin_notif_allow_custom": "Aangepaste instelling toestaan",
  "rooms_admin_notif_custom_footer":
      "Als je dit inschakelt, wordt je standaardinstelling overschreven.",
  "rooms_admin_notif_default_footer":
      "Je kunt de standaard wijzigen in je algemene meldingsinstellingen.",
  "rooms_admin_notif_default_setting": "Standaardinstelling",
  "rooms_admin_notif_load_error":
      "Er is een fout opgetreden bij het laden van de meldingsinstellingen.",
  "rooms_admin_notif_mentions_and_keywords":
      "Alleen vermeldingen en trefwoorden",
  "rooms_admin_notif_mute": "Dempen",
  "rooms_admin_notif_notify_me_for": "Meldingen in deze kamer voor",
  "rooms_admin_notif_remove_custom": "Aangepaste instelling verwijderen",
  "rooms_admin_notif_restore_default_error":
      "De standaardmodus kan niet worden hersteld. Probeer het opnieuw.",
  "rooms_admin_notif_set_mode_error":
      "De modus kan niet worden ingesteld. Probeer het opnieuw.",
  "rooms_admin_notif_unavailable_desc":
      "Meldingsinstellingen zijn niet beschikbaar.",
  "rooms_admin_notif_unavailable_title":
      "Meldingsinstellingen niet beschikbaar",
  "rooms_admin_open_room": "Kamer openen",
  "rooms_admin_owners": "Eigenaren",
  "rooms_admin_owners_auto_admin":
      "Eigenaren hebben automatisch beheerdersrechten.",
  "rooms_admin_people": "Personen",
  "rooms_admin_people_unavailable": "Personen niet beschikbaar",
  "rooms_admin_people_want_to_join":
      "{count, plural, one{{count} persoon wil deelnemen aan deze kamer} other{{count} personen willen deelnemen aan deze kamer}}",
  "rooms_admin_perm_ban_people": "Personen verbannen",
  "rooms_admin_perm_change_avatar": "Avatar wijzigen",
  "rooms_admin_perm_change_name": "Naam wijzigen",
  "rooms_admin_perm_change_topic": "Onderwerp wijzigen",
  "rooms_admin_perm_remove_messages": "Berichten verwijderen",
  "rooms_admin_perm_remove_people": "Personen verwijderen",
  "rooms_admin_perm_section_members": "Leden beheren",
  "rooms_admin_perm_section_messages": "Berichten en inhoud",
  "rooms_admin_perm_send_messages": "Berichten versturen",
  "rooms_admin_preparing_invitations":
      "Uitnodigingen voorbereiden… Sluit de app pas als dit klaar is.",
  "rooms_admin_preview_unavailable":
      "Er is geen voorbeeld beschikbaar. Misschien kun je toch deelnemen.",
  "rooms_admin_profile": "Profiel",
  "rooms_admin_public_address_footer":
      "Je hebt een adres nodig om de kamer zichtbaar te maken in de openbare gids. Openbare kamers zijn niet end-to-end versleuteld.",
  "rooms_admin_reason": "Reden",
  "rooms_admin_reason_optional": "Reden (optioneel)",
  "rooms_admin_recent": "Recent",
  "rooms_admin_remove_address": "Adres verwijderen",
  "rooms_admin_remove_address_message":
      "Deze kamer is dan niet meer via het adres te vinden of te betreden. De kamer heeft ook een adres nodig om in de openbare gids te blijven.",
  "rooms_admin_remove_address_title": "Adres verwijderen?",
  "rooms_admin_remove_avatar": "Avatar verwijderen",
  "rooms_admin_remove_ellipsis": "Verwijderen…",
  "rooms_admin_remove_from_room": "Uit kamer verwijderen",
  "rooms_admin_remove_message_desc":
      "Hiermee verwijder je het bericht voor iedereen in de kamer. Je kunt een reden toevoegen, die anderen kunnen zien.",
  "rooms_admin_remove_message_title": "Bericht verwijderen?",
  "rooms_admin_remove_user": "Gebruiker verwijderen",
  "rooms_admin_remove_user_tooltip": "{userId} verwijderen",
  "rooms_admin_removing_member": "{name} verwijderen…",
  "rooms_admin_report": "Rapporteren",
  "rooms_admin_report_room": "Kamer rapporteren",
  "rooms_admin_report_room_encryption_note":
      "Rapporteer deze chat bij je accountprovider. Als de berichten versleuteld zijn, kan je accountprovider ze niet lezen.",
  "rooms_admin_report_room_to_provider":
      "Rapporteer deze kamer bij je accountprovider.",
  "rooms_admin_report_room_unsupported":
      "Je accountprovider ondersteunt het rapporteren van kamers nog niet. Je kunt de kamer wel verlaten of personen erin blokkeren.",
  "rooms_admin_report_sent": "Rapport verstuurd.",
  "rooms_admin_report_sent_and_left":
      "Rapport verstuurd. Je hebt de kamer verlaten.",
  "rooms_admin_report_sent_leave_failed":
      "Je rapport is verstuurd, maar er ging iets mis bij het verlaten van de kamer. Probeer het opnieuw.",
  "rooms_admin_report_unsupported_decline_block":
      "Je accountprovider ondersteunt het rapporteren van kamers niet. Schakel ‘Kamer rapporteren’ uit om te weigeren en te blokkeren.",
  "rooms_admin_request_to_join_sent": "Verzoek om deel te nemen verstuurd",
  "rooms_admin_request_to_join_sent_desc":
      "Je ontvangt een uitnodiging voor de kamer als je verzoek wordt geaccepteerd.",
  "rooms_admin_requests_to_join": "Verzoeken om deel te nemen",
  "rooms_admin_requests_unavailable": "Verzoeken niet beschikbaar",
  "rooms_admin_reset_permissions": "Rechten resetten",
  "rooms_admin_reset_permissions_message":
      "Als je de rechten reset, gaan de huidige instellingen verloren.",
  "rooms_admin_reset_permissions_title": "Rechten resetten?",
  "rooms_admin_role": "Rol",
  "rooms_admin_role_admin": "Beheerder",
  "rooms_admin_role_admin_desc": "Volledige controle over de kamer.",
  "rooms_admin_role_custom": "Aangepast ({level})",
  "rooms_admin_role_for_user": "Rol van {name}",
  "rooms_admin_role_member": "Lid",
  "rooms_admin_role_member_desc": "Kan chatten en meedoen.",
  "rooms_admin_role_moderator": "Moderator",
  "rooms_admin_role_moderator_desc": "Kan personen en berichten verwijderen.",
  "rooms_admin_roles": "Rollen",
  "rooms_admin_roles_and_permissions": "Rollen en rechten",
  "rooms_admin_roles_unavailable": "Rollen niet beschikbaar",
  "rooms_admin_room_address": "Kameradres",
  "rooms_admin_room_created": "Kamer gemaakt",
  "rooms_admin_room_creation_not_confirmed": "Maken van kamer niet bevestigd",
  "rooms_admin_room_creation_uncertain_desc":
      "Het verzoek heeft je server misschien al bereikt. Controleer je kamers voordat je het opnieuw probeert.",
  "rooms_admin_room_directory": "Kamergids",
  "rooms_admin_room_name": "Kamernaam",
  "rooms_admin_room_not_created": "Kamer niet gemaakt",
  "rooms_admin_room_not_found": "Kamer niet gevonden",
  "rooms_admin_room_still_creating": "Er wordt nog een kamer gemaakt",
  "rooms_admin_search_for_someone": "Iemand zoeken",
  "rooms_admin_search_people": "Personen zoeken",
  "rooms_admin_search_people_to_invite": "Personen zoeken om uit te nodigen",
  "rooms_admin_search_user_hint": "Naam of @user:server",
  "rooms_admin_searching": "Zoeken…",
  "rooms_admin_security_and_privacy": "Beveiliging en privacy",
  "rooms_admin_send_request_to_join": "Verzoek om deel te nemen versturen",
  "rooms_admin_settings_unavailable": "Instellingen niet beschikbaar",
  "rooms_admin_space_members_multi":
      "Iedereen in geautoriseerde spaces kan deelnemen.",
  "rooms_admin_space_members_multi_ask":
      "Iedereen in geautoriseerde spaces kan deelnemen, maar alle anderen moeten toegang aanvragen.",
  "rooms_admin_space_members_single": "Iedereen in {space} kan deelnemen.",
  "rooms_admin_space_members_single_ask":
      "Iedereen in {space} kan deelnemen, maar alle anderen moeten toegang aanvragen.",
  "rooms_admin_space_name": "Naam van space",
  "rooms_admin_start_chat": "Chat starten",
  "rooms_admin_start_chat_confirm": "Een chat starten met {name}?",
  "rooms_admin_start_chat_error":
      "Er is een fout opgetreden bij het starten van een chat.",
  "rooms_admin_sync_not_ready":
      "De synchronisatie is nog niet klaar. Kijk zo nog eens.",
  "rooms_admin_the_authorised_space": "de geautoriseerde space",
  "rooms_admin_topic": "Onderwerp",
  "rooms_admin_topic_optional": "Onderwerp (optioneel)",
  "rooms_admin_try_full_matrix_id":
      "Probeer een volledige Matrix-ID, zoals @alex:example.org.",
  "rooms_admin_unable_to_update_room":
      "De kamer kan niet worden bijgewerkt. Er is een onbekende fout opgetreden en de gegevens zijn niet gewijzigd.",
  "rooms_admin_unban": "Verbanning opheffen",
  "rooms_admin_unban_user": "Verbanning van gebruiker opheffen",
  "rooms_admin_unbanning_member": "Verbanning van {name} opheffen…",
  "rooms_admin_unblock": "Deblokkeren",
  "rooms_admin_unblock_user": "Gebruiker deblokkeren",
  "rooms_admin_unblock_user_message":
      "Je kunt dan weer alle berichten van deze persoon zien.",
  "rooms_admin_user_wants_to_join": "{name} wil deelnemen aan deze kamer",
  "rooms_admin_verification_request_sent":
      "Verificatieverzoek verstuurd. Volg de aanwijzingen om emoji te vergelijken.",
  "rooms_admin_verified": "Geverifieerd",
  "rooms_admin_verify_user": "{name} verifiëren",
  "rooms_admin_verify_user_subtitle":
      "Vergelijk emoji om te bevestigen dat het echt deze persoon is.",
  "rooms_admin_view": "Bekijken",
  "rooms_admin_view_all": "Alles bekijken",
  "rooms_admin_view_profile": "Profiel bekijken",
  "rooms_admin_visibility": "Zichtbaarheid",
  "rooms_admin_visibility_footer":
      "Met adressen kun je kamers vinden en openen. Je hebt een adres nodig om de kamer zichtbaar te maken in de openbare gids.",
  "rooms_admin_visible_in_public_directory": "Zichtbaar in openbare gids",
  "rooms_admin_visible_in_public_directory_desc":
      "Vindbaar maken via zoeken in de openbare gids.",
  "rooms_admin_voice_room": "Spraakkamer",
  "rooms_admin_voice_room_subtitle": "Open audio waar iedereen kan aanschuiven",
  "rooms_admin_wait_previous_request":
      "Wacht tot het vorige verzoek is voltooid.",
  "rooms_admin_who_can_read_history": "Wie de geschiedenis kan lezen",
  "rooms_admin_who_has_access": "Wie toegang heeft",
  "rooms_admin_yes_accept_all": "Ja, alles accepteren",
  "rooms_admin_yes_cancel": "Ja, annuleren",
  "rooms_admin_yes_decline": "Ja, weigeren",
  "rooms_admin_yes_decline_and_ban": "Ja, weigeren en verbannen",
  "rooms_admin_yes_enable_encryption": "Ja, versleuteling inschakelen",
  "rooms_admin_your_server": "je server",
  "packs_add_image": "Afbeelding toevoegen",
  "packs_added_image": ":{shortcode}: toegevoegd",
  "packs_cannot_edit_pack":
      "Alleen personen die de kamerinstellingen mogen wijzigen, kunnen dit pakket bewerken.",
  "packs_change_avatar": "Pakketavatar wijzigen",
  "packs_create_pack": "Pakket maken",
  "packs_custom_emoji": "aangepaste emoji",
  "packs_default_title": "Pakket",
  "packs_delete_image_message":
      "De afbeelding is dan niet meer beschikbaar in dit pakket.",
  "packs_delete_image_title": ":{shortcode}: verwijderen?",
  "packs_delete_pack": "Pakket verwijderen",
  "packs_delete_pack_message":
      "De aangepaste emoji en stickers zijn dan voor niemand in deze kamer meer beschikbaar. Berichten die ze al gebruiken, blijven ze tonen.",
  "packs_delete_pack_title": "Dit pakket verwijderen?",
  "packs_description_label": "Beschrijving (optioneel)",
  "packs_edit_image": ":{shortcode}: bewerken",
  "packs_error_image_empty": "De afbeelding is leeg.",
  "packs_error_image_too_large": "Afbeeldingen mogen maximaal 2 MB zijn.",
  "packs_error_image_type": "Gebruik een PNG-, GIF-, WebP- of JPEG-afbeelding.",
  "packs_error_image_unreadable": "Deze afbeelding kan niet worden gelezen.",
  "packs_error_save_pack":
      "Het pakket kan niet worden opgeslagen. Controleer je verbinding en rechten en probeer het opnieuw.",
  "packs_error_send_sticker": "Deze sticker kan niet worden verstuurd.",
  "packs_error_shortcode_used":
      "Die shortcode wordt al gebruikt in dit pakket.",
  "packs_global_pack_count":
      "{count, plural, one{{count} kamerpakket overal} other{{count} kamerpakketten overal}}",
  "packs_global_section_footer":
      "Schakel ‘In alle kamers gebruiken’ in bij het pakket van een kamer om het hier toe te voegen.",
  "packs_global_section_title": "Kamerpakketten in alle kamers",
  "packs_image_count":
      "{count, plural, one{{count} afbeelding} other{{count} afbeeldingen}}",
  "packs_images_footer":
      "Typ :shortcode: in een bericht om een emoji te gebruiken. Stickers verstuur je via het bijlagemenu.",
  "packs_images_section": "Afbeeldingen",
  "packs_in_all_your_rooms": "In al je kamers",
  "packs_name_label": "Naam",
  "packs_no_images_subtitle":
      "Voeg PNG-, GIF-, WebP- of JPEG-afbeeldingen tot 2 MB toe.",
  "packs_no_images_yet": "Nog geen afbeeldingen",
  "packs_no_packs_can_edit":
      "Maak een pakket om aangepaste emoji en stickers toe te voegen.",
  "packs_no_packs_cannot_edit":
      "Alleen personen die de kamerinstellingen mogen wijzigen, kunnen pakketten toevoegen.",
  "packs_no_packs_yet": "Nog geen pakketten",
  "packs_no_sticker_packs":
      "Nog geen stickerpakketten. Voeg stickers toe aan je eigen pakket in Instellingen, of aan de pakketten van deze kamer in Kamerdetails › Emoji en stickers.",
  "packs_none_yet": "Nog geen",
  "packs_none_yet_subtitle":
      "Kamerpakketten die je overal gebruikt, verschijnen hier.",
  "packs_pack_count":
      "{count, plural, one{{count} pakket} other{{count} pakketten}}",
  "packs_pack_name": "Pakketnaam",
  "packs_personal_image_count":
      "{count, plural, one{{count} afbeelding in je pakket} other{{count} afbeeldingen in je pakket}}",
  "packs_room_details_empty": "Pakketten met aangepaste emoji en stickers",
  "packs_room_section_footer":
      "Iedereen in deze kamer kan deze aangepaste emoji en stickers gebruiken. Pakketafbeeldingen worden onversleuteld geüpload, zodat de app van elk lid ze kan tonen.",
  "packs_room_section_title": "Pakketten in deze kamer",
  "packs_settings_tile_title": "Aangepaste emoji en stickers",
  "packs_shortcode_already_used": "Al gebruikt in dit pakket",
  "packs_shortcode_invalid": "Gebruik letters, cijfers, _ - + of .",
  "packs_shortcode_label": "Shortcode",
  "packs_sticker_semantic": "Sticker: {description}",
  "packs_stickers_heading": "Stickers",
  "packs_title": "Emoji en stickers",
  "packs_usage_both": "Emoji en sticker",
  "packs_usage_both_short": "Beide",
  "packs_usage_not_shown": "Niet getoond",
  "packs_usage_sticker": "Sticker",
  "packs_use_as": "Gebruiken als",
  "packs_use_in_all_rooms": "In alle kamers gebruiken",
  "packs_use_in_all_rooms_subtitle":
      "Maak dit pakket voor jou beschikbaar in elke kamer.",
  "packs_your_emoji": "Jouw emoji",
  "packs_your_pack_footer":
      "Je eigen aangepaste emoji en stickers, beschikbaar in elke kamer. Ze worden opgeslagen in je account, zodat je andere Matrix-apps die pakketten ondersteunen ze ook kunnen gebruiken.",
  "packs_your_pack_section": "Jouw pakket",
  "polls_add_option": "Optie toevoegen",
  "polls_cannot_display": "Deze peiling kan niet worden getoond.",
  "polls_choose_up_to": "Kies maximaal {count} opties",
  "polls_create_poll": "Peiling maken",
  "polls_decrease_votes": "Toegestane stemmen per persoon verlagen",
  "polls_delete_confirm": "Weet je zeker dat je deze peiling wilt verwijderen?",
  "polls_delete_option": "Optie {number} verwijderen",
  "polls_delete_poll": "Peiling verwijderen",
  "polls_discard_message":
      "Je wijzigingen zijn niet opgeslagen. Weet je zeker dat je terug wilt gaan?",
  "polls_edit_poll": "Peiling bewerken",
  "polls_edited_tag": "(bewerkt)",
  "polls_end_confirm": "Weet je zeker dat je deze peiling wilt beëindigen?",
  "polls_end_poll": "Peiling beëindigen",
  "polls_ended_poll": "Beëindigde peiling",
  "polls_error_create":
      "Deze peiling kan niet worden gemaakt. Controleer je verbinding en probeer het opnieuw.",
  "polls_error_delete":
      "Deze peiling kan niet worden verwijderd. Probeer het opnieuw.",
  "polls_error_end":
      "Deze peiling kan niet worden beëindigd. Probeer het opnieuw.",
  "polls_error_load_older": "Oudere peilingen kunnen niet worden geladen.",
  "polls_error_load_votes":
      "Niet alle stemmen kunnen worden geladen. Opnieuw proberen",
  "polls_error_open_location": "Geen enkele app kan deze locatie openen.",
  "polls_error_save":
      "Deze peiling kan niet worden opgeslagen. Controleer je verbinding en probeer het opnieuw.",
  "polls_error_share_location":
      "Deze locatie kan niet worden gedeeld. Controleer je verbinding en probeer het opnieuw.",
  "polls_error_vote": "Je stem kan niet worden verstuurd. Probeer het opnieuw.",
  "polls_filter_ongoing": "Lopend",
  "polls_filter_past": "Afgelopen",
  "polls_final_results":
      "Eindresultaat op basis van {count, plural, one{{count} stem} other{{count} stemmen}}",
  "polls_hide_votes": "Stemmen verbergen",
  "polls_hide_votes_subtitle":
      "Resultaten pas tonen als de peiling is afgelopen",
  "polls_increase_votes": "Toegestane stemmen per persoon verhogen",
  "polls_location_denied":
      "Parallax heeft geen toegang tot je locatie. Je kunt nog steeds een speld plaatsen door de kaart te verschuiven.",
  "polls_location_denied_forever":
      "Parallax heeft geen toegang tot je locatie. Je kunt toegang inschakelen in Instellingen.",
  "polls_location_gps_disabled":
      "Schakel je gps in om locatiefuncties te gebruiken.",
  "polls_location_sharing_title": "Locatie delen",
  "polls_location_title": "Locatie",
  "polls_location_unavailable":
      "Parallax heeft geen toegang gekregen tot je locatie. Probeer het later opnieuw.",
  "polls_marker_me": "Ik",
  "polls_move_map_to_my_location": "Kaart naar mijn locatie verplaatsen",
  "polls_move_map_to_place_pin": "Verschuif de kaart om de speld te plaatsen",
  "polls_no_ongoing": "Geen lopende peilingen gevonden.",
  "polls_no_past": "Geen afgelopen peilingen gevonden.",
  "polls_on_the_map": "Op de kaart",
  "polls_open_in_maps": "Openen in kaarten",
  "polls_open_room_to_browse": "Open deze kamer om de peilingen te bekijken.",
  "polls_open_settings": "Instellingen openen",
  "polls_option_label": "Optie {number}",
  "polls_options_section": "Opties",
  "polls_osm_attribution": "© OpenStreetMap-bijdragers",
  "polls_percent_of_votes": "{percent} procent van alle stemmen",
  "polls_pinned_location": "Gemarkeerde locatie",
  "polls_poll": "Peiling",
  "polls_question_hint": "Waar gaat de poll over?",
  "polls_question_label": "Vraag",
  "polls_question_section": "Vraag of onderwerp",
  "polls_results_after_end":
      "De resultaten zijn zichtbaar nadat de poll is beëindigd",
  "polls_room_details_subtitle": "Lopende en eerdere polls in deze kamer",
  "polls_sender_location": "Locatie van afzender",
  "polls_sender_location_caption": "Locatie van {sender}",
  "polls_share_location": "Locatie delen",
  "polls_share_my_location": "Mijn locatie delen",
  "polls_share_selected_location": "Gekozen locatie delen",
  "polls_shared_at_coords": "Gedeeld {when} · {lat}, {lon}",
  "polls_shared_location": "Gedeelde locatie",
  "polls_show_location_on_map": "Locatie op de kaart tonen",
  "polls_title": "Polls",
  "polls_total_votes": "Totaal aantal stemmen: {count}",
  "polls_vote_count":
      "{count, plural, one{{count} stem} other{{count} stemmen}}",
  "polls_votes_per_person": "Toegestane stemmen per persoon",
  "polls_winning_answer": "Dit is het winnende antwoord",
  "polls_your_current_location": "Je huidige locatie",
  "saved_add_chats": "Chats toevoegen",
  "saved_add_icon": "Een pictogram toevoegen",
  "saved_add_to_folder_title": "“{room}” aan een map toevoegen",
  "saved_all_rooms": "Alle kamers",
  "saved_change_icon": "Pictogram wijzigen",
  "saved_chat_count": "{count, plural, one{{count} chat} other{{count} chats}}",
  "saved_chat_direct": "Directe chat",
  "saved_chat_folder_singular": "Chatmap",
  "saved_chat_folders": "Chatmappen",
  "saved_chat_invitation": "Uitnodiging",
  "saved_chat_room": "Kamer",
  "saved_chat_types": "Chattypen",
  "saved_chat_types_footer":
      "Chats van deze typen verschijnen automatisch in de map.",
  "saved_create_folder": "Map maken",
  "saved_delete_folder": "Map verwijderen",
  "saved_delete_folder_message":
      "De map wordt van al je apparaten verwijderd. De chats erin blijven ongewijzigd.",
  "saved_delete_folder_title": "“{name}” verwijderen?",
  "saved_done_count": "Klaar ({count})",
  "saved_edit_folder": "Map bewerken",
  "saved_exclude_chats": "Chats uitsluiten",
  "saved_excluded_chats": "Uitgesloten chats",
  "saved_excluded_chats_footer":
      "Worden nooit in deze map getoond, ook niet als ze bij een chattype passen.",
  "saved_eyebrow": "Bewaard",
  "saved_find_chat_hint": "Een chat zoeken",
  "saved_folder_all": "Alle",
  "saved_folder_count":
      "{count, plural, one{{count} map} other{{count} mappen}}",
  "saved_folder_delete_error":
      "Kan deze map niet verwijderen. Probeer het opnieuw.",
  "saved_folder_empty": "Leeg",
  "saved_folder_full": "Deze map kan geen chats meer bevatten.",
  "saved_folder_name_hint": "Werk, Familie, Projecten…",
  "saved_folder_name_label": "Mapnaam",
  "saved_folder_save_error": "Kan deze map niet opslaan. Probeer het opnieuw.",
  "saved_folder_sync_footer":
      "Mappen worden gesynchroniseerd tussen je apparaten. Alleen mapnamen en chat-ID’s worden op je homeserver opgeslagen.",
  "saved_folder_tab_unread": "{label}, {count} ongelezen",
  "saved_folder_too_large":
      "Je hebt te veel mappen of chats in mappen. Verwijder er enkele en probeer het opnieuw.",
  "saved_folder_update_error":
      "Kan deze map niet bijwerken. Probeer het opnieuw.",
  "saved_folder_validation_hint":
      "Kies minstens één chattype of voeg een chat toe.",
  "saved_folders_reorder_error":
      "Kan je mappen niet opnieuw ordenen. Probeer het opnieuw.",
  "saved_folders_screen_footer":
      "Mappen verschijnen als tabbladen boven je chats. Houd een tabblad ingedrukt om het te bewerken. Mappen worden gesynchroniseerd tussen je apparaten; alleen mapnamen en chat-ID’s worden op je homeserver opgeslagen.",
  "saved_folders_sync_short":
      "Mappen worden gesynchroniseerd tussen je apparaten.",
  "saved_folders_update_error":
      "Kan je mappen niet bijwerken. Probeer het opnieuw.",
  "saved_go_to_message": "Naar bericht gaan",
  "saved_group_chats_into_tabs": "Chats groeperen in tabbladen",
  "saved_icon_subtitle": "Optionele emoji op het tabblad van de map",
  "saved_included_chats": "Opgenomen chats",
  "saved_included_chats_footer": "Worden altijd in deze map getoond.",
  "saved_jump_failed":
      "Kan niet naar dat bericht springen. In plaats daarvan wordt de kamer geopend.",
  "saved_load_failed_subtitle": "Tik om het opnieuw te proberen.",
  "saved_load_failed_title": "Kan dit bericht niet laden",
  "saved_message_count":
      "{count, plural, one{{count} bericht} other{{count} berichten}}",
  "saved_message_saved": "Bericht bewaard",
  "saved_message_unavailable_subtitle": "Dit bericht is mogelijk verwijderd.",
  "saved_message_unavailable_title": "Bericht niet beschikbaar",
  "saved_messages_footer":
      "Bewaarde berichten worden gesynchroniseerd tussen je apparaten. Alleen links ernaar worden op je homeserver opgeslagen, nooit de tekst. Veeg over een bericht om het te verwijderen.",
  "saved_messages_title": "Bewaarde berichten",
  "saved_move_left": "Naar links",
  "saved_move_right": "Naar rechts",
  "saved_new_folder": "Nieuwe map",
  "saved_new_folder_ellipsis": "Nieuwe map…",
  "saved_no_chats_found": "Geen chats gevonden",
  "saved_no_folders_subtitle":
      "Groepeer chats in tabbladen zoals Werk of Familie.",
  "saved_no_folders_yet": "Nog geen mappen",
  "saved_no_longer_in_room": "Je bent niet meer in deze kamer.",
  "saved_no_saved_messages": "Nog geen bewaarde berichten",
  "saved_no_saved_messages_body":
      "Houd een bericht ingedrukt en kies Bewaren om het hier te bewaren. Bewaarde berichten worden gesynchroniseerd tussen je apparaten; alleen links ernaar worden opgeslagen, nooit de tekst.",
  "saved_note_to_self": "Notitie aan mezelf",
  "saved_note_to_self_empty_preview":
      "Notities, links en bestanden alleen voor jou",
  "saved_note_to_self_encryption_unavailable":
      "Versleuteling is nog niet beschikbaar op dit apparaat, dus je notitie aan jezelf is niet gemaakt. Stel versleuteling in en probeer het opnieuw.",
  "saved_note_to_self_not_synced":
      "Je notitie aan jezelf is klaar, maar nog niet gesynchroniseerd. Probeer het zo opnieuw.",
  "saved_note_to_self_open_error":
      "Kan je notitie aan jezelf niet openen. Probeer het opnieuw.",
  "saved_note_to_self_subtitle_exists": "Je privé, versleutelde notities",
  "saved_note_to_self_subtitle_new":
      "Begin een versleutelde privéchat met alleen jezelf",
  "saved_nothing_saved_yet": "Nog niets bewaard",
  "saved_pinned": "Vastgemaakt",
  "saved_remove_error": "Kan dit bewaarde bericht niet verwijderen.",
  "saved_remove_from_saved": "Uit bewaard verwijderen",
  "saved_remove_icon": "Pictogram verwijderen",
  "saved_removed_from_saved": "Uit bewaarde berichten verwijderd",
  "saved_reorder_folders": "Mappen opnieuw ordenen",
  "saved_restore_error": "Kan dit bewaarde bericht niet herstellen.",
  "saved_room_unavailable_subtitle":
      "Je bent niet meer in deze kamer. Neem opnieuw deel om dit bericht te zien of verwijder het uit je bewaarde berichten.",
  "saved_room_unavailable_title": "Kamer niet beschikbaar",
  "saved_save_changes": "Wijzigingen opslaan",
  "saved_settings_footer":
      "Bewaarde berichten en mappen worden via je account gesynchroniseerd tussen je apparaten. Alleen chat- en bericht-ID’s en mapnamen worden opgeslagen, nooit berichttekst.",
  "saved_start_note_to_self": "Begin je notitie aan jezelf",
  "saved_start_note_to_self_subtitle":
      "Een versleutelde privéchat alleen voor jou, gesynchroniseerd tussen je apparaten.",
  "saved_type_favourites": "Favorieten",
  "saved_type_favourites_subtitle": "Chats die je als favoriet hebt gemarkeerd",
  "saved_type_invites": "Uitnodigingen",
  "saved_type_invites_subtitle": "Openstaande uitnodigingen",
  "saved_type_people": "Personen",
  "saved_type_people_subtitle": "Directe chats",
  "saved_type_rooms_subtitle": "Groepschats",
  "saved_type_unread": "Ongelezen",
  "saved_type_unread_subtitle": "Chats met ongelezen berichten",
  "saved_undo": "Ongedaan maken",
  "saved_unknown_room": "Onbekende kamer",
  "saved_update_error": "Kan je bewaarde berichten niet bijwerken.",
  "saved_view": "Bekijken",
  "sec_account_password": "Accountwachtwoord",
  "sec_account_password_helper":
      "Laat leeg als je via een browser inlogt; je wordt daar gevraagd de reset goed te keuren.",
  "sec_action_failed":
      "Dat is niet gelukt. Controleer je verbinding en probeer het opnieuw.",
  "sec_allow_key_storage": "Sleutelopslag toestaan",
  "sec_approve_reset_body":
      "Je accountprovider wil dat je deze reset in je browser bevestigt ({host}). Keur de reset daar goed, kom terug en ga verder.",
  "sec_approve_reset_title": "Keur de reset goed",
  "sec_cancel_reset": "Reset annuleren",
  "sec_cant_confirm": "Kun je niet bevestigen?",
  "sec_change": "Wijzigen",
  "sec_change_recovery_key": "Herstelsleutel wijzigen",
  "sec_change_recovery_key_failed":
      "Je herstelsleutel is niet gewijzigd. Controleer de huidige sleutel of wachtwoordzin en je verbinding; je oude sleutel werkt nog steeds.",
  "sec_change_recovery_key_intro":
      "Na het wijzigen werkt je oude herstelsleutel niet meer. Elk geheim wordt vóór de overstap naar de nieuwe sleutel gekopieerd en gecontroleerd, zodat je huidige sleutel blijft werken als de wijziging wordt onderbroken. Zorg dat andere Matrix-clients het herstel niet tegelijkertijd wijzigen.",
  "sec_change_recovery_key_question": "Herstelsleutel wijzigen?",
  "sec_changing": "Wijzigen…",
  "sec_checking_security": "Beveiliging controleren…",
  "sec_choose_file": "Bestand kiezen",
  "sec_choose_how_to_verify":
      "Kies hoe je wilt verifiëren om veilige berichten in te stellen.",
  "sec_choose_room_key_file": "Kies een bestand met kamersleutels",
  "sec_confirm_digital_identity": "Bevestig je digitale identiteit",
  "sec_confirm_later_body":
      "Element X vereist deze stap; met Parallax kun je voorlopig doorgaan. Totdat je bevestigt, kan dit apparaat de versleutelde geschiedenis van je andere apparaten of uit de sleutelopslag niet lezen, en zien je chatpartners het mogelijk als niet geverifieerd. Je krijgt de vraag opnieuw als je Parallax de volgende keer opent, of bevestig het wanneer je wilt via Instellingen → Beveiliging.",
  "sec_confirm_later_title": "Later bevestigen?",
  "sec_confirm_passphrase": "Wachtwoordzin bevestigen",
  "sec_continue_without_confirming": "Doorgaan zonder te bevestigen",
  "sec_could_not_check_identity":
      "Kan je identiteit niet controleren. Probeer het opnieuw.",
  "sec_could_not_open_file": "Kan dat bestand niet openen.",
  "sec_could_not_start_verification":
      "Kan de verificatie niet starten. Probeer het opnieuw.",
  "sec_could_not_update_identity":
      "Kan deze identiteit niet bijwerken. Controleer haar opnieuw.",
  "sec_current_recovery_key_label": "Huidige herstelsleutel of wachtwoordzin",
  "sec_delete_key_storage": "Sleutelopslag verwijderen",
  "sec_delete_key_storage_dialog_body":
      "Je verliest je versleutelde chatgeschiedenis als je al je apparaten verwijdert.",
  "sec_delete_key_storage_dialog_title":
      "Weet je zeker dat je de sleutelopslag wilt verwijderen?",
  "sec_delete_key_storage_failed":
      "De sleutelopslag is niet volledig verwijderd. Controleer je verbinding en probeer het opnieuw.",
  "sec_deleting": "Verwijderen…",
  "sec_device_is_verified": "Dit apparaat is geverifieerd",
  "sec_device_not_verified": "Dit apparaat is niet geverifieerd",
  "sec_device_unverified_subtitle":
      "Bevestig het om versleutelde geschiedenis te lezen en vertrouwd te worden door je chatpartners.",
  "sec_device_verified": "Apparaat geverifieerd",
  "sec_device_verified_body":
      "Je kunt nu veilig berichten lezen en verzenden, en iedereen met wie je chat kan dit apparaat ook vertrouwen.",
  "sec_device_verified_subtitle": "Ondertekend met je digitale identiteit.",
  "sec_digital_identity": "Digitale identiteit",
  "sec_disable_key_storage_bullet_history":
      "Je hebt geen versleutelde berichtgeschiedenis op nieuwe apparaten",
  "sec_disable_key_storage_bullet_recovery":
      "Je herstelsleutel bevestigt je digitale identiteit nog steeds op nieuwe apparaten",
  "sec_disable_key_storage_bullet_signed_out":
      "Je verliest de toegang tot je versleutelde berichten als je overal bij Parallax bent uitgelogd",
  "sec_disable_key_storage_intro":
      "Als je de sleutelopslag verwijdert, worden je berichtsleutels van de server gehaald en worden deze beveiligingsfuncties uitgeschakeld:",
  "sec_disable_key_storage_title":
      "Weet je zeker dat je de sleutelopslag wilt uitschakelen en verwijderen?",
  "sec_encrypted_keys_count":
      "{count, plural, one{Je {count} sleutel is versleuteld} other{Je {count} sleutels zijn versleuteld}}",
  "sec_encryption": "Versleuteling",
  "sec_enter_passphrase": "Wachtwoordzin invoeren",
  "sec_enter_recovery_key_desc":
      "Zorg dat niemand dit scherm kan zien. Een beveiligingssleutel of beveiligingszin werkt ook.",
  "sec_enter_recovery_key_title": "Voer je herstelsleutel in",
  "sec_export": "Exporteren",
  "sec_export_room_keys": "Kamersleutels exporteren",
  "sec_export_room_keys_subtitle": "Sla ze op in een versleuteld bestand",
  "sec_exported_keys_count":
      "{count, plural, one{{count} sleutel geëxporteerd} other{{count} sleutels geëxporteerd}}",
  "sec_exporting": "Exporteren…",
  "sec_finish_turning_off_key_storage":
      "Uitschakelen van sleutelopslag afronden",
  "sec_go_back": "Terug",
  "sec_identity_reset":
      "De digitale identiteit van {name} {userId} is gereset. ",
  "sec_identity_verified_reset":
      "De geverifieerde digitale identiteit van {name} {userId} is gereset. ",
  "sec_import": "Importeren",
  "sec_import_room_keys": "Kamersleutels importeren",
  "sec_import_room_keys_subtitle":
      "Sleutels herstellen uit een geëxporteerd bestand",
  "sec_imported_keys_count":
      "{total, plural, one{{imported} van {total} sleutel geïmporteerd} other{{imported} van {total} sleutels geïmporteerd}}",
  "sec_importing": "Importeren…",
  "sec_incorrect_recovery_key":
      "Onjuiste herstelsleutel of de identiteit kon niet worden bevestigd. Probeer het opnieuw.",
  "sec_ive_approved_it": "Ik heb het goedgekeurd",
  "sec_key_error_bad_passphrase":
      "Kan dit bestand niet ontsleutelen. Controleer de wachtwoordzin en probeer het opnieuw. Als die klopt, is het bestand mogelijk gewijzigd.",
  "sec_key_error_damaged": "Dit sleutelbestand is onvolledig of beschadigd.",
  "sec_key_error_export_generic":
      "Kan je sleutels niet exporteren. Er is niets opgeslagen.",
  "sec_key_error_import_generic":
      "Kan geen sleutels importeren uit dit bestand.",
  "sec_key_error_interrupted":
      "Het importeren is gestopt voordat het klaar was. {kept} Probeer het opnieuw om de rest te importeren.",
  "sec_key_error_invalid_content":
      "Het bestand is ontsleuteld, maar bevat geen kamersleutels.",
  "sec_key_error_no_keys":
      "Er zijn nog geen kamersleutels op dit apparaat om te exporteren.",
  "sec_key_error_not_key_file":
      "Dit is geen bestand met kamersleutels. Kies een bestand dat is geëxporteerd uit Parallax, Element of een andere Matrix-app.",
  "sec_key_error_session_changed_export":
      "Je bent uitgelogd of van account gewisseld, dus er is niets geëxporteerd.",
  "sec_key_error_session_changed_import":
      "Je bent uitgelogd of van account gewisseld, dus het importeren is gestopt. {kept}",
  "sec_key_error_too_large": "Dit bestand is te groot voor een sleutelbestand.",
  "sec_key_error_unavailable":
      "Versleuteling is bezig of niet beschikbaar. Rond een eventuele verificatie of wijziging van de sleutelopslag af en probeer het opnieuw.",
  "sec_key_error_unreadable": "Kan dit sleutelbestand niet lezen.",
  "sec_key_error_unsupported":
      "Dit sleutelbestand heeft een indeling die Parallax niet ondersteunt.",
  "sec_key_export_intro":
      "Hiermee kun je de sleutels van berichten die je in versleutelde kamers hebt ontvangen, exporteren naar een lokaal bestand. Je kunt het bestand later importeren in een andere Matrix-client, zodat die deze berichten ook kan ontsleutelen.",
  "sec_key_export_not_saved":
      "Het bestand is niet opgeslagen. Kies een locatie om af te ronden.",
  "sec_key_export_save_failed":
      "Kan het bestand niet opslaan. Probeer een andere locatie.",
  "sec_key_export_save_prompt":
      "Sla het bestand op om het exporteren af te ronden.",
  "sec_key_export_saved_body":
      "Opgeslagen als {fileName}. Bewaar het bestand en de wachtwoordzin op een veilige plek en verwijder het bestand nadat je het hebt geïmporteerd.",
  "sec_key_export_warning":
      "Iedereen die het geëxporteerde bestand kan lezen, kan alle versleutelde berichten ontsleutelen die jij kunt zien. Bewaar het dus veilig. Voer hieronder een unieke wachtwoordzin in; die wordt alleen gebruikt om dit bestand te versleutelen en is ook nodig om het te importeren.",
  "sec_key_import_intro":
      "Hiermee kun je versleutelingssleutels importeren die je eerder uit een andere Matrix-client hebt geëxporteerd. Daarna kun je alle berichten ontsleutelen die de andere client kon ontsleutelen.",
  "sec_key_import_passphrase_hint":
      "Het exportbestand is beveiligd met een wachtwoordzin. Voer die hier in om het bestand te ontsleutelen.",
  "sec_key_import_skipped":
      "Sleutels die je al had of die niet gebruikt konden worden, zijn overgeslagen.",
  "sec_key_import_unlocked_note":
      "Berichten die deze sleutels ontgrendelen, worden bij het laden ontsleuteld. Geïmporteerde sleutels worden behandeld als sleutels die door een ander apparaat zijn gedeeld, niet als geverifieerd.",
  "sec_key_storage": "Sleutelopslag",
  "sec_key_storage_and_recovery": "Sleutelopslag en herstel",
  "sec_key_storage_deleted": "Sleutelopslag verwijderd.",
  "sec_key_storage_incomplete_desc":
      "De sleutelopslag is maar gedeeltelijk ingesteld, bijvoorbeeld na een onderbroken wijziging.",
  "sec_key_storage_off_desc":
      "De sleutelopslag staat uit. Nieuwe apparaten kunnen je versleutelde geschiedenis niet lezen.",
  "sec_key_storage_on": "De sleutelopslag staat aan.",
  "sec_key_storage_on_desc":
      "Van berichtsleutels wordt een end-to-end versleutelde back-up gemaakt, zodat nieuwe apparaten je chatgeschiedenis kunnen lezen.",
  "sec_keys_kept":
      "{count, plural, =0{Er zijn geen sleutels geïmporteerd.} one{{count} tot nu toe geïmporteerde sleutel blijft bewaard.} other{{count} tot nu toe geïmporteerde sleutels blijven bewaard.}}",
  "sec_later": "Later",
  "sec_learn_more": "Meer informatie",
  "sec_new_recovery_key_active": "Je nieuwe herstelsleutel is nu actief",
  "sec_new_recovery_phrase_warning":
      "Je nieuwe herstelzin. Deel deze met niemand!",
  "sec_no_file_chosen": "Geen bestand gekozen",
  "sec_no_other_device_or_key":
      "Je hebt geen toegang tot andere geverifieerde apparaten of een herstelsleutel. Je moet je digitale identiteit resetten om beveiligde berichten op dit apparaat te gebruiken.",
  "sec_old_recovery_key_partial":
      "De nieuwe sleutel is actief, maar sommige geheimen zijn ook nog leesbaar met je oude sleutel. Wijzig de sleutel later nog eens om de oude helemaal buiten gebruik te stellen.",
  "sec_old_recovery_key_retired": "Je oude herstelsleutel werkt niet meer.",
  "sec_open_browser": "Browser openen",
  "sec_other_identities_changed":
      "{count, plural, one{De identiteit van {count} andere persoon is ook gewijzigd.} other{De identiteiten van {count} andere personen zijn ook gewijzigd.}}",
  "sec_passphrase_fair": "Redelijk: een langere wachtwoordzin is sterker",
  "sec_passphrase_strong": "Sterke wachtwoordzin",
  "sec_passphrase_weak":
      "Te zwak: gebruik een langere, meer gevarieerde wachtwoordzin",
  "sec_passphrases_must_match": "De wachtwoordzinnen moeten overeenkomen",
  "sec_progress_collecting": "Sleutels verzamelen…",
  "sec_progress_collecting_count": "Sleutels verzamelen… {done} van {total}",
  "sec_progress_decrypting": "Wachtwoordzin controleren en ontsleutelen…",
  "sec_progress_encrypting": "Bestand versleutelen…",
  "sec_progress_importing": "Sleutels importeren…",
  "sec_progress_importing_count": "Sleutels importeren… {done} van {total}",
  "sec_progress_starting": "Starten…",
  "sec_recovery": "Herstel",
  "sec_recovery_cannot_be_changed":
      "Herstel kan pas worden gewijzigd als je identiteit op dit account compleet is.",
  "sec_recovery_key_confirmed_syncing":
      "Herstelsleutel bevestigd. Wachten tot de nieuwe handtekening van dit apparaat is gesynchroniseerd…",
  "sec_recovery_key_instead_of_phrase":
      "Herstelsleutel (werkt in plaats van de zin die je hebt opgeslagen):",
  "sec_recovery_key_or_passphrase_label": "Herstelsleutel of wachtwoordzin",
  "sec_recovery_not_setup_desc":
      "Stel herstel in om je digitale identiteit en chatgeschiedenis te behouden als je al je apparaten kwijtraakt.",
  "sec_recovery_setup_desc":
      "Met je herstelsleutel herstel je je digitale identiteit en sleutelopslag als je de toegang tot al je apparaten verliest.",
  "sec_reenter_phrase_label": "Voer de zin opnieuw in om te bevestigen",
  "sec_reset_bullet_devices":
      "Alle apparaten waarop je bent ingelogd, moeten opnieuw worden bevestigd",
  "sec_reset_bullet_history":
      "Je verliest de berichtgeschiedenis die alleen op de server is opgeslagen",
  "sec_reset_bullet_kept":
      "Je accountgegevens, contacten, voorkeuren en chatlijst blijven behouden",
  "sec_reset_bullet_others":
      "Andere gebruikers zien dat je digitale identiteit is gereset",
  "sec_reset_confirm_dialog_body": "Dit kan niet ongedaan worden gemaakt.",
  "sec_reset_confirm_dialog_title":
      "Weet je zeker dat je je digitale identiteit wilt resetten?",
  "sec_reset_digital_identity": "Digitale identiteit resetten",
  "sec_reset_digital_identity_subtitle":
      "Alleen als je je herstelsleutel en alle geverifieerde apparaten kwijt bent.",
  "sec_reset_done_body":
      "Nieuwe sleutels voor kruisondertekening, geheime opslag en sleutelopslag zijn ingesteld. Verifieer je andere apparaten opnieuw; mensen met wie je chat, zien dat je identiteit is gereset.",
  "sec_reset_done_title": "Je digitale identiteit is gereset",
  "sec_reset_explain_note":
      "Reset je digitale identiteit alleen als je geen toegang hebt tot een ander geverifieerd apparaat en je herstelsleutel niet hebt.",
  "sec_reset_explain_title":
      "Kun je niet bevestigen? Dan moet je je digitale identiteit resetten.",
  "sec_reset_failed":
      "De reset is niet voltooid. Controleer je accountwachtwoord en verbinding en probeer het opnieuw. Bewaar de nieuwe zin die je hebt opgeslagen: als de server een deel van de reset heeft geaccepteerd, heb je die nodig.",
  "sec_reset_form_title": "Je digitale identiteit resetten",
  "sec_reset_in_progress_note":
      "Nieuwe sleutels voor kruisondertekening, geheime opslag en sleutelopslag worden gemaakt. Houd Parallax open.",
  "sec_reset_step_1":
      "1. Sla een nieuwe herstelzin op. Deze vervangt je oude herstelsleutel en wordt getoond voordat er iets verandert.",
  "sec_reset_step_2":
      "2. Typ {word} om te bevestigen dat je begrijpt dat dit niet ongedaan kan worden gemaakt.",
  "sec_reset_step_3": "3. Voer je accountwachtwoord in om door te gaan.",
  "sec_resetting": "Resetten…",
  "sec_room_keys": "Kamersleutels",
  "sec_room_keys_desc":
      "Bewaar een kopie van je berichtsleutels die met een wachtwoordzin is beveiligd, of importeer sleutels uit Element of een andere Matrix-app.",
  "sec_save_file": "Bestand opslaan",
  "sec_saved_phrase_outside_parallax":
      "Ik heb deze zin buiten Parallax opgeslagen",
  "sec_saved_recovery_credentials": "Ik heb mijn herstelgegevens opgeslagen",
  "sec_screen_protection_step_blocked":
      "Schermbeveiliging is niet beschikbaar, dus deze stap is niet gestart.",
  "sec_screen_protection_unavailable": "Schermbeveiliging is niet beschikbaar.",
  "sec_secure_messaging": "Beveiligde berichten",
  "sec_setup_desc_blocked":
      "Bestaande sleutels kunnen hier niet veilig worden aangevuld. Bewaar elke herstelzin die je hebt. Als geen van je apparaten of sleutels kan worden hersteld, kun je je digitale identiteit resetten.",
  "sec_setup_desc_create":
      "Je account heeft nog geen digitale identiteit. Maak er een om je apparaten te verifiëren en een back-up van je berichtsleutels te maken. Eerst sla je een herstelzin op.",
  "sec_setup_desc_repair":
      "Een deel van je identiteit bestaat al. Voer je herstelsleutel of wachtwoordzin in om de instelling af te ronden zonder je identiteit te vervangen.",
  "sec_setup_desc_single_device":
      "Er zijn andere apparaten ingelogd op je account. Je kunt alleen een nieuwe identiteit maken als dit je enige ingelogde apparaat is. Log de andere uit en controleer het opnieuw.",
  "sec_setup_encryption": "Versleuteling instellen",
  "sec_setup_recovery": "Herstel instellen",
  "sec_setup_secure_messaging": "Beveiligde berichten instellen",
  "sec_status_unavailable": "Beveiligingsstatus niet beschikbaar",
  "sec_turn_on": "Inschakelen",
  "sec_turn_on_key_storage_desc":
      "Voer je herstelsleutel of wachtwoordzin in. Er wordt een nieuwe back-up gemaakt die met je bestaande herstelsleutel wordt beveiligd.",
  "sec_turn_on_key_storage_failed":
      "Sleutelopslag kan niet worden ingeschakeld. Controleer je herstelsleutel; er is niets gereset.",
  "sec_turn_on_key_storage_title": "Sleutelopslag inschakelen",
  "sec_type_word_label": "Typ {word}",
  "sec_use_another_device": "Ander apparaat gebruiken",
  "sec_use_recovery_key": "Herstelsleutel gebruiken",
  "sec_verify": "Verifiëren",
  "sec_verify_again": "Opnieuw verifiëren",
  "sec_verify_this_device": "Dit apparaat verifiëren",
  "sec_waiting_for_other_device":
      "Open de app op een ander geverifieerd apparaat en accepteer het verzoek. Houd beide apparaten open terwijl je de emoji vergelijkt.",
  "sec_withdraw_verification": "Verificatie intrekken",
  "sec_yes_reset_now": "Ja, nu resetten",
  "spaces_admin_add_rooms_title": "Kamers toevoegen",
  "spaces_admin_add_rooms_failed":
      "{count, plural, one{{count} kamer kan niet worden toegevoegd. Controleer je rechten en probeer het opnieuw.} other{{count} kamers kunnen niet worden toegevoegd. Controleer je rechten en probeer het opnieuw.}}",
  "spaces_admin_search_rooms_hint": "Kamers zoeken",
  "spaces_admin_no_rooms_to_add": "Geen kamers om toe te voegen",
  "spaces_admin_no_rooms_found": "Geen kamers gevonden",
  "spaces_admin_no_rooms_to_add_message":
      "Kamers waaraan je deelneemt en die nog niet in deze space staan, verschijnen hier. Directe chats en spaces kunnen niet worden toegevoegd.",
  "spaces_admin_add_room_access_footer":
      "Een kamer toevoegen heeft geen invloed op de toegang tot de kamer. Je wijzigt de toegang via Kamerinfo › Beveiliging en privacy.",
  "spaces_admin_member_count":
      "{count, plural, one{{count} lid} other{{count} leden}}",
  "spaces_admin_suggest_to_members": "Aanbevelen aan leden van de space",
  "spaces_admin_add_rooms_button":
      "{count, plural, one{{count} kamer toevoegen} other{{count} kamers toevoegen}}",
  "spaces_admin_avatar_pick_failed":
      "Die afbeelding kan niet worden gebruikt. Probeer een andere.",
  "spaces_admin_the_space_fallback": "de space",
  "spaces_admin_access_space_members": "Leden van de space",
  "spaces_admin_access_space_members_desc":
      "Iedereen in {space} kan deelnemen.",
  "spaces_admin_access_ask_to_join": "Deelname op verzoek",
  "spaces_admin_access_ask_to_join_space_desc":
      "Iedereen in {space} kan deelnemen, maar alle anderen moeten toegang aanvragen.",
  "spaces_admin_access_private": "Privé",
  "spaces_admin_access_private_room_desc":
      "Alleen uitgenodigde personen kunnen deelnemen. Berichten zijn end-to-end versleuteld.",
  "spaces_admin_access_public": "Openbaar",
  "spaces_admin_access_public_desc":
      "Iedereen kan deelnemen, ook mensen buiten je organisatie.",
  "spaces_admin_access_private_space_desc":
      "Alleen uitgenodigde personen kunnen deelnemen.",
  "spaces_admin_access_ask_to_join_space_root_desc":
      "Iedereen kan vragen om deel te nemen, maar een beheerder of moderator moet het verzoek accepteren.",
  "spaces_admin_your_server_fallback": "je server",
  "spaces_admin_new_room_title": "Nieuwe kamer",
  "spaces_admin_new_space_title": "Nieuwe space",
  "spaces_admin_spaces_unavailable":
      "Spaces zijn niet beschikbaar voor dit account.",
  "spaces_admin_choose_room_avatar": "Kameravatar kiezen",
  "spaces_admin_choose_space_avatar": "Space-avatar kiezen",
  "spaces_admin_room_name_label": "Kamernaam",
  "spaces_admin_space_name_label": "Naam van space",
  "spaces_admin_add_name_hint": "Naam toevoegen…",
  "spaces_admin_topic_label": "Onderwerp (optioneel)",
  "spaces_admin_add_description_hint": "Beschrijving toevoegen…",
  "spaces_admin_who_has_access": "Wie toegang heeft",
  "spaces_admin_address_section": "Adres",
  "spaces_admin_address_footer":
      "Je hebt een adres nodig voor zichtbaarheid in de openbare gids.",
  "spaces_admin_room_address_label": "Kameradres",
  "spaces_admin_space_address_label": "Adres van space",
  "spaces_admin_invalid_address": "Geen geldig adres",
  "spaces_admin_room_not_created": "Kamer niet gemaakt",
  "spaces_admin_space_not_created": "Space niet gemaakt",
  "spaces_admin_creation_not_confirmed": "Maken niet bevestigd",
  "spaces_admin_creation_not_confirmed_message":
      "Het verzoek heeft je server misschien al bereikt. Controleer je kamers voordat je het opnieuw probeert.",
  "spaces_admin_room_created": "Kamer gemaakt",
  "spaces_admin_space_created": "Space gemaakt",
  "spaces_admin_sync_not_ready":
      "De synchronisatie is nog niet klaar. Kijk zo nog eens.",
  "spaces_admin_room_link_failed":
      "De kamer kon nog niet aan de space worden toegevoegd.",
  "spaces_admin_creation_in_progress": "Er wordt nog een kamer gemaakt",
  "spaces_admin_creation_in_progress_message":
      "Wacht tot het vorige verzoek is voltooid.",
  "spaces_admin_creating": "Maken…",
  "spaces_admin_create_room": "Kamer maken",
  "spaces_admin_create_space": "Space maken",
  "spaces_admin_leave_load_error":
      "De kamers van deze space kunnen niet worden geladen. Controleer je verbinding.",
  "spaces_admin_leave_anyway_title": "Toch verlaten?",
  "spaces_admin_leave_anyway_message":
      "Je bent de enige beheerder van {spaceName}. Als je weggaat, kan niemand de instellingen meer wijzigen of de kamers beheren.",
  "spaces_admin_leave_anyway": "Toch verlaten",
  "spaces_admin_leave_room_failed":
      "{name} kan niet worden verlaten. Probeer het opnieuw.",
  "spaces_admin_leave_space_failed":
      "De space kan niet worden verlaten. Probeer het opnieuw.",
  "spaces_admin_leave_space_title": "Space verlaten",
  "spaces_admin_leave_prepare_failed": "Verlaten kan niet worden voorbereid",
  "spaces_admin_leave_only_admin_heading":
      "Je bent de enige beheerder van {spaceName}",
  "spaces_admin_leave_space_heading": "{spaceName} verlaten?",
  "spaces_admin_leave_assign_admin_warning":
      "Je moet een andere beheerder voor deze space aanwijzen voordat je weg kunt gaan.",
  "spaces_admin_leave_assign_admin_subtitle":
      "Anders kan niemand de space beheren.",
  "spaces_admin_choose_admins": "Beheerders kiezen",
  "spaces_admin_leave_select_rooms_footer":
      "Selecteer de kamers die je wilt verlaten en waarvan je niet de enige beheerder bent.",
  "spaces_admin_rooms_selected_count":
      "{count, plural, one{{count} kamer geselecteerd} other{{count} kamers geselecteerd}}",
  "spaces_admin_deselect_all": "Alles deselecteren",
  "spaces_admin_select_all": "Alles selecteren",
  "spaces_admin_space_label": "Space",
  "spaces_admin_rooms_stay_in_title": "Kamers waarin je blijft",
  "spaces_admin_rooms_stay_in_footer":
      "Je wordt niet uit deze kamers verwijderd, omdat je de enige beheerder bent.",
  "spaces_admin_room_admin_suffix": "{name} (beheerder)",
  "spaces_admin_leave_rooms_and_space":
      "{count, plural, one{{count} kamer en space verlaten} other{{count} kamers en space verlaten}}",
  "spaces_admin_manage_spaces_title": "Spaces beheren",
  "spaces_admin_authorised_spaces_intro":
      "Spaces waarvan leden zonder uitnodiging aan de kamer kunnen deelnemen.",
  "spaces_admin_your_spaces": "Jouw spaces",
  "spaces_admin_other_spaces_not_member":
      "Andere spaces waarvan je geen lid bent",
  "spaces_admin_unknown_space": "(Onbekende space)",
  "spaces_admin_no_spaces_to_choose": "Geen spaces om uit te kiezen",
  "spaces_admin_no_spaces_to_choose_message":
      "Voeg deze kamer toe aan een space waaraan je deelneemt en probeer het opnieuw.",
  "spaces_admin_load_space_error":
      "Deze space kan niet worden geladen. Controleer je verbinding.",
  "spaces_admin_update_suggestion_failed":
      "De aanbeveling kan niet worden bijgewerkt. Probeer het opnieuw.",
  "spaces_admin_move_room_failed":
      "De kamer kan niet worden verplaatst. Probeer het opnieuw.",
  "spaces_admin_remove_room_confirm_title":
      "{roomName} uit {spaceName} verwijderen?",
  "spaces_admin_remove_room_confirm_message":
      "Een kamer verwijderen heeft geen invloed op de toegang tot de kamer. Je wijzigt de toegang via Kamerinfo › Beveiliging en privacy.",
  "spaces_admin_remove_room_failed":
      "De kamer kan niet worden verwijderd. Probeer het opnieuw.",
  "spaces_admin_space_settings": "Space-instellingen",
  "spaces_admin_space_unavailable": "Space niet beschikbaar",
  "spaces_admin_add_existing_rooms": "Bestaande kamers toevoegen",
  "spaces_admin_create_new_room": "Nieuwe kamer maken",
  "spaces_admin_add_first_room": "Voeg je eerste kamer toe",
  "spaces_admin_no_rooms_in_space": "Nog geen kamers in deze space",
  "spaces_admin_manage_rooms_admin_footer":
      "Aanbevolen kamers worden uitgelicht voor leden van de space. Gebruik het menu om kamers te herschikken of te verwijderen.",
  "spaces_admin_manage_rooms_readonly_footer":
      "Alleen beheerders van de space kunnen kamers toevoegen, verwijderen of herschikken.",
  "spaces_admin_room_count":
      "{count, plural, one{{count} kamer} other{{count} kamers}}",
  "spaces_admin_suggested_badge": "Aanbevolen",
  "spaces_admin_not_joined_badge": "Geen deelnemer",
  "spaces_admin_options_for_room": "Opties voor {name}",
  "spaces_admin_remove_suggestion": "Aanbeveling verwijderen",
  "spaces_admin_mark_as_suggested": "Als aanbevolen markeren",
  "spaces_admin_move_up": "Omhoog",
  "spaces_admin_move_down": "Omlaag",
  "spaces_admin_remove_from_space": "Uit space verwijderen",
  "spaces_admin_error_name_length":
      "De naam moet tussen 1 en 255 tekens lang zijn. Probeer het opnieuw.",
  "spaces_admin_error_address_required":
      "Voor openbare toegang en deelname op verzoek is een geldig adres nodig. Controleer het en probeer het opnieuw.",
  "spaces_admin_error_offline":
      "Log in en maak verbinding, en probeer het opnieuw.",
  "spaces_admin_error_encryption_unavailable":
      "Versleuteling is niet beschikbaar. Stel versleuteling in voordat je een privékamer maakt en probeer het opnieuw.",
  "spaces_admin_error_avatar_too_large":
      "Die afbeelding is te groot voor een avatar. Kies een kleinere.",
  "spaces_admin_error_avatar_upload":
      "De avatar kan niet worden geüpload. Probeer het opnieuw of verwijder de avatar.",
  "spaces_admin_error_session_changed":
      "Je sessie is gewijzigd. Probeer het opnieuw.",
  "spaces_admin_error_choose_access":
      "Kies wie aan de space kan deelnemen en probeer het opnieuw.",
  "spaces_admin_error_join_space_first":
      "Neem deel aan de space voordat je er kamers in maakt.",
  "spaces_admin_error_no_add_permission":
      "Je hebt geen rechten om kamers aan deze space toe te voegen.",
  "spaces_admin_error_access_not_supported":
      "Je server ondersteunt dit type toegang niet. Kies een ander type.",
  "spaces_admin_explore_rooms": "Kamers verkennen",
  "spaces_admin_manage_rooms": "Kamers beheren",
  "spaces_admin_manage_rooms_subtitle":
      "Kamers van deze space toevoegen, verwijderen, aanbevelen en herschikken",
  "spaces_admin_add_to_space": "Aan space toevoegen",
  "spaces_admin_add_room_access_note":
      "Een kamer toevoegen heeft geen invloed op de toegang tot de kamer.",
  "spaces_admin_added_to_space": "Toegevoegd aan {spaceName}.",
  "spaces_admin_add_to_space_failed":
      "De kamer kan niet aan {spaceName} worden toegevoegd. Probeer het opnieuw.",
  "qr_login_link_recovery_description":
      "Parallax deelt je versleutelingssleutels met het nieuwe apparaat, zodat het meteen geverifieerd is. Zorg dat niemand dit scherm kan zien.",
  "qr_login_enter_2_digit_code": "Voer de code van 2 cijfers in",
  "qr_login_link_new_device": "Nieuw apparaat koppelen",
  "qr_login_link_new_device_subtitle":
      "Log met een QR-code in op een andere telefoon",
  "qr_login_new_device_linked": "Nieuw apparaat gekoppeld.",
  "qr_login_link_intro_subtitle":
      "Log in op een andere telefoon door de QR-code te scannen die hier wordt getoond. Het nieuwe apparaat is geverifieerd en kan je berichtgeschiedenis lezen.",
  "qr_login_link_step_1": "Open Parallax of Element X op het andere apparaat",
  "qr_login_link_step_2": "Selecteer ‘Inloggen met QR-code’",
  "qr_login_link_step_3":
      "Scan de QR-code die hier wordt getoond met het andere apparaat",
  "qr_login_show_qr_code": "QR-code tonen",
  "qr_login_loading_qr_code": "QR-code laden…",
  "qr_login_qr_semantics_label": "QR-code om in te loggen",
  "qr_login_enter_number_title":
      "Voer het nummer in dat op je andere apparaat staat",
  "qr_login_enter_number_subtitle":
      "Zo wordt gecontroleerd of de verbinding met je andere apparaat veilig is.",
  "qr_login_finish_in_browser_title": "Rond af in je browser",
  "qr_login_finish_in_browser_subtitle":
      "Bevestig de nieuwe login bij je accountprovider. Als er een code verschijnt, controleer dan of die overeenkomt met die op je andere apparaat.",
  "qr_login_open_browser_again": "Browser opnieuw openen",
  "qr_login_sharing_encryption_keys": "Je versleutelingssleutels delen",
  "qr_login_secrets_error_title": "Kan je versleutelingssleutels niet lezen",
  "qr_login_secrets_error_subtitle":
      "Controleer je herstelsleutel en probeer het opnieuw. Om een apparaat te koppelen, moet herstel zijn ingesteld via Instellingen → Beveiliging.",
  "qr_login_error_cancelled_title": "Inlogverzoek geannuleerd",
  "qr_login_error_cancelled_subtitle":
      "Het inloggen is geannuleerd op het andere apparaat.",
  "qr_login_error_declined_title": "Inloggen geweigerd",
  "qr_login_error_declined_subtitle":
      "Het inloggen is geweigerd op het andere apparaat.",
  "qr_login_error_expired_title": "Het inloggen is niet op tijd afgerond",
  "qr_login_error_expired_subtitle": "Inloggen verlopen. Probeer het opnieuw.",
  "qr_login_error_unsupported_title": "QR-code niet ondersteund",
  "qr_login_error_provider_unsupported_subtitle":
      "Je accountprovider ondersteunt inloggen op een nieuw apparaat met een QR-code niet.",
  "qr_login_error_linking_unsupported_subtitle":
      "Je andere apparaat ondersteunt inloggen bij Parallax met een QR-code niet.",
  "qr_login_error_insecure_title": "Verbinding niet veilig",
  "qr_login_error_insecure_subtitle":
      "Er kon geen veilige verbinding met het nieuwe apparaat worden gemaakt. Je bestaande apparaten zijn nog steeds veilig, daar hoef je je geen zorgen over te maken.",
  "qr_login_error_check_code_title": "De nummers komen niet overeen",
  "qr_login_error_check_code_subtitle":
      "Probeer het opnieuw en controleer of je de 2-cijferige code goed hebt ingevoerd. Komen de nummers nog steeds niet overeen, neem dan contact op met je accountprovider.",
  "qr_login_error_something_went_wrong": "Er is iets misgegaan",
  "qr_login_error_connection_lost_subtitle":
      "Dit kan komen door netwerk- of serverproblemen. Controleer je internetverbinding.",
  "qr_login_error_unexpected_subtitle":
      "Er is een onverwachte fout opgetreden. Probeer het opnieuw.",
  "qr_login_error_other_not_signed_in_title": "Ander apparaat niet ingelogd",
  "qr_login_error_other_not_signed_in_subtitle":
      "Log in op je andere apparaat en probeer het opnieuw, of gebruik een ander apparaat dat al is ingelogd.",
  "qr_login_windows_scanner_unavailable":
      "QR-codes scannen met de camera is nog niet beschikbaar op Windows. Log in met je wachtwoord of herstelsleutel, of scan deze code met je telefoon.",
  "qr_login_intro_title":
      "Open Element of Parallax op een ander apparaat om de QR-code te krijgen",
  "qr_login_intro_subtitle":
      "Alleen beschikbaar als je accountprovider dit ondersteunt.",
  "qr_login_intro_step_1":
      "Open Element op een computer of Parallax op een andere telefoon",
  "qr_login_intro_step_2":
      "Klik op je avatar (open in Parallax de Instellingen)",
  "qr_login_intro_step_3": "Selecteer “Nieuw apparaat koppelen”",
  "qr_login_intro_step_4": "Scan de QR-code met dit apparaat",
  "qr_login_ready_to_scan": "Klaar om te scannen",
  "qr_login_camera_permission_title":
      "Geef toegang tot de camera om de QR-code te scannen",
  "qr_login_camera_permission_subtitle":
      "Om door te gaan moet je Parallax toestemming geven om de camera van je apparaat te gebruiken.",
  "qr_login_check_code_title":
      "Voer het nummer hieronder in op je andere apparaat",
  "qr_login_check_code_subtitle":
      "Je wordt gevraagd de twee cijfers in te voeren die op dit apparaat staan.",
  "qr_login_verification_code_title": "Je verificatiecode",
  "qr_login_verification_code_subtitle":
      "Je accountprovider kan om de volgende code vragen om het inloggen te verifiëren.",
  "qr_login_scan_title": "Scan de QR-code",
  "qr_login_establishing_connection": "Veilige verbinding maken",
  "qr_login_wrong_qr_code_title": "Verkeerde QR-code",
  "qr_login_wrong_qr_code_subtitle":
      "Gebruik de QR-code die op het andere apparaat staat.",
  "qr_login_what_now": "Wat nu?",
  "qr_login_insecure_step_1":
      "Probeer opnieuw in te loggen met een QR-code, voor het geval het een netwerkprobleem was",
  "qr_login_insecure_step_2":
      "Blijft het probleem bestaan, probeer dan een ander wifi-netwerk of gebruik mobiele data in plaats van wifi",
  "qr_login_insecure_step_3": "Als dat niet werkt, log dan handmatig in",
  "qr_login_waiting_other_device": "Wachten op je andere apparaat",
  "backend_error_init_storage":
      "Kan de lokale Matrix-opslag of versleuteling niet initialiseren.",
  "backend_error_outbox_open_failed":
      "Kan de versleutelde postbus UIT niet openen. Er zijn geen opgeslagen berichten vervangen.",
  "backend_error_reauthenticate":
      "Log opnieuw in om de bestaande Matrix-sessie weer te verbinden.",
  "backend_failure_account_reconnecting": "het account werd opnieuw verbonden",
  "backend_failure_cannot_edit": "dat bericht kan niet meer worden bewerkt",
  "backend_failure_devices_unapproved":
      "nieuwe apparaten zijn niet goedgekeurd",
  "backend_failure_encryption_recipients":
      "kon niet bevestigen wie het kan lezen (versleuteling)",
  "backend_failure_no_connection": "geen verbinding met de server",
  "backend_failure_not_acknowledged": "de server heeft het niet bevestigd",
  "backend_failure_not_in_room": "je bent niet meer in deze kamer",
  "backend_failure_rate_limited": "de server vroeg om het rustiger aan te doen",
  "backend_failure_reconnecting":
      "nog bezig met opnieuw verbinden met je account",
  "backend_failure_reply_unavailable":
      "het bericht waarop je hebt geantwoord is niet beschikbaar",
  "backend_failure_server_refused": "de server heeft het geweigerd",
  "backend_failure_sign_in_again": "je moet opnieuw inloggen",
  "backend_failure_still_sending": "er werd nog een ander bericht verzonden",
  "backend_failure_timeout": "de server deed er te lang over",
  "backend_failure_too_large": "te groot voor de server",
  "backend_failure_undo_save_failed":
      "ongedaan maken kon niet worden opgeslagen",
  "backend_failure_unknown": "onbekende fout",
  "backend_preview_chat_theme_changed": "Chatthema gewijzigd",
  "backend_preview_deleted_message": "Bericht verwijderd",
  "backend_preview_encrypted_message": "Versleuteld bericht",
  "backend_preview_file": "Bestand",
  "backend_preview_photo": "Foto",
  "backend_preview_sender_you": "Jij",
  "backend_preview_sent_file": "{sender} heeft een bestand gestuurd",
  "backend_preview_sent_photo": "{sender} heeft een foto gestuurd",
  "backend_preview_sent_video": "{sender} heeft een video gestuurd",
  "backend_preview_video": "Video",
  "backend_push_action_mark_as_read": "Markeren als gelezen",
  "backend_push_active_firebase":
      "Apparaat geregistreerd. De bezorging van pushmeldingen is niet gecontroleerd.",
  "backend_push_active_in_app_android_foreground":
      "Meldingen staan aan, maar Android stond de achtergrondverbinding niet toe. Ze komen daarom alleen binnen terwijl Parallax actief is.",
  "backend_push_active_in_app_apple_foreground":
      "Meldingen staan aan. Ze komen binnen terwijl Parallax actief is; iPhone, iPad en Mac staan de permanente achtergrondverbinding die Android gebruikt niet toe.",
  "backend_push_active_in_app_background":
      "Meldingen staan aan. Parallax blijft op de achtergrond verbonden met je homeserver.",
  "backend_push_active_unified_push":
      "Meldingen staan aan via UnifiedPush met {host}.",
  "backend_push_channel_description": "Algemene berichtmeldingen van Parallax",
  "backend_push_cleanup_failed":
      "Push is lokaal uitgeschakeld, maar het opschonen is mislukt. Probeer het opnieuw voordat je uitlogt; verwijder zo nodig de pusher van dit apparaat in de instellingen van je homeserver.",
  "backend_push_error_firebase_start":
      "Push kon niet worden gestart. Controleer je Firebase Android-app, de koppeling tussen gateway en project, de toestemming en de verbinding met je homeserver. Er is geen bezorging bevestigd.",
  "backend_push_error_in_app_start":
      "Meldingen konden niet worden gestart. Sta meldingen voor Parallax toe in {settings} en probeer het opnieuw.",
  "backend_push_error_no_gateway":
      "Geen bruikbare Matrix-pushgateway gevonden voor dit eindpunt.",
  "backend_push_error_setup_unconfirmed":
      "{message} Er is geen bezorging bevestigd.",
  "backend_push_error_stopped":
      "Push is gestopt na een registratie- of meldingsfout. Probeer het opschonen opnieuw, controleer je configuratie en schakel push weer in.",
  "backend_push_error_unified_push_start":
      "UnifiedPush kon niet worden gestart. Controleer je distributeur-app (bijvoorbeeld ntfy), de bijbehorende Matrix-gateway, de meldingstoestemming en de verbinding met je homeserver. Er is geen bezorging bevestigd.",
  "backend_push_issue_app_id":
      "Stel een Matrix-pusher-app-ID in omgekeerde DNS-notatie in die bij je gateway past (maximaal 64 tekens).",
  "backend_push_issue_choose_distributor":
      "Kies een geïnstalleerde UnifiedPush-distributeur.",
  "backend_push_issue_firebase_app_id":
      "De Firebase Android-app-ID moet bij de opgegeven messaging sender ID horen. Gebruik hetzelfde Firebase-project als je gateway.",
  "backend_push_issue_firebase_options":
      "Geef je eigen FirebaseOptions op: API-sleutel, Android-app-ID, messaging sender ID en project-ID.",
  "backend_push_issue_gateway_path":
      "De gateway-URL moet eindigen op /_matrix/push/v1/notify.",
  "backend_push_issue_gateway_url":
      "Stel de HTTPS-URL van je eigen Matrix-pushgateway in (zonder inloggegevens, query of fragment).",
  "backend_push_notification_body": "Open Parallax om je berichten te lezen.",
  "backend_push_notification_title": "Nieuw bericht",
  "backend_push_provider_built_in": "Ingebouwd",
  "backend_push_status_blocked_android":
      "Meldingen zijn geblokkeerd. Sta ze toe in de Android-app-instellingen en schakel push weer in.",
  "backend_push_status_blocked_in_app":
      "Meldingen zijn geblokkeerd. Sta ze voor Parallax toe in {settings} en schakel ze weer in.",
  "backend_push_status_configured_off":
      "Geconfigureerd, maar uitgeschakeld. Bekijk de toestemming om push in te schakelen.",
  "backend_push_status_disabled":
      "Push staat uit. Nieuwe registraties of navigatie zijn niet toegestaan.",
  "backend_push_status_off":
      "Push staat uit. Gebruik alleen je eigen gateway en Firebase-project.",
  "backend_push_status_registering_device":
      "Meldingstoestemming vragen en je apparaat registreren…",
  "backend_push_status_registering_unified_push":
      "Meldingstoestemming vragen en registreren bij je UnifiedPush-distributeur…",
  "backend_push_status_signed_out":
      "Log in bij een Matrix-account voordat je push inschakelt.",
  "backend_push_status_turning_on": "Meldingen inschakelen…",
  "backend_push_status_updating": "Je pushregistratie bijwerken…",
  "backend_room_address_in_use":
      "Dat kameradres is al bezet. Kies een ander adres.",
  "backend_room_creation_encryption_unavailable":
      "Versleuteling is niet beschikbaar. Stel versleuteling in of schakel Versleutelde kamer expliciet uit en probeer het opnieuw.",
  "backend_room_creation_invalid_name":
      "De kamernaam moet 1 tot 255 tekens lang zijn. Probeer het opnieuw.",
  "backend_room_creation_rejected":
      "De server heeft dit kamerverzoek geweigerd. Controleer je instellingen of machtigingen en probeer het opnieuw.",
  "backend_room_creation_sign_in_first":
      "Log in en maak verbinding voordat je een kamer maakt en probeer het opnieuw.",
  "backend_room_details_unavailable": "Kamerdetails niet beschikbaar",
  "backend_system_settings_android": "Android-instellingen",
  "backend_system_settings_browser": "je browserinstellingen",
  "backend_system_settings_ios": "de app Instellingen",
  "backend_system_settings_macos": "Systeeminstellingen",
  "backend_system_settings_windows": "Windows-instellingen",
  "backend_unable_to_decrypt": "🔒 Kan dit bericht niet ontsleutelen",
  "backend_verification_step_failed":
      "Kan deze stap niet voltooien. Probeer het opnieuw of annuleer.",
  "room_media_could_not_load_room_details":
      "Kan kamerdetails niet laden. Controleer je verbinding en probeer het opnieuw.",
  "room_media_invitations_sent":
      "{count, plural, one{Uitnodiging verzonden.} other{{count} uitnodigingen verzonden.}}",
  "room_media_could_not_open_sharing": "Kan delen niet openen.",
  "room_media_could_not_update_favourites":
      "Kan favorieten niet bijwerken. Probeer het opnieuw.",
  "room_media_failed_unmuting_room":
      "Kan het dempen van deze kamer niet opheffen. Probeer het opnieuw.",
  "room_media_failed_muting_room":
      "Kan deze kamer niet dempen. Probeer het opnieuw.",
  "room_media_space_settings": "Space-instellingen",
  "room_media_room_info": "Kamerinfo",
  "room_media_back_to_room": "Terug naar kamer",
  "room_media_edit_details": "Details bewerken",
  "room_media_refresh_room_details": "Kamerdetails vernieuwen",
  "room_media_room_details_unavailable": "Kamerdetails niet beschikbaar",
  "room_media_people_count":
      "{count, plural, one{{count} persoon} other{{count} personen}}",
  "room_media_badge_space": "Space",
  "room_media_encrypted": "Versleuteld",
  "room_media_not_encrypted": "Niet versleuteld",
  "room_media_public_space": "Openbare space",
  "room_media_public_room": "Openbare kamer",
  "room_media_unfavourite": "Uit favorieten",
  "room_media_favourite": "Favoriet",
  "room_media_unmute": "Dempen opheffen",
  "room_media_mute": "Dempen",
  "room_media_call": "Bellen",
  "room_media_invite": "Uitnodigen",
  "room_media_topic": "Onderwerp",
  "room_media_add_topic": "Onderwerp toevoegen",
  "room_media_people": "Personen",
  "room_media_requests_to_join": "Deelnameverzoeken",
  "room_media_roles_permissions": "Rollen en machtigingen",
  "room_media_notifications_default": "Standaard · {mode}",
  "room_media_notifications_custom": "Aangepast · {mode}",
  "room_media_security_privacy": "Beveiliging en privacy",
  "room_media_message_encryption_enabled": "Berichtversleuteling ingeschakeld",
  "room_media_message_encryption_subtitle":
      "Berichten zijn beveiligd met sloten. Alleen jij en de ontvangers hebben de unieke sleutels om ze te openen.",
  "room_media_report_room": "Kamer melden",
  "room_media_leave_space": "Space verlaten",
  "room_media_leave_conversation": "Gesprek verlaten",
  "room_media_leave_room": "Kamer verlaten",
  "room_media_account_changed": "Account gewijzigd",
  "room_media_joining_room": "Deelnemen aan kamer…",
  "room_media_join_not_confirmed": "Deelname niet bevestigd",
  "room_media_join_account_changed_body":
      "Sluit dit venster en open de kamer opnieuw met je huidige account.",
  "room_media_join_waiting_body":
      "Maximaal 30 seconden wachten op bezorging en kamersynchronisatie. Je kunt stoppen met wachten.",
  "room_media_join_unconfirmed_body":
      "Het verzoek heeft je server mogelijk al bereikt. Controleer opnieuw om de bestaande deelname te herstellen. Als de server weigert, heb je mogelijk een uitnodiging nodig.",
  "room_media_stop_waiting": "Stoppen met wachten",
  "room_media_chat_picture_subtitle":
      "Chatafbeelding · alleen zichtbaar op deze telefoon",
  "room_media_change_picture": "Afbeelding wijzigen",
  "room_media_choose_picture": "Afbeelding kiezen",
  "room_media_remove_picture": "Afbeelding verwijderen",
  "room_media_app_logo_ellipsis": "App-logo…",
  "room_media_app_logo_menu_subtitle":
      "Welk app-logo wordt getoond als de chat geen afbeelding heeft",
  "room_media_invalid_picture_file":
      "Dat bestand is geen afbeelding die de app kan lezen.",
  "room_media_could_not_update_picture":
      "Kan de afbeelding van deze chat niet bijwerken.",
  "room_media_logo_automatic": "Automatisch",
  "room_media_logo_none": "Geen logo — toon de letter",
  "room_media_app_logo": "App-logo",
  "room_media_app_logo_picker_subtitle":
      "Wordt gebruikt als deze chat geen afbeelding heeft en App-logo’s aanstaat via Instellingen → Weergave.",
  "room_media_logo_nothing_detected": "Niets herkend voor deze chat",
  "room_media_logo_detected": "Herkend: {network}",
  "room_media_sync_issue_network":
      "Kan je homeserver niet bereiken. Controleer je verbinding en probeer het opnieuw.",
  "room_media_sync_issue_homeserver":
      "Je homeserver heeft de kamersynchronisatie geweigerd. Probeer het opnieuw.",
  "room_media_sync_issue_processing":
      "Kamerupdates konden niet worden verwerkt. Probeer het opnieuw.",
  "room_media_sync_large_accounts":
      "Bij grote accounts kan het laden iets langer duren.",
  "room_media_sync_failed": "Kan je kamers niet synchroniseren",
  "room_media_syncing_rooms": "Je kamers synchroniseren…",
  "room_media_retry_sync": "Opnieuw synchroniseren",
  "room_media_pause": "Pauzeren",
  "room_media_play": "Afspelen",
  "room_media_session_ended": "Deze mediasessie is beëindigd.",
  "room_media_could_not_open": "Kan media niet openen.",
  "room_media_open_failed_detail":
      "Het bestand is mogelijk niet beschikbaar, te groot of wordt niet ondersteund op dit apparaat.",
  "room_media_attachment_fallback": "Bijlage",
  "room_media_image_semantic_label": "Afbeelding: {name}. Knijp om te zoomen.",
  "room_media_close_media": "Media sluiten",
  "room_media_reaction_to_photo_suffix": " op foto {number}",
  "room_media_could_not_load_receipts": "Kan leesbevestigingen niet laden.",
  "room_media_read_receipts": "Leesbevestigingen",
  "room_media_read_receipts_description":
      "Laatst gedeelde leesbevestigingen voor dit bericht. Ontbrekende bevestigingen betekenen niet dat een bericht ongelezen is.",
  "room_media_receipts_account_changed":
      "Account gewijzigd. Open de leesbevestigingen opnieuw.",
  "room_media_receipts_unavailable":
      "Leesbevestigingen zijn niet beschikbaar voor dit account.",
  "room_media_no_read_receipts":
      "Geen gedeelde leesbevestigingen voor dit bericht.",
  "room_media_file_too_large": "Kies een bestand dat kleiner is dan 100 MB.",
  "room_media_send_file_title": "Bestand verzenden?",
  "room_media_send_file_action": "Bestand verzenden",
  "room_media_file_upload_failed":
      "Uploaden van bestand mislukt. Het is mogelijk toch verzonden.",
  "room_media_file_saved": "Bestand opgeslagen.",
  "room_media_could_not_save_attachment": "Kan deze bijlage niet opslaan.",
  "room_media_max_photos": "Selecteer maximaal 10 foto’s.",
  "room_media_photo_count":
      "{count, plural, one{{count} foto} other{{count} foto’s}}",
  "room_media_photos_order_hint":
      "Foto’s worden op volgorde verzonden. Tik op het bewerkpictogram om een foto bij te snijden, te draaien of te markeren. Als een upload mislukt, kunnen eerdere foto’s in de kamer blijven staan.",
  "room_media_edit_photo_number": "Foto {number} bewerken",
  "room_media_send_photos": "Foto’s verzenden",
  "room_media_photo_upload_failed":
      "Uploaden van foto’s mislukt. Sommige foto’s zijn mogelijk verzonden.",
  "room_media_attachments_max_size":
      "Bijlagen mogen maximaal 100 MB groot zijn.",
  "room_media_attachment_empty": "De gekozen bijlage is leeg.",
  "room_media_no_recording_produced":
      "De microfoon heeft geen opname opgeleverd.",
  "room_media_voice_preview_size":
      "Spraakvoorbeelden moeten tussen 1 byte en 100 MB groot zijn.",
  "room_media_tap_to_open_image": "Tik om de afbeelding te openen",
  "room_media_image_unavailable": "Afbeelding niet beschikbaar",
  "room_media_loading_image": "Afbeelding laden…",
};
