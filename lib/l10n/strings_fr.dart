// French UI strings for Parallax.
const stringsFr = <String, String>{
  "account": "Compte",
  "notifications": "Notifications",
  "appearance": "Apparence",
  "chats": "Discussions",
  "media": "Médias",
  "privacy": "Confidentialité",
  "security": "Sécurité",
  "advanced": "Avancé",
  "about": "À propos et aide",
  "signOut": "Se déconnecter",
  "language": "Langue",
  "systemDefault": "Par défaut du système",
  "search": "Rechercher",
  "newChat": "Nouvelle discussion",
  "settings": "Paramètres",
  "rooms": "Salons",
  "common_cancel": "Annuler",
  "common_back": "Retour",
  "common_retry": "Réessayer",
  "common_save": "Enregistrer",
  "common_saving": "Enregistrement…",
  "common_close": "Fermer",
  "common_try_again": "Réessayer",
  "common_delete": "Supprimer",
  "common_accept": "Accepter",
  "common_decline": "Décliner",
  "common_reject": "Refuser",
  "common_done": "Terminé",
  "common_refresh": "Actualiser",
  "common_share": "Partager",
  "common_clear": "Effacer",
  "common_copy": "Copier",
  "common_remove": "Retirer",
  "common_add": "Ajouter",
  "common_create": "Créer",
  "common_continue": "Continuer",
  "common_ok": "OK",
  "common_got_it": "Compris",
  "common_open": "Ouvrir",
  "common_leave": "Quitter",
  "common_join": "Rejoindre",
  "common_send": "Envoyer",
  "common_reply": "Répondre",
  "common_forward": "Transférer",
  "common_reset": "Réinitialiser",
  "common_apply": "Appliquer",
  "common_skip": "Ignorer",
  "common_no": "Non",
  "common_off": "Désactivé",
  "common_loading": "Chargement…",
  "common_load_more": "Charger plus",
  "common_check_again": "Vérifier à nouveau",
  "common_password": "Mot de passe",
  "common_message": "Message",
  "common_messages": "Messages",
  "common_message_removed": "Message supprimé",
  "common_emoji": "Emoji",
  "common_could_not_save_setting": "Impossible d’enregistrer ce paramètre.",
  "common_something_went_wrong": "Une erreur s’est produite.",
  "common_dismiss": "Ignorer",
  "core_push_unavailable":
      "Les notifications push sont indisponibles : le stockage local des notifications n’a pas pu être effacé. Elles restent désactivées. Réessayez pour accéder aux paramètres de notification.",
  "core_startup_storage_error":
      "Impossible d’initialiser le stockage local ou le chiffrement Matrix. Réessayez ; si le problème persiste, vérifiez le stockage et les autorisations de l’appareil.",
  "core_push_cleanup_failed":
      "Échec du nettoyage des notifications push. Réessayez avant de les activer ou de vous déconnecter ; vous devrez peut-être supprimer le pusher de cet appareil sur votre serveur d’accueil.",
  "core_push_room_unavailable":
      "Vous n’avez pas rejoint le salon de cette notification ou il est indisponible.",
  "core_push_room_open_failed":
      "Impossible d’ouvrir le salon de la notification. Réessayez.",
  "core_push_room_resolve_failed":
      "Impossible de trouver le salon de la notification. Actualisez et réessayez.",
  "core_retry_notifications": "Réessayer les notifications",
  "core_could_not_start": "Impossible de démarrer Parallax",
  "login_error_invalid_provider":
      "Saisissez un identifiant Matrix, un nom de serveur ou une URL HTTPS.",
  "login_error_discover_failed":
      "Impossible de trouver les options de connexion. Vérifiez le fournisseur et votre connexion.",
  "login_error_browser_failed":
      "La connexion dans le navigateur n’a pas abouti. Vous pouvez réessayer.",
  "login_error_provider_mismatch":
      "Cet identifiant Matrix appartient à {domain}. Choisissez Autre et saisissez ce fournisseur pour vous y connecter.",
  "login_error_sign_in_failed":
      "Connexion impossible. Vérifiez votre serveur, vos identifiants et votre connexion.",
  "login_eyebrow": "La messagerie Matrix, en profondeur",
  "login_headline_wide": "Tous les angles de\nla conversation.",
  "login_headline": "Tous les angles\nde la\nconversation.",
  "login_tagline":
      "Parallax garde vos conversations à portée de main : chiffrées, rapides et chaleureuses.",
  "login_panel_heading": "CONNEXION À MATRIX",
  "login_account_provider": "Fournisseur de compte",
  "login_matrix_org_description":
      "Matrix.org est un grand serveur gratuit du réseau public Matrix, dédié à une communication sécurisée et décentralisée, géré par la Fondation Matrix.org.",
  "login_provider_other": "Autre",
  "login_provider_other_description":
      "Utilisez un autre fournisseur de compte, comme votre propre serveur privé ou un compte professionnel.",
  "login_about_to_sign_in": "Vous allez vous connecter à {host}",
  "login_homeserver_label": "Serveur d’accueil",
  "login_homeserver_or_id_label":
      "URL du serveur d’accueil ou identifiant Matrix",
  "login_homeserver_url_label": "URL du serveur d’accueil",
  "login_homeserver_helper":
      "Si votre compte est fourni par votre entreprise ou une communauté, saisissez son adresse (exemple : nomentreprise.com).",
  "login_validate_provider":
      "Saisissez un identifiant Matrix ou un serveur d’accueil HTTPS",
  "login_validate_https_url": "Saisissez l’URL HTTPS d’un serveur d’accueil",
  "login_find_options": "Trouver les options de connexion",
  "login_continue_sso": "Continuer avec le SSO",
  "login_continue_oidc": "Continuer avec OpenID Connect",
  "login_no_supported_methods":
      "Le serveur ne propose aucune méthode de connexion prise en charge.",
  "login_username_label": "Identifiant Matrix ou nom d’utilisateur",
  "login_validate_username": "Saisissez votre nom d’utilisateur",
  "login_hide_password": "Masquer le mot de passe",
  "login_show_password": "Afficher le mot de passe",
  "login_validate_password": "Saisissez votre mot de passe",
  "login_connecting": "Connexion…",
  "login_submit": "Entrer dans Matrix",
  "login_qr_code": "Se connecter avec un code QR",
  "login_footer_features":
      "Choisissez l’une des méthodes de connexion proposées par votre fournisseur. La connexion dans le navigateur vous ramène à cette application.",
  "login_footer_basic":
      "Votre compte doit déjà exister sur le serveur d’accueil.",
  "settings_connected_to_matrix": "CONNECTÉ À MATRIX",
  "settings_matrix_account": "Compte Matrix",
  "settings_security_restore_required": "Récupération requise sur cet appareil",
  "settings_security_setup_account": "Configurez le chiffrement pour ce compte",
  "settings_security_finish_identity":
      "Terminez la configuration de votre identité",
  "settings_security_needs_attention":
      "Le chiffrement requiert votre attention",
  "settings_security_subtitle": "Clés, récupération, vérification",
  "settings_eyebrow": "À votre image",
  "settings_account_subtitle": "Profil, appareils, suppression",
  "settings_notifications_subtitle": "Discussions, mentions et appels",
  "settings_appearance_theme_summary": "Thème : {theme}",
  "settings_chats_subtitle": "Annulation d’envoi, réactions, emojis",
  "settings_media_subtitle": "Miniatures et qualité d’envoi",
  "settings_privacy_subtitle":
      "Verrouillage de l’écran, confirmations de lecture",
  "settings_advanced_subtitle": "Appels, liens et configuration du serveur",
  "settings_about_subtitle": "Version, licences, commentaires",
  "settings_version_footer":
      "Parallax {version} · Tous les angles de la conversation.",
  "settings_account_manage": "Gérer le compte",
  "settings_account_profile_password": "Profil et mot de passe",
  "settings_account_profile_password_sub":
      "Nom d’affichage, avatar et mot de passe",
  "settings_account_eyebrow": "Qui vous êtes",
  "settings_account_profile_group": "Profil",
  "settings_account_devices_group": "Appareils",
  "settings_account_devices_sub": "Cette session et les autres",
  "settings_account_danger_zone": "Zone de danger",
  "settings_account_danger_footer":
      "La suppression de votre compte est irréversible. Pour changer de compte, déconnectez-vous plutôt depuis l’écran principal des paramètres.",
  "settings_account_delete": "Supprimer le compte",
  "settings_account_delete_sub":
      "Désactiver définitivement votre compte sur ce serveur d’accueil",
  "settings_chats_eyebrow": "Dites-le à votre façon",
  "settings_chats_touch_group": "Gestes tactiles",
  "settings_media_eyebrow": "Photos, vidéos et fichiers",
  "settings_media_in_chats_group": "Dans les discussions",
  "settings_privacy_eyebrow": "Cela ne regarde que vous",
  "settings_privacy_this_device_group": "Cet appareil",
  "settings_privacy_screen_lock": "Verrouillage de l’écran",
  "settings_privacy_pin_biometric": "Déverrouillage par PIN et biométrie",
  "settings_privacy_pin": "PIN",
  "settings_privacy_activity_group": "Activité",
  "settings_privacy_invites_blocking_group": "Invitations et blocage",
  "settings_privacy_blocked_users": "Utilisateurs bloqués",
  "settings_privacy_blocked_users_sub":
      "Personnes dont vous ne voyez pas les messages",
  "settings_advanced_eyebrow": "Sous le capot",
  "settings_advanced_required_group":
      "Requis pour les fonctionnalités avancées",
  "settings_advanced_required_footer":
      "Ajouts facultatifs pour votre propre serveur d’accueil. Les discussions normales ne nécessitent pas de serveur personnalisé.",
  "settings_advanced_server_setup":
      "Configuration du serveur et des passerelles",
  "settings_advanced_server_setup_sub":
      "Miniatures vidéo, compatibilité et instructions de configuration",
  "appearance_could_not_save_pref":
      "Impossible d’enregistrer cette préférence. Réessayez.",
  "appearance_double_tap_reaction": "Réaction par double appui",
  "appearance_more_emoji": "Plus d’emojis…",
  "appearance_single_emoji_required": "Choisissez un seul emoji standard.",
  "appearance_font": "Police",
  "appearance_text_size": "Taille du texte",
  "appearance_percent_semantic": "{percent} pour cent",
  "appearance_compact_layout": "Affichage compact",
  "appearance_compact_layout_sub":
      "Réduit l’espacement dans les conversations.",
  "appearance_sync_all_devices": "Mêmes paramètres sur tous les appareils",
  "appearance_sync_all_devices_sub":
      "Utilise votre compte Matrix. Le thème, la police, les couleurs et arrière-plans des discussions, ainsi que vos paramètres de discussions, de médias, de confidentialité et de notifications vous suivent sur tous vos appareils. La taille du texte, le verrouillage de l’application et le mode de réception des notifications restent propres à chaque appareil. L’activation de cette option reprend les paramètres de vos autres appareils.",
  "appearance_show_chat_themes": "Afficher les thèmes de discussion",
  "appearance_show_chat_themes_sub":
      "Couleurs de bulles et arrière-plans que d’autres utilisateurs de Parallax définissent pour tous les participants d’une discussion. Votre propre choix pour une discussion est toujours prioritaire.",
  "appearance_chat_row_style": "Style des lignes de discussion",
  "appearance_chat_row_style_sub":
      "Des cartes, une liste simple ou des lignes compactes pour afficher plus de discussions.",
  "appearance_row_style_cards": "Cartes",
  "appearance_row_style_list": "Liste",
  "appearance_row_style_compact": "Compact",
  "appearance_message_preview": "Aperçu du message",
  "appearance_message_preview_sub":
      "Quantité du dernier message affichée pour chaque discussion : rien, une ligne ou deux.",
  "appearance_preview_none": "Aucun",
  "appearance_preview_small": "Court",
  "appearance_preview_long": "Long",
  "appearance_show_all_home_options": "Afficher toutes les options d’accueil",
  "appearance_show_all_home_options_sub":
      "Garde les filtres, les espaces et les dossiers au-dessus de vos discussions. Si cette option est désactivée, ils se trouvent dans le menu d’options en haut.",
  "appearance_app_logos": "Logos d’applications au lieu de lettres",
  "appearance_app_logos_sub":
      "Les discussions sans image affichent l’application dont elles proviennent : WhatsApp, Messenger, Google Messages, Discord, LinkedIn, Xbox ou Matrix. Appuyez longuement sur une discussion pour définir votre propre image.",
  "appearance_double_tap_reaction_sub":
      "Appuyez deux fois sur un message pour réagir.",
  "appearance_haptic_feedback": "Retour haptique",
  "appearance_haptic_feedback_sub":
      "Vibre lorsque vous appuyez longuement sur un message, envoyez, réagissez ou choisissez un filtre. Suit également le réglage de retour tactile de votre téléphone.",
  "appearance_show_media_timeline": "Afficher les médias dans le fil",
  "appearance_show_media_timeline_sub":
      "Vous pouvez toujours appuyer sur un média masqué pour l’afficher. Le chargement des médias consomme des données.",
  "appearance_media_always_show": "Toujours afficher",
  "appearance_media_private_rooms": "Afficher dans les salons privés",
  "appearance_media_always_hide": "Toujours masquer",
  "appearance_send_read_receipts": "Envoyer des confirmations de lecture",
  "appearance_send_read_receipts_sub":
      "Indique aux autres que vous avez lu leurs messages. Si cette option est désactivée, les confirmations ne sont visibles que par votre compte.",
  "appearance_send_typing": "Envoyer des indicateurs de saisie",
  "appearance_send_typing_sub":
      "Permet aux autres de voir quand vous écrivez. Jamais envoyé dans les salons chiffrés.",
  "appearance_hide_invite_avatars":
      "Masquer les avatars dans les invitations aux salons",
  "appearance_hide_invite_avatars_sub":
      "Ne pas charger les images des personnes et salons qui vous invitent tant que vous n’avez pas accepté.",
  "appearance_theme_group": "Thème",
  "appearance_match_system": "Suivre le système",
  "appearance_match_system_caption":
      "Parallax ou Parallax Day, selon votre appareil",
  "appearance_eyebrow": "Choisissez votre fréquence",
  "appearance_themes_group": "Thèmes",
  "appearance_reading_group": "Lecture",
  "appearance_home_screen_group": "Écran d’accueil",
  "theme_parallax_day_label": "Parallax Day",
  "theme_ultraviolet_label": "Ultraviolet",
  "theme_ember_label": "Crépuscule",
  "theme_daylight_label": "Aube",
  "theme_parallax_caption": "Encre de braise · vermillon · ambre",
  "theme_parallax_day_caption": "Papier chaud · vermillon · rouille",
  "theme_ultraviolet_caption": "Violet électrique · menthe",
  "theme_ember_caption": "Encre de minuit · corail chaud",
  "theme_daylight_caption": "Ivoire doux · cobalt",
  "security_restore_identity_title": "Restaurer l’identité de chiffrement",
  "security_restore_identity_desc":
      "Saisissez votre clé ou phrase de récupération existante. Parallax ne l’enregistrera pas. Ne la partagez jamais.",
  "security_screen_protection_unavailable":
      "La protection de l’écran est indisponible.",
  "security_repair_title": "Réparer l’identité incomplète",
  "security_repair_desc":
      "Saisissez la clé ou phrase de récupération existante. Cette opération conserve la clé actuelle du stockage secret et ne la réinitialise jamais.",
  "security_identity_repaired": "Identité de chiffrement réparée.",
  "security_repair_failed":
      "Impossible de réparer l’identité. Conservez votre clé de récupération existante ; rien n’a été réinitialisé.",
  "security_verify_other_device": "Vérifier avec un autre appareil",
  "security_verify_other_device_sub": "Vos autres appareils connectés",
  "security_retry_loading_devices": "Réessayer de charger les appareils",
  "security_loading_other_devices": "Chargement de vos autres appareils…",
  "security_no_other_devices":
      "Aucun autre appareil trouvé. Connectez-vous d’abord sur un second client.",
  "security_device_verified": "{id} · Vérifié",
  "security_device_not_verified": "{id} · Non vérifié",
  "security_refresh_devices": "Actualiser les appareils",
  "security_start_verification_failed":
      "Impossible de lancer la vérification de l’appareil. Réessayez.",
  "security_identity_restored":
      "Identité de chiffrement restaurée sur cet appareil.",
  "security_recovery_failed":
      "Échec de la récupération. Vérifiez votre clé ou phrase de récupération.",
  "security_restore_history_title": "Restaurer l’historique des messages ?",
  "security_restore_history_body":
      "Le téléchargement des clés de chiffrement sauvegardées peut prendre du temps et consommer des données mobiles.",
  "security_restore_action": "Restaurer",
  "security_keys_restored": "Clés de messages sauvegardées restaurées.",
  "security_keys_restore_failed":
      "Impossible de restaurer les clés sauvegardées.",
  "security_eyebrow": "Gardez-le pour vous",
  "security_encryption_group": "Chiffrement",
  "security_status_unavailable": "État indisponible",
  "security_checking_identity": "Vérification de l’identité de chiffrement…",
  "security_status_connected": "Identité connectée sur cet appareil",
  "security_status_create": "Configurez le chiffrement pour ce nouveau compte",
  "security_status_repair":
      "Terminez la configuration de votre identité existante",
  "security_status_other_devices": "D’autres appareils sont connectés",
  "security_status_blocked":
      "L’identité existante doit être récupérée avec précaution",
  "security_key_backup_cross_signing":
      "Sauvegarde des clés : {backup} · Signature croisée : {crossSigning}",
  "security_state_on": "activée",
  "security_state_off": "désactivée",
  "security_detail_create":
      "Créez le stockage secret, la signature croisée et la sauvegarde des clés. Vous devez d’abord enregistrer une phrase de récupération.",
  "security_detail_repair":
      "Utilisez votre clé ou phrase de récupération existante pour terminer la configuration sans changer les clés.",
  "security_detail_other_devices":
      "La configuration d’une nouvelle identité n’est possible que si cet appareil est le seul connecté. Déconnectez les autres appareils, puis actualisez.",
  "security_detail_blocked":
      "Les clés ou la sauvegarde existantes ne peuvent pas être réparées ici en toute sécurité. Conservez votre phrase de récupération ; cette application ne les changera pas automatiquement.",
  "security_detail_incomplete": "L’identité de chiffrement est incomplète.",
  "security_setup_button": "Configurer le chiffrement",
  "security_repairing": "Réparation…",
  "security_repair_button": "Réparer avec la clé existante",
  "security_restoring": "Restauration…",
  "security_enter_recovery_key": "Saisir la clé de récupération",
  "security_restore_history_button": "Restaurer l’historique sauvegardé",
  "security_recovery_key_or_passphrase": "Clé ou phrase de récupération",
  "push_cleanup_failed":
      "Échec du nettoyage des notifications push. Réessayez avant de vous déconnecter.",
  "push_sign_in_first": "Connectez-vous avant d’activer les notifications.",
  "push_save_config_first":
      "Enregistrez la configuration complète de votre passerelle HTTPS et de Firebase, puis connectez-vous avant d’activer les notifications push.",
  "push_consent_title":
      "Activer les notifications push avec vos propres services ?",
  "push_consent_body":
      "Votre serveur d’accueil Matrix enverra des identifiants d’événements et de salons ainsi qu’un jeton push de l’appareil à la passerelle que vous avez configurée. Cette passerelle utilise votre projet Firebase correspondant et Google FCM pour distribuer les notifications.\n\nAucun contenu de message ne transite par ces services : Parallax récupère et déchiffre sur cet appareil chaque message notifié pour afficher l’expéditeur, le texte et les aperçus de médias (vous pouvez masquer le contenu dans Paramètres → Notifications). Votre passerelle doit envoyer des charges utiles contenant uniquement des données et renvoyer l’identifiant d’enregistrement. N’utilisez jamais le service d’un ami sans autorisation.\n\nNe continuez que si cette passerelle et ce projet Firebase vous appartiennent ou si vous êtes autorisé à les utiliser. Android demandera également l’autorisation d’afficher des notifications. La distribution en conditions réelles n’est pas vérifiée.",
  "push_keep_off": "Laisser désactivé",
  "push_agree_enable": "J’accepte : activer",
  "push_firebase_heading": "Configuration de votre passerelle et de Firebase",
  "push_firebase_desc":
      "Aucun identifiant de service n’est fourni. Utilisez une passerelle que vous contrôlez ou que vous êtes autorisé à utiliser, configurée pour le même projet Firebase. Les identifiants client ci-dessous ne sont pas des clés de compte de service de la passerelle. La configuration seule n’active jamais les notifications push.",
  "push_gateway_url_label": "URL HTTPS de la passerelle Matrix",
  "push_matrix_app_id_label": "ID d’application du pusher Matrix",
  "push_firebase_project_id_label": "ID du projet Firebase",
  "push_firebase_sender_id_label": "ID d’expéditeur de messagerie Firebase",
  "push_firebase_android_app_id_label": "ID de l’application Android Firebase",
  "push_firebase_api_key_label": "Clé API client Firebase",
  "push_save_config_keep_off":
      "Enregistrer la configuration (sans activer le push)",
  "push_looking_for_distributors": "Recherche de distributeurs UnifiedPush…",
  "push_no_distributor_found":
      "Aucun distributeur UnifiedPush trouvé. Installez-en un, comme ntfy, connectez-le à son serveur, puis actualisez.",
  "push_find_distributor": "Trouver un distributeur",
  "push_built_in_heading": "Intégré à Parallax",
  "push_built_in_desc":
      "Parallax reste connecté à votre serveur d’accueil en arrière-plan et affiche lui-même les nouveaux messages, comme Element, mais sans Google, sans passerelle push ni autre application. Les messages sont récupérés et déchiffrés sur cet appareil.",
  "push_get_ntfy_title": "Recevoir les notifications push via ntfy",
  "push_get_ntfy_sub":
      "Installez ntfy depuis Google Play et ouvrez-le une fois. Parallax l’utilisera ensuite automatiquement, sans notification permanente et en consommant moins de batterie.",
  "push_get_ntfy_button": "Obtenir ntfy",
  "push_battery_title": "Activité en arrière-plan",
  "push_battery_allowed":
      "Autorisée. Android n’interrompra pas la connexion pour économiser la batterie.",
  "push_battery_restricted":
      "Android peut mettre Parallax en pause pour économiser la batterie, ce qui peut retarder les notifications. Autorisez l’activité en arrière-plan pour les recevoir à temps.",
  "push_battery_allow_button": "Autoriser",
  "push_up_heading": "Distributeur UnifiedPush",
  "push_up_desc":
      "UnifiedPush transmet les notifications via une application distributrice de votre choix, comme ntfy, au lieu de Google. Parallax s’y enregistre automatiquement, puis vérifie si son serveur dispose d’une passerelle Matrix, comme le fait Element X.",
  "push_up_gateway_label": "URL de la passerelle Matrix (facultatif)",
  "push_up_gateway_hint":
      "Laissez vide pour utiliser la passerelle de votre distributeur",
  "push_up_save": "Enregistrer les paramètres UnifiedPush",
  "push_screen_title": "Notifications sur cet appareil",
  "push_enable_push_notifications": "Activer les notifications push",
  "push_on_by_default_sub":
      "Activées par défaut. Désactivez-les pour ne plus recevoir de notifications sur cet appareil.",
  "push_off_by_default_sub":
      "Désactivées par défaut. Nécessitent votre consentement et vos propres services configurés.",
  "push_status_on": "Les notifications sont activées",
  "push_status_off": "Les notifications sont désactivées",
  "push_status_registered_unverified": "Enregistré : distribution non vérifiée",
  "push_status_not_active": "Les notifications push ne sont pas actives",
  "push_how_arrive_heading": "Mode de réception des notifications",
  "push_non_android_windows":
      "Connexion intégrée : Parallax maintient sa propre synchronisation Matrix et affiche des notifications récupérées et déchiffrées sur cet appareil. Il continue de fonctionner dans la zone de notification lorsque vous fermez la fenêtre. La distribution par UnifiedPush et Firebase est réservée à Android.",
  "push_non_android_apple":
      "Connexion intégrée : Parallax maintient sa propre synchronisation Matrix et affiche des notifications récupérées et déchiffrées sur cet appareil. Sur iPhone, iPad et Mac, cela fonctionne tant que Parallax est en cours d’exécution ; iOS n’autorise pas la connexion permanente en arrière-plan qu’utilise Android. La distribution par UnifiedPush et Firebase est pour l’instant réservée à Android.",
  "push_provider_built_in": "Intégré",
  "push_retry_cleanup": "Réessayer le nettoyage du push",
  "push_footer_windows":
      "Parallax maintient sa connexion Matrix tant que l’application est ouverte et continue de fonctionner dans la zone de notification lorsque vous fermez la fenêtre : les notifications continuent donc d’arriver. Utilisez l’option Quitter de l’icône de la zone de notification pour l’arrêter complètement. Les notifications affichent du contenu récupéré et déchiffré sur cet appareil ; vous pouvez le masquer dans Paramètres → Notifications.",
  "push_footer_apple":
      "Les notifications affichent du contenu récupéré et déchiffré sur cet appareil ; vous pouvez le masquer dans Paramètres → Notifications. Lorsque Parallax est fermé, les nouveaux messages apparaissent à la prochaine ouverture.",
  "push_footer_in_app":
      "Android affiche une petite notification « Parallax est connecté » tant que la connexion est active ; vous pouvez la masquer dans les paramètres de notification d’Android sans interrompre la connexion. Certains fabricants de téléphones arrêtent malgré tout les applications en arrière-plan. Les notifications affichent du contenu récupéré et déchiffré sur cet appareil ; vous pouvez le masquer dans Paramètres → Notifications.",
  "push_footer_unified_push":
      "Parallax utilise automatiquement UnifiedPush lorsqu’une application distributrice comme ntfy est installée ; sinon, ou si UnifiedPush ne peut pas démarrer, il utilise sa connexion intégrée. Votre serveur d’accueil n’envoie que les identifiants de salons et d’événements via le serveur de votre distributeur et sa passerelle Matrix (ou la passerelle publique du projet UnifiedPush s’il n’en a pas) ; Parallax récupère et déchiffre chaque message sur cet appareil.",
  "push_footer_firebase":
      "Android uniquement. L’autorisation ne garantit pas la distribution. Un test réel avec votre propre projet Firebase, votre passerelle et votre compte Matrix reste nécessaire. La configuration est conservée pour cette session de l’application ; un redémarrage au premier plan ou un changement de compte nécessite une nouvelle activation. Les notifications affichent du contenu récupéré sur cet appareil, ou une alerte générique s’il ne peut pas être déchiffré à temps ; les appuis sur des notifications obsolètes sont ignorés.",
  "crypto_setup_screen_protection_unavailable":
      "La protection de l’écran est indisponible. La configuration n’a pas commencé.",
  "crypto_setup_stopped":
      "La configuration s’est arrêtée. Conservez la phrase que vous avez enregistrée. Revenez en arrière et actualisez l’état de l’identité. Ne la réparez que si cela vous est proposé ; sinon, ne réinitialisez pas les clés existantes.",
  "crypto_setup_leave_title": "Quitter la configuration incomplète ?",
  "crypto_setup_leave_body":
      "Conservez la phrase que vous avez enregistrée. Actualisez les paramètres avant de réessayer ; une identité partielle doit être réparée, pas réinitialisée.",
  "crypto_setup_stay": "Rester",
  "crypto_setup_title_setup": "Configurez votre identité",
  "crypto_setup_title_save_key": "Enregistrez votre clé de récupération",
  "crypto_setup_phrase_instructions":
      "Enregistrez cette phrase générée en dehors de Parallax avant de continuer. Elle peut aider à réparer une configuration partielle et permet de restaurer une identité complète sur un autre appareil. Certains échecs ne peuvent pas être réparés sans un autre client de confiance. Ne la partagez jamais. Restez déconnecté des autres clients Matrix pendant la configuration ; une configuration simultanée sur un autre appareil n’est pas atomique.",
  "crypto_setup_saved_phrase_check":
      "J’ai enregistré cette phrase en dehors de l’application",
  "crypto_setup_confirm_phrase_label":
      "Saisissez à nouveau la phrase pour confirmer",
  "crypto_setup_setting_up": "Configuration…",
  "crypto_setup_create_button": "Créer l’identité de chiffrement",
  "crypto_setup_creating_progress":
      "Création du stockage secret, de la signature croisée et de la sauvegarde des clés. Gardez l’application ouverte ; cela peut prendre un moment.",
  "crypto_setup_ready_message":
      "Le stockage secret, la signature croisée et la sauvegarde des clés sont connectés.",
  "crypto_setup_unconfirmed_message":
      "L’identité a été créée, mais la fin de l’opération n’a pas pu être confirmée. Conservez les deux éléments de récupération et actualisez les paramètres.",
  "crypto_setup_recovery_key_heading":
      "Clé de récupération (alternative à la phrase que vous avez enregistrée) :",
  "crypto_setup_saved_credentials_check":
      "J’ai enregistré mes éléments de récupération",
  "crypto_setup_finish_button": "Terminer la configuration",
  "security_overlay_step_failed": "Cette étape a échoué. Réessayez ou annulez.",
  "security_overlay_verify_identity": "Vérifier l’identité",
  "security_overlay_device_id": "Appareil : {id}",
  "security_overlay_stage_accept":
      "Cet appareil a reçu une demande de vérification. Acceptez-la uniquement si vous l’avez lancée sur un autre appareil ou si vous parlez à cette personne en ce moment.",
  "security_overlay_stage_waiting":
      "En attente de l’autre appareil. Gardez les deux clients ouverts. Ne confirmez pas avant de pouvoir comparer les codes sur les deux écrans.",
  "security_overlay_stage_choose":
      "Lancez la comparaison d’un code d’authentification court sur les deux appareils.",
  "security_overlay_stage_secret":
      "Déverrouillez votre clé ou phrase de récupération existante pour signer les clés vérifiées. Elle n’est pas envoyée à l’autre appareil.",
  "security_overlay_stage_done_skipped":
      "La comparaison est terminée, mais la signature a été ignorée. Certaines clés peuvent rester non vérifiées sur d’autres appareils.",
  "security_overlay_stage_done":
      "Vérification terminée. Les clés des appareils concordent.",
  "security_overlay_stage_error":
      "La vérification n’a pas abouti. Ne considérez pas cet appareil comme vérifié.",
  "security_overlay_stage_error_detail":
      "La vérification n’a pas abouti : {error} Ne considérez pas cet appareil comme vérifié.",
  "security_overlay_accept_request": "Accepter la demande",
  "security_overlay_compare_button": "Comparer des emojis ou des nombres",
  "security_overlay_match": "Ils sont identiques",
  "security_overlay_no_match": "Ils sont différents",
  "security_overlay_unlock_sign": "Déverrouiller et signer",
  "security_overlay_skip_signing": "Continuer sans signer",
  "security_overlay_cancel_verification": "Annuler la vérification",
  "security_overlay_compare_instructions":
      "Comparez-les sur les DEUX appareils, dans le même ordre. S’il y a la moindre différence, choisissez « Ils sont différents ». Ne confirmez jamais en vous fiant uniquement à une capture d’écran ou à un message.",
  "security_overlay_no_code":
      "Aucun code de comparaison disponible. Annulez et réessayez.",
  "security_overlay_show_emoji": "Afficher plutôt des emojis",
  "security_overlay_show_numbers": "Afficher plutôt des nombres",
  "security_overlay_unverified_recipients": "Destinataires non vérifiés",
  "security_overlay_room_id": "Salon : {roomId}",
  "security_overlay_unverified_body":
      "Ce salon chiffré comprend des identités que vous n’avez pas vérifiées. Le chiffrement seul ne prouve pas qui contrôle leurs clés. Pour les vérifier d’abord, choisissez Ne pas envoyer, vérifiez un participant depuis le salon, puis réessayez. En continuant, vous faites confiance aux clés affichées dès leur première utilisation ; les clés manquantes ne peuvent pas être approuvées et la question vous sera reposée.",
  "security_overlay_no_master_key":
      "Aucune clé principale de signature croisée disponible",
  "security_overlay_do_not_send": "Ne pas envoyer",
  "security_overlay_send_without_verification": "Envoyer sans vérifier",
  "directory_search_failed":
      "Impossible de rechercher les salons publics de ce serveur.",
  "directory_load_more_failed": "Impossible de charger plus de salons.",
  "directory_join_failed": "Impossible de rejoindre ce salon.",
  "directory_explore_rooms": "Explorer les salons",
  "directory_eyebrow": "Répertoire des salons publics",
  "directory_search_hint": "Rechercher des salons publiés",
  "directory_privacy_note":
      "Recherche les salons publics de votre serveur d’accueil. Les salons privés et les messages chiffrés ne sont pas indexés ici.",
  "directory_empty": "Aucun salon public trouvé.",
  "directory_members_count": "{count} membres",
  "directory_join_tooltip": "Rejoindre {name}",
  "space_browser_load_failed": "Impossible de charger cet espace. Réessayez.",
  "space_browser_load_more_failed":
      "Impossible de charger plus de salons. Réessayez.",
  "space_browser_already_open":
      "Cet espace est déjà ouvert dans le chemin actuel.",
  "space_browser_join_invite_required":
      "Impossible de rejoindre ce salon. Votre serveur exige peut-être une invitation.",
  "space_browser_space_label": "Espace",
  "space_browser_leave_title": "Quitter cet espace ?",
  "space_browser_leave_body":
      "Vous quitterez l’espace lui-même. Les salons que vous avez rejoints par son intermédiaire resteront dans votre liste de discussions jusqu’à ce que vous les quittiez aussi.",
  "space_browser_leave_space": "Quitter l’espace",
  "space_browser_leave_failed": "Impossible de quitter cet espace.",
  "space_browser_title_spaces": "Espaces",
  "space_browser_title_browse": "Parcourir l’espace",
  "space_browser_new_space": "Nouvel espace",
  "space_browser_manage_rooms": "Gérer les salons",
  "space_browser_space_settings": "Paramètres de l’espace",
  "space_browser_account_changed": "Le compte a changé. Rouvrez Espaces.",
  "space_browser_unavailable":
      "Les espaces ne sont pas disponibles pour ce compte.",
  "space_browser_empty_admin":
      "Vous n’avez encore rejoint aucun espace. Créez-en un ou rejoignez un espace depuis le répertoire des salons pour parcourir ses salons.",
  "space_browser_empty":
      "Vous n’avez encore rejoint aucun espace. Rejoignez un espace depuis le répertoire des salons pour parcourir ses salons.",
  "space_browser_empty_rooms": "Aucun salon accessible dans cet espace.",
  "space_browser_joining": "Accès en cours…",
  "user_directory_search_failed":
      "Impossible de rechercher dans l’annuaire des utilisateurs. Réessayez.",
  "user_directory_title": "Trouver des personnes",
  "user_directory_field_label": "Nom ou identifiant utilisateur Matrix",
  "user_directory_account_changed": "Le compte a changé. Rouvrez l’annuaire.",
  "user_directory_unavailable":
      "La recherche d’utilisateurs n’est pas disponible pour ce compte.",
  "user_directory_empty_prompt":
      "Recherchez dans l’annuaire des utilisateurs de votre serveur.",
  "user_directory_no_results":
      "Aucune personne trouvée. Essayez un identifiant utilisateur Matrix complet.",
  "home_app_lock_allow_biometric": "Autoriser le déverrouillage biométrique",
  "home_app_lock_biometric_confirm_reason":
      "Confirmez par biométrie pour déverrouiller Parallax",
  "home_app_lock_biometric_not_confirmed":
      "Le déverrouillage biométrique n’a pas été confirmé.",
  "home_app_lock_biometric_prompt_body":
      "Gagnez du temps en utilisant le déverrouillage biométrique à chaque ouverture de l’application.",
  "home_app_lock_biometric_unlock_reason": "Déverrouiller Parallax",
  "home_app_lock_change_pin": "Modifier le PIN",
  "home_app_lock_choose_pin": "Choisir un PIN",
  "home_app_lock_choose_pin_subtitle":
      "Verrouillez Parallax pour renforcer la sécurité de vos discussions.",
  "home_app_lock_confirm_pin": "Confirmer le PIN",
  "home_app_lock_confirm_pin_subtitle": "Saisissez à nouveau le même PIN.",
  "home_app_lock_delete_digit": "Effacer le chiffre",
  "home_app_lock_device_removing": "Cet appareil est en cours de suppression",
  "home_app_lock_digits_entered": "{entered} chiffres saisis sur {total}",
  "home_app_lock_enter_current_pin": "Saisissez votre PIN actuel",
  "home_app_lock_enter_pin": "Saisissez votre PIN pour déverrouiller Parallax",
  "home_app_lock_entry_subtitle":
      "Votre PIN protège la confidentialité de Parallax.",
  "home_app_lock_eyebrow": "Confidentialité et sécurité",
  "home_app_lock_footer":
      "{count, plural, one{Parallax se verrouille après deux minutes en arrière-plan. Après {count} PIN incorrect, vous êtes déconnecté.} other{Parallax se verrouille après deux minutes en arrière-plan. Après {count} PIN incorrects, vous êtes déconnecté.}}",
  "home_app_lock_forgot_pin": "PIN oublié ?",
  "home_app_lock_forgot_pin_body":
      "Vous devrez vous reconnecter et créer un nouveau PIN pour continuer. Assurez-vous d’avoir votre clé de récupération afin de pouvoir lire ensuite l’historique chiffré.",
  "home_app_lock_forgot_pin_title": "Vous avez oublié votre PIN ?",
  "home_app_lock_load_error":
      "Impossible de lire les paramètres de verrouillage de l’écran.",
  "home_app_lock_locked_title": "Parallax est verrouillé",
  "home_app_lock_pin_forbidden":
      "Pour des raisons de sécurité, vous ne pouvez pas choisir ce PIN. Choisissez-en un autre.",
  "home_app_lock_pin_length":
      "{count, plural, one{Saisissez {count} chiffre.} other{Saisissez {count} chiffres.}}",
  "home_app_lock_pin_mismatch":
      "Les PIN ne correspondent pas. Saisissez deux fois le même PIN.",
  "home_app_lock_pin_save_error":
      "Impossible d’enregistrer votre PIN. Réessayez.",
  "home_app_lock_prefer_pin": "Je préfère utiliser le PIN",
  "home_app_lock_remove_pin": "Supprimer le PIN",
  "home_app_lock_remove_pin_body": "Voulez-vous vraiment supprimer le PIN ?",
  "home_app_lock_remove_pin_title": "Supprimer le PIN ?",
  "home_app_lock_set_up_pin": "Configurer un PIN",
  "home_app_lock_setup_intro":
      "Verrouillez Parallax pour renforcer la sécurité de vos discussions. Choisissez un code facile à retenir : si vous oubliez ce PIN, vous serez déconnecté.",
  "home_app_lock_sign_out_error":
      "Impossible de se déconnecter. Vérifiez votre connexion et réessayez.",
  "home_app_lock_signing_out": "Déconnexion…",
  "home_app_lock_title": "Verrouillage de l’écran",
  "home_app_lock_too_many_attempts":
      "Trop de tentatives incorrectes. Vous devez vous reconnecter.",
  "home_app_lock_too_many_attempts_short": "Trop de tentatives incorrectes.",
  "home_app_lock_use_biometric": "Utiliser la biométrie",
  "home_app_lock_wrong_pin_chances":
      "{count, plural, one{PIN incorrect. Il vous reste {count} tentative} other{PIN incorrect. Il vous reste {count} tentatives}}",
  "home_app_lock_wrong_pin_left":
      "{count, plural, one{PIN incorrect. {count} tentative restante} other{PIN incorrect. {count} tentatives restantes}}",
  "home_blocked_empty": "Vous n’avez bloqué personne",
  "home_blocked_footer":
      "Les utilisateurs bloqués ne peuvent pas vous écrire et leurs messages sont masqués. Pour bloquer quelqu’un, ouvrez son profil dans un salon.",
  "home_blocked_title": "Utilisateurs bloqués",
  "home_blocked_unblock": "Débloquer",
  "home_blocked_unblock_body":
      "Vous pourrez de nouveau voir tous les messages de {userId}.",
  "home_blocked_unblock_error": "Impossible de débloquer cet utilisateur.",
  "home_blocked_unblock_title": "Débloquer l’utilisateur",
  "home_blocked_unblocking": "Déblocage…",
  "home_delete_account_bullet_disable":
      "Désactiver définitivement votre compte (vous ne pourrez plus vous connecter et votre identifiant ne pourra pas être réutilisé).",
  "home_delete_account_bullet_identity":
      "Supprimer les informations de votre compte de votre serveur d’identité.",
  "home_delete_account_bullet_messages":
      "Rendre vos messages invisibles pour les futurs membres si vous choisissez de les supprimer. Les membres actuels pourront toujours les voir.",
  "home_delete_account_bullet_rooms": "Vous retirer de tous les salons.",
  "home_delete_account_confirm_body":
      "Confirmez que vous souhaitez supprimer votre compte. Cette action est irréversible.",
  "home_delete_account_delegated_footer":
      "Votre compte est géré par votre fournisseur ; vous devez donc le supprimer chez lui.",
  "home_delete_account_deleting": "Suppression…",
  "home_delete_account_erase_subtitle":
      "Attention : les futurs utilisateurs pourraient voir des conversations incomplètes.",
  "home_delete_account_erase_title": "Supprimer tous mes messages",
  "home_delete_account_error":
      "Impossible de supprimer votre compte. Vérifiez votre mot de passe.",
  "home_delete_account_eyebrow": "Zone de danger",
  "home_delete_account_intro":
      "La suppression de votre compte est {emphasis} et va :",
  "home_delete_account_irreversible_word": "irréversible",
  "home_delete_account_open_page": "Ouvrir la page du compte",
  "home_delete_account_title": "Supprimer le compte",
  "home_delete_account_unsupported_auth":
      "Votre serveur d’accueil exige une autre étape de confirmation. Supprimez votre compte depuis la page de compte de votre fournisseur.",
  "home_empty_deselect_filters":
      "Vous pouvez désélectionner des filtres pour voir vos autres discussions",
  "home_empty_favourites_subtitle":
      "Appuyez longuement sur une discussion pour l’ajouter à vos favoris depuis son menu.",
  "home_empty_favourites_title":
      "Vous n’avez pas encore de discussions favorites",
  "home_empty_invites_title": "Vous n’avez aucune invitation en attente",
  "home_empty_low_priority_title":
      "Vous n’avez pas encore de discussions à faible priorité",
  "home_empty_people_title": "Vous n’avez pas encore de messages privés",
  "home_empty_rooms_title": "Vous n’êtes encore dans aucun salon",
  "home_empty_selection_title": "Aucune discussion pour cette sélection",
  "home_empty_space_subtitle":
      "Les discussions que vous rejoignez dans cet espace apparaîtront ici.",
  "home_empty_space_title": "Aucune discussion dans cet espace pour l’instant",
  "home_empty_unread_title": "Bravo ! Vous n’avez aucun message non lu !",
  "home_external_no_email_app":
      "Aucune application de messagerie trouvée. Écrivez à {address}.",
  "home_external_open_error": "Impossible d’ouvrir {target}.",
  "home_filter_favourites": "Favoris",
  "home_filter_invites": "Invitations",
  "home_filter_low_priority": "Faible priorité",
  "home_filter_people": "Personnes",
  "home_filter_unread": "Non lus",
  "home_leave_dm_confirm_body":
      "Voulez-vous vraiment quitter cette conversation ? Elle n’est pas publique et vous ne pourrez pas la rejoindre sans invitation.",
  "home_leave_room_confirm_body":
      "Vous ne verrez plus les nouveaux messages de ce salon. Une nouvelle invitation pourrait être nécessaire pour le rejoindre.",
  "home_leave_room_confirm_title": "Quitter {name} ?",
  "home_notif_account_rules_footer":
      "Ces règles sont enregistrées dans votre compte et s’appliquent donc à tous vos appareils.",
  "home_notif_additional_settings": "Paramètres supplémentaires",
  "home_notif_all_messages": "Tous les messages",
  "home_notif_calls": "Appels audio et vidéo",
  "home_notif_delivery_in_app_on":
      "Activées · intégrées, sans Google ni service push",
  "home_notif_delivery_provider_off": "{provider} · désactivé",
  "home_notif_delivery_provider_on": "{provider} · activé",
  "home_notif_direct_chats": "Discussions privées",
  "home_notif_direct_sheet_title":
      "Dans les discussions privées, me notifier pour",
  "home_notif_enable_device": "Activer les notifications sur cet appareil",
  "home_notif_eyebrow": "Restez informé",
  "home_notif_group_chats": "Discussions de groupe",
  "home_notif_group_sheet_title":
      "Dans les discussions de groupe, me notifier pour",
  "home_notif_invitations": "Invitations",
  "home_notif_load_error":
      "Impossible de charger les paramètres de notification.",
  "home_notif_mentions_and_keywords": "Mentions et mots-clés",
  "home_notif_mentions_encrypted_hint":
      "Dans les discussions chiffrées, votre serveur d’accueil ne voit pas les mentions ; vous pourriez donc ne pas être notifié pour certaines d’entre elles.",
  "home_notif_mentions_only": "Mentions et mots-clés uniquement",
  "home_notif_mentions_section": "Mentions",
  "home_notif_mismatch_body":
      "Les discussions chiffrées et non chiffrées utilisent actuellement des paramètres différents. Le mode choisi ci-dessous s’appliquera aux deux.",
  "home_notif_mismatch_title": "Paramètres différents",
  "home_notif_notify_me_for": "Me notifier pour",
  "home_notif_push_unavailable":
      "La configuration push est indisponible pour le moment",
  "home_notif_room_mentions": "Mentions de @room",
  "home_notif_update_error":
      "Une erreur s’est produite lors de la mise à jour du paramètre de notification.",
  "home_profile_avatar_remove_error": "Impossible de supprimer votre avatar.",
  "home_profile_avatar_too_large": "Choisissez une image de moins de 10 Mo.",
  "home_profile_avatar_update_error":
      "Impossible de mettre à jour votre avatar.",
  "home_profile_change_password": "Changer le mot de passe",
  "home_profile_change_photo": "Changer la photo",
  "home_profile_confirm_new_password": "Confirmer le nouveau mot de passe",
  "home_profile_copy_matrix_id": "Copier le Matrix ID",
  "home_profile_current_password": "Mot de passe actuel",
  "home_profile_delegated_footer":
      "Votre compte est géré par votre fournisseur. Modifiez-y votre mot de passe, votre e-mail et vos sessions.",
  "home_profile_display_name": "Nom affiché",
  "home_profile_load_error":
      "Impossible de charger votre profil. Vérifiez votre connexion.",
  "home_profile_manage_account": "Gérer le compte",
  "home_profile_matrix_id": "Matrix ID",
  "home_profile_matrix_id_copied": "Matrix ID copié",
  "home_profile_name_error": "Impossible de mettre à jour votre nom affiché.",
  "home_profile_new_password": "Nouveau mot de passe",
  "home_profile_other_sessions_stay": "Vos autres sessions restent connectées.",
  "home_profile_password_change_error":
      "Impossible de changer votre mot de passe. Vérifiez votre mot de passe actuel.",
  "home_profile_password_changed": "Mot de passe modifié.",
  "home_profile_password_disallowed_footer":
      "Votre serveur d’accueil ne permet pas de changer le mot de passe ici.",
  "home_profile_password_too_short": "Utilisez au moins 8 caractères.",
  "home_profile_passwords_mismatch": "Les mots de passe ne correspondent pas.",
  "home_profile_photos_error": "Impossible d’ouvrir vos photos.",
  "home_profile_remove_photo": "Supprimer la photo",
  "home_profile_save_display_name": "Enregistrer le nom affiché",
  "home_profile_title": "Profil",
  "home_profile_unavailable": "Profil indisponible",
  "home_room_menu_add_favourite": "Ajouter aux favoris",
  "home_room_menu_add_to_folder": "Ajouter à un dossier…",
  "home_room_menu_chat_picture": "Image de la discussion…",
  "home_room_menu_copy_link": "Copier le lien du salon",
  "home_room_menu_leave_conversation": "Quitter la conversation",
  "home_room_menu_leave_room": "Quitter le salon",
  "home_room_menu_lock_chat": "Verrouiller la discussion",
  "home_room_menu_mark_low_priority": "Marquer comme faible priorité",
  "home_room_menu_mark_read": "Marquer comme lu",
  "home_room_menu_mark_unread": "Marquer comme non lu",
  "home_room_menu_mute": "Désactiver les notifications",
  "home_room_menu_pin": "Épingler en haut",
  "home_room_menu_remove_favourite": "Retirer des favoris",
  "home_room_menu_remove_low_priority": "Retirer de la faible priorité",
  "home_room_menu_subtitle": "Actions du salon",
  "home_room_menu_unlock_chat": "Déverrouiller la discussion",
  "home_room_menu_unmute": "Réactiver les notifications",
  "home_room_menu_unpin": "Désépingler",
  "home_sessions_confirm_password_body":
      "Saisissez le mot de passe de votre compte pour déconnecter des sessions.",
  "home_sessions_confirm_password_title": "Confirmez votre identité",
  "home_sessions_current_section": "Session actuelle",
  "home_sessions_delegated_footer":
      "Votre fournisseur de compte gère les déconnexions ; vous serez redirigé vers sa page.",
  "home_sessions_last_active_days": "Dernière activité il y a {count} jours",
  "home_sessions_last_active_hours": "Dernière activité il y a {count} h",
  "home_sessions_last_active_inactive":
      "Dernière activité il y a plus de 90 jours (inactive)",
  "home_sessions_last_active_just_now": "Dernière activité à l’instant",
  "home_sessions_last_active_minutes": "Dernière activité il y a {count} min",
  "home_sessions_last_activity_unknown": "Dernière activité inconnue",
  "home_sessions_load_error": "Impossible de charger vos sessions.",
  "home_sessions_no_others": "Aucune autre session",
  "home_sessions_not_verified": "Non vérifié",
  "home_sessions_options_tooltip": "Options de la session",
  "home_sessions_other_footer":
      "Déconnectez toute session que vous ne reconnaissez pas.",
  "home_sessions_other_section": "Autres sessions",
  "home_sessions_refresh_tooltip": "Actualiser les sessions",
  "home_sessions_rename": "Renommer",
  "home_sessions_rename_error": "Impossible de renommer la session.",
  "home_sessions_rename_label": "Nom de la session",
  "home_sessions_rename_title": "Renommer la session",
  "home_sessions_sign_out_all_others": "Déconnecter toutes les autres sessions",
  "home_sessions_sign_out_error":
      "Déconnexion impossible. Vérifiez votre mot de passe et réessayez.",
  "home_sessions_sign_out_one_body":
      "Cette session sera déconnectée et perdra l’accès aux messages chiffrés, sauf si ses clés sont sauvegardées.",
  "home_sessions_sign_out_one_title": "Déconnecter {name} ?",
  "home_sessions_sign_out_others_body":
      "{count, plural, one{{count} autre session sera déconnectée.} other{Les {count} autres sessions seront déconnectées.}}",
  "home_sessions_sign_out_others_title": "Déconnecter les autres sessions ?",
  "home_sessions_signed_out_one": "Session déconnectée.",
  "home_sessions_signed_out_others": "Autres sessions déconnectées.",
  "home_sessions_title": "Appareils",
  "home_sessions_unsupported_auth":
      "Votre serveur d’accueil exige une autre étape de connexion. Utilisez un autre client ou la page de votre compte.",
  "home_sessions_verified": "Vérifié",
  "home_sign_out_anyway": "Se déconnecter quand même",
  "home_sign_out_backup_ok_body":
      "Gardez toujours accès à un autre appareil vérifié ou à votre clé de récupération pour ne pas perdre l’historique de vos discussions chiffrées.",
  "home_sign_out_checking_backup": "Vérification de la sauvegarde de vos clés…",
  "home_sign_out_error": "Déconnexion impossible. Réessayez.",
  "home_sign_out_no_backup_body":
      "La sauvegarde des clés n’est pas activée. Si vous vous déconnectez, vous aurez besoin d’une clé de récupération pour confirmer votre identité numérique et restaurer vos discussions chiffrées à la prochaine connexion. Configurez d’abord la récupération dans Paramètres → Sécurité.",
  "home_sign_out_no_backup_title":
      "Vous allez perdre l’accès à vos discussions chiffrées",
  "home_sign_out_title": "Se déconnecter ?",
  "home_sign_out_unknown_backup_body":
      "Parallax n’a pas pu vérifier la sauvegarde de vos clés. Assurez-vous d’avoir votre clé de récupération avant de vous déconnecter, sinon vous risquez de perdre l’accès à l’historique chiffré.",
  "home_spaces_all_chats": "Toutes les discussions",
  "home_spaces_new_space": "Nouvel espace",
  "home_spaces_options_tooltip":
      "Appuyez longuement pour voir les options de l’espace",
  "home_this_device": "Cet appareil",
  "home_tile_broadcast_tooltip": "Canal de diffusion",
  "home_tile_copy_code_button": "Copier « {code} »",
  "home_tile_copy_code_semantic": "Copier le code {code}",
  "home_tile_failed_send_tooltip": "Message non envoyé",
  "home_tile_invite_badge": "INVITATION",
  "home_tile_invited_dm": "Vous a invité à discuter",
  "home_tile_invited_room": "Vous a invité à rejoindre le salon",
  "home_tile_locked_chat": "Discussion verrouillée",
  "home_tile_mentioned_tooltip": "Mention",
  "home_tile_muted_tooltip": "Notifications désactivées",
  "home_tile_no_messages": "Aucun message pour l’instant",
  "home_time_yesterday": "Hier",
  "home_unavailable": "Indisponible",
  "home_weekday_fri": "ven.",
  "home_weekday_mon": "lun.",
  "home_weekday_sat": "sam.",
  "home_weekday_sun": "dim.",
  "home_weekday_thu": "jeu.",
  "home_weekday_tue": "mar.",
  "home_weekday_wed": "mer.",
  "home_whats_new_title": "Nouveautés de la version {version}",
  "inbox_decline_invite_title": "Refuser l’invitation à {name} ?",
  "inbox_decline_invite_body":
      "Vous ne pourrez pas rejoindre sans une nouvelle invitation.",
  "inbox_decline_invite_action": "Refuser l’invitation",
  "inbox_decline_invite_failed": "Impossible de refuser cette invitation.",
  "inbox_app_lock_pin_required":
      "Configurez d’abord un PIN de verrouillage dans Paramètres → Sécurité.",
  "inbox_room_link_copied": "Lien du salon copié",
  "inbox_copy_link_failed": "Impossible de copier le lien.",
  "inbox_leave_room_failed": "Impossible de quitter ce salon.",
  "inbox_update_favourites_failed": "Impossible de mettre à jour les favoris.",
  "inbox_update_low_priority_failed":
      "Impossible de mettre à jour la faible priorité.",
  "inbox_pin_note_failed":
      "Impossible de modifier l’épinglage de Note à moi-même.",
  "inbox_change_notifications_failed":
      "Impossible de modifier les notifications de ce salon.",
  "inbox_update_unread_failed":
      "Impossible de mettre à jour l’état non lu de ce salon.",
  "inbox_dismiss_suggestion_failed":
      "Impossible d’ignorer cette suggestion. Réessayez.",
  "inbox_explore_space_rooms": "Explorer les salons de cet espace",
  "inbox_leave_space_title": "Quitter {name} ?",
  "inbox_start_chat_failed":
      "Impossible de démarrer cette conversation. Réessayez.",
  "inbox_new_conversation": "Nouvelle conversation",
  "inbox_matrix_user_id_label": "Identifiant utilisateur Matrix",
  "inbox_start_chat": "Démarrer une discussion",
  "inbox_invalid_user_id":
      "Saisissez un identifiant utilisateur Matrix complet, par exemple @alex:example.org.",
  "inbox_room_creation_unconfirmed_snack":
      "La création du salon n’a pas été confirmée. Consultez la boîte de réception avant de réessayer.",
  "inbox_room_created_sync_wait":
      "Salon créé. La synchronisation n’est pas encore prête ; vérifiez à nouveau le salon créé.",
  "inbox_copy_code_failed": "Impossible de copier le code.",
  "inbox_code_copied": "Code copié",
  "inbox_search_local_failed":
      "Impossible de rechercher dans l’historique de cet appareil.",
  "inbox_search_server_failed":
      "Impossible de rechercher des messages sur ce serveur.",
  "inbox_load_more_matches_failed": "Impossible de charger plus de résultats.",
  "inbox_jump_to_message_failed":
      "Impossible d’accéder à ce message. Ouverture du salon à la place.",
  "inbox_no_matches_title": "Aucun résultat pour l’instant",
  "inbox_no_matches_sub": "Essayez une autre recherche.",
  "inbox_show_all_chats": "Afficher les {count} discussions",
  "inbox_message_matches": "Messages trouvés",
  "inbox_search_min_chars":
      "Saisissez au moins deux caractères pour rechercher des messages.",
  "inbox_no_matching_messages": "Aucun message correspondant.",
  "inbox_load_more_messages": "Charger plus de messages",
  "inbox_opening": "Ouverture…",
  "inbox_in_thread": "Dans un fil",
  "inbox_select_conversation": "Sélectionnez une conversation",
  "inbox_select_conversation_sub":
      "Choisissez une discussion dans la liste pour commencer à lire.",
  "inbox_tagline": "VOTRE ESPACE POUR ÉCHANGER",
  "inbox_hide_search": "Masquer la recherche de conversations",
  "inbox_search_conversations": "Rechercher des conversations",
  "inbox_create_room": "Créer un salon",
  "inbox_hide_options": "Masquer les options",
  "inbox_show_options": "Afficher les options",
  "inbox_rooms_pill": "{count} SALONS",
  "inbox_syncing_pill": "SYNCHRONISATION",
  "inbox_sync_error_pill": "ERREUR DE SYNCHRONISATION",
  "inbox_zero_rooms_pill": "0 SALON",
  "inbox_folder_empty_title":
      "Aucune discussion dans ce dossier pour l’instant",
  "inbox_folder_empty_sub":
      "Appuyez longuement sur une discussion et choisissez Ajouter à un dossier…, ou appuyez longuement sur l’onglet du dossier pour le modifier.",
  "inbox_room_not_created": "Salon non créé",
  "inbox_room_creation_not_confirmed": "Création du salon non confirmée",
  "inbox_waiting_room_ack": "En attente de confirmation du salon…",
  "inbox_room_creation_uncertain_body":
      "La demande a peut-être déjà créé un salon. Consultez la boîte de réception ; aucune deuxième demande ne sera envoyée. Une confirmation tardive sera conservée.",
  "inbox_waiting_room_sync": "En attente de synchronisation du salon…",
  "inbox_room_created": "Salon créé",
  "inbox_open_created_room": "Ouvrir le salon créé",
  "inbox_saved_messages": "Messages enregistrés",
  "inbox_search_hint": "Rechercher des personnes, salons et messages",
  "inbox_clear_search": "Effacer la recherche",
  "inbox_clear_filters": "Effacer les filtres",
  "inbox_expanded_eyebrow": "Le meilleur",
  "inbox_showing_narrowing": "Affichage : {filters}",
  "inbox_no_rooms_title": "Aucun salon trouvé",
  "inbox_no_rooms_sub":
      "Synchronisé en tant que {account}. Aucun salon rejoint ni aucune invitation reçus.",
  "inbox_this_account": "ce compte",
  "inbox_refresh_rooms": "Actualiser les salons",
  "inbox_edit_folder": "Modifier le dossier",
  "inbox_room_name_label": "Nom du salon",
  "inbox_encrypted_room": "Salon chiffré",
  "inbox_encrypted_room_on_sub":
      "Salon privé. Le chiffrement ne pourra pas être désactivé par la suite.",
  "inbox_encrypted_room_off_sub":
      "Salon privé sans chiffrement de bout en bout.",
  "inbox_message_requests_count":
      "{count, plural, one{{count} demande de message} other{{count} demandes de message}}",
  "inbox_searching": "Recherche…",
  "file_preview_opening_preview": "Ouverture de l’aperçu…",
  "file_preview_load_failed": "Impossible de charger ce fichier.",
  "file_preview_check_connection": "Vérifiez votre connexion et réessayez.",
  "file_preview_truncated_note":
      "Cet aperçu affiche le début du fichier. Enregistrez-le ou partagez-le pour voir la suite.",
  "file_preview_slide_number": "Diapositive {number}",
  "file_preview_more_rows": "{count} lignes de plus",
  "file_preview_showing_rows": "{shown} lignes affichées sur {total}",
  "file_preview_row_count":
      "{count, plural, one{{count} ligne} other{{count} lignes}}",
  "file_preview_column_count":
      "{count, plural, one{{count} colonne} other{{count} colonnes}}",
  "file_preview_start_of_sheet": "début de la feuille",
  "file_preview_sheet_number": "Feuille {number}",
  "file_preview_cell_ref": "Cellule {cell}",
  "file_preview_sheet_empty": "Cette feuille est vide.",
  "file_preview_loading_preview": "Chargement de l’aperçu",
  "file_preview_preview_of": "Aperçu de {name}",
  "file_preview_opening_pdf": "Ouverture du PDF…",
  "file_preview_pdf_locked_title": "Ce PDF est protégé par un mot de passe.",
  "file_preview_pdf_locked_detail":
      "Enregistrez-le ou partagez-le pour l’ouvrir dans une autre application.",
  "file_preview_page_number": "Page {page}",
  "file_preview_page_of_total": "Page {page} sur {total}",
  "file_preview_page_draw_failed":
      "Impossible d’afficher la page {page}. Appuyez pour réessayer.",
  "media_editor_edit_failed": "Impossible de modifier cette image.",
  "media_editor_cancel_tooltip": "Annuler la modification de l’image",
  "media_editor_title": "Modifier l’image",
  "media_editor_unsupported_format":
      "Ce format d’image ne peut pas être modifié.",
  "media_editor_markup_colour_tooltip": "Couleur d’annotation : {colour}",
  "media_editor_crop_tooltip": "Rogner l’image",
  "media_editor_draw_tooltip": "Dessiner sur l’image",
  "media_editor_rotate_tooltip": "Faire pivoter l’image",
  "media_editor_undo_tooltip": "Annuler l’annotation",
  "media_editor_reset_crop_tooltip": "Réinitialiser le rognage",
  "media_editor_crop_hint":
      "Faites glisser les coins du cadre ou déplacez la sélection",
  "media_editor_draw_hint": "Dessinez à l’intérieur du cadre sélectionné",
  "media_preparing_to_share": "Préparation du partage…",
  "media_share_failed": "Impossible de partager ce fichier.",
  "media_delete_file_title": "Supprimer le fichier ?",
  "media_delete_file_body":
      "Ce fichier sera supprimé du salon et les membres n’y auront plus accès.",
  "media_delete_failed": "Impossible de supprimer ce fichier.",
  "media_month_1": "janvier",
  "media_month_2": "février",
  "media_month_3": "mars",
  "media_month_4": "avril",
  "media_month_5": "mai",
  "media_month_6": "juin",
  "media_month_7": "juillet",
  "media_month_8": "août",
  "media_month_9": "septembre",
  "media_month_10": "octobre",
  "media_month_11": "novembre",
  "media_month_12": "décembre",
  "media_am": "AM",
  "media_pm": "PM",
  "media_uploaded_date_format":
      "{day} {month} {year}, {hour}:{minute} {period}",
  "media_gallery_month_year": "{month} {year}",
  "media_file_info": "Informations sur le fichier",
  "media_info_name": "Nom",
  "media_info_uploaded_by": "Envoyé par",
  "media_info_uploaded_on": "Envoyé le",
  "media_info_format": "Format",
  "media_info_size": "Taille",
  "media_info_dimensions": "Dimensions",
  "media_info_duration": "Durée",
  "media_info_caption": "Légende",
  "media_video_play_failed": "Impossible de lire cette vidéo.",
  "media_pause_video": "Mettre la vidéo en pause",
  "media_play_video": "Lire la vidéo",
  "media_fullscreen_video": "Vidéo en plein écran",
  "media_pause": "Pause",
  "media_play": "Lire",
  "media_voice_message": "Message vocal",
  "media_voice_message_semantics": "Message vocal, {duration}",
  "media_playback_speed_semantics":
      "Vitesse de lecture : {speed}. Appuyez pour la modifier.",
  "media_sticker_semantics": "Autocollant : {description}",
  "media_save_file_tooltip": "Enregistrer {name}",
  "media_attachment_fallback": "Pièce jointe",
  "media_file_type_fallback": "FICHIER",
  "media_and_files": "Médias et fichiers",
  "media_and_files_subtitle": "Images, vidéos, fichiers et messages vocaux",
  "media_save_image": "Enregistrer l’image",
  "media_gallery_tab_files": "Fichiers",
  "media_gallery_loading_media": "Chargement des médias…",
  "media_gallery_loading_files": "Chargement des fichiers…",
  "media_gallery_load_failed":
      "Vérifiez votre connexion Internet et réessayez.",
  "media_gallery_empty_media_title": "Aucun média envoyé pour le moment",
  "media_gallery_empty_files_title": "Aucun fichier envoyé pour le moment",
  "media_gallery_empty_media_body":
      "Les images et vidéos envoyées dans ce salon s’afficheront ici.",
  "media_gallery_empty_files_body":
      "Les documents, fichiers audio et messages vocaux envoyés dans ce salon s’afficheront ici.",
  "media_gallery_no_more_media": "Plus aucun média à afficher",
  "media_gallery_no_more_files": "Plus aucun fichier à afficher",
  "media_gallery_video_semantics": "Vidéo : {name}",
  "media_gallery_image_semantics": "Image : {name}",
  "media_gallery_more_options_for": "Plus d’options pour {name}",
  "media_settings_uploads": "Envois",
  "media_settings_optimise_images_title":
      "Optimiser la qualité d’envoi des images",
  "media_settings_optimise_images_subtitle":
      "Optimise automatiquement les images pour accélérer l’envoi et réduire la taille des fichiers.",
  "media_settings_video_quality_title": "Qualité d’envoi des vidéos",
  "media_settings_video_quality_subtitle":
      "Les vidéos jusqu’à 100 Mo et 1080p sont envoyées telles quelles. Les plus lourdes sont compressées en 720p pour respecter la limite (jusqu’à environ 20 minutes).",
  "media_viewer_close_tooltip": "Fermer le média",
  "media_viewer_sender_position": "{sender} · {current} sur {total}",
  "media_viewer_session_ended": "Cette session multimédia est terminée.",
  "media_viewer_cannot_preview":
      "Impossible d’afficher un aperçu de ce fichier. Enregistrez-le ou partagez-le pour l’ouvrir dans une autre application.",
  "media_thumbnails_signed_out_error":
      "Impossible d’enregistrer les miniatures pour le moment. Vérifiez que vous êtes connecté.",
  "media_thumbnails_stopped_signed_out":
      "Arrêté car vous vous êtes déconnecté.",
  "media_thumbnails_clear_title": "Effacer les miniatures enregistrées ?",
  "media_thumbnails_clear_body":
      "Les images et aperçus seront téléchargés à nouveau à l’ouverture des discussions ou à la prochaine synchronisation des miniatures.",
  "media_thumbnails_clear_failed":
      "Impossible d’effacer les miniatures enregistrées.",
  "media_thumbnails_section": "Miniatures hors ligne",
  "media_thumbnails_sync_title": "Synchroniser les miniatures",
  "media_thumbnails_sync_subtitle":
      "Enregistre sur cet appareil les images de discussion et de profil ainsi que les aperçus de photos, d’autocollants et de vidéos de toutes les discussions, pour les afficher immédiatement, même hors ligne. Consomme des données ; Wi-Fi recommandé.",
  "media_thumbnails_saved_on_device": "Enregistré sur cet appareil",
  "media_thumbnails_checking": "Vérification…",
  "media_thumbnails_nothing_saved": "Rien d’enregistré pour le moment",
  "media_thumbnails_usage":
      "{size} · {count, plural, one{{formattedCount} fichier} other{{formattedCount} fichiers}}",
  "media_thumbnails_footnote":
      "Les images que vous voyez sont aussi enregistrées automatiquement. Les aperçus des discussions chiffrées restent chiffrés sur l’appareil, et tout ce qui est enregistré est supprimé lorsque vous vous déconnectez.",
  "media_thumbnails_finding_chats": "Recherche de vos discussions…",
  "media_thumbnails_progress_chats":
      "{done} discussions sur {total} · {counts}",
  "media_thumbnails_stop": "Arrêter",
  "media_thumbnails_sync_again": "Synchroniser à nouveau",
  "media_thumbnails_start_sync": "Lancer la synchronisation",
  "media_thumbnails_count_saved": "enregistrées : {count}",
  "media_thumbnails_count_already_saved": "déjà enregistrées : {count}",
  "media_thumbnails_count_failed": "en échec : {count}",
  "media_thumbnails_error_with_counts": "{error} {counts}.",
  "media_thumbnails_stopped_summary":
      "Arrêté après {done} discussions sur {total} : {counts}.",
  "media_thumbnails_done": "Terminé : {counts}.",
  "media_thumbnails_done_with_failures":
      "Terminé : {counts}. Les échecs seront retentés la prochaine fois.",
  "media_video_note_record_failed": "Impossible d’enregistrer la note vidéo.",
  "media_video_note": "Note vidéo",
  "media_video_compression_failed": "Échec de la compression vidéo",
  "media_video_compression_unavailable":
      "La compression vidéo n’est pas disponible ici",
  "media_room_limit":
      "Cette discussion accepte les pièces jointes jusqu’à {max}.",
  "media_minutes_count":
      "{count, plural, one{{count} minute} other{{count} minutes}}",
  "media_video_too_large_no_compress":
      "Cette vidéo dépasse 100 Mo et ne peut pas être compressée ici.",
  "media_video_too_long":
      "Cette vidéo est trop longue pour être envoyée. Les vidéos peuvent durer jusqu’à environ {maxLength}.",
  "accounts_add": "Ajouter un compte",
  "accounts_count_on_device":
      "{count, plural, one{{count} compte sur cet appareil} other{{count} comptes sur cet appareil}}",
  "accounts_new_account": "Nouveau compte",
  "accounts_sign_in_another": "Se connecter à un autre compte Matrix",
  "accounts_switch_or_add": "Changer de compte ou en ajouter un",
  "accounts_title": "Comptes",
  "app_fonts_desc_atkinson": "Conçue pour les personnes malvoyantes",
  "app_fonts_desc_bitter": "Égyptienne robuste",
  "app_fonts_desc_caveat": "Manuscrite",
  "app_fonts_desc_comicneue": "Lettrage de BD décontracté",
  "app_fonts_desc_figtree": "Épurée et conviviale",
  "app_fonts_desc_jetbrainsmono": "À chasse fixe, comme du code",
  "app_fonts_desc_josefinsans": "Élégante et rétro",
  "app_fonts_desc_karla": "Grotesque originale",
  "app_fonts_desc_lexend": "Large et facile à lire",
  "app_fonts_desc_librebaskerville": "Serif classique de livre",
  "app_fonts_desc_lora": "Serif calligraphique",
  "app_fonts_desc_manrope": "Nette et aérée",
  "app_fonts_desc_nunito": "Douce et arrondie",
  "app_fonts_desc_outfit": "Géométrique et moderne",
  "app_fonts_desc_quicksand": "Légère et arrondie",
  "app_fonts_desc_spacegrotesk": "La police de Parallax",
  "app_fonts_desc_system": "La police de votre appareil",
  "app_fonts_subtitle":
      "Utilisée sur tous les écrans de Parallax. Les messages envoyés avec une police de message la conservent.",
  "app_fonts_system_label": "Système",
  "app_fonts_title": "Police",
  "auto_self_name": "Moi",
  "bug_report_copied": "Rapport copié dans le presse-papiers.",
  "bug_report_copy": "Copier le rapport",
  "bug_report_description_hint":
      "Décrivez le problème et les étapes pour le reproduire…",
  "bug_report_description_label": "Quel est le problème ?",
  "bug_report_hide_logs":
      "{count, plural, one{Masquer {count} ligne de journal} other{Masquer {count} lignes de journal}}",
  "bug_report_include_logs": "Inclure les journaux de diagnostic",
  "bug_report_include_logs_subtitle":
      "Nettoyés sur votre appareil : les jetons, mots de passe et clés sont masqués.",
  "bug_report_no_logs": "(aucun journal enregistré pour le moment)",
  "bug_report_prepare_error": "Impossible de préparer le rapport.",
  "bug_report_preparing": "Préparation…",
  "bug_report_preview_logs":
      "{count, plural, one{Afficher {count} ligne de journal} other{Afficher {count} lignes de journal}}",
  "bug_report_row_subtitle":
      "Décrivez un problème et joignez des journaux nettoyés",
  "bug_report_shake_subtitle":
      "Ouvre l’écran de signalement lorsque vous secouez le téléphone",
  "bug_report_shake_title": "Secouer pour signaler un problème",
  "bug_report_share": "Partager le rapport",
  "bug_report_share_subject": "Signalement d’un problème Parallax",
  "bug_report_title": "Signaler un problème",
  "catch_up_banner":
      "{count, plural, one{Rattraper {count} message non lu} other{Rattraper {count} messages non lus}}",
  "catch_up_empty_highlights":
      "Aucune mention, question ni sondage : juste une conversation.",
  "catch_up_media_and_links":
      "Partagé : {media} médias · {links, plural, one{{links} lien} other{{links} liens}}",
  "catch_up_most_active": "Les plus actifs : {senders}",
  "catch_up_privacy_note":
      "Résumé créé sur votre appareil. Rien n’a été envoyé à un serveur.",
  "catch_up_section_mentions": "Vous a mentionné",
  "catch_up_section_polls": "Sondages",
  "catch_up_section_questions": "Questions",
  "catch_up_section_threads": "Fils actifs",
  "catch_up_sheet_title": "Résumé · {room}",
  "catch_up_summary_counts":
      "{messages, plural, one{{messages} message non lu} other{{messages} messages non lus}} de {senders, plural, one{{senders} personne} other{{senders} personnes}}.",
  "catch_up_thread_replies":
      "{snippet} ({count, plural, one{{count} réponse} other{{count} réponses}})",
  "chat_export_confirm_action": "Exporter",
  "chat_export_confirm_body":
      "Le fichier exporté est en clair et n’est plus chiffré de bout en bout. Toute personne qui l’obtient peut le lire. Continuer ?",
  "chat_export_confirm_title": "L’export n’est pas chiffré",
  "chat_export_error": "Impossible d’exporter la discussion. Réessayez.",
  "chat_export_exporting": "Exportation…",
  "chat_export_format_heading": "Format",
  "chat_export_format_html": "HTML mis en forme (.html)",
  "chat_export_format_text": "Texte brut (.txt)",
  "chat_export_format_zip": "ZIP avec médias (.zip)",
  "chat_export_format_zip_subtitle":
      "Comprend jusqu’à 50 photos, vidéos et fichiers",
  "chat_export_html_meta":
      "Exporté : {time} · {count, plural, one{{count} message} other{{count} messages}}",
  "chat_export_html_title": "{room} — export Parallax",
  "chat_export_html_warning":
      "Cet export est en clair, non chiffré. Conservez-le en lieu sûr.",
  "chat_export_intro":
      "Exportez {room} sous forme de fichier à enregistrer ou à partager.",
  "chat_export_last_n": "{count} derniers",
  "chat_export_no_messages": "Aucun message à exporter.",
  "chat_export_text_exported": "Exporté : {time}",
  "chat_export_text_header": "Export de discussion Parallax",
  "chat_export_text_messages": "Messages : {count}",
  "chat_export_text_room": "Salon : {room}",
  "chat_export_text_warning":
      "REMARQUE : cet export est en clair, non chiffré. Conservez-le en lieu sûr.",
  "chat_export_this_room": "ce salon",
  "chat_export_tile_subtitle":
      "Enregistrer la conversation en texte, HTML ou ZIP",
  "chat_export_title": "Exporter la discussion",
  "chat_export_warning":
      "Les exports sont en clair, non chiffrés. Conservez le fichier en lieu sûr : toute personne qui l’obtient peut lire la conversation.",
  "chat_lock_biometric_failed":
      "Échec du déverrouillage biométrique. Utilisez votre PIN.",
  "chat_lock_biometric_reason": "Déverrouiller la discussion",
  "chat_lock_chat_locked": "Discussion verrouillée",
  "chat_lock_lock_chat": "Verrouiller la discussion",
  "chat_lock_locked_row_subtitle": "Aperçu masqué ; déverrouillez pour lire",
  "chat_lock_locked_subtitle": "Cette discussion est verrouillée",
  "chat_lock_pin_label": "PIN",
  "chat_lock_setup_first":
      "Configurez d’abord un PIN de verrouillage de l’application dans Paramètres → Sécurité.",
  "chat_lock_setup_hint":
      "Configurez un PIN de verrouillage de l’application dans Paramètres → Sécurité pour verrouiller des discussions.",
  "chat_lock_unlock": "Déverrouiller",
  "chat_lock_unlock_biometrics": "Déverrouiller par biométrie",
  "chat_lock_unlocked_row_subtitle":
      "Exiger la biométrie ou votre PIN pour l’ouvrir",
  "chat_lock_unlocking": "Déverrouillage…",
  "chat_lock_wrong_pin": "PIN incorrect. Réessayez.",
  "gif_animated_emoji": "Emojis animés",
  "gif_catalog_unavailable":
      "Le catalogue de GIF n’est pas disponible dans cette version.",
  "gif_clear_search": "Effacer la recherche",
  "gif_footer_hint": "Appuyez pour envoyer · fonctionne hors ligne",
  "gif_licenses_title": "Licences des illustrations GIF",
  "gif_no_matches": "Aucune réaction ne correspond à « {query} ».",
  "gif_reactions_count":
      "{count, plural, one{{count} réaction} other{{count} réactions}}",
  "gif_search_hint": "Rechercher des emojis animés",
  "gif_semantics_label": "GIF : {label}",
  "gif_send_error": "Impossible d’envoyer ce GIF.",
  "link_preview_close_fullscreen": "Fermer la vidéo en plein écran",
  "link_preview_encrypted_subtitle":
      "Désactivé par défaut. Si vous activez cette option, votre serveur d’accueil pourra voir les liens de vos messages chiffrés.",
  "link_preview_encrypted_title":
      "Aperçu des liens dans les discussions chiffrées",
  "link_preview_fullscreen_video": "Vidéo en plein écran",
  "link_preview_pause_video": "Mettre la vidéo en pause",
  "link_preview_play_video": "Lire la vidéo",
  "link_preview_semantics": "Aperçu du lien : {title}",
  "link_preview_settings_title": "Aperçus des liens",
  "link_preview_show_subtitle":
      "Affiche le titre et l’image de la page pour les liens des messages. C’est votre serveur d’accueil qui récupère l’aperçu, pas votre téléphone.",
  "link_preview_show_title": "Afficher les aperçus des liens",
  "link_preview_video_error":
      "Impossible de lire cette vidéo. Ouvrez plutôt le lien.",
  "theme_custom_automatic": "Automatique",
  "theme_custom_automatic_note":
      "Le mode automatique choisit le noir ou le blanc, selon le plus lisible.",
  "theme_custom_brightness": "Luminosité",
  "theme_custom_bubble_colours_title": "Couleurs des bulles",
  "theme_custom_bubble_heading": "Bulle",
  "theme_custom_hex_colour": "Couleur hexadécimale",
  "theme_custom_hex_error": "Utilisez #RRGGBB",
  "theme_custom_hue": "Teinte",
  "theme_custom_preview_incoming": "C’est toujours bon pour samedi ?",
  "theme_custom_preview_outgoing": "Oui ! On se voit à 10 h 👋",
  "theme_custom_preview_time": "9:41 AM",
  "theme_custom_room_sync_note":
      "Pour {room}. Les couleurs sont synchronisées sur tous vos appareils.",
  "theme_custom_saturation": "Saturation",
  "theme_custom_save_colours_error":
      "Impossible d’enregistrer les couleurs. Réessayez.",
  "theme_custom_sender_changed_background":
      "{sender} a changé l’arrière-plan de la discussion",
  "theme_custom_sender_changed_colours":
      "{sender} a changé les couleurs de la discussion",
  "theme_custom_sender_changed_theme":
      "{sender} a changé le thème de la discussion",
  "theme_custom_sender_removed_theme":
      "{sender} a supprimé le thème de la discussion",
  "theme_custom_text_heading": "Texte",
  "theme_custom_their_messages": "Leurs messages",
  "theme_custom_theme_colour": "Couleur du thème",
  "theme_custom_you_changed_background":
      "Vous avez changé l’arrière-plan de la discussion",
  "theme_custom_you_changed_colours":
      "Vous avez changé les couleurs de la discussion",
  "theme_custom_you_changed_theme":
      "Vous avez changé le thème de la discussion",
  "theme_custom_you_removed_theme":
      "Vous avez supprimé le thème de la discussion",
  "theme_custom_your_messages": "Vos messages",
  "msg_fonts_default": "Par défaut",
  "msg_fonts_title": "Police des messages",
  "msg_fonts_description":
      "Vos messages sont envoyés avec cette police. Les utilisateurs de Parallax la voient ; les autres applications affichent la police par défaut.",
  "msg_history_removed_by": "Supprimé par {remover}",
  "msg_history_removed": "Supprimé",
  "msg_history_deleted_title": "Message supprimé",
  "msg_history_edit_title": "Historique des modifications",
  "msg_history_empty":
      "Aucune version antérieure n’est disponible sur cet appareil.",
  "msg_history_original": "Original",
  "msg_history_edited": "Modifié",
  "msg_requests_separate_title": "Séparer les demandes de message",
  "msg_requests_separate_subtitle":
      "Consultez les invitations d’expéditeurs inconnus dans leur propre boîte de réception",
  "msg_requests_accept_error": "Impossible d’accepter l’invitation.",
  "msg_requests_decline_error": "Impossible de refuser l’invitation.",
  "msg_requests_title": "Demandes de message",
  "msg_requests_empty_title": "Aucune demande de message",
  "msg_requests_empty_body":
      "Les invitations de personnes avec qui vous ne partagez aucun salon apparaissent ici.",
  "msg_requests_invited_chat": "Vous a invité à discuter",
  "msg_requests_invited_join": "Vous a invité à rejoindre le salon",
  "msg_requests_from_sender": "De {sender}",
  "msg_requests_from_unknown": "D’un expéditeur inconnu",
  "msg_requests_hidden_hint":
      "Avatar et expéditeur masqués. Touchez l’avatar pour les afficher.",
  "msg_requests_decline_block": "Refuser et bloquer",
  "reminders_notification_title": "Rappel",
  "reminders_notification_default_body": "Vous avez demandé un rappel",
  "reminders_title": "Rappels",
  "reminders_channel_description": "Rappels de messages que vous avez définis",
  "reminders_action_remind_me": "Me le rappeler…",
  "reminders_pending_summary":
      "{count, plural, =0{Aucun rappel en attente} one{{count} en attente} other{{count} en attente}}",
  "reminders_sheet_title": "Me rappeler ce message",
  "reminders_in_20_min": "Dans 20 minutes",
  "reminders_in_1_hour": "Dans 1 heure",
  "reminders_in_3_hours": "Dans 3 heures",
  "reminders_tomorrow_morning": "Demain matin",
  "reminders_pick_date_time": "Choisir la date et l’heure…",
  "reminders_set_confirmation": "Rappel défini.",
  "reminders_due_now": "Maintenant",
  "reminders_in_minutes":
      "{count, plural, one{Dans {count} min} other{Dans {count} min}}",
  "reminders_in_hours":
      "{count, plural, one{Dans {count} h} other{Dans {count} h}}",
  "reminders_empty":
      "Aucun rappel pour l’instant.\nAppuyez longuement sur un message et choisissez « Me le rappeler ».",
  "reminders_fallback_title": "Rappel de message",
  "retention_this_room": "ce salon",
  "retention_title": "Messages éphémères",
  "retention_subtitle_after": "Les messages disparaissent après {duration}",
  "retention_banner_text": "Messages éphémères : {duration}",
  "retention_duration_days":
      "{count, plural, one{{count} jour} other{{count} jours}}",
  "retention_duration_hours":
      "{count, plural, one{{count} heure} other{{count} heures}}",
  "retention_duration_minutes":
      "{count, plural, one{{count} minute} other{{count} minutes}}",
  "retention_load_error": "Impossible de lire le paramètre actuel.",
  "retention_custom_hours_error":
      "Saisissez un nombre d’heures compris entre 1 et 8760.",
  "retention_save_error":
      "Enregistrement impossible. Vérifiez vos autorisations et réessayez.",
  "retention_room_intro":
      "Les messages de {room} disparaissent après la durée choisie.",
  "retention_custom": "Personnalisée",
  "retention_hours_label": "Heures",
  "retention_hours_suffix": "heures",
  "retention_disclaimer":
      "La disparition des messages n’est pas garantie. Votre serveur d’accueil supprime les anciens événements et Parallax les masque ici, mais d’autres clients, des serveurs fédérés et des captures d’écran peuvent en conserver des copies. Ne comptez pas sur cette fonction pour des secrets sensibles.",
  "stories_not_signed_in": "Non connecté",
  "stories_encryption_required":
      "Configurez le chiffrement avant de publier une story.",
  "stories_my_story_room_name": "Ma story",
  "stories_session_changed": "La session a changé",
  "stories_story_label": "Story",
  "stories_write_first": "Écrivez d’abord une story.",
  "stories_your_story": "Votre story",
  "stories_pick_photo_error": "Impossible de choisir cette photo.",
  "stories_empty_post_error": "Écrivez une story ou ajoutez d’abord une photo.",
  "stories_post_error": "Impossible de publier votre story. Réessayez.",
  "stories_new_title": "Nouvelle story",
  "stories_hint": "Partagez un moment…",
  "stories_remove_photo": "Supprimer la photo",
  "stories_add_photo": "Ajouter une photo",
  "stories_privacy_note":
      "Les stories disparaissent au bout de 24 heures. Elles sont chiffrées de bout en bout et visibles uniquement par les personnes avec qui vous les partagez.",
  "stories_posting": "Publication…",
  "stories_post_button": "Publier la story",
  "stories_add_story": "Ajouter une story",
  "stories_title": "Stories",
  "stories_toggle_subtitle":
      "Afficher les photos et textes de 24 heures en haut de votre boîte de réception",
  "stories_load_error": "Impossible de charger les stories.",
  "stories_no_active": "Aucune story active",
  "transcription_unavailable":
      "La transcription sur l’appareil n’est pas disponible ici.",
  "transcription_mic_permission_needed":
      "La reconnaissance vocale d’Android a besoin d’accéder au micro, même si rien n’est enregistré.",
  "transcription_no_recognizer":
      "Cet appareil ne dispose pas de reconnaissance vocale locale.",
  "transcription_no_speech": "Aucune parole reconnue.",
  "transcription_language_unavailable": "{reason}. Réessayez un peu plus tard.",
  "transcription_language_fallback": "Cette langue n’est pas disponible",
  "transcription_failed": "Impossible de transcrire ce message.",
  "transcription_transcribe": "Transcrire",
  "transcription_working": "Transcription…",
  "transcription_semantics_label": "Transcription : {text}",
  "translation_unavailable":
      "La traduction sur l’appareil n’est pas disponible ici.",
  "translation_detect_failed": "Échec de la détection de la langue.",
  "translation_no_result": "Aucune traduction obtenue.",
  "translation_failed": "Échec de la traduction.",
  "translation_lang_en": "Anglais",
  "translation_lang_es": "Espagnol",
  "translation_lang_fr": "Français",
  "translation_lang_de": "Allemand",
  "translation_lang_pt": "Portugais",
  "translation_lang_it": "Italien",
  "translation_lang_nl": "Néerlandais",
  "translation_lang_ja": "Japonais",
  "translation_lang_zh": "Chinois",
  "translation_lang_ru": "Russe",
  "translation_lang_ar": "Arabe",
  "translation_lang_hi": "Hindi",
  "translation_translate": "Traduire",
  "translation_consent_title": "Traduction sur l’appareil",
  "translation_consent_body":
      "La traduction s’effectue entièrement sur votre téléphone. La première fois que vous traduisez dans une langue, un petit modèle (~30 Mo) est téléchargé. Vos messages ne quittent jamais l’appareil.",
  "translation_failed_retry": "Échec de la traduction. Réessayez.",
  "translation_into": "Vers",
  "translation_working": "Traduction…",
  "user_status_expiry_never": "Ne pas effacer",
  "user_status_expiry_1_hour": "1 heure",
  "user_status_expiry_4_hours": "4 heures",
  "user_status_expiry_today": "Aujourd’hui",
  "user_status_label": "Statut",
  "user_status_set_prompt": "Définir un statut ou une note",
  "user_status_title": "Votre statut",
  "user_status_hint": "Quoi de neuf ?",
  "user_status_clear_after": "Effacer après",
  "user_status_save": "Enregistrer le statut",
  "widgets_host_title": "Applications et widgets",
  "widgets_host_count_summary":
      "{count, plural, =0{Intégrations et widgets personnalisés} one{{count} widget} other{{count} widgets}}",
  "widgets_host_this_room": "ce salon",
  "widgets_host_add_title": "Ajouter un widget",
  "widgets_host_name_label": "Nom",
  "widgets_host_url_label": "URL HTTPS",
  "widgets_host_personal_title": "Seulement pour moi",
  "widgets_host_personal_subtitle":
      "Sinon, ajouté pour toutes les personnes du salon",
  "widgets_host_invalid_input": "Saisissez un nom et une URL HTTPS valide.",
  "widgets_host_add_error":
      "Impossible d’ajouter le widget. Vérifiez vos autorisations.",
  "widgets_host_remove_error": "Impossible de supprimer le widget.",
  "widgets_host_empty":
      "Aucun widget pour l’instant.\nAjoutez une intégration ou un widget personnalisé avec le bouton +.",
  "widgets_host_host_personal": "{host} · seulement pour moi",
  "widgets_host_load_error": "Impossible de charger le widget.",
  "widgets_host_consent_room_title":
      "Autoriser ce widget à lire les informations du salon ?",
  "widgets_host_consent_room_body":
      "Le widget « {name} » souhaite interagir avec ce salon. N’accordez l’accès qu’aux widgets de confiance.",
  "widgets_host_consent_openid_title":
      "Partager le jeton de votre compte avec ce widget ?",
  "widgets_host_consent_openid_body":
      "Le widget « {name} » demande un jeton OpenID qui identifie votre compte. N’approuvez que des widgets de confiance.",
  "widgets_host_deny": "Refuser",
  "widgets_host_allow": "Autoriser",
  "widgets_host_sandbox_banner":
      "Widget isolé — l’accès est refusé tant que vous ne l’avez pas approuvé.",
  "live_loc_am": "am",
  "live_loc_background_note":
      "Parallax continue le partage en arrière-plan et affiche une notification jusqu’à ce que vous l’arrêtiez ou que le temps soit écoulé.",
  "live_loc_card_live_ends": "Position en direct · se termine {time}",
  "live_loc_choose_duration":
      "Choisissez la durée de partage de votre position en direct.",
  "live_loc_date_time": "{day}/{month} {time}",
  "live_loc_disclaimer":
      "L’historique de votre position en direct sera conservé dans le salon et restera visible par les membres après la fin de la session.",
  "live_loc_duration_15m": "15 minutes",
  "live_loc_duration_1h": "1 heure",
  "live_loc_duration_8h": "8 heures",
  "live_loc_ended": "Position en direct terminée",
  "live_loc_ends_at": "Se termine {time}",
  "live_loc_first_and_others":
      "{count, plural, one{{name} et 1 autre} other{{name} et {count} autres}}",
  "live_loc_gps_disabled":
      "Activez votre GPS pour utiliser les fonctions de localisation.",
  "live_loc_marker_last": "Dernière position connue de {name}",
  "live_loc_marker_live": "Position en direct de {name}",
  "live_loc_name_you": "{name} (vous)",
  "live_loc_no_maps_app": "Aucune application n’a pu ouvrir cette position.",
  "live_loc_no_permission":
      "Vous n’avez pas l’autorisation de partager votre position en direct dans ce salon",
  "live_loc_nobody_sharing": "Personne ne partage sa position",
  "live_loc_notif_channel": "Partage de position en direct",
  "live_loc_notif_text": "Ouvrez Parallax pour arrêter le partage.",
  "live_loc_notif_title": "Parallax partage votre position en direct",
  "live_loc_on_the_map": "Sur la carte",
  "live_loc_open_in_maps": "Ouvrir dans une app de cartes",
  "live_loc_open_settings": "Ouvrir les paramètres",
  "live_loc_others_sharing":
      "{count, plural, one{1 autre personne partage sa position} other{{count} autres personnes partagent leur position}}",
  "live_loc_people_count":
      "{count, plural, one{1 personne} other{{count} personnes}}",
  "live_loc_people_sharing":
      "{count, plural, one{1 personne partage sa position en direct} other{{count} personnes partagent leur position en direct}}",
  "live_loc_permission_denied":
      "Parallax a besoin d’accéder à votre position pour la partager en direct. Autorisez l’accès lorsqu’il vous est demandé, puis réessayez.",
  "live_loc_permission_denied_forever":
      "Parallax n’a pas l’autorisation d’accéder à votre position. Vous pouvez l’activer dans les Paramètres.",
  "live_loc_permission_unavailable":
      "Parallax n’a pas pu accéder à votre position. Réessayez plus tard.",
  "live_loc_pm": "pm",
  "live_loc_send_retrying":
      "Impossible d’envoyer votre position. Nouvelle tentative…",
  "live_loc_share_action": "Partager ma position en direct",
  "live_loc_shared_other_device": "Partagée depuis un autre appareil",
  "live_loc_show_on_map": "Afficher la position en direct sur la carte",
  "live_loc_start_error":
      "Impossible de démarrer le partage de votre position en direct. Vérifiez votre connexion et réessayez.",
  "live_loc_starting": "Démarrage de la position en direct…",
  "live_loc_stop": "Arrêter",
  "live_loc_stop_error":
      "Impossible d’arrêter le partage de votre position en direct. Vérifiez votre connexion et réessayez.",
  "live_loc_stop_sharing": "Arrêter le partage",
  "live_loc_title": "Position en direct",
  "live_loc_tomorrow_time": "demain {time}",
  "live_loc_two_sharers": "{first} et {second}",
  "live_loc_until_time": "Jusqu’à {time}",
  "live_loc_updated_and_ends": "{updated} · se termine {time}",
  "live_loc_updated_days_ago": "Mise à jour il y a {count} j",
  "live_loc_updated_hours_ago": "Mise à jour il y a {count} h",
  "live_loc_updated_just_now": "Mise à jour à l’instant",
  "live_loc_updated_min_ago": "Mise à jour il y a {count} min",
  "live_loc_waiting": "En attente de la position en direct…",
  "live_loc_you_are_sharing": "Vous partagez votre position en direct",
  "notifs_audio": "Audio",
  "notifs_call_started": "Appel démarré",
  "notifs_channel_calls": "Appels",
  "notifs_channel_calls_desc": "Appels entrants",
  "notifs_channel_messages_desc": "Messages et mentions",
  "notifs_check_battery_error":
      "Impossible de lire l’état de l’optimisation de la batterie.",
  "notifs_check_battery_exempt":
      "Parallax est exclu de l’optimisation de la batterie.",
  "notifs_check_battery_fix": "Exclure",
  "notifs_check_battery_na":
      "Aucune optimisation de la batterie sur cette plateforme.",
  "notifs_check_battery_restricted":
      "Android peut arrêter Parallax en arrière-plan.",
  "notifs_check_battery_title": "Optimisation de la batterie",
  "notifs_check_connection_fix": "Démarrer",
  "notifs_check_connection_na": "Ne s’applique pas à cette plateforme.",
  "notifs_check_connection_running": "La connexion en arrière-plan est active.",
  "notifs_check_connection_stopped":
      "La connexion en arrière-plan n’est pas active.",
  "notifs_check_connection_title": "Connexion en arrière-plan",
  "notifs_check_permission_allowed": "Les notifications sont autorisées.",
  "notifs_check_permission_blocked":
      "Les notifications sont bloquées pour Parallax.",
  "notifs_check_permission_error":
      "Impossible de lire l’état de l’autorisation.",
  "notifs_check_permission_fix": "Autoriser",
  "notifs_check_permission_platform":
      "Géré par la plateforme sur cet appareil.",
  "notifs_check_permission_title": "Autorisation de notification",
  "notifs_check_pushers_count":
      "{count, plural, one{1 service push enregistré sur votre serveur d’accueil.} other{{count} services push enregistrés sur votre serveur d’accueil.}}",
  "notifs_check_pushers_error":
      "Impossible de joindre le serveur d’accueil pour lister les services push.",
  "notifs_check_pushers_none":
      "Aucun service push enregistré — la connexion intégrée distribue les notifications.",
  "notifs_check_pushers_signed_out":
      "Connectez-vous pour vérifier les services push.",
  "notifs_check_pushers_title": "Services push du serveur d’accueil",
  "notifs_conversation": "Conversation",
  "notifs_copy_code": "Copier le code",
  "notifs_copy_number": "Copier le numéro",
  "notifs_file": "Fichier",
  "notifs_image": "Image",
  "notifs_incoming_call": "Appel entrant",
  "notifs_invited_chat": "{sender} vous a invité à discuter",
  "notifs_invited_room": "{sender} vous a invité dans {room}",
  "notifs_location": "📍 Position",
  "notifs_locked_chat": "Discussion verrouillée",
  "notifs_mark_as_read": "Marquer comme lu",
  "notifs_me": "Moi",
  "notifs_missed_call": "Appel manqué",
  "notifs_poll": "Sondage",
  "notifs_poll_ended": "Sondage terminé",
  "notifs_poll_question": "Sondage : {question}",
  "notifs_privacy_note":
      "Les notifications push ne contiennent que les identifiants du salon et de l’événement. Parallax récupère et déchiffre chaque message sur cet appareil avant de l’afficher. Sur un écran de verrouillage sécurisé, Android masque le contenu si vous choisissez de masquer les notifications sensibles dans les paramètres système.",
  "notifs_quick_reply": "Réponse rapide",
  "notifs_quick_reply_failed":
      "Impossible d’envoyer votre réponse. Ouvrez le salon pour réessayer.",
  "notifs_quick_reply_pending":
      "Réponse pas encore envoyée. Ouvrez Parallax pour l’envoyer.",
  "notifs_reacted_with": "A réagi avec {reaction}",
  "notifs_save_error":
      "Impossible d’enregistrer les paramètres de notification.",
  "notifs_show_content_subtitle":
      "Expéditeur, texte du message et nom du salon. Si cette option est désactivée, les notifications indiquent seulement que vous avez un nouveau message.",
  "notifs_show_content_title": "Afficher le contenu des messages",
  "notifs_show_media_subtitle":
      "Photos, stickers et miniatures de vidéos, téléchargés et déchiffrés sur cet appareil.",
  "notifs_show_media_title":
      "Afficher les aperçus de médias dans les notifications",
  "notifs_someone": "Quelqu’un",
  "notifs_started_live_location": "A commencé à partager sa position en direct",
  "notifs_sticker": "Sticker",
  "notifs_summary_count":
      "{count, plural, one{1 notification} other{{count} notifications}}",
  "notifs_test_body": "Si vous voyez ceci, les notifications fonctionnent.",
  "notifs_test_channel_desc":
      "Notifications de test depuis l’écran de dépannage",
  "notifs_test_channel_name": "Test de dépannage",
  "notifs_test_title": "Notification de test Parallax",
  "notifs_troubleshoot_intro":
      "Vérifications en direct de la réception des notifications sur cet appareil.",
  "notifs_troubleshoot_rerun": "Relancer les vérifications",
  "notifs_troubleshoot_send_test": "Envoyer une notification de test",
  "notifs_troubleshoot_sending": "Envoi…",
  "notifs_troubleshoot_subtitle":
      "Vérifier les autorisations, la synchronisation en arrière-plan et les services push",
  "notifs_troubleshoot_title": "Dépanner les notifications",
  "notifs_unavailable_note":
      "Les paramètres de notification ne sont pas disponibles sur cet appareil.",
  "notifs_verification_request": "Demande de vérification",
  "notifs_video": "Vidéo",
  "notifs_voice_message": "Message vocal",
  "platform_accept_invitation": "Accepter l’invitation",
  "platform_cant_open_link": "Parallax ne peut pas ouvrir ce lien.",
  "platform_chat_unavailable": "Cette discussion n’est plus disponible.",
  "platform_direct_chat": "Discussion privée",
  "platform_encrypted": "Chiffré",
  "platform_files_unreadable": "Impossible de lire ces fichiers.",
  "platform_invalid_matrix_link":
      "Saisissez un lien matrix.to ou matrix: vers un salon ou une personne.",
  "platform_invite_accept_error":
      "Impossible d’accepter l’invitation. Réessayez.",
  "platform_join_error":
      "Impossible de rejoindre ce salon. Vérifiez votre connexion et réessayez.",
  "platform_join_forbidden":
      "Vous ne pouvez pas rejoindre ce salon. Une invitation est peut-être nécessaire.",
  "platform_join_not_found": "Ce salon est introuvable depuis votre serveur.",
  "platform_join_room": "Rejoindre le salon",
  "platform_join_space": "Rejoindre l’espace",
  "platform_join_timeout":
      "L’accès au salon prend plus de temps que prévu. Il apparaîtra dans votre liste dès que votre serveur l’aura confirmé.",
  "platform_link_label": "Lien",
  "platform_link_own_account": "Ce lien pointe vers votre propre compte.",
  "platform_link_points_to_message":
      "Ce lien pointe vers un message de ce salon.",
  "platform_links_and_sharing": "Liens et partage",
  "platform_mark_read_error":
      "Impossible de marquer cette conversation comme lue.",
  "platform_marked_as_read": "Marquée comme lue.",
  "platform_matrix_user": "Utilisateur Matrix",
  "platform_member_count":
      "{count, plural, one{1 membre} other{{count} membres}}",
  "platform_no_rooms_match": "Aucun salon ne correspond à « {query} ».",
  "platform_no_rooms_yet":
      "Aucun salon pour le moment. Rejoignez ou démarrez d’abord une conversation.",
  "platform_open_matrix_link": "Ouvrir un lien Matrix",
  "platform_open_matrix_link_subtitle":
      "Collez un lien vers un salon, un message ou un utilisateur",
  "platform_room_alias_unsupported":
      "Les adresses de salon ne peuvent pas être ouvertes dans cette session.",
  "platform_room_fallback": "Salon",
  "platform_room_invite_only":
      "Ce salon est accessible uniquement sur invitation ; vous ne pourrez peut-être pas le rejoindre sans invitation.",
  "platform_room_invited": "Vous avez été invité dans ce salon.",
  "platform_room_link": "Lien du salon",
  "platform_room_not_found":
      "Impossible de trouver {room}. Vérifiez l’adresse ou réessayez plus tard.",
  "platform_search_rooms": "Rechercher des salons",
  "platform_send_another_room": "Ou envoyer dans un autre salon",
  "platform_send_to_room": "Envoyer dans un salon",
  "platform_send_to_target": "Envoyer à {room}",
  "platform_share_dropped_size":
      "{count, plural, one{1 élément ignoré : les fichiers ne doivent pas dépasser 100 Mo, avec un maximum de {max} à la fois.} other{{count} éléments ignorés : les fichiers ne doivent pas dépasser 100 Mo, avec un maximum de {max} à la fois.}}",
  "platform_share_dropped_unreadable":
      "{count, plural, one{1 élément n’a pas pu être lu et sera ignoré.} other{{count} éléments n’ont pas pu être lus et seront ignorés.}}",
  "platform_share_files":
      "{count, plural, one{1 fichier} other{{count} fichiers}}",
  "platform_share_partial_error":
      "Certains éléments n’ont pas pu être partagés.",
  "platform_share_photos":
      "{count, plural, one{1 photo} other{{count} photos}}",
  "platform_share_room_error": "Impossible de partager dans {room}. Réessayez.",
  "platform_share_too_large":
      "Les fichiers à partager ne doivent pas dépasser 100 Mo.",
  "platform_share_unreadable": "Aucun des éléments partagés n’a pu être lu.",
  "platform_share_videos":
      "{count, plural, one{1 vidéo} other{{count} vidéos}}",
  "platform_sharing_desc_android":
      "Partagez des photos, vidéos, fichiers et textes vers Parallax depuis d’autres applications. Le menu de partage d’Android suggère vos discussions les plus récentes, sauf si un PIN de verrouillage de l’écran est défini. Les liens matrix.to et matrix: s’ouvrent aussi ici.",
  "platform_sharing_desc_apple":
      "Sur iPhone et iPad, partagez des photos, vidéos, fichiers et textes vers Parallax depuis la feuille de partage. Sur Mac, le partage par glisser-déposer n’est pas encore disponible. Les liens matrix.to et matrix: s’ouvrent ici dans les deux cas.",
  "platform_sharing_desc_windows":
      "Partagez des photos, vidéos, fichiers et textes vers Parallax en les faisant glisser sur la fenêtre ou en les ouvrant avec Parallax. Vos discussions les plus récentes apparaissent dans la liste de raccourcis de la barre des tâches, sauf si un PIN de verrouillage de l’écran est défini. Les liens matrix.to et matrix: s’ouvrent aussi ici.",
  "platform_space_link": "Lien de l’espace",
  "platform_start_dm_error":
      "Impossible de démarrer cette conversation. Réessayez.",
  "platform_up_android_only":
      "UnifiedPush est disponible uniquement sur Android.",
  "platform_up_choose_distributor":
      "Choisissez le distributeur UnifiedPush à utiliser, puis réactivez les notifications push.",
  "platform_up_distributor_removed":
      "Le distributeur UnifiedPush choisi n’est plus installé. Choisissez-en un autre.",
  "platform_up_endpoint_timeout":
      "Votre distributeur n’a pas fourni de point de terminaison push dans les 30 secondes. Ouvrez-le, vérifiez qu’il est connecté, puis réessayez.",
  "platform_up_fcm_distributor": "Distributeur FCM",
  "platform_up_gateway_unreachable":
      "Impossible de joindre {host} pour vérifier sa passerelle Matrix. Vérifiez votre connexion ou saisissez manuellement l’URL d’une passerelle.",
  "platform_up_invalid_endpoint":
      "Votre distributeur a renvoyé un point de terminaison non valide.",
  "platform_up_no_distributor":
      "Aucun distributeur UnifiedPush n’est installé. Installez-en un, comme ntfy, puis réessayez.",
  "platform_up_no_gateway":
      "Le serveur de votre distributeur ne propose pas de passerelle Matrix. Saisissez l’URL d’une passerelle Matrix (par exemple https://matrix.gateway.unifiedpush.org/_matrix/push/v1/notify) et réessayez.",
  "platform_up_non_https":
      "Votre distributeur a fourni un point de terminaison sans HTTPS. Saisissez manuellement l’URL HTTPS d’une passerelle Matrix.",
  "platform_up_reg_action_required":
      "Votre distributeur requiert votre attention (par exemple, une connexion). Ouvrez-le, puis réessayez.",
  "platform_up_reg_failed":
      "Votre distributeur n’a pas pu enregistrer Parallax. Réessayez.",
  "platform_up_reg_network":
      "Votre distributeur n’a pas pu effectuer l’enregistrement : il n’a pas de connexion réseau. Réessayez lorsque vous serez en ligne.",
  "platform_up_reg_vapid":
      "Ce distributeur exige des clés VAPID, que les passerelles Matrix n’utilisent pas. Choisissez un autre distributeur.",
  "platform_up_turned_off": "Les notifications push ont été désactivées.",
  "platform_up_unregistered":
      "Votre distributeur UnifiedPush a supprimé l’enregistrement de Parallax. Réactivez les notifications push pour l’enregistrer à nouveau.",
  "platform_window_maximize": "Agrandir",
  "platform_window_minimize": "Réduire",
  "platform_window_restore": "Restaurer",
  "scheduled_am": "AM",
  "scheduled_cancel_dialog_body": "Il ne sera pas envoyé.",
  "scheduled_cancel_dialog_title": "Annuler ce message programmé ?",
  "scheduled_cancel_message": "Annuler le message",
  "scheduled_cancelled": "Message programmé annulé.",
  "scheduled_count":
      "{count, plural, one{1 message programmé} other{{count} messages programmés}}",
  "scheduled_date_time": "{weekday} {day} {month}, {time}",
  "scheduled_date_year_time": "{weekday} {day} {month} {year}, {time}",
  "scheduled_duration_days":
      "{count, plural, one{1 jour} other{{count} jours}}",
  "scheduled_duration_hours":
      "{count, plural, one{1 heure} other{{count} heures}}",
  "scheduled_duration_minutes":
      "{count, plural, one{1 minute} other{{count} minutes}}",
  "scheduled_duration_seconds":
      "{count, plural, one{1 seconde} other{{count} secondes}}",
  "scheduled_empty": "Aucun message programmé dans ce salon.",
  "scheduled_encrypted_list_note":
      "Les messages chiffrés l’ont été au moment où vous les avez programmés. Les personnes arrivées ensuite ne pourront pas les lire.",
  "scheduled_encrypted_note":
      "Chiffré dès maintenant. Les personnes qui rejoignent le salon après la programmation ne pourront pas le lire.",
  "scheduled_err_cant_reschedule":
      "Ce message ne peut pas être reprogrammé depuis cet appareil.",
  "scheduled_err_empty": "Écrivez d’abord un message.",
  "scheduled_err_encryption_unavailable":
      "Le chiffrement n’est pas disponible pour le moment ; rien n’a donc été programmé.",
  "scheduled_err_future": "Choisissez une heure à venir.",
  "scheduled_err_generic": "Impossible de programmer ce message. Réessayez.",
  "scheduled_err_invalid_response":
      "Votre serveur d’accueil a donné une réponse inattendue. Consultez la liste des messages programmés avant de réessayer.",
  "scheduled_err_limited":
      "Votre serveur d’accueil n’accepte plus de messages programmés pour le moment. Réessayez plus tard ou annulez-en un dont vous n’avez plus besoin.",
  "scheduled_err_max_delay":
      "Votre serveur d’accueil ne permet de programmer des messages que jusqu’à {duration} à l’avance.",
  "scheduled_err_no_edits":
      "Les modifications ne peuvent pas être programmées.",
  "scheduled_err_not_found": "Ce message a déjà été envoyé ou annulé.",
  "scheduled_err_not_in_room": "Vous n’êtes plus dans ce salon.",
  "scheduled_err_probe_failed":
      "Impossible de vérifier si votre serveur d’accueil prend en charge les messages programmés.",
  "scheduled_err_reply_unavailable":
      "Le message auquel vous répondez n’est plus disponible.",
  "scheduled_err_reschedule_both":
      "L’original a déjà été envoyé et la nouvelle copie est toujours programmée. Annulez-la depuis la liste.",
  "scheduled_err_reschedule_original_remaining":
      "Reprogrammé, mais l’original est toujours programmé. Annulez-le depuis la liste.",
  "scheduled_err_sent_immediately":
      "Votre serveur d’accueil a envoyé ce message immédiatement au lieu de le programmer.",
  "scheduled_err_too_far":
      "C’est au-delà de ce que permet votre serveur d’accueil. Choisissez une heure plus proche.",
  "scheduled_err_unsupported":
      "Votre serveur d’accueil ne prend pas en charge les messages programmés.",
  "scheduled_err_within_year": "Choisissez une heure dans l’année à venir.",
  "scheduled_keep": "Conserver",
  "scheduled_message_fallback": "Message programmé",
  "scheduled_month_apr": "avr.",
  "scheduled_month_aug": "août",
  "scheduled_month_dec": "déc.",
  "scheduled_month_feb": "févr.",
  "scheduled_month_jan": "janv.",
  "scheduled_month_jul": "juil.",
  "scheduled_month_jun": "juin",
  "scheduled_month_mar": "mars",
  "scheduled_month_may": "mai",
  "scheduled_month_nov": "nov.",
  "scheduled_month_oct": "oct.",
  "scheduled_month_sep": "sept.",
  "scheduled_next": "Prochain : {time}",
  "scheduled_pick_date_time": "Choisir la date et l’heure…",
  "scheduled_pm": "PM",
  "scheduled_preset_30m": "Dans 30 minutes",
  "scheduled_preset_monday": "Lundi, 9 h",
  "scheduled_preset_tomorrow": "Demain, 9 h",
  "scheduled_preset_tonight": "Ce soir, 18 h",
  "scheduled_preset_too_far":
      "Au-delà de ce que permet votre serveur d’accueil",
  "scheduled_preview_unavailable":
      "L’aperçu du message n’est pas disponible sur cet appareil.",
  "scheduled_refresh_failed":
      "Impossible d’actualiser depuis votre serveur d’accueil. Affichage des données enregistrées sur cet appareil.",
  "scheduled_reschedule": "Reprogrammer",
  "scheduled_rescheduled_for": "Reprogrammé : {time}.",
  "scheduled_scheduled_for": "Programmé : {time}.",
  "scheduled_send_at": "Heure d’envoi",
  "scheduled_send_later": "Envoyer plus tard",
  "scheduled_send_later_ellipsis": "Envoyer plus tard…",
  "scheduled_send_now": "Envoyer maintenant",
  "scheduled_send_on": "Date d’envoi",
  "scheduled_sending_eyebrow": "Envoi",
  "scheduled_sent": "Message envoyé.",
  "scheduled_title": "Messages programmés",
  "scheduled_today_time": "Aujourd’hui, {time}",
  "scheduled_tomorrow_time": "Demain, {time}",
  "scheduled_unconfirmed": "Pas encore confirmé par votre serveur d’accueil.",
  "scheduled_undo_seconds_short": "{seconds} s",
  "scheduled_undo_send_off_desc": "Les messages sont envoyés immédiatement.",
  "scheduled_undo_send_on_desc":
      "{seconds, plural, one{Les messages attendent 1 seconde avant d’être envoyés, pour que vous puissiez les annuler. Ils partent immédiatement si vous quittez l’application.} other{Les messages attendent {seconds} secondes avant d’être envoyés, pour que vous puissiez les annuler. Ils partent immédiatement si vous quittez l’application.}}",
  "scheduled_undo_send_title": "Annuler l’envoi",
  "scheduled_weekday_fri": "ven.",
  "scheduled_weekday_mon": "lun.",
  "scheduled_weekday_sat": "sam.",
  "scheduled_weekday_sun": "dim.",
  "scheduled_weekday_thu": "jeu.",
  "scheduled_weekday_tue": "mar.",
  "scheduled_weekday_wed": "mer.",
  "threads_account_changed": "Le compte a changé. Rouvrez ce salon.",
  "threads_browse_subtitle": "Parcourir tous les fils de ce salon",
  "threads_empty_all":
      "Aucun fil dans ce salon pour le moment. Lancez-en un depuis n’importe quel message.",
  "threads_empty_mine":
      "Vous n’avez encore participé à aucun fil dans ce salon.",
  "threads_filter_all": "Tous les fils",
  "threads_filter_mine": "Mes fils",
  "threads_in_room_semantics": "Fils de {room}",
  "threads_jump_to_latest": "Aller au plus récent",
  "threads_jump_to_latest_error":
      "Impossible de charger les derniers messages.",
  "threads_jumped_to_message": "Vous êtes arrivé à ce message",
  "threads_load_error": "Impossible de charger les fils. Réessayez.",
  "threads_load_more": "Charger plus de fils",
  "threads_load_more_error": "Impossible de charger plus de fils.",
  "threads_open_semantics": "Ouvrir le fil, {count}",
  "threads_preview_audio": "Audio",
  "threads_preview_file": "Fichier",
  "threads_preview_image": "Image",
  "threads_preview_location": "Position",
  "threads_preview_poll": "Sondage",
  "threads_preview_sticker": "Autocollant",
  "threads_preview_video": "Vidéo",
  "threads_preview_voice": "Message vocal",
  "threads_reply_count":
      "{count, plural, one{1 réponse} other{{count} réponses}}",
  "threads_search_clear_body":
      "Les messages déjà indexés sur cet appareil sont supprimés. Les nouveaux messages seront à nouveau indexés tant que la recherche sur l’appareil est activée.",
  "threads_search_clear_button": "Effacer l’index de recherche",
  "threads_search_clear_error": "Impossible d’effacer l’index de recherche.",
  "threads_search_clear_title": "Effacer l’index de recherche de l’appareil ?",
  "threads_search_eyebrow": "Recherche de messages",
  "threads_search_off_body":
      "Cette action supprime l’index de recherche stocké sur cet appareil. Les messages chiffrés n’apparaîtront plus dans la recherche de messages.",
  "threads_search_off_title": "Désactiver la recherche sur l’appareil ?",
  "threads_search_privacy_note":
      "Les messages chiffrés ne peuvent pas être recherchés sur le serveur ; Parallax conserve donc un index de recherche des messages déchiffrés par cet appareil. L’index ne quitte jamais cet appareil. Comme les messages stockés par Parallax, il est conservé sans chiffrement dans l’espace de stockage privé de l’application et supprimé lorsque vous vous déconnectez ou désactivez cette option. Seuls les messages reçus pendant qu’elle est activée sont indexés.",
  "threads_search_toggle_error":
      "Impossible de modifier la recherche sur l’appareil.",
  "threads_search_toggle_subtitle":
      "Inclure les salons chiffrés dans la recherche de messages",
  "threads_search_toggle_title": "Rechercher dans l’historique de cet appareil",
  "threads_search_turn_off": "Désactiver",
  "threads_title": "Fils",
  "threads_unable_to_decrypt": "🔒 Impossible de déchiffrer ce message",
  "threads_unavailable": "Les fils ne sont pas disponibles pour ce compte.",
  "threads_unread_replies": "Réponses non lues",
  "threads_unsupported":
      "Ce serveur d’accueil ne fournit pas de liste de fils. Ouvrez plutôt un fil depuis son message dans le salon.",
  "threads_weekday_fri": "ven.",
  "threads_weekday_mon": "lun.",
  "threads_weekday_sat": "sam.",
  "threads_weekday_sun": "dim.",
  "threads_weekday_thu": "jeu.",
  "threads_weekday_tue": "mar.",
  "threads_weekday_wed": "mer.",
  "threads_yesterday": "Hier",
  "composer_chat_effects": "Effets de discussion",
  "composer_create_link": "Créer un lien",
  "composer_edit_link": "Modifier le lien",
  "composer_effect_confetti_desc": "Envoie le message avec des confettis",
  "composer_effect_fireworks_desc": "Envoie le message avec un feu d’artifice",
  "composer_effect_hearts_desc": "Envoie le message avec des cœurs",
  "composer_effect_rainfall_desc": "Envoie le message avec de la pluie",
  "composer_effect_snowfall_desc": "Envoie le message avec de la neige",
  "composer_effect_space_invaders_desc":
      "Envoie le message avec un effet spatial",
  "composer_format_bold": "Mettre en gras",
  "composer_format_bullet_list": "Activer/désactiver la liste à puces",
  "composer_format_code_block": "Activer/désactiver le bloc de code",
  "composer_format_indent": "Augmenter le retrait",
  "composer_format_inline_code": "Mettre en code intégré",
  "composer_format_italic": "Mettre en italique",
  "composer_format_link": "Définir un lien",
  "composer_format_numbered_list": "Activer/désactiver la liste numérotée",
  "composer_format_quote": "Activer/désactiver la citation",
  "composer_format_strikethrough": "Barrer",
  "composer_format_underline": "Souligner",
  "composer_format_unindent": "Diminuer le retrait",
  "composer_link_invalid":
      "Saisissez un lien valide commençant par https://, http:// ou mailto:.",
  "composer_link_text_label": "Texte",
  "composer_link_url_label": "Lien",
  "composer_remove_link": "Supprimer le lien",
  "composer_show_chat_effects": "Afficher les effets de discussion",
  "composer_show_chat_effects_subtitle":
      "Lit des animations, comme des confettis, à la réception d’un message tel que /confetti ou 🎉. Désactivé lorsque la réduction des animations est activée sur votre appareil.",
  "composer_slash_arg_message": "<message>",
  "composer_slash_me_desc": "Affiche une action",
  "composer_slash_plain_desc":
      "Envoie un message en texte brut, sans l’interpréter comme du Markdown",
  "composer_slash_prepend_emoticon_desc":
      "Ajoute {emoticon} au début d’un message en texte brut",
  "composer_slash_spoiler_desc": "Envoie le message comme spoiler",
  "composer_slash_unrecognised":
      "Commande non reconnue : /{command}. Commencez votre message par // pour qu’il débute par une barre oblique.",
  "composer_slash_usage": "Utilisation : /{command} {args}",
  "reactions_account_changed_reopen_message":
      "Le compte a changé. Rouvrez ce message.",
  "reactions_account_changed_reopen_room":
      "Le compte a changé. Rouvrez ce salon.",
  "reactions_add_reaction": "Ajouter une réaction",
  "reactions_block_user": "Bloquer l’utilisateur",
  "reactions_block_user_subtitle":
      "Masque les futurs messages de cette personne. Les messages déjà présents sur cet appareil peuvent rester visibles jusqu’au rechargement du salon.",
  "reactions_choose_rooms": "Choisir des salons",
  "reactions_could_not_load_message_retry":
      "Impossible de charger ce message. Appuyez pour réessayer.",
  "reactions_could_not_pin": "Impossible d’épingler ce message.",
  "reactions_could_not_remove_message": "Impossible de supprimer ce message.",
  "reactions_could_not_unpin": "Impossible de désépingler ce message.",
  "reactions_encrypted": "Chiffré",
  "reactions_enter_reason": "Saisissez un motif…",
  "reactions_forward_account_changed":
      "Le compte a changé. Transférez à nouveau depuis le message.",
  "reactions_forward_all_rooms": "Tous les salons",
  "reactions_forward_failed":
      "Impossible de transférer vers {rooms}. Réessayez.",
  "reactions_forward_max_rooms":
      "Vous pouvez transférer vers {max} salons maximum à la fois.",
  "reactions_forward_more_count": "+{count} autres",
  "reactions_forward_no_matches":
      "Aucun salon ne correspond à votre recherche.",
  "reactions_forward_no_rooms":
      "Aucun salon où vous pouvez publier pour l’instant.",
  "reactions_forward_partial_failed":
      "{sentCount, plural, one{Transfert impossible vers {rooms}. Envoyé à {sentCount} autre salon. Réessayez.} other{Transfert impossible vers {rooms}. Envoyé à {sentCount} autres salons. Réessayez.}}",
  "reactions_forward_suggestions": "Suggestions",
  "reactions_forward_title":
      "{count, plural, one{Transférer le message} other{Transférer {count} messages}}",
  "reactions_forward_to_rooms":
      "{count, plural, one{Transférer vers {count} salon} other{Transférer vers {count} salons}}",
  "reactions_forwarded": "Transféré",
  "reactions_forwarded_count":
      "{count, plural, one{{count} message transféré} other{{count} messages transférés}}",
  "reactions_forwarding": "Transfert…",
  "reactions_load_failed":
      "Impossible de charger la liste des réactions. Les totaux ci-dessus proviennent de cet appareil.",
  "reactions_loading_message": "Chargement du message…",
  "reactions_message_from": "Message de {sender}",
  "reactions_message_not_available": "Message indisponible",
  "reactions_no_details": "Aucun détail pour cette réaction pour l’instant.",
  "reactions_not_encrypted": "Non chiffré",
  "reactions_pin": "Épingler",
  "reactions_pinned_empty_subtitle":
      "Appuyez longuement sur un message et choisissez « Épingler » pour l’ajouter ici.",
  "reactions_pinned_empty_title":
      "Épinglez les messages importants pour les retrouver facilement",
  "reactions_pinned_message": "Message épinglé",
  "reactions_pinned_message_of": "Message épinglé · {current} sur {total}",
  "reactions_pinned_messages": "Messages épinglés",
  "reactions_pinned_messages_title":
      "{count, plural, =0{Messages épinglés} one{{count} message épinglé} other{{count} messages épinglés}}",
  "reactions_pinned_options": "Options du message épinglé",
  "reactions_preview_audio": "Audio",
  "reactions_preview_file": "Fichier",
  "reactions_preview_image": "Image",
  "reactions_preview_location": "Position",
  "reactions_preview_poll": "Sondage",
  "reactions_preview_sticker": "Sticker",
  "reactions_preview_undecryptable": "Impossible de déchiffrer ce message",
  "reactions_preview_video": "Vidéo",
  "reactions_preview_voice": "Message vocal",
  "reactions_quick_mode_manual": "Manuel",
  "reactions_quick_mode_manual_desc":
      "Une liste que vous choisissez vous-même.",
  "reactions_quick_mode_most_used": "Les plus utilisées",
  "reactions_quick_mode_most_used_desc":
      "Vos réactions les plus utilisées, de gauche à droite.",
  "reactions_quick_mode_recent": "Récentes",
  "reactions_quick_mode_recent_desc":
      "Vos réactions utilisées le plus récemment en premier.",
  "reactions_quick_reactions": "Réactions rapides",
  "reactions_quick_reactions_footer":
      "La rangée d’emojis affichée lorsque vous appuyez longuement sur un message.",
  "reactions_reason_optional": "Motif (facultatif)",
  "reactions_remove_message_body":
      "Le message sera supprimé pour toutes les personnes du salon.",
  "reactions_remove_message_title": "Supprimer le message ?",
  "reactions_report_content": "Signaler le contenu",
  "reactions_report_helper":
      "Ce message sera signalé à votre fournisseur de compte. Il ne pourra lire aucun message chiffré.",
  "reactions_report_reason_hint": "Motif du signalement de ce contenu",
  "reactions_report_send_failed":
      "Impossible d’envoyer ce signalement. Réessayez.",
  "reactions_report_submitted": "Signalement envoyé",
  "reactions_report_submitted_block_failed":
      "Signalement envoyé, mais impossible de bloquer cet utilisateur.",
  "reactions_report_submitted_blocked":
      "Signalement envoyé. Utilisateur bloqué.",
  "reactions_search_emoji": "Rechercher un emoji",
  "reactions_search_rooms": "Rechercher des salons",
  "reactions_select_messages": "Sélectionner des messages",
  "reactions_selected_of_max": "{selected} sélectionnés sur {max} maximum",
  "reactions_send_report": "Envoyer le signalement",
  "reactions_sender_you": "{name} (vous)",
  "reactions_sending": "Envoi…",
  "reactions_title": "Réactions",
  "reactions_unable_to_decrypt_lock": "🔒 Impossible de déchiffrer ce message",
  "reactions_unpin": "Désépingler",
  "reactions_view_all": "Tout afficher",
  "rich_timeline_call": "Appel",
  "rich_timeline_check_link_body":
      "Le lien {text} vous dirige vers un autre site : {target}\n\nVoulez-vous vraiment continuer ?",
  "rich_timeline_check_link_title": "Vérifiez ce lien",
  "rich_timeline_copy_kind_code": "Code",
  "rich_timeline_copy_kind_ip": "Adresse IP",
  "rich_timeline_copy_kind_phone": "Numéro de téléphone",
  "rich_timeline_copy_link": "Copier le lien vers le message",
  "rich_timeline_copy_text": "Copier le texte",
  "rich_timeline_could_not_open_link": "Impossible d’ouvrir ce lien.",
  "rich_timeline_could_not_start_call": "Impossible de démarrer l’appel.",
  "rich_timeline_date_day_month": "{day} {month}",
  "rich_timeline_date_day_month_year": "{day} {month} {year}",
  "rich_timeline_date_weekday_day_month": "{weekday} {day} {month}",
  "rich_timeline_decrypted_source_note":
      "Contenu déchiffré affiché, avec les modifications appliquées.",
  "rich_timeline_details_summary": "Détails",
  "rich_timeline_jump_to_latest": "Aller aux derniers messages",
  "rich_timeline_link_copied": "Lien copié",
  "rich_timeline_mention_everyone": "Tout le monde",
  "rich_timeline_message_copied": "Message copié",
  "rich_timeline_month_apr": "avril",
  "rich_timeline_month_aug": "août",
  "rich_timeline_month_dec": "décembre",
  "rich_timeline_month_feb": "février",
  "rich_timeline_month_jan": "janvier",
  "rich_timeline_month_jul": "juillet",
  "rich_timeline_month_jun": "juin",
  "rich_timeline_month_mar": "mars",
  "rich_timeline_month_may": "mai",
  "rich_timeline_month_nov": "novembre",
  "rich_timeline_month_oct": "octobre",
  "rich_timeline_month_sep": "septembre",
  "rich_timeline_read_by_many":
      "{others, plural, one{Lu par {first}, {second} et {others} autre} other{Lu par {first}, {second} et {others} autres}}",
  "rich_timeline_read_by_one": "Lu par {name}",
  "rich_timeline_read_by_two": "Lu par {first} et {second}",
  "rich_timeline_removed_messages":
      "{count, plural, one{{count} message supprimé} other{{count} messages supprimés}}",
  "rich_timeline_role_admin": "administrateur",
  "rich_timeline_role_member": "membre",
  "rich_timeline_role_moderator": "modérateur",
  "rich_timeline_room_changes":
      "{count, plural, one{{count} modification du salon} other{{count} modifications du salon}}",
  "rich_timeline_room_pill_fallback": "Salon",
  "rich_timeline_sent": "Envoyé",
  "rich_timeline_show_read_receipts": "Afficher tous les accusés de lecture",
  "rich_timeline_state_accepted_invite": "{target} a accepté l’invitation",
  "rich_timeline_state_allowed_guests":
      "{sender} a autorisé les invités à rejoindre le salon",
  "rich_timeline_state_avatar_changed_too":
      "{change} (l’avatar a aussi été modifié)",
  "rich_timeline_state_banned": "{sender} a banni {target}",
  "rich_timeline_state_cancelled_knock":
      "{sender} ne souhaite plus rejoindre le salon",
  "rich_timeline_state_changed_avatar": "{sender} a changé d’avatar",
  "rich_timeline_state_changed_display_name":
      "{sender} a changé son nom affiché de {oldName} en {newName}",
  "rich_timeline_state_changed_permissions":
      "{sender} a modifié les autorisations du salon",
  "rich_timeline_state_changed_pins":
      "{sender} a modifié les messages épinglés",
  "rich_timeline_state_changed_room_avatar":
      "{sender} a changé l’avatar du salon",
  "rich_timeline_state_changed_room_name":
      "{sender} a renommé le salon : {name}",
  "rich_timeline_state_changed_server_acl":
      "{sender} a modifié les règles d’accès des serveurs pour ce salon",
  "rich_timeline_state_changed_topic": "{sender} a changé le sujet : {topic}",
  "rich_timeline_state_created_room": "{sender} a créé le salon",
  "rich_timeline_state_demoted": "Le rôle de {name} a été abaissé à {role}",
  "rich_timeline_state_encryption_enabled": "Chiffrement activé",
  "rich_timeline_state_granted_access": "{sender} a accordé l’accès à {target}",
  "rich_timeline_state_history_changed":
      "{sender} a changé qui peut lire l’historique du salon",
  "rich_timeline_state_history_invited":
      "{sender} a rendu le futur historique visible par tous les membres du salon, à partir de leur invitation",
  "rich_timeline_state_history_joined":
      "{sender} a rendu le futur historique visible par tous les membres du salon, à partir de leur arrivée",
  "rich_timeline_state_history_shared":
      "{sender} a rendu le futur historique visible par tous les membres du salon",
  "rich_timeline_state_history_world":
      "{sender} a rendu le futur historique visible par tout le monde",
  "rich_timeline_state_invited": "{sender} a invité {target}",
  "rich_timeline_state_invited_you": "{sender} vous a invité",
  "rich_timeline_state_join_changed":
      "{sender} a changé qui peut rejoindre ce salon",
  "rich_timeline_state_join_invite":
      "{sender} a rendu le salon accessible sur invitation uniquement",
  "rich_timeline_state_join_knock":
      "{sender} a rendu l’accès au salon possible sur demande",
  "rich_timeline_state_join_public":
      "{sender} a rendu le salon public pour toute personne connaissant le lien",
  "rich_timeline_state_join_restricted": "{sender} a limité l’accès à ce salon",
  "rich_timeline_state_joined": "{sender} a rejoint le salon",
  "rich_timeline_state_left": "{sender} a quitté le salon",
  "rich_timeline_state_no_changes": "{sender} n’a rien modifié",
  "rich_timeline_state_pinned": "{sender} a épinglé un message",
  "rich_timeline_state_power_level_changed":
      "Le niveau de pouvoir de {name} est désormais {level}",
  "rich_timeline_state_prevented_guests":
      "{sender} a empêché les invités de rejoindre le salon",
  "rich_timeline_state_promoted": "Le rôle de {name} a été élevé à {role}",
  "rich_timeline_state_rejected_invite": "{target} a refusé l’invitation",
  "rich_timeline_state_rejected_knock":
      "{sender} a refusé la demande de {target}",
  "rich_timeline_state_rejected_your_knock": "{sender} a refusé votre demande",
  "rich_timeline_state_removed_alias":
      "{sender} a supprimé l’adresse principale de ce salon",
  "rich_timeline_state_removed_display_name":
      "{sender} a supprimé son nom affiché (c’était {oldName})",
  "rich_timeline_state_removed_member": "{sender} a expulsé {target}",
  "rich_timeline_state_removed_room_avatar":
      "{sender} a supprimé l’avatar du salon",
  "rich_timeline_state_removed_room_name":
      "{sender} a supprimé le nom du salon",
  "rich_timeline_state_removed_topic": "{sender} a supprimé le sujet du salon",
  "rich_timeline_state_requested_join": "{sender} demande à rejoindre le salon",
  "rich_timeline_state_revoked_invite":
      "{sender} a révoqué l’invitation de {target} à rejoindre le salon",
  "rich_timeline_state_room_replaced":
      "Ce salon a été remplacé et n’est plus actif",
  "rich_timeline_state_set_alias":
      "{sender} a défini {alias} comme adresse principale de ce salon",
  "rich_timeline_state_set_display_name":
      "{sender} a défini son nom affiché : {newName}",
  "rich_timeline_state_unbanned": "{sender} a levé le bannissement de {target}",
  "rich_timeline_state_unpinned": "{sender} a désépinglé un message",
  "rich_timeline_state_you_accepted_invite": "Vous avez accepté l’invitation",
  "rich_timeline_state_you_allowed_guests":
      "Vous avez autorisé les invités à rejoindre le salon",
  "rich_timeline_state_you_allowed_join":
      "Vous avez autorisé {target} à rejoindre le salon",
  "rich_timeline_state_you_banned": "Vous avez banni {target}",
  "rich_timeline_state_you_cancelled_knock": "Vous avez annulé votre demande",
  "rich_timeline_state_you_changed_avatar": "Vous avez changé d’avatar",
  "rich_timeline_state_you_changed_display_name":
      "Vous avez changé votre nom affiché de {oldName} en {newName}",
  "rich_timeline_state_you_changed_permissions":
      "Vous avez modifié les autorisations du salon",
  "rich_timeline_state_you_changed_pins":
      "Vous avez modifié les messages épinglés",
  "rich_timeline_state_you_changed_room_avatar":
      "Vous avez changé l’avatar du salon",
  "rich_timeline_state_you_changed_room_name":
      "Vous avez renommé le salon : {name}",
  "rich_timeline_state_you_changed_server_acl":
      "Vous avez modifié les règles d’accès des serveurs pour ce salon",
  "rich_timeline_state_you_changed_topic":
      "Vous avez changé le sujet : {topic}",
  "rich_timeline_state_you_created_room": "Vous avez créé le salon",
  "rich_timeline_state_you_history_changed":
      "Vous avez changé qui peut lire l’historique du salon",
  "rich_timeline_state_you_history_invited":
      "Vous avez rendu le futur historique visible par tous les membres du salon, à partir de leur invitation",
  "rich_timeline_state_you_history_joined":
      "Vous avez rendu le futur historique visible par tous les membres du salon, à partir de leur arrivée",
  "rich_timeline_state_you_history_shared":
      "Vous avez rendu le futur historique visible par tous les membres du salon",
  "rich_timeline_state_you_history_world":
      "Vous avez rendu le futur historique visible par tout le monde",
  "rich_timeline_state_you_invited": "Vous avez invité {target}",
  "rich_timeline_state_you_join_changed":
      "Vous avez changé qui peut rejoindre ce salon",
  "rich_timeline_state_you_join_invite":
      "Vous avez rendu le salon accessible sur invitation uniquement",
  "rich_timeline_state_you_join_knock":
      "Vous avez rendu l’accès au salon possible sur demande",
  "rich_timeline_state_you_join_public":
      "Vous avez rendu le salon public pour toute personne connaissant le lien",
  "rich_timeline_state_you_join_restricted":
      "Vous avez limité l’accès à ce salon",
  "rich_timeline_state_you_joined": "Vous avez rejoint le salon",
  "rich_timeline_state_you_left": "Vous avez quitté le salon",
  "rich_timeline_state_you_no_changes": "Vous n’avez rien modifié",
  "rich_timeline_state_you_pinned": "Vous avez épinglé un message",
  "rich_timeline_state_you_prevented_guests":
      "Vous avez empêché les invités de rejoindre le salon",
  "rich_timeline_state_you_rejected_invite": "Vous avez refusé l’invitation",
  "rich_timeline_state_you_rejected_knock":
      "Vous avez refusé la demande de {target}",
  "rich_timeline_state_you_removed_alias":
      "Vous avez supprimé l’adresse principale de ce salon",
  "rich_timeline_state_you_removed_display_name":
      "Vous avez supprimé votre nom affiché (c’était {oldName})",
  "rich_timeline_state_you_removed_member": "Vous avez expulsé {target}",
  "rich_timeline_state_you_removed_room_avatar":
      "Vous avez supprimé l’avatar du salon",
  "rich_timeline_state_you_removed_room_name":
      "Vous avez supprimé le nom du salon",
  "rich_timeline_state_you_removed_topic":
      "Vous avez supprimé le sujet du salon",
  "rich_timeline_state_you_requested_join":
      "Vous avez demandé à rejoindre le salon",
  "rich_timeline_state_you_revoked_invite":
      "Vous avez révoqué l’invitation de {target} à rejoindre le salon",
  "rich_timeline_state_you_set_alias":
      "Vous avez défini {alias} comme adresse principale de ce salon",
  "rich_timeline_state_you_set_display_name":
      "Vous avez défini votre nom affiché : {newName}",
  "rich_timeline_state_you_unbanned":
      "Vous avez levé le bannissement de {target}",
  "rich_timeline_state_you_unpinned": "Vous avez désépinglé un message",
  "rich_timeline_today": "Aujourd’hui",
  "rich_timeline_unable_to_decrypt_detail":
      "Déchiffrement impossible. Cet appareil n’a pas encore la clé — elle peut arriver de vos autres appareils ou de la sauvegarde des clés une fois cet appareil vérifié.",
  "rich_timeline_user_removed_messages":
      "{count, plural, one{{who} a supprimé {count} message} other{{who} a supprimé {count} messages}}",
  "rich_timeline_view_source": "Voir la source",
  "rich_timeline_waiting_for_message": "En attente de ce message",
  "rich_timeline_weekday_fri": "vendredi",
  "rich_timeline_weekday_mon": "lundi",
  "rich_timeline_weekday_sat": "samedi",
  "rich_timeline_weekday_sun": "dimanche",
  "rich_timeline_weekday_thu": "jeudi",
  "rich_timeline_weekday_tue": "mardi",
  "rich_timeline_weekday_wed": "mercredi",
  "rich_timeline_yesterday": "Hier",
  "rich_timeline_you_removed_messages":
      "{count, plural, one{Vous avez supprimé {count} message} other{Vous avez supprimé {count} messages}}",
  "timeline_action_failed": "Action impossible : {action}.",
  "timeline_close_message_actions": "Fermer les actions du message",
  "timeline_could_not_jump": "Impossible d’accéder à ce message.",
  "timeline_edited": "(modifié)",
  "timeline_in_reply_to_earlier": "En réponse à un message précédent",
  "timeline_list_and": "{first} et {last}",
  "timeline_load_earlier_messages": "Charger les messages précédents",
  "timeline_reacted_count":
      "{count, plural, one{{count} personne a réagi avec {emoji}{suffix}} other{{count} personnes ont réagi avec {emoji}{suffix}}}",
  "timeline_reacted_with": "{who} · réaction {emoji}{suffix}",
  "timeline_reaction_others":
      "{count, plural, one{{count} autre} other{{count} autres}}",
  "timeline_reply_to_message": "Répondre au message",
  "timeline_you": "Vous",
  "room_default_name": "Discussion",
  "room_draft_save_failed":
      "Impossible d’enregistrer ce brouillon sur cet appareil.",
  "room_chat_theme_title": "Thème de la discussion pour tout le monde",
  "room_chat_theme_desc":
      "Les autres utilisateurs de Parallax dans cette discussion le voient, et la discussion indique qui l’a modifié. Les autres applications n’affichent pas les thèmes. Vos couleurs et votre fond pour cette discussion deviennent son thème.",
  "room_chat_theme_share_colours": "Partager les couleurs de mes bulles",
  "room_chat_theme_share_background": "Partager mon fond",
  "room_chat_theme_share_both": "Partager les deux",
  "room_chat_theme_remove": "Supprimer le thème de la discussion",
  "room_chat_theme_empty_hint":
      "Choisissez d’abord des couleurs de bulles ou un fond pour cette discussion, puis partagez-les ici.",
  "room_chat_theme_set_failed":
      "Impossible de définir le thème de la discussion. Vérifiez que vous êtes en ligne et que vous pouvez envoyer des messages ici.",
  "room_background_update_failed":
      "Impossible de mettre à jour le fond de ce salon.",
  "room_background_fallback_to_chat_theme":
      "Le thème de cette discussion a un fond, qui s’affiche donc maintenant. Supprimez-le dans « Thème de la discussion pour tout le monde… ».",
  "room_load_failed": "Impossible de charger ce salon.",
  "room_send_failed": "Message non envoyé. Réessayez.",
  "room_react_not_allowed":
      "Vous ne pouvez pas réagir aux messages dans ce salon.",
  "room_react_failed": "Impossible de réagir à ce message.",
  "room_action_add_reaction": "Ajouter une réaction",
  "room_action_open_thread": "Ouvrir le fil",
  "room_action_edit_message": "Modifier le message",
  "room_action_more_actions": "Plus d’actions",
  "room_action_more": "Plus",
  "room_action_verify_sender": "Vérifier l’expéditeur",
  "room_action_read_receipts": "Accusés de lecture",
  "room_action_open_media": "Ouvrir le média",
  "room_action_save_attachment": "Enregistrer la pièce jointe",
  "room_action_discard_unsent": "Abandonner le message non envoyé",
  "room_action_delete_message": "Supprimer le message",
  "room_action_less": "Moins",
  "room_action_hook_failed": "Action impossible : {action}.",
  "room_start_verification_failed": "Impossible de démarrer la vérification.",
  "room_discard_unsent_title": "Abandonner le message non envoyé ?",
  "room_delete_message_title": "Supprimer ce message ?",
  "room_discard_unsent_body":
      "Le message non envoyé sera supprimé uniquement de cet appareil.",
  "room_delete_message_body":
      "Le message sera supprimé pour toutes les personnes du salon.",
  "room_discard_action": "Abandonner",
  "room_discard_unsent_failed":
      "Impossible d’abandonner ce message non envoyé.",
  "room_delete_message_failed": "Impossible de supprimer ce message.",
  "room_load_older_failed": "Impossible de charger les messages plus anciens.",
  "room_pending_update_failed":
      "Impossible de mettre à jour ce message en attente.",
  "room_why_not_sent_title": "Pourquoi il n’a pas été envoyé",
  "room_no_error_recorded": "Aucune erreur enregistrée.",
  "room_undo_too_late":
      "Trop tard pour annuler. Ce message est déjà en cours d’envoi.",
  "room_undo_failed": "Impossible d’annuler ce message.",
  "room_undo_attachment_removed":
      "Pièce jointe retirée. Joignez-la de nouveau pour l’envoyer.",
  "room_undo_attachment_removed_caption":
      "Pièce jointe retirée. Sa légende est de retour dans la zone de saisie.",
  "room_channel_read_only":
      "Seuls les administrateurs du canal peuvent publier ici",
  "room_sending_in_seconds": "Envoi dans {seconds} s ·",
  "room_undo_action": "Annuler",
  "room_not_sent_reason": "Non envoyé : {reason}",
  "room_delivery_queued": "En attente",
  "room_delivery_sending": "Envoi…",
  "room_delivery_failed": "Non envoyé",
  "room_delivery_sent": "Envoyé",
  "room_back_to_rooms": "Retour aux salons",
  "room_encryption_not_enabled": "Chiffrement non activé",
  "room_details_tooltip": "Détails du salon",
  "room_background_tooltip": "Arrière-plan du salon",
  "room_this_room": "ce salon",
  "room_menu_bubble_colours": "Couleurs des bulles…",
  "room_menu_choose_background": "Choisir un arrière-plan",
  "room_menu_remove_background": "Supprimer l’arrière-plan",
  "room_menu_chat_theme": "Thème de discussion pour tous…",
  "room_menu_background_device_only":
      "Arrière-plan sur cet appareil uniquement",
  "room_empty_title": "Lancez une belle conversation.",
  "room_empty_sub": "Les messages de ce salon apparaîtront ici.",
  "room_load_earlier_messages": "Charger les messages précédents",
  "room_draft_unavailable":
      "Brouillon enregistré indisponible. Le stockage ne sera pas écrasé.",
  "room_retry_draft": "Réessayer le brouillon",
  "room_typing_users": "En train d’écrire : {users}…",
  "room_photo_gallery": "Galerie de photos",
  "room_editing_preview": "Modification : {body}",
  "room_replying_preview": "Réponse à {sender} : {body}",
  "room_attach_file": "Joindre un fichier",
  "room_attach_photos": "Joindre des photos",
  "room_cancel_reply_or_edit": "Annuler la réponse ou la modification",
  "room_write_message": "Écrivez un message…",
  "room_send_message": "Envoyer le message",
  "room_react_emoji_tooltip": "Réagir avec {emoji}",
  "room_more_reactions_tooltip": "Plus de réactions",
  "invite_accept_failed": "Impossible d’accepter l’invitation.",
  "invite_reject_failed": "Impossible de refuser l’invitation.",
  "invite_default_title": "Invitation",
  "invite_direct_subtitle": "Vous invite à discuter",
  "invite_room_subtitle": "Vous invite à rejoindre le salon",
  "invite_unavailable": "Cette invitation n’est plus disponible.",
  "composer_attachment_empty": "La pièce jointe sélectionnée est vide.",
  "composer_attachments_total_too_large":
      "Ensemble, ces pièces jointes dépassent 200 Mo. Envoyez-en d’abord une partie.",
  "composer_attachment_too_large":
      "Les pièces jointes ne doivent pas dépasser 100 Mo.",
  "composer_finish_voice_before_attach":
      "Terminez ou supprimez l’enregistrement vocal avant de joindre un média.",
  "composer_too_many_images":
      "Vous pouvez joindre jusqu’à {max} images à la fois.",
  "composer_too_many_attachments":
      "Vous pouvez joindre jusqu’à {max} pièces jointes à la fois.",
  "composer_pick_photo_dialog": "Joindre une photo",
  "composer_pick_photo_video_dialog": "Joindre une photo ou une vidéo",
  "composer_pick_video_dialog": "Joindre une vidéo",
  "composer_pick_file_dialog": "Joindre un fichier",
  "composer_pick_any_dialog": "Joindre une photo, une vidéo ou un fichier",
  "composer_attach_media": "Joindre un média",
  "composer_attach_media_sub":
      "Une pièce jointe · 100 Mo maximum · les vidéos plus longues sont compressées pour respecter la limite",
  "composer_source_any": "Photo, vidéo ou fichier",
  "composer_source_photo_or_video": "Photo ou vidéo",
  "composer_source_take_photo": "Prendre une photo",
  "composer_source_record_video": "Enregistrer une vidéo",
  "composer_source_file": "Fichier",
  "composer_open_attachment_failed":
      "Impossible d’ouvrir la pièce jointe : {error}",
  "composer_attach_file_failed": "Impossible de joindre {name} : {error}",
  "composer_keyboard_images_only":
      "Seuls les images, les GIF et les autocollants peuvent être insérés depuis le clavier.",
  "composer_keyboard_no_bytes":
      "Le clavier n’a pas fourni les données de l’image. Essayez de la joindre depuis la galerie.",
  "composer_save_font_failed":
      "Impossible d’enregistrer la police des messages.",
  "composer_send_failed_detail":
      "Envoi impossible. Votre brouillon est conservé ; réessayez. {error}",
  "composer_send_options": "Options d’envoi",
  "composer_voice_preview_failed":
      "Impossible de lire l’aperçu vocal : {error}",
  "composer_mic_permission":
      "L’autorisation d’accès au microphone est nécessaire pour enregistrer un message vocal. Activez-la dans les paramètres de l’application.",
  "composer_voice_record_failed": "Impossible d’enregistrer la voix : {error}",
  "composer_voice_finish_failed":
      "Impossible de terminer l’enregistrement vocal : {error}",
  "composer_voice_discard_failed":
      "Impossible de supprimer l’enregistrement vocal : {error}",
  "composer_voice_discarded_background":
      "L’enregistrement vocal a été supprimé lorsque l’application est passée en arrière-plan.",
  "composer_remove_image_n": "Retirer l’image {index}",
  "composer_remove_attachment_n": "Retirer la pièce jointe {index}",
  "composer_staged_images_count": "{count} images",
  "composer_staged_attachments_count": "{count} pièces jointes",
  "composer_remove_all_images": "Retirer toutes les images",
  "composer_remove_all_attachments": "Retirer toutes les pièces jointes",
  "composer_voice_duration": "Message vocal · {duration}",
  "composer_attachment_kb_mime": "{kb} Ko · {mime}",
  "composer_stop_voice_preview": "Arrêter l’aperçu vocal",
  "composer_play_voice_preview": "Lire l’aperçu vocal",
  "composer_edit_image": "Modifier l’image",
  "composer_replace_attachment": "Remplacer la pièce jointe",
  "composer_remove_attachment": "Retirer la pièce jointe",
  "composer_dismiss_error": "Ignorer l’erreur",
  "composer_preparing_video": "Préparation de la vidéo…",
  "composer_preparing_mic": "Préparation du microphone…",
  "composer_recording_time": "Enregistrement {duration}",
  "composer_finishing_voice": "Finalisation de l’enregistrement vocal…",
  "composer_stop_recording": "Arrêter l’enregistrement",
  "composer_discard_recording": "Supprimer l’enregistrement",
  "composer_close_formatting": "Fermer la mise en forme du texte",
  "composer_text_formatting": "Mise en forme du texte",
  "composer_message_font": "Police des messages",
  "composer_record_voice": "Enregistrer un message vocal",
  "composer_add_caption": "Ajoutez une légende…",
  "composer_add_message": "Ajoutez un message…",
  "thread_load_failed": "Impossible de charger ce fil. Réessayez.",
  "thread_load_older_failed":
      "Impossible de charger les réponses plus anciennes. Réessayez.",
  "thread_send_reply_failed":
      "Impossible d’envoyer cette réponse. Votre brouillon est conservé ; appuyez sur Envoyer pour réessayer.",
  "thread_quote_in_reply": "Citer dans la réponse",
  "thread_copy_text": "Copier le texte",
  "thread_jump_failed": "Impossible d’accéder à ce message.",
  "thread_in_reply_to_earlier": "En réponse à un message précédent",
  "thread_replies_label": "Réponses",
  "thread_title": "Fil",
  "thread_account_changed": "Le compte a changé. Rouvrez ce fil.",
  "thread_unavailable": "Les fils ne sont pas disponibles pour ce compte.",
  "thread_load_older_replies": "Charger les réponses plus anciennes",
  "thread_empty": "Aucune réponse pour le moment. Lancez la conversation.",
  "thread_cancel_reply": "Annuler la réponse",
  "thread_reply_label": "Répondre dans le fil",
  "thread_send_reply": "Envoyer la réponse",
  "rooms_admin_accept_all": "Tout accepter",
  "rooms_admin_accept_all_requests_message":
      "Voulez-vous vraiment accepter toutes les demandes d’accès ?",
  "rooms_admin_accept_all_requests_title": "Accepter toutes les demandes",
  "rooms_admin_accept_invite": "Accepter l’invitation",
  "rooms_admin_access": "Accès",
  "rooms_admin_access_anyone": "Tout le monde",
  "rooms_admin_access_ask_everyone_desc":
      "Tout le monde doit demander l’accès.",
  "rooms_admin_access_ask_space_members":
      "Sur demande (accès direct pour les membres de l’espace)",
  "rooms_admin_access_ask_to_join": "Sur demande",
  "rooms_admin_access_ask_to_join_desc":
      "Tout le monde peut demander l’accès, mais un administrateur ou un modérateur doit accepter la demande.",
  "rooms_admin_access_invite_only": "Sur invitation uniquement",
  "rooms_admin_access_invite_only_desc":
      "Seules les personnes invitées peuvent rejoindre le salon.",
  "rooms_admin_access_private": "Privé",
  "rooms_admin_access_private_desc":
      "Seules les personnes invitées peuvent rejoindre le salon. Les messages sont chiffrés de bout en bout.",
  "rooms_admin_access_public": "Public",
  "rooms_admin_access_public_desc":
      "Tout le monde peut rejoindre le salon, y compris des personnes extérieures à votre organisation.",
  "rooms_admin_access_space_members": "Membres de l’espace",
  "rooms_admin_add_address": "Ajouter une adresse",
  "rooms_admin_add_admin": "Ajouter un administrateur",
  "rooms_admin_add_admin_message":
      "Vous ne pourrez pas annuler cette action. Vous donnez à cet utilisateur le même niveau de permissions que vous.",
  "rooms_admin_add_admin_title": "Ajouter un administrateur ?",
  "rooms_admin_add_description_hint": "Ajoutez une description…",
  "rooms_admin_add_name_hint": "Ajoutez un nom…",
  "rooms_admin_address": "Adresse",
  "rooms_admin_address_example": "p. ex. #nom-du-salon:matrix.org",
  "rooms_admin_address_example_server": "p. ex. #nom-du-salon:{server}",
  "rooms_admin_admins": "Administrateurs",
  "rooms_admin_admins_auto_moderator":
      "Les administrateurs ont automatiquement les droits de modérateur.",
  "rooms_admin_already_a_member": "Déjà membre",
  "rooms_admin_authorised_spaces_count":
      "{count, plural, one{{count} espace autorisé} other{{count} espaces autorisés}}",
  "rooms_admin_ban": "Bannir",
  "rooms_admin_ban_from_room": "Bannir du salon",
  "rooms_admin_ban_user": "Bannir l’utilisateur",
  "rooms_admin_banned": "Bannis",
  "rooms_admin_banned_from_room": "Vous avez été banni de ce salon.",
  "rooms_admin_banning_member": "Bannissement de {name}…",
  "rooms_admin_block": "Bloquer",
  "rooms_admin_block_inviter_desc":
      "Vous ne verrez aucun message ni aucune invitation à un salon de {userId}.",
  "rooms_admin_block_user": "Bloquer l’utilisateur",
  "rooms_admin_block_user_message":
      "Les utilisateurs bloqués ne pourront pas vous envoyer de messages et tous leurs messages seront masqués. Vous pouvez les débloquer à tout moment.",
  "rooms_admin_blocked": "Bloqué",
  "rooms_admin_broadcast_channel": "Canal de diffusion",
  "rooms_admin_broadcast_channel_footer":
      "Dans un canal de diffusion, seuls les administrateurs peuvent publier ; les autres lisent les annonces.",
  "rooms_admin_broadcast_channel_subtitle":
      "Les administrateurs publient, les membres lisent",
  "rooms_admin_call": "Appeler",
  "rooms_admin_cancel_join_request_message":
      "Voulez-vous vraiment annuler votre demande d’accès à ce salon ?",
  "rooms_admin_cancel_join_request_title": "Annuler la demande d’accès",
  "rooms_admin_cancel_request": "Annuler la demande",
  "rooms_admin_change_avatar": "Changer l’avatar",
  "rooms_admin_change_my_role": "Changer mon rôle",
  "rooms_admin_channel": "Canal",
  "rooms_admin_check_spelling_or_search":
      "Vérifiez l’orthographe ou essayez une autre recherche",
  "rooms_admin_choose_admins": "Choisir des administrateurs",
  "rooms_admin_choose_photo": "Choisir une photo",
  "rooms_admin_choose_room_avatar": "Choisir l’avatar du salon",
  "rooms_admin_confirm_ban_member_message":
      "Cette personne ne pourra plus rejoindre le salon, même sur invitation.",
  "rooms_admin_confirm_ban_member_title":
      "Voulez-vous vraiment bannir ce membre ?",
  "rooms_admin_confirm_remove_member_message":
      "Cette personne pourra rejoindre à nouveau ce salon si elle est invitée.",
  "rooms_admin_confirm_remove_member_title":
      "Voulez-vous vraiment retirer ce membre ?",
  "rooms_admin_confirm_unban_member_message":
      "Cette personne pourra rejoindre à nouveau le salon si elle est invitée.",
  "rooms_admin_confirm_unban_member_title":
      "Voulez-vous vraiment lever le bannissement de ce membre ?",
  "rooms_admin_could_not_accept_all_knocks":
      "Impossible d’accepter toutes les demandes. Réessayez.",
  "rooms_admin_could_not_accept_knock":
      "Impossible d’accepter cette demande. Réessayez.",
  "rooms_admin_could_not_accept_knock_retry":
      "Impossible d’accepter cette demande. Voulez-vous réessayer ?",
  "rooms_admin_could_not_ban_member":
      "Impossible de bannir {name}. Vos permissions ou le salon ont peut-être changé.",
  "rooms_admin_could_not_block_user": "Impossible de bloquer cet utilisateur.",
  "rooms_admin_could_not_cancel_request": "Impossible d’annuler la demande.",
  "rooms_admin_could_not_change_directory":
      "Impossible de modifier la présence dans le répertoire.",
  "rooms_admin_could_not_change_history":
      "Impossible de modifier qui peut lire l’historique.",
  "rooms_admin_could_not_change_join_rule":
      "Impossible de modifier qui peut rejoindre le salon.",
  "rooms_admin_could_not_change_own_role": "Impossible de changer votre rôle.",
  "rooms_admin_could_not_change_role": "Impossible de changer le rôle.",
  "rooms_admin_could_not_check_directory":
      "Impossible de consulter le répertoire.",
  "rooms_admin_could_not_decline_and_ban_knock":
      "Impossible de refuser cette demande et de bannir la personne. Réessayez.",
  "rooms_admin_could_not_decline_knock":
      "Impossible de refuser cette demande. Réessayez.",
  "rooms_admin_could_not_enable_encryption":
      "Impossible d’activer le chiffrement.",
  "rooms_admin_could_not_invite_people":
      "{count, plural, one{Impossible d’inviter {count} personne. Réessayez.} other{Impossible d’inviter {count} personnes. Réessayez.}}",
  "rooms_admin_could_not_invite_user":
      "Impossible d’inviter {userId}. Vérifiez l’identifiant et vos permissions, puis réessayez.",
  "rooms_admin_could_not_leave_room":
      "Impossible de quitter ce salon. Réessayez.",
  "rooms_admin_could_not_load_knocks":
      "Impossible de charger les demandes d’accès. Vérifiez votre connexion.",
  "rooms_admin_could_not_load_people":
      "Impossible de charger les personnes. Vérifiez votre connexion et réessayez.",
  "rooms_admin_could_not_load_roles":
      "Impossible de charger les rôles. Vérifiez votre connexion et réessayez.",
  "rooms_admin_could_not_load_room_settings":
      "Impossible de charger les paramètres du salon. Vérifiez votre connexion.",
  "rooms_admin_could_not_open_sharing": "Impossible d’ouvrir le partage.",
  "rooms_admin_could_not_remove_address": "Impossible de supprimer l’adresse.",
  "rooms_admin_could_not_remove_member":
      "Impossible de retirer {name}. Vos permissions ou le salon ont peut-être changé.",
  "rooms_admin_could_not_remove_message":
      "Impossible de supprimer ce message. Vos permissions ont peut-être changé.",
  "rooms_admin_could_not_reset_permissions":
      "Impossible de réinitialiser les permissions.",
  "rooms_admin_could_not_save_role_changes":
      "Impossible d’enregistrer les changements de rôle.",
  "rooms_admin_could_not_search_directory":
      "Impossible de rechercher dans l’annuaire des utilisateurs. Réessayez.",
  "rooms_admin_could_not_send_report":
      "Impossible d’envoyer le signalement. Vérifiez votre connexion et réessayez.",
  "rooms_admin_could_not_send_request":
      "Impossible d’envoyer votre demande. Réessayez.",
  "rooms_admin_could_not_set_address":
      "Impossible de définir cette adresse. Elle est peut-être déjà utilisée.",
  "rooms_admin_could_not_start_verification":
      "Impossible de lancer la vérification.",
  "rooms_admin_could_not_unban_member":
      "Impossible de lever le bannissement de {name}. Vos permissions ou le salon ont peut-être changé.",
  "rooms_admin_could_not_unblock_user":
      "Impossible de débloquer cet utilisateur.",
  "rooms_admin_could_not_update_permission":
      "Impossible de mettre à jour cette permission.",
  "rooms_admin_could_not_use_image":
      "Impossible d’utiliser cette image. Essayez-en une autre.",
  "rooms_admin_create_room": "Créer un salon",
  "rooms_admin_creating": "Création…",
  "rooms_admin_decline_access_message":
      "Voulez-vous vraiment refuser la demande d’accès de {name} à ce salon ?",
  "rooms_admin_decline_access_title": "Refuser l’accès",
  "rooms_admin_decline_and_ban": "Refuser et bannir",
  "rooms_admin_decline_and_ban_message":
      "Voulez-vous vraiment refuser la demande de {name} et bannir cette personne ? Elle ne pourra plus demander l’accès à ce salon.",
  "rooms_admin_decline_and_ban_title": "Refuser l’accès et bannir",
  "rooms_admin_decline_and_block": "Refuser et bloquer",
  "rooms_admin_decline_error": "Une erreur s’est produite. Réessayez.",
  "rooms_admin_decline_error_blocked":
      "Une erreur s’est produite. L’utilisateur est bloqué. Réessayez.",
  "rooms_admin_decline_error_reported":
      "Une erreur s’est produite. Le signalement a été envoyé. Réessayez.",
  "rooms_admin_decline_error_reported_and_blocked":
      "Une erreur s’est produite. Le signalement a été envoyé. L’utilisateur est bloqué. Réessayez.",
  "rooms_admin_demote": "Rétrograder",
  "rooms_admin_demote_yourself_message":
      "Vous ne pourrez pas annuler ce changement, car vous réduisez vos propres droits. Si vous êtes le dernier utilisateur privilégié du salon, il sera impossible de les récupérer.",
  "rooms_admin_demote_yourself_title": "Vous rétrograder ?",
  "rooms_admin_describe_report_reason": "Décrivez le motif du signalement…",
  "rooms_admin_edit_address": "Modifier l’adresse",
  "rooms_admin_edit_admins": "Modifier les administrateurs",
  "rooms_admin_edit_details": "Modifier les détails",
  "rooms_admin_edit_moderators": "Modifier les modérateurs",
  "rooms_admin_enable_e2ee": "Activer le chiffrement de bout en bout",
  "rooms_admin_enable_encryption_message":
      "Une fois activé, le chiffrement d’un salon ne peut pas être désactivé. L’historique des messages ne sera visible que par les membres du salon, à partir de leur invitation ou de leur arrivée. Personne d’autre ne pourra lire les messages. Cela peut empêcher les bots et les passerelles de fonctionner correctement.",
  "rooms_admin_enable_encryption_title": "Activer le chiffrement ?",
  "rooms_admin_encryption": "Chiffrement",
  "rooms_admin_encryption_footer":
      "Une fois activé, le chiffrement ne peut pas être désactivé.",
  "rooms_admin_enter_address_hint": "Saisissez une adresse…",
  "rooms_admin_enter_full_matrix_id":
      "Saisissez un identifiant Matrix complet, comme @alex:example.org.",
  "rooms_admin_err_avatar_too_large":
      "Cette image est trop volumineuse pour un avatar de salon. Choisissez-en une plus petite.",
  "rooms_admin_err_avatar_upload_failed":
      "Impossible d’envoyer l’avatar du salon. Réessayez ou supprimez-le.",
  "rooms_admin_err_encryption_unavailable":
      "Le chiffrement n’est pas disponible. Configurez-le avant de créer un salon privé, puis réessayez.",
  "rooms_admin_err_name_length":
      "Le nom du salon doit comporter entre 1 et 255 caractères. Réessayez.",
  "rooms_admin_err_public_address_invalid":
      "Les salons publics nécessitent une adresse valide. Vérifiez-la et réessayez.",
  "rooms_admin_err_session_changed": "Votre session a changé. Réessayez.",
  "rooms_admin_err_sign_in_before_create":
      "Connectez-vous avant de créer un salon, puis réessayez.",
  "rooms_admin_filter_count": "{label} ({count})",
  "rooms_admin_history_footer":
      "Les changements n’affecteront pas les anciens messages, seulement les nouveaux.",
  "rooms_admin_history_invited": "Membres depuis leur invitation",
  "rooms_admin_history_joined": "Membres depuis leur arrivée",
  "rooms_admin_history_shared": "Membres (historique complet)",
  "rooms_admin_history_world_readable":
      "Tout le monde (l’historique est public)",
  "rooms_admin_in_this_room": "Dans ce salon",
  "rooms_admin_invalid_address": "Adresse non valide",
  "rooms_admin_invitations_sent":
      "{count, plural, one{Invitation envoyée.} other{{count} invitations envoyées.}}",
  "rooms_admin_invite": "Inviter",
  "rooms_admin_invite_count": "Inviter ({count})",
  "rooms_admin_invite_people": "Inviter des personnes",
  "rooms_admin_invite_people_to_parallax": "Inviter des personnes sur Parallax",
  "rooms_admin_invite_required_to_join":
      "Vous avez besoin d’une invitation pour rejoindre ce salon.",
  "rooms_admin_invite_share_subject": "Discutez avec moi sur Parallax",
  "rooms_admin_invite_share_text": "Salut, parle-moi sur Parallax : {link}",
  "rooms_admin_invited": "Invités",
  "rooms_admin_inviter_unknown": "L’auteur de l’invitation est inconnu.",
  "rooms_admin_join_room_by_address": "Rejoindre un salon par son adresse",
  "rooms_admin_joining_failed":
      "Impossible de rejoindre le salon. Vous devez peut-être y être invité, ou l’accès est restreint.",
  "rooms_admin_knock_instructions":
      "Appuyez sur le bouton ci-dessous pour avertir un administrateur du salon. Vous pourrez rejoindre la conversation une fois votre demande approuvée.",
  "rooms_admin_leave_anyway": "Quitter quand même",
  "rooms_admin_leave_conversation": "Quitter la conversation",
  "rooms_admin_leave_room": "Quitter le salon",
  "rooms_admin_leave_warning_conversation":
      "Voulez-vous vraiment quitter cette conversation ? Elle n’est pas publique et vous ne pourrez pas la rejoindre à nouveau sans invitation.",
  "rooms_admin_leave_warning_empty":
      "Voulez-vous vraiment quitter ce salon ? Vous êtes la seule personne présente. Si vous partez, plus personne ne pourra le rejoindre, pas même vous.",
  "rooms_admin_leave_warning_last_admin":
      "Personne d’autre n’administre ce salon. Si vous partez, plus personne ne pourra modifier ses paramètres ni le modérer. Nommez d’abord un autre administrateur ou quittez quand même.",
  "rooms_admin_leave_warning_plain": "Voulez-vous vraiment quitter le salon ?",
  "rooms_admin_leave_warning_private":
      "Voulez-vous vraiment quitter ce salon ? Il n’est pas public et vous ne pourrez pas le rejoindre à nouveau sans invitation.",
  "rooms_admin_leaving": "Départ en cours…",
  "rooms_admin_looking_up_room": "Recherche du salon…",
  "rooms_admin_manage_spaces": "Gérer les espaces",
  "rooms_admin_matching_room_found": "Salon correspondant trouvé",
  "rooms_admin_member_count":
      "{count, plural, one{{count} membre} other{{count} membres}}",
  "rooms_admin_member_id_pending": "{userId} · En attente",
  "rooms_admin_member_pending": "{name} (en attente)",
  "rooms_admin_member_you": "{name} (vous)",
  "rooms_admin_members": "Membres",
  "rooms_admin_message_optional": "Message (facultatif)",
  "rooms_admin_moderate_user_tooltip": "Modérer {userId}",
  "rooms_admin_moderators": "Modérateurs",
  "rooms_admin_needs_newer_room_version":
      "Nécessite une version de salon plus récente.",
  "rooms_admin_new_room": "Nouveau salon",
  "rooms_admin_new_space": "Nouvel espace",
  "rooms_admin_no_banned_users": "Aucun utilisateur banni.",
  "rooms_admin_no_members": "Aucun membre.",
  "rooms_admin_no_pending_invitations": "Aucune invitation en attente.",
  "rooms_admin_no_pending_knocks": "Aucune demande d’accès en attente",
  "rooms_admin_no_pending_knocks_desc":
      "Lorsque quelqu’un demandera à rejoindre le salon, sa demande apparaîtra ici.",
  "rooms_admin_no_people_found": "Aucune personne trouvée",
  "rooms_admin_no_results_for_query": "Aucun résultat pour « {query} »",
  "rooms_admin_not_verified": "Non vérifié",
  "rooms_admin_notif_all_messages": "Tous les messages",
  "rooms_admin_notif_allow_custom": "Autoriser un réglage personnalisé",
  "rooms_admin_notif_custom_footer":
      "L’activation de cette option remplacera votre réglage par défaut.",
  "rooms_admin_notif_default_footer":
      "Vous pouvez modifier le réglage par défaut dans les paramètres généraux de notification.",
  "rooms_admin_notif_default_setting": "Réglage par défaut",
  "rooms_admin_notif_load_error":
      "Une erreur s’est produite lors du chargement des paramètres de notification.",
  "rooms_admin_notif_mentions_and_keywords": "Mentions et mots-clés uniquement",
  "rooms_admin_notif_mute": "Muet",
  "rooms_admin_notif_notify_me_for": "Dans ce salon, me notifier pour",
  "rooms_admin_notif_remove_custom": "Supprimer le réglage personnalisé",
  "rooms_admin_notif_restore_default_error":
      "Impossible de rétablir le mode par défaut. Veuillez réessayer.",
  "rooms_admin_notif_set_mode_error":
      "Impossible de définir le mode. Veuillez réessayer.",
  "rooms_admin_notif_unavailable_desc":
      "Les paramètres de notification ne sont pas disponibles.",
  "rooms_admin_notif_unavailable_title":
      "Paramètres de notification indisponibles",
  "rooms_admin_open_room": "Ouvrir le salon",
  "rooms_admin_owners": "Propriétaires",
  "rooms_admin_owners_auto_admin":
      "Les propriétaires ont automatiquement les privilèges d’administrateur.",
  "rooms_admin_people": "Personnes",
  "rooms_admin_people_unavailable": "Personnes indisponibles",
  "rooms_admin_people_want_to_join":
      "{count, plural, one{{count} personne souhaite rejoindre ce salon} other{{count} personnes souhaitent rejoindre ce salon}}",
  "rooms_admin_perm_ban_people": "Bannir des personnes",
  "rooms_admin_perm_change_avatar": "Changer l’avatar",
  "rooms_admin_perm_change_name": "Changer le nom",
  "rooms_admin_perm_change_topic": "Changer le sujet",
  "rooms_admin_perm_remove_messages": "Supprimer des messages",
  "rooms_admin_perm_remove_people": "Retirer des personnes",
  "rooms_admin_perm_section_members": "Gérer les membres",
  "rooms_admin_perm_section_messages": "Messages et contenu",
  "rooms_admin_perm_send_messages": "Envoyer des messages",
  "rooms_admin_preparing_invitations":
      "Préparation des invitations… Ne fermez pas l’application avant la fin.",
  "rooms_admin_preview_unavailable":
      "L’aperçu n’est pas disponible. Vous pouvez peut-être quand même rejoindre le salon.",
  "rooms_admin_profile": "Profil",
  "rooms_admin_public_address_footer":
      "Une adresse est nécessaire pour le rendre visible dans l’annuaire public. Les salons publics ne sont pas chiffrés de bout en bout.",
  "rooms_admin_reason": "Motif",
  "rooms_admin_reason_optional": "Motif (facultatif)",
  "rooms_admin_recent": "Récents",
  "rooms_admin_remove_address": "Supprimer l’adresse",
  "rooms_admin_remove_address_message":
      "Il ne sera plus possible de trouver ou de rejoindre ce salon avec son adresse. Le salon aura aussi besoin d’une adresse pour rester dans l’annuaire public.",
  "rooms_admin_remove_address_title": "Supprimer l’adresse ?",
  "rooms_admin_remove_avatar": "Supprimer l’avatar",
  "rooms_admin_remove_ellipsis": "Retirer…",
  "rooms_admin_remove_from_room": "Retirer du salon",
  "rooms_admin_remove_message_desc":
      "Le message sera supprimé pour tout le monde dans le salon. Vous pouvez ajouter un motif, visible par les autres.",
  "rooms_admin_remove_message_title": "Supprimer le message ?",
  "rooms_admin_remove_user": "Retirer l’utilisateur",
  "rooms_admin_remove_user_tooltip": "Retirer {userId}",
  "rooms_admin_removing_member": "Retrait de {name}…",
  "rooms_admin_report": "Signaler",
  "rooms_admin_report_room": "Signaler le salon",
  "rooms_admin_report_room_encryption_note":
      "Signalez cette discussion à votre fournisseur de compte. Si les messages sont chiffrés, il ne pourra pas les lire.",
  "rooms_admin_report_room_to_provider":
      "Signalez ce salon à votre fournisseur de compte.",
  "rooms_admin_report_room_unsupported":
      "Votre fournisseur de compte ne permet pas encore de signaler des salons. Vous pouvez tout de même quitter le salon ou y bloquer des personnes.",
  "rooms_admin_report_sent": "Signalement envoyé.",
  "rooms_admin_report_sent_and_left":
      "Signalement envoyé. Vous avez quitté le salon.",
  "rooms_admin_report_sent_leave_failed":
      "Votre signalement a bien été envoyé, mais un problème est survenu en quittant le salon. Veuillez réessayer.",
  "rooms_admin_report_unsupported_decline_block":
      "Votre fournisseur de compte ne permet pas de signaler des salons. Désactivez « Signaler le salon » pour refuser et bloquer.",
  "rooms_admin_request_to_join_sent": "Demande d’accès envoyée",
  "rooms_admin_request_to_join_sent_desc":
      "Vous recevrez une invitation à rejoindre le salon si votre demande est acceptée.",
  "rooms_admin_requests_to_join": "Demandes d’accès",
  "rooms_admin_requests_unavailable": "Demandes indisponibles",
  "rooms_admin_reset_permissions": "Réinitialiser les autorisations",
  "rooms_admin_reset_permissions_message":
      "Si vous réinitialisez les autorisations, les réglages actuels seront perdus.",
  "rooms_admin_reset_permissions_title": "Réinitialiser les autorisations ?",
  "rooms_admin_role": "Rôle",
  "rooms_admin_role_admin": "Administrateur",
  "rooms_admin_role_admin_desc": "Contrôle total du salon.",
  "rooms_admin_role_custom": "Personnalisé ({level})",
  "rooms_admin_role_for_user": "Rôle de {name}",
  "rooms_admin_role_member": "Membre",
  "rooms_admin_role_member_desc": "Peut discuter et participer.",
  "rooms_admin_role_moderator": "Modérateur",
  "rooms_admin_role_moderator_desc":
      "Peut retirer des personnes et supprimer des messages.",
  "rooms_admin_roles": "Rôles",
  "rooms_admin_roles_and_permissions": "Rôles et autorisations",
  "rooms_admin_roles_unavailable": "Rôles indisponibles",
  "rooms_admin_room_address": "Adresse du salon",
  "rooms_admin_room_created": "Salon créé",
  "rooms_admin_room_creation_not_confirmed": "Création du salon non confirmée",
  "rooms_admin_room_creation_uncertain_desc":
      "La demande est peut-être déjà parvenue à votre serveur. Vérifiez vos salons avant de réessayer.",
  "rooms_admin_room_directory": "Annuaire des salons",
  "rooms_admin_room_name": "Nom du salon",
  "rooms_admin_room_not_created": "Salon non créé",
  "rooms_admin_room_not_found": "Salon introuvable",
  "rooms_admin_room_still_creating": "Un salon est encore en cours de création",
  "rooms_admin_search_for_someone": "Rechercher quelqu’un",
  "rooms_admin_search_people": "Rechercher des personnes",
  "rooms_admin_search_people_to_invite": "Rechercher des personnes à inviter",
  "rooms_admin_search_user_hint": "Nom ou @utilisateur:serveur",
  "rooms_admin_searching": "Recherche…",
  "rooms_admin_security_and_privacy": "Sécurité et confidentialité",
  "rooms_admin_send_request_to_join": "Envoyer une demande d’accès",
  "rooms_admin_settings_unavailable": "Paramètres indisponibles",
  "rooms_admin_space_members_multi":
      "Toute personne des espaces autorisés peut rejoindre le salon.",
  "rooms_admin_space_members_multi_ask":
      "Toute personne des espaces autorisés peut rejoindre le salon ; les autres doivent demander l’accès.",
  "rooms_admin_space_members_single":
      "Toute personne de {space} peut rejoindre le salon.",
  "rooms_admin_space_members_single_ask":
      "Toute personne de {space} peut rejoindre le salon ; les autres doivent demander l’accès.",
  "rooms_admin_space_name": "Nom de l’espace",
  "rooms_admin_start_chat": "Démarrer la discussion",
  "rooms_admin_start_chat_confirm": "Démarrer une discussion avec {name} ?",
  "rooms_admin_start_chat_error":
      "Une erreur s’est produite au démarrage de la discussion.",
  "rooms_admin_sync_not_ready":
      "La synchronisation n’est pas encore prête. Vérifiez à nouveau dans un instant.",
  "rooms_admin_the_authorised_space": "l’espace autorisé",
  "rooms_admin_topic": "Sujet",
  "rooms_admin_topic_optional": "Sujet (facultatif)",
  "rooms_admin_try_full_matrix_id":
      "Essayez un identifiant Matrix complet, comme @alex:example.org.",
  "rooms_admin_unable_to_update_room":
      "Impossible de mettre à jour le salon. Une erreur inconnue s’est produite et les informations n’ont pas pu être modifiées.",
  "rooms_admin_unban": "Annuler le bannissement",
  "rooms_admin_unban_user": "Annuler le bannissement de l’utilisateur",
  "rooms_admin_unbanning_member": "Annulation du bannissement de {name}…",
  "rooms_admin_unblock": "Débloquer",
  "rooms_admin_unblock_user": "Débloquer l’utilisateur",
  "rooms_admin_unblock_user_message":
      "Vous pourrez à nouveau voir tous ses messages.",
  "rooms_admin_user_wants_to_join": "{name} souhaite rejoindre ce salon",
  "rooms_admin_verification_request_sent":
      "Demande de vérification envoyée. Suivez les instructions pour comparer les emojis.",
  "rooms_admin_verified": "Vérifié",
  "rooms_admin_verify_user": "Vérifier {name}",
  "rooms_admin_verify_user_subtitle":
      "Comparez les emojis pour confirmer son identité.",
  "rooms_admin_view": "Voir",
  "rooms_admin_view_all": "Tout voir",
  "rooms_admin_view_profile": "Voir le profil",
  "rooms_admin_visibility": "Visibilité",
  "rooms_admin_visibility_footer":
      "Les adresses permettent de trouver les salons et d’y accéder. Une adresse est nécessaire pour rendre le salon visible dans l’annuaire public.",
  "rooms_admin_visible_in_public_directory": "Visible dans l’annuaire public",
  "rooms_admin_visible_in_public_directory_desc":
      "Permet de trouver le salon en cherchant dans l’annuaire public.",
  "rooms_admin_voice_room": "Salon vocal",
  "rooms_admin_voice_room_subtitle": "Audio en accès libre, ouvert à tous",
  "rooms_admin_wait_previous_request":
      "Attendez la fin de la demande précédente.",
  "rooms_admin_who_can_read_history": "Qui peut lire l’historique",
  "rooms_admin_who_has_access": "Qui a accès",
  "rooms_admin_yes_accept_all": "Oui, tout accepter",
  "rooms_admin_yes_cancel": "Oui, annuler",
  "rooms_admin_yes_decline": "Oui, refuser",
  "rooms_admin_yes_decline_and_ban": "Oui, refuser et bannir",
  "rooms_admin_yes_enable_encryption": "Oui, activer le chiffrement",
  "rooms_admin_your_server": "votre serveur",
  "packs_add_image": "Ajouter une image",
  "packs_added_image": ":{shortcode}: ajouté",
  "packs_cannot_edit_pack":
      "Seules les personnes autorisées à modifier les paramètres du salon peuvent modifier ce pack.",
  "packs_change_avatar": "Changer l’avatar du pack",
  "packs_create_pack": "Créer un pack",
  "packs_custom_emoji": "emoji personnalisé",
  "packs_default_title": "Pack",
  "packs_delete_image_message": "L’image ne sera plus disponible dans ce pack.",
  "packs_delete_image_title": "Supprimer :{shortcode}: ?",
  "packs_delete_pack": "Supprimer le pack",
  "packs_delete_pack_message":
      "Ses emojis et stickers personnalisés ne seront plus disponibles pour personne dans ce salon. Les messages qui les utilisent déjà continueront de les afficher.",
  "packs_delete_pack_title": "Supprimer ce pack ?",
  "packs_description_label": "Description (facultative)",
  "packs_edit_image": "Modifier :{shortcode}:",
  "packs_error_image_empty": "L’image est vide.",
  "packs_error_image_too_large": "Les images ne doivent pas dépasser 2 Mo.",
  "packs_error_image_type": "Utilisez une image PNG, GIF, WebP ou JPEG.",
  "packs_error_image_unreadable": "Impossible de lire cette image.",
  "packs_error_save_pack":
      "Impossible d’enregistrer le pack. Vérifiez votre connexion et vos autorisations, puis réessayez.",
  "packs_error_send_sticker": "Impossible d’envoyer ce sticker.",
  "packs_error_shortcode_used": "Ce code court est déjà utilisé dans ce pack.",
  "packs_global_pack_count":
      "{count, plural, one{{count} pack de salon partout} other{{count} packs de salon partout}}",
  "packs_global_section_footer":
      "Activez « Utiliser dans tous les salons » dans le pack d’un salon pour l’ajouter ici.",
  "packs_global_section_title": "Packs de salon dans tous les salons",
  "packs_image_count":
      "{count, plural, one{{count} image} other{{count} images}}",
  "packs_images_footer":
      "Saisissez :shortcode: dans un message pour utiliser un emoji. Les stickers s’envoient depuis le menu des pièces jointes.",
  "packs_images_section": "Images",
  "packs_in_all_your_rooms": "Dans tous vos salons",
  "packs_name_label": "Nom",
  "packs_no_images_subtitle":
      "Ajoutez des images PNG, GIF, WebP ou JPEG de 2 Mo maximum.",
  "packs_no_images_yet": "Aucune image pour l’instant",
  "packs_no_packs_can_edit":
      "Créez un pack pour ajouter des emojis et des stickers personnalisés.",
  "packs_no_packs_cannot_edit":
      "Seules les personnes autorisées à modifier les paramètres du salon peuvent ajouter des packs.",
  "packs_no_packs_yet": "Aucun pack pour l’instant",
  "packs_no_sticker_packs":
      "Aucun pack de stickers pour l’instant. Ajoutez des stickers à votre propre pack dans Paramètres, ou aux packs de ce salon dans Détails du salon › Emojis et stickers.",
  "packs_none_yet": "Aucun pour l’instant",
  "packs_none_yet_subtitle":
      "Les packs de salon que vous utilisez partout apparaissent ici.",
  "packs_pack_count": "{count, plural, one{{count} pack} other{{count} packs}}",
  "packs_pack_name": "Nom du pack",
  "packs_personal_image_count":
      "{count, plural, one{{count} image dans votre pack} other{{count} images dans votre pack}}",
  "packs_room_details_empty": "Packs d’emojis et de stickers personnalisés",
  "packs_room_section_footer":
      "Tout le monde dans ce salon peut utiliser ces emojis et stickers personnalisés. Les images sont envoyées non chiffrées afin que l’application de chaque membre puisse les afficher.",
  "packs_room_section_title": "Packs de ce salon",
  "packs_settings_tile_title": "Emojis et stickers personnalisés",
  "packs_shortcode_already_used": "Déjà utilisé dans ce pack",
  "packs_shortcode_invalid": "Utilisez des lettres, des chiffres, _ - + ou .",
  "packs_shortcode_label": "Code court",
  "packs_sticker_semantic": "Sticker : {description}",
  "packs_stickers_heading": "Stickers",
  "packs_title": "Emojis et stickers",
  "packs_usage_both": "Emoji et sticker",
  "packs_usage_both_short": "Les deux",
  "packs_usage_not_shown": "Non affiché",
  "packs_usage_sticker": "Sticker",
  "packs_use_as": "Utiliser comme",
  "packs_use_in_all_rooms": "Utiliser dans tous les salons",
  "packs_use_in_all_rooms_subtitle":
      "Rendre ce pack disponible pour vous dans tous les salons.",
  "packs_your_emoji": "Vos emojis",
  "packs_your_pack_footer":
      "Vos propres emojis et stickers personnalisés, disponibles dans tous les salons. Ils sont enregistrés dans votre compte, vos autres applications Matrix compatibles avec les packs peuvent donc aussi les utiliser.",
  "packs_your_pack_section": "Votre pack",
  "polls_add_option": "Ajouter une option",
  "polls_cannot_display": "Impossible d’afficher ce sondage.",
  "polls_choose_up_to": "Choisissez jusqu’à {count} options",
  "polls_create_poll": "Créer un sondage",
  "polls_decrease_votes": "Réduire le nombre de votes par personne",
  "polls_delete_confirm": "Voulez-vous vraiment supprimer ce sondage ?",
  "polls_delete_option": "Supprimer l’option {number}",
  "polls_delete_poll": "Supprimer le sondage",
  "polls_discard_message":
      "Vos modifications n’ont pas été enregistrées. Voulez-vous vraiment revenir en arrière ?",
  "polls_edit_poll": "Modifier le sondage",
  "polls_edited_tag": "(modifié)",
  "polls_end_confirm": "Voulez-vous vraiment terminer ce sondage ?",
  "polls_end_poll": "Terminer le sondage",
  "polls_ended_poll": "Sondage terminé",
  "polls_error_create":
      "Impossible de créer ce sondage. Vérifiez votre connexion et réessayez.",
  "polls_error_delete": "Impossible de supprimer ce sondage. Réessayez.",
  "polls_error_end": "Impossible de terminer ce sondage. Réessayez.",
  "polls_error_load_older": "Impossible de charger les sondages plus anciens.",
  "polls_error_load_votes": "Impossible de charger tous les votes. Réessayer",
  "polls_error_open_location":
      "Aucune application n’a pu ouvrir cette position.",
  "polls_error_save":
      "Impossible d’enregistrer ce sondage. Vérifiez votre connexion et réessayez.",
  "polls_error_share_location":
      "Impossible de partager cette position. Vérifiez votre connexion et réessayez.",
  "polls_error_vote": "Impossible d’envoyer votre vote. Réessayez.",
  "polls_filter_ongoing": "En cours",
  "polls_filter_past": "Passés",
  "polls_final_results":
      "Résultats définitifs sur la base de {count, plural, one{{count} vote} other{{count} votes}}",
  "polls_hide_votes": "Masquer les votes",
  "polls_hide_votes_subtitle":
      "N’afficher les résultats qu’à la fin du sondage",
  "polls_increase_votes": "Augmenter le nombre de votes par personne",
  "polls_location_denied":
      "Parallax n’est pas autorisé à accéder à votre position. Vous pouvez tout de même placer un repère en déplaçant la carte.",
  "polls_location_denied_forever":
      "Parallax n’est pas autorisé à accéder à votre position. Vous pouvez activer l’accès dans les Paramètres.",
  "polls_location_gps_disabled":
      "Activez le GPS pour utiliser les fonctions de localisation.",
  "polls_location_sharing_title": "Partage de position",
  "polls_location_title": "Position",
  "polls_location_unavailable":
      "Parallax n’a pas pu accéder à votre position. Veuillez réessayer plus tard.",
  "polls_marker_me": "Moi",
  "polls_move_map_to_my_location": "Centrer la carte sur ma position",
  "polls_move_map_to_place_pin": "Déplacez la carte pour placer le repère",
  "polls_no_ongoing": "Aucun sondage en cours.",
  "polls_no_past": "Aucun sondage passé.",
  "polls_on_the_map": "Sur la carte",
  "polls_open_in_maps": "Ouvrir dans une application de cartes",
  "polls_open_room_to_browse": "Ouvrez ce salon pour parcourir ses sondages.",
  "polls_open_settings": "Ouvrir les paramètres",
  "polls_option_label": "Option {number}",
  "polls_options_section": "Options",
  "polls_osm_attribution": "© Contributeurs OpenStreetMap",
  "polls_percent_of_votes": "{percent} pour cent du total des votes",
  "polls_pinned_location": "Position marquée",
  "polls_poll": "Sondage",
  "polls_question_hint": "Sur quoi porte le sondage ?",
  "polls_question_label": "Question",
  "polls_question_section": "Question ou sujet",
  "polls_results_after_end":
      "Les résultats s'afficheront une fois le sondage terminé",
  "polls_room_details_subtitle": "Sondages en cours et passés de ce salon",
  "polls_sender_location": "Position de l'expéditeur",
  "polls_sender_location_caption": "Position de {sender}",
  "polls_share_location": "Partager la position",
  "polls_share_my_location": "Partager ma position",
  "polls_share_selected_location": "Partager la position sélectionnée",
  "polls_shared_at_coords": "Partagée {when} · {lat}, {lon}",
  "polls_shared_location": "Position partagée",
  "polls_show_location_on_map": "Afficher la position sur la carte",
  "polls_title": "Sondages",
  "polls_total_votes": "Total des votes : {count}",
  "polls_vote_count": "{count, plural, one{{count} vote} other{{count} votes}}",
  "polls_votes_per_person": "Votes autorisés par personne",
  "polls_winning_answer": "Réponse gagnante",
  "polls_your_current_location": "Votre position actuelle",
  "saved_add_chats": "Ajouter des discussions",
  "saved_add_icon": "Ajouter une icône",
  "saved_add_to_folder_title": "Ajouter « {room} » à un dossier",
  "saved_all_rooms": "Tous les salons",
  "saved_change_icon": "Changer l'icône",
  "saved_chat_count":
      "{count, plural, one{{count} discussion} other{{count} discussions}}",
  "saved_chat_direct": "Discussion directe",
  "saved_chat_folder_singular": "Dossier de discussions",
  "saved_chat_folders": "Dossiers de discussions",
  "saved_chat_invitation": "Invitation",
  "saved_chat_room": "Salon",
  "saved_chat_types": "Types de discussions",
  "saved_chat_types_footer":
      "Les discussions de ces types apparaissent automatiquement dans le dossier.",
  "saved_create_folder": "Créer le dossier",
  "saved_delete_folder": "Supprimer le dossier",
  "saved_delete_folder_message":
      "Le dossier est supprimé sur tous vos appareils. Les discussions qu'il contient ne sont pas affectées.",
  "saved_delete_folder_title": "Supprimer « {name} » ?",
  "saved_done_count": "Terminé ({count})",
  "saved_edit_folder": "Modifier le dossier",
  "saved_exclude_chats": "Exclure des discussions",
  "saved_excluded_chats": "Discussions exclues",
  "saved_excluded_chats_footer":
      "Jamais affichées dans ce dossier, même si elles correspondent à un type de discussion.",
  "saved_eyebrow": "Enregistré",
  "saved_find_chat_hint": "Rechercher une discussion",
  "saved_folder_all": "Tout",
  "saved_folder_count":
      "{count, plural, one{{count} dossier} other{{count} dossiers}}",
  "saved_folder_delete_error": "Impossible de supprimer ce dossier. Réessayez.",
  "saved_folder_empty": "Vide",
  "saved_folder_full": "Ce dossier ne peut pas contenir plus de discussions.",
  "saved_folder_name_hint": "Travail, Famille, Projets…",
  "saved_folder_name_label": "Nom du dossier",
  "saved_folder_save_error": "Impossible d'enregistrer ce dossier. Réessayez.",
  "saved_folder_sync_footer":
      "Les dossiers sont synchronisés entre vos appareils. Seuls les noms des dossiers et les identifiants des discussions sont stockés sur votre serveur d'accueil.",
  "saved_folder_tab_unread": "{label}, {count} non lus",
  "saved_folder_too_large":
      "Vous avez trop de dossiers ou de discussions dans des dossiers. Retirez-en quelques-uns, puis réessayez.",
  "saved_folder_update_error":
      "Impossible de mettre à jour ce dossier. Réessayez.",
  "saved_folder_validation_hint":
      "Choisissez au moins un type de discussion ou ajoutez une discussion.",
  "saved_folders_reorder_error":
      "Impossible de réorganiser vos dossiers. Réessayez.",
  "saved_folders_screen_footer":
      "Les dossiers apparaissent sous forme d'onglets au-dessus de vos discussions. Appuyez longuement sur un onglet pour le modifier. Les dossiers sont synchronisés entre vos appareils ; seuls les noms des dossiers et les identifiants des discussions sont stockés sur votre serveur d'accueil.",
  "saved_folders_sync_short":
      "Les dossiers sont synchronisés entre vos appareils.",
  "saved_folders_update_error":
      "Impossible de mettre à jour vos dossiers. Réessayez.",
  "saved_go_to_message": "Aller au message",
  "saved_group_chats_into_tabs": "Regroupez vos discussions dans des onglets",
  "saved_icon_subtitle": "Emoji facultatif affiché sur l'onglet du dossier",
  "saved_included_chats": "Discussions incluses",
  "saved_included_chats_footer": "Toujours affichées dans ce dossier.",
  "saved_jump_failed":
      "Impossible d'atteindre ce message. Ouverture du salon à la place.",
  "saved_load_failed_subtitle": "Appuyez pour réessayer.",
  "saved_load_failed_title": "Impossible de charger ce message",
  "saved_message_count":
      "{count, plural, one{{count} message} other{{count} messages}}",
  "saved_message_saved": "Message enregistré",
  "saved_message_unavailable_subtitle": "Ce message a peut-être été supprimé.",
  "saved_message_unavailable_title": "Message indisponible",
  "saved_messages_footer":
      "Les messages enregistrés sont synchronisés entre vos appareils. Seuls des liens vers ces messages sont stockés sur votre serveur d'accueil, jamais leur texte. Balayez un message pour le retirer.",
  "saved_messages_title": "Messages enregistrés",
  "saved_move_left": "Déplacer vers la gauche",
  "saved_move_right": "Déplacer vers la droite",
  "saved_new_folder": "Nouveau dossier",
  "saved_new_folder_ellipsis": "Nouveau dossier…",
  "saved_no_chats_found": "Aucune discussion trouvée",
  "saved_no_folders_subtitle":
      "Regroupez vos discussions dans des onglets comme Travail ou Famille.",
  "saved_no_folders_yet": "Aucun dossier pour l'instant",
  "saved_no_longer_in_room": "Vous n'êtes plus dans ce salon.",
  "saved_no_saved_messages": "Aucun message enregistré pour l'instant",
  "saved_no_saved_messages_body":
      "Appuyez longuement sur un message et choisissez Enregistrer pour le garder ici. Les messages enregistrés sont synchronisés entre vos appareils ; seuls des liens vers ces messages sont stockés, jamais leur texte.",
  "saved_note_to_self": "Notes personnelles",
  "saved_note_to_self_empty_preview":
      "Notes, liens et fichiers rien que pour vous",
  "saved_note_to_self_encryption_unavailable":
      "Le chiffrement n'est pas encore disponible sur cet appareil ; vos notes personnelles n'ont donc pas été créées. Configurez le chiffrement, puis réessayez.",
  "saved_note_to_self_not_synced":
      "Vos notes personnelles sont prêtes, mais pas encore synchronisées. Réessayez dans un instant.",
  "saved_note_to_self_open_error":
      "Impossible d'ouvrir vos notes personnelles. Réessayez.",
  "saved_note_to_self_subtitle_exists": "Vos notes privées et chiffrées",
  "saved_note_to_self_subtitle_new":
      "Démarrez une discussion privée et chiffrée avec vous-même",
  "saved_nothing_saved_yet": "Rien d'enregistré pour l'instant",
  "saved_pinned": "Épinglés",
  "saved_remove_error": "Impossible de retirer ce message enregistré.",
  "saved_remove_from_saved": "Retirer des messages enregistrés",
  "saved_remove_icon": "Retirer l'icône",
  "saved_removed_from_saved": "Retiré des messages enregistrés",
  "saved_reorder_folders": "Réorganiser les dossiers",
  "saved_restore_error": "Impossible de restaurer ce message enregistré.",
  "saved_room_unavailable_subtitle":
      "Vous n'êtes plus dans ce salon. Rejoignez-le à nouveau pour voir ce message, ou retirez-le des messages enregistrés.",
  "saved_room_unavailable_title": "Salon indisponible",
  "saved_save_changes": "Enregistrer les modifications",
  "saved_settings_footer":
      "Les messages enregistrés et les dossiers sont synchronisés entre vos appareils via votre compte. Seuls les identifiants des discussions et des messages et les noms des dossiers sont stockés, jamais le texte des messages.",
  "saved_start_note_to_self": "Commencer vos notes personnelles",
  "saved_start_note_to_self_subtitle":
      "Une discussion privée et chiffrée rien que pour vous, synchronisée entre vos appareils.",
  "saved_type_favourites": "Favoris",
  "saved_type_favourites_subtitle": "Discussions marquées comme favorites",
  "saved_type_invites": "Invitations",
  "saved_type_invites_subtitle": "Invitations en attente",
  "saved_type_people": "Personnes",
  "saved_type_people_subtitle": "Discussions directes",
  "saved_type_rooms_subtitle": "Discussions de groupe",
  "saved_type_unread": "Non lus",
  "saved_type_unread_subtitle": "Discussions avec des messages non lus",
  "saved_undo": "Annuler",
  "saved_unknown_room": "Salon inconnu",
  "saved_update_error": "Impossible de mettre à jour vos messages enregistrés.",
  "saved_view": "Voir",
  "sec_account_password": "Mot de passe du compte",
  "sec_account_password_helper":
      "Laissez ce champ vide si vous vous connectez via un navigateur ; vous devrez y approuver la réinitialisation.",
  "sec_action_failed":
      "Cela n'a pas fonctionné. Vérifiez votre connexion et réessayez.",
  "sec_allow_key_storage": "Autoriser le stockage des clés",
  "sec_approve_reset_body":
      "Votre fournisseur de compte vous demande de confirmer cette réinitialisation dans votre navigateur ({host}). Approuvez-la, puis revenez ici pour continuer.",
  "sec_approve_reset_title": "Approuver la réinitialisation",
  "sec_cancel_reset": "Annuler la réinitialisation",
  "sec_cant_confirm": "Impossible de confirmer ?",
  "sec_change": "Changer",
  "sec_change_recovery_key": "Changer la clé de récupération",
  "sec_change_recovery_key_failed":
      "Votre clé de récupération n'a pas été changée. Vérifiez la clé ou la phrase secrète actuelle et votre connexion ; votre ancienne clé fonctionne toujours.",
  "sec_change_recovery_key_intro":
      "Une fois votre clé de récupération changée, l'ancienne ne fonctionnera plus. Chaque secret est copié vers la nouvelle clé et vérifié avant le changement ; en cas d'interruption, votre clé actuelle continue donc de fonctionner. Évitez que d'autres clients Matrix modifient la récupération au même moment.",
  "sec_change_recovery_key_question": "Changer la clé de récupération ?",
  "sec_changing": "Changement…",
  "sec_checking_security": "Vérification de la sécurité…",
  "sec_choose_file": "Choisir un fichier",
  "sec_choose_how_to_verify":
      "Choisissez comment vérifier pour configurer la messagerie sécurisée.",
  "sec_choose_room_key_file": "Choisissez un fichier de clés de salon",
  "sec_confirm_digital_identity": "Confirmez votre identité numérique",
  "sec_confirm_later_body":
      "Element X exige cette étape ; Parallax vous permet de continuer pour l'instant. Tant que vous n'avez pas confirmé, cet appareil ne peut pas lire l'historique chiffré de vos autres appareils ni du stockage des clés, et vos contacts peuvent le voir comme non vérifié. Nous vous le redemanderons à la prochaine ouverture de Parallax ; vous pouvez aussi confirmer à tout moment dans Paramètres → Sécurité.",
  "sec_confirm_later_title": "Confirmer plus tard ?",
  "sec_confirm_passphrase": "Confirmez la phrase secrète",
  "sec_continue_without_confirming": "Continuer sans confirmer",
  "sec_could_not_check_identity":
      "Impossible de vérifier votre identité. Réessayez.",
  "sec_could_not_open_file": "Impossible d'ouvrir ce fichier.",
  "sec_could_not_start_verification":
      "Impossible de démarrer la vérification. Réessayez.",
  "sec_could_not_update_identity":
      "Impossible de mettre à jour cette identité. Examinez-la à nouveau.",
  "sec_current_recovery_key_label":
      "Clé de récupération ou phrase secrète actuelle",
  "sec_delete_key_storage": "Supprimer le stockage des clés",
  "sec_delete_key_storage_dialog_body":
      "Vous perdrez votre historique de discussions chiffré si vous supprimez tous vos appareils.",
  "sec_delete_key_storage_dialog_title":
      "Voulez-vous vraiment supprimer le stockage des clés ?",
  "sec_delete_key_storage_failed":
      "Le stockage des clés n'a pas été entièrement supprimé. Vérifiez votre connexion et réessayez.",
  "sec_deleting": "Suppression…",
  "sec_device_is_verified": "Cet appareil est vérifié",
  "sec_device_not_verified": "Cet appareil n'est pas vérifié",
  "sec_device_unverified_subtitle":
      "Confirmez-le pour lire l'historique chiffré et obtenir la confiance de vos contacts.",
  "sec_device_verified": "Appareil vérifié",
  "sec_device_verified_body":
      "Vous pouvez maintenant lire et envoyer des messages en toute sécurité, et vos contacts peuvent aussi faire confiance à cet appareil.",
  "sec_device_verified_subtitle": "Signé par votre identité numérique.",
  "sec_digital_identity": "Identité numérique",
  "sec_disable_key_storage_bullet_history":
      "Vous n'aurez pas l'historique des messages chiffrés sur vos nouveaux appareils",
  "sec_disable_key_storage_bullet_recovery":
      "Votre clé de récupération confirmera toujours votre identité numérique sur vos nouveaux appareils",
  "sec_disable_key_storage_bullet_signed_out":
      "Vous perdrez l'accès à vos messages chiffrés si vous êtes déconnecté de Parallax partout",
  "sec_disable_key_storage_intro":
      "La suppression du stockage des clés efface vos clés de messages du serveur et désactive les fonctions de sécurité suivantes :",
  "sec_disable_key_storage_title":
      "Voulez-vous vraiment désactiver le stockage des clés et le supprimer ?",
  "sec_encrypted_keys_count":
      "{count, plural, one{Votre {count} clé est chiffrée} other{Vos {count} clés sont chiffrées}}",
  "sec_encryption": "Chiffrement",
  "sec_enter_passphrase": "Saisissez la phrase secrète",
  "sec_enter_recovery_key_desc":
      "Assurez-vous que personne ne peut voir cet écran. Si vous avez une clé de sécurité ou une phrase de sécurité, elle fonctionnera aussi.",
  "sec_enter_recovery_key_title": "Saisissez votre clé de récupération",
  "sec_export": "Exporter",
  "sec_export_room_keys": "Exporter les clés de salon",
  "sec_export_room_keys_subtitle": "Les enregistrer dans un fichier chiffré",
  "sec_exported_keys_count":
      "{count, plural, one{{count} clé exportée} other{{count} clés exportées}}",
  "sec_exporting": "Exportation…",
  "sec_finish_turning_off_key_storage":
      "Terminer la désactivation du stockage des clés",
  "sec_go_back": "Retour",
  "sec_identity_reset":
      "L'identité numérique de {name} ({userId}) a été réinitialisée. ",
  "sec_identity_verified_reset":
      "L'identité numérique vérifiée de {name} ({userId}) a été réinitialisée. ",
  "sec_import": "Importer",
  "sec_import_room_keys": "Importer des clés de salon",
  "sec_import_room_keys_subtitle":
      "Restaurer les clés depuis un fichier exporté",
  "sec_imported_keys_count":
      "{total, plural, one{{imported} clé importée sur {total}} other{{imported} clés importées sur {total}}}",
  "sec_importing": "Importation…",
  "sec_incorrect_recovery_key":
      "Clé de récupération incorrecte, ou l'identité n'a pas pu être confirmée. Veuillez réessayer.",
  "sec_ive_approved_it": "J'ai approuvé",
  "sec_key_error_bad_passphrase":
      "Impossible de déchiffrer ce fichier. Vérifiez la phrase secrète et réessayez. Si elle est correcte, le fichier a peut-être été modifié.",
  "sec_key_error_damaged": "Ce fichier de clés est incomplet ou endommagé.",
  "sec_key_error_export_generic":
      "Impossible d'exporter vos clés. Rien n'a été enregistré.",
  "sec_key_error_import_generic":
      "Impossible d'importer des clés depuis ce fichier.",
  "sec_key_error_interrupted":
      "L'importation s'est arrêtée avant la fin. {kept} Réessayez pour importer le reste.",
  "sec_key_error_invalid_content":
      "Le fichier a été déchiffré, mais il ne contient pas de clés de salon.",
  "sec_key_error_no_keys":
      "Il n'y a pas encore de clés de salon à exporter sur cet appareil.",
  "sec_key_error_not_key_file":
      "Ce n'est pas un fichier de clés de salon. Choisissez un fichier exporté depuis Parallax, Element ou une autre application Matrix.",
  "sec_key_error_session_changed_export":
      "Vous vous êtes déconnecté ou avez changé de compte ; rien n'a donc été exporté.",
  "sec_key_error_session_changed_import":
      "Vous vous êtes déconnecté ou avez changé de compte ; l'importation s'est donc arrêtée. {kept}",
  "sec_key_error_too_large":
      "Ce fichier est trop volumineux pour être un fichier de clés.",
  "sec_key_error_unavailable":
      "Le chiffrement est occupé ou indisponible. Terminez toute vérification ou modification du stockage des clés, puis réessayez.",
  "sec_key_error_unreadable": "Impossible de lire ce fichier de clés.",
  "sec_key_error_unsupported":
      "Ce fichier de clés utilise un format que Parallax ne prend pas en charge.",
  "sec_key_export_intro":
      "Cette opération vous permet d'exporter dans un fichier local les clés des messages reçus dans des salons chiffrés. Vous pourrez ensuite importer ce fichier dans un autre client Matrix, qui pourra lui aussi déchiffrer ces messages.",
  "sec_key_export_not_saved":
      "Le fichier n'a pas été enregistré. Choisissez où l'enregistrer pour terminer.",
  "sec_key_export_save_failed":
      "Impossible d'enregistrer le fichier. Essayez un autre emplacement.",
  "sec_key_export_save_prompt":
      "Enregistrez le fichier pour terminer l'exportation.",
  "sec_key_export_saved_body":
      "Enregistré sous {fileName}. Conservez le fichier et sa phrase secrète en lieu sûr, et supprimez le fichier une fois importé.",
  "sec_key_export_warning":
      "Toute personne pouvant lire le fichier exporté pourra déchiffrer tous les messages chiffrés que vous pouvez voir ; gardez-le donc en lieu sûr. Saisissez ci-dessous une phrase secrète unique ; elle sert uniquement à chiffrer ce fichier et sera nécessaire pour l'importer.",
  "sec_key_import_intro":
      "Cette opération vous permet d'importer des clés de chiffrement exportées auparavant depuis un autre client Matrix. Vous pourrez ensuite déchiffrer tous les messages que cet autre client pouvait déchiffrer.",
  "sec_key_import_passphrase_hint":
      "Le fichier exporté est protégé par une phrase secrète. Saisissez-la ici pour déchiffrer le fichier.",
  "sec_key_import_skipped":
      "Les clés que vous aviez déjà, ou qui étaient inutilisables, ont été ignorées.",
  "sec_key_import_unlocked_note":
      "Les messages déverrouillés par ces clés sont déchiffrés au fil de leur chargement. Les clés importées sont traitées comme des clés partagées par un autre appareil, et non comme vérifiées.",
  "sec_key_storage": "Stockage des clés",
  "sec_key_storage_and_recovery": "Stockage des clés et récupération",
  "sec_key_storage_deleted": "Stockage des clés supprimé.",
  "sec_key_storage_incomplete_desc":
      "Le stockage des clés n'est que partiellement configuré, par exemple après un changement interrompu.",
  "sec_key_storage_off_desc":
      "Le stockage des clés est désactivé. Les nouveaux appareils ne pourront pas lire votre historique chiffré.",
  "sec_key_storage_on": "Le stockage des clés est activé.",
  "sec_key_storage_on_desc":
      "Les clés de vos messages sont sauvegardées avec un chiffrement de bout en bout, afin que vos nouveaux appareils puissent lire votre historique.",
  "sec_keys_kept":
      "{count, plural, =0{Aucune clé n’a été importée.} one{La clé importée jusqu’ici ({count}) est conservée.} other{Les {count} clés importées jusqu’ici sont conservées.}}",
  "sec_later": "Plus tard",
  "sec_learn_more": "En savoir plus",
  "sec_new_recovery_key_active":
      "Votre nouvelle clé de récupération est maintenant active",
  "sec_new_recovery_phrase_warning":
      "Votre nouvelle phrase de récupération. Ne la partagez avec personne !",
  "sec_no_file_chosen": "Aucun fichier choisi",
  "sec_no_other_device_or_key":
      "Vous n’avez accès à aucun autre appareil vérifié ni à une clé de récupération. Vous devrez donc réinitialiser votre identité numérique pour utiliser la messagerie sécurisée sur cet appareil.",
  "sec_old_recovery_key_partial":
      "La nouvelle clé est active, mais certains secrets restent aussi lisibles avec l’ancienne. Changez à nouveau la clé plus tard pour la retirer complètement.",
  "sec_old_recovery_key_retired":
      "Votre ancienne clé de récupération ne fonctionne plus.",
  "sec_open_browser": "Ouvrir le navigateur",
  "sec_other_identities_changed":
      "{count, plural, one{L’identité de {count} autre personne a également changé.} other{Les identités de {count} autres personnes ont également changé.}}",
  "sec_passphrase_fair":
      "Correcte : une phrase secrète plus longue est plus sûre",
  "sec_passphrase_strong": "Phrase secrète forte",
  "sec_passphrase_weak":
      "Trop faible : utilisez une phrase secrète plus longue et plus variée",
  "sec_passphrases_must_match": "Les phrases secrètes doivent être identiques",
  "sec_progress_collecting": "Collecte des clés…",
  "sec_progress_collecting_count": "Collecte des clés… {done} sur {total}",
  "sec_progress_decrypting":
      "Vérification de la phrase secrète et déchiffrement…",
  "sec_progress_encrypting": "Chiffrement du fichier…",
  "sec_progress_importing": "Importation des clés…",
  "sec_progress_importing_count": "Importation des clés… {done} sur {total}",
  "sec_progress_starting": "Démarrage…",
  "sec_recovery": "Récupération",
  "sec_recovery_cannot_be_changed":
      "La récupération ne peut pas être modifiée tant que votre identité n’est pas complète sur ce compte.",
  "sec_recovery_key_confirmed_syncing":
      "Clé de récupération confirmée. En attente de la synchronisation de la nouvelle signature de cet appareil…",
  "sec_recovery_key_instead_of_phrase":
      "Clé de récupération (utilisable à la place de la phrase enregistrée) :",
  "sec_recovery_key_or_passphrase_label":
      "Clé de récupération ou phrase secrète",
  "sec_recovery_not_setup_desc":
      "Configurez la récupération pour conserver votre identité numérique et votre historique si vous perdez tous vos appareils.",
  "sec_recovery_setup_desc":
      "Votre clé de récupération restaure votre identité numérique et le stockage des clés si vous perdez l’accès à tous vos appareils.",
  "sec_reenter_phrase_label": "Saisissez à nouveau la phrase pour confirmer",
  "sec_reset_bullet_devices":
      "Tous les appareils sur lesquels vous êtes connecté devront être confirmés à nouveau",
  "sec_reset_bullet_history":
      "Vous perdrez l’historique des messages stocké uniquement sur le serveur",
  "sec_reset_bullet_kept":
      "Les informations de votre compte, vos contacts, vos préférences et votre liste de discussions seront conservés",
  "sec_reset_bullet_others":
      "Les autres utilisateurs verront que votre identité numérique a été réinitialisée",
  "sec_reset_confirm_dialog_body": "Cette opération est irréversible.",
  "sec_reset_confirm_dialog_title":
      "Voulez-vous vraiment réinitialiser votre identité numérique ?",
  "sec_reset_digital_identity": "Réinitialiser l’identité numérique",
  "sec_reset_digital_identity_subtitle":
      "Uniquement si vous avez perdu votre clé de récupération et tous vos appareils vérifiés.",
  "sec_reset_done_body":
      "Les nouvelles clés de signature croisée, le stockage des secrets et le stockage des clés sont configurés. Vérifiez à nouveau vos autres appareils ; vos correspondants verront que votre identité a été réinitialisée.",
  "sec_reset_done_title": "Votre identité numérique a été réinitialisée",
  "sec_reset_explain_note":
      "Ne réinitialisez votre identité numérique que si vous n’avez accès ni à un autre appareil vérifié ni à votre clé de récupération.",
  "sec_reset_explain_title":
      "Impossible de confirmer ? Vous devrez réinitialiser votre identité numérique.",
  "sec_reset_failed":
      "La réinitialisation n’a pas abouti. Vérifiez le mot de passe de votre compte et votre connexion, puis réessayez. Conservez la nouvelle phrase enregistrée : si le serveur a accepté une partie de la réinitialisation, elle sera nécessaire.",
  "sec_reset_form_title": "Réinitialisez votre identité numérique",
  "sec_reset_in_progress_note":
      "Création des nouvelles clés de signature croisée, du stockage des secrets et du stockage des clés. Gardez Parallax ouvert.",
  "sec_reset_step_1":
      "1. Enregistrez une nouvelle phrase de récupération. Elle remplace votre ancienne clé de récupération et s’affiche avant toute modification.",
  "sec_reset_step_2":
      "2. Saisissez {word} pour confirmer que vous comprenez que cette action est irréversible.",
  "sec_reset_step_3":
      "3. Saisissez le mot de passe de votre compte pour continuer.",
  "sec_resetting": "Réinitialisation…",
  "sec_room_keys": "Clés de salon",
  "sec_room_keys_desc":
      "Conservez une copie des clés de vos messages protégée par une phrase secrète, ou importez des clés exportées depuis Element ou une autre application Matrix.",
  "sec_save_file": "Enregistrer le fichier",
  "sec_saved_phrase_outside_parallax":
      "J’ai enregistré cette phrase hors de Parallax",
  "sec_saved_recovery_credentials":
      "J’ai enregistré mes identifiants de récupération",
  "sec_screen_protection_step_blocked":
      "La protection d’écran n’est pas disponible, cette étape n’a donc pas démarré.",
  "sec_screen_protection_unavailable":
      "La protection d’écran n’est pas disponible.",
  "sec_secure_messaging": "Messagerie sécurisée",
  "sec_setup_desc_blocked":
      "Les clés existantes ne peuvent pas être complétées ici en toute sécurité. Conservez toute phrase de récupération que vous avez. Si aucun de vos appareils ni aucune de vos clés ne peut être récupéré, vous pouvez réinitialiser votre identité numérique.",
  "sec_setup_desc_create":
      "Votre compte n’a pas encore d’identité numérique. Créez-en une pour vérifier vos appareils et sauvegarder les clés de vos messages. Vous enregistrerez d’abord une phrase de récupération.",
  "sec_setup_desc_repair":
      "Une partie de votre identité existe déjà. Saisissez votre clé de récupération ou votre phrase secrète pour terminer sa configuration sans la remplacer.",
  "sec_setup_desc_single_device":
      "D’autres appareils sont connectés à votre compte. Une nouvelle identité ne peut être créée que si cet appareil est le seul connecté. Déconnectez les autres, puis vérifiez à nouveau.",
  "sec_setup_encryption": "Configurer le chiffrement",
  "sec_setup_recovery": "Configurer la récupération",
  "sec_setup_secure_messaging": "Configurer la messagerie sécurisée",
  "sec_status_unavailable": "État de la sécurité indisponible",
  "sec_turn_on": "Activer",
  "sec_turn_on_key_storage_desc":
      "Saisissez votre clé de récupération ou votre phrase secrète. Une nouvelle sauvegarde est créée et protégée par votre clé de récupération actuelle.",
  "sec_turn_on_key_storage_failed":
      "Impossible d’activer le stockage des clés. Vérifiez votre clé de récupération ; rien n’a été réinitialisé.",
  "sec_turn_on_key_storage_title": "Activer le stockage des clés",
  "sec_type_word_label": "Saisissez {word}",
  "sec_use_another_device": "Utiliser un autre appareil",
  "sec_use_recovery_key": "Utiliser la clé de récupération",
  "sec_verify": "Vérifier",
  "sec_verify_again": "Vérifier à nouveau",
  "sec_verify_this_device": "Vérifier cet appareil",
  "sec_waiting_for_other_device":
      "Ouvrez l’application sur un autre appareil vérifié et acceptez la demande. Gardez les deux appareils ouverts pendant que vous comparez les emojis.",
  "sec_withdraw_verification": "Retirer la vérification",
  "sec_yes_reset_now": "Oui, réinitialiser maintenant",
  "spaces_admin_add_rooms_title": "Ajouter des salons",
  "spaces_admin_add_rooms_failed":
      "{count, plural, one{Impossible d’ajouter {count} salon. Vérifiez vos autorisations et réessayez.} other{Impossible d’ajouter {count} salons. Vérifiez vos autorisations et réessayez.}}",
  "spaces_admin_search_rooms_hint": "Rechercher des salons",
  "spaces_admin_no_rooms_to_add": "Aucun salon à ajouter",
  "spaces_admin_no_rooms_found": "Aucun salon trouvé",
  "spaces_admin_no_rooms_to_add_message":
      "Les salons que vous avez rejoints et qui ne sont pas encore dans cet espace apparaissent ici. Les discussions directes et les espaces ne peuvent pas être ajoutés.",
  "spaces_admin_add_room_access_footer":
      "L’ajout d’un salon ne modifie pas son accès. Pour le changer, allez dans Infos du salon › Sécurité et confidentialité.",
  "spaces_admin_member_count":
      "{count, plural, one{{count} membre} other{{count} membres}}",
  "spaces_admin_suggest_to_members": "Suggérer aux membres de l’espace",
  "spaces_admin_add_rooms_button":
      "{count, plural, one{Ajouter {count} salon} other{Ajouter {count} salons}}",
  "spaces_admin_avatar_pick_failed":
      "Impossible d’utiliser cette image. Essayez-en une autre.",
  "spaces_admin_the_space_fallback": "l’espace",
  "spaces_admin_access_space_members": "Membres de l’espace",
  "spaces_admin_access_space_members_desc":
      "Toute personne de {space} peut rejoindre le salon.",
  "spaces_admin_access_ask_to_join": "Sur demande",
  "spaces_admin_access_ask_to_join_space_desc":
      "Toute personne de {space} peut rejoindre le salon ; les autres doivent demander l’accès.",
  "spaces_admin_access_private": "Privé",
  "spaces_admin_access_private_room_desc":
      "Seules les personnes invitées peuvent rejoindre le salon. Les messages sont chiffrés de bout en bout.",
  "spaces_admin_access_public": "Public",
  "spaces_admin_access_public_desc":
      "Tout le monde peut entrer, y compris des personnes extérieures à votre organisation.",
  "spaces_admin_access_private_space_desc":
      "Seules les personnes invitées peuvent entrer.",
  "spaces_admin_access_ask_to_join_space_root_desc":
      "Tout le monde peut demander l’accès, mais un administrateur ou un modérateur doit accepter la demande.",
  "spaces_admin_your_server_fallback": "votre serveur",
  "spaces_admin_new_room_title": "Nouveau salon",
  "spaces_admin_new_space_title": "Nouvel espace",
  "spaces_admin_spaces_unavailable":
      "Les espaces ne sont pas disponibles pour ce compte.",
  "spaces_admin_choose_room_avatar": "Choisir l’avatar du salon",
  "spaces_admin_choose_space_avatar": "Choisir l’avatar de l’espace",
  "spaces_admin_room_name_label": "Nom du salon",
  "spaces_admin_space_name_label": "Nom de l’espace",
  "spaces_admin_add_name_hint": "Ajouter un nom…",
  "spaces_admin_topic_label": "Sujet (facultatif)",
  "spaces_admin_add_description_hint": "Ajouter une description…",
  "spaces_admin_who_has_access": "Qui a accès",
  "spaces_admin_address_section": "Adresse",
  "spaces_admin_address_footer":
      "Une adresse est nécessaire pour le rendre visible dans l’annuaire public.",
  "spaces_admin_room_address_label": "Adresse du salon",
  "spaces_admin_space_address_label": "Adresse de l’espace",
  "spaces_admin_invalid_address": "Adresse non valide",
  "spaces_admin_room_not_created": "Salon non créé",
  "spaces_admin_space_not_created": "Espace non créé",
  "spaces_admin_creation_not_confirmed": "Création non confirmée",
  "spaces_admin_creation_not_confirmed_message":
      "La demande est peut-être déjà parvenue à votre serveur. Vérifiez vos salons avant de réessayer.",
  "spaces_admin_room_created": "Salon créé",
  "spaces_admin_space_created": "Espace créé",
  "spaces_admin_sync_not_ready":
      "La synchronisation n’est pas encore prête. Vérifiez à nouveau dans un instant.",
  "spaces_admin_room_link_failed":
      "L’ajout à l’espace n’a pas encore pu être effectué.",
  "spaces_admin_creation_in_progress":
      "Un salon est encore en cours de création",
  "spaces_admin_creation_in_progress_message":
      "Attendez la fin de la demande précédente.",
  "spaces_admin_creating": "Création…",
  "spaces_admin_create_room": "Créer le salon",
  "spaces_admin_create_space": "Créer l’espace",
  "spaces_admin_leave_load_error":
      "Impossible de charger les salons de cet espace. Vérifiez votre connexion.",
  "spaces_admin_leave_anyway_title": "Quitter quand même ?",
  "spaces_admin_leave_anyway_message":
      "Personne d’autre n’administre {spaceName}. Si vous partez, personne ne pourra modifier ses paramètres ni gérer ses salons.",
  "spaces_admin_leave_anyway": "Quitter quand même",
  "spaces_admin_leave_room_failed": "Impossible de quitter {name}. Réessayez.",
  "spaces_admin_leave_space_failed":
      "Impossible de quitter l’espace. Réessayez.",
  "spaces_admin_leave_space_title": "Quitter l’espace",
  "spaces_admin_leave_prepare_failed": "Impossible de préparer votre départ",
  "spaces_admin_leave_only_admin_heading":
      "Personne d’autre n’administre {spaceName}",
  "spaces_admin_leave_space_heading": "Quitter {spaceName} ?",
  "spaces_admin_leave_assign_admin_warning":
      "Vous devez désigner un autre administrateur pour cet espace avant de pouvoir le quitter.",
  "spaces_admin_leave_assign_admin_subtitle":
      "Sinon, personne ne pourra le gérer.",
  "spaces_admin_choose_admins": "Choisir les administrateurs",
  "spaces_admin_leave_select_rooms_footer":
      "Sélectionnez les salons que vous souhaitez quitter parmi ceux qui ont un autre administrateur.",
  "spaces_admin_rooms_selected_count":
      "{count, plural, one{{count} salon sélectionné} other{{count} salons sélectionnés}}",
  "spaces_admin_deselect_all": "Tout désélectionner",
  "spaces_admin_select_all": "Tout sélectionner",
  "spaces_admin_space_label": "Espace",
  "spaces_admin_rooms_stay_in_title": "Salons où vous resterez",
  "spaces_admin_rooms_stay_in_footer":
      "Vous ne quitterez pas ces salons, car personne d’autre ne les administre.",
  "spaces_admin_room_admin_suffix": "{name} (administrateur)",
  "spaces_admin_leave_rooms_and_space":
      "{count, plural, one{Quitter {count} salon et l’espace} other{Quitter {count} salons et l’espace}}",
  "spaces_admin_manage_spaces_title": "Gérer les espaces",
  "spaces_admin_authorised_spaces_intro":
      "Espaces dont les membres peuvent rejoindre le salon sans invitation.",
  "spaces_admin_your_spaces": "Vos espaces",
  "spaces_admin_other_spaces_not_member":
      "Autres espaces dont vous n’êtes pas membre",
  "spaces_admin_unknown_space": "(Espace inconnu)",
  "spaces_admin_no_spaces_to_choose": "Aucun espace à choisir",
  "spaces_admin_no_spaces_to_choose_message":
      "Ajoutez ce salon à un espace que vous avez rejoint, puis réessayez.",
  "spaces_admin_load_space_error":
      "Impossible de charger cet espace. Vérifiez votre connexion.",
  "spaces_admin_update_suggestion_failed":
      "Impossible de mettre à jour la suggestion. Réessayez.",
  "spaces_admin_move_room_failed":
      "Impossible de déplacer le salon. Réessayez.",
  "spaces_admin_remove_room_confirm_title":
      "Retirer {roomName} de {spaceName} ?",
  "spaces_admin_remove_room_confirm_message":
      "Le retrait d’un salon ne modifie pas son accès. Pour le changer, allez dans Infos du salon › Sécurité et confidentialité.",
  "spaces_admin_remove_room_failed":
      "Impossible de retirer le salon. Réessayez.",
  "spaces_admin_space_settings": "Paramètres de l’espace",
  "spaces_admin_space_unavailable": "Espace indisponible",
  "spaces_admin_add_existing_rooms": "Ajouter des salons existants",
  "spaces_admin_create_new_room": "Créer un nouveau salon",
  "spaces_admin_add_first_room": "Ajoutez votre premier salon",
  "spaces_admin_no_rooms_in_space":
      "Aucun salon dans cet espace pour l’instant",
  "spaces_admin_manage_rooms_admin_footer":
      "Les salons suggérés sont mis en avant auprès des membres de l’espace. Utilisez le menu pour réorganiser ou retirer des salons.",
  "spaces_admin_manage_rooms_readonly_footer":
      "Seuls les administrateurs de l’espace peuvent ajouter, retirer ou réorganiser des salons.",
  "spaces_admin_room_count":
      "{count, plural, one{{count} salon} other{{count} salons}}",
  "spaces_admin_suggested_badge": "Suggéré",
  "spaces_admin_not_joined_badge": "Non rejoint",
  "spaces_admin_options_for_room": "Options pour {name}",
  "spaces_admin_remove_suggestion": "Retirer la suggestion",
  "spaces_admin_mark_as_suggested": "Marquer comme suggéré",
  "spaces_admin_move_up": "Monter",
  "spaces_admin_move_down": "Descendre",
  "spaces_admin_remove_from_space": "Retirer de l’espace",
  "spaces_admin_error_name_length":
      "Le nom doit contenir entre 1 et 255 caractères. Réessayez.",
  "spaces_admin_error_address_required":
      "Les accès public et sur demande nécessitent une adresse valide. Vérifiez-la et réessayez.",
  "spaces_admin_error_offline":
      "Connectez-vous à votre compte et au réseau, puis réessayez.",
  "spaces_admin_error_encryption_unavailable":
      "Le chiffrement n’est pas disponible. Configurez-le avant de créer un salon privé, puis réessayez.",
  "spaces_admin_error_avatar_too_large":
      "Cette image est trop grande pour un avatar. Choisissez-en une plus petite.",
  "spaces_admin_error_avatar_upload":
      "Impossible d’envoyer l’avatar. Réessayez ou supprimez-le.",
  "spaces_admin_error_session_changed": "Votre session a changé. Réessayez.",
  "spaces_admin_error_choose_access":
      "Choisissez qui peut rejoindre l’espace, puis réessayez.",
  "spaces_admin_error_join_space_first":
      "Rejoignez l’espace avant d’y créer des salons.",
  "spaces_admin_error_no_add_permission":
      "Vous n’êtes pas autorisé à ajouter des salons à cet espace.",
  "spaces_admin_error_access_not_supported":
      "Votre serveur ne prend pas en charge ce type d’accès. Choisissez-en un autre.",
  "spaces_admin_explore_rooms": "Explorer les salons",
  "spaces_admin_manage_rooms": "Gérer les salons",
  "spaces_admin_manage_rooms_subtitle":
      "Ajouter, retirer, suggérer et réorganiser les salons de cet espace",
  "spaces_admin_add_to_space": "Ajouter à l’espace",
  "spaces_admin_add_room_access_note":
      "L’ajout d’un salon ne modifie pas son accès.",
  "spaces_admin_added_to_space": "Ajouté à {spaceName}.",
  "spaces_admin_add_to_space_failed":
      "Impossible d’ajouter le salon à {spaceName}. Réessayez.",
  "qr_login_link_recovery_description":
      "Parallax partage vos clés de chiffrement avec le nouvel appareil afin qu’il soit vérifié immédiatement. Assurez-vous que personne ne peut voir cet écran.",
  "qr_login_enter_2_digit_code": "Saisissez le code à 2 chiffres",
  "qr_login_link_new_device": "Associer un nouvel appareil",
  "qr_login_link_new_device_subtitle":
      "Connectez-vous sur un autre téléphone avec un code QR",
  "qr_login_new_device_linked": "Nouvel appareil associé.",
  "qr_login_link_intro_subtitle":
      "Connectez-vous sur un autre téléphone en scannant le code QR affiché ici. Le nouvel appareil est vérifié et peut lire l’historique de vos messages.",
  "qr_login_link_step_1": "Ouvrez Parallax ou Element X sur l’autre appareil",
  "qr_login_link_step_2": "Sélectionnez « Se connecter avec un code QR »",
  "qr_login_link_step_3":
      "Scannez le code QR affiché ici avec l’autre appareil",
  "qr_login_show_qr_code": "Afficher le code QR",
  "qr_login_loading_qr_code": "Chargement du code QR…",
  "qr_login_qr_semantics_label": "Code QR de connexion",
  "qr_login_enter_number_title":
      "Saisissez le nombre affiché sur votre autre appareil",
  "qr_login_enter_number_subtitle":
      "Cela permet de vérifier que la connexion à votre autre appareil est sécurisée.",
  "qr_login_finish_in_browser_title": "Terminez dans votre navigateur",
  "qr_login_finish_in_browser_subtitle":
      "Confirmez la nouvelle connexion auprès de votre fournisseur de compte. S'il affiche un code, vérifiez qu'il correspond à celui de votre autre appareil.",
  "qr_login_open_browser_again": "Rouvrir le navigateur",
  "qr_login_sharing_encryption_keys": "Partage de vos clés de chiffrement",
  "qr_login_secrets_error_title": "Impossible de lire vos clés de chiffrement",
  "qr_login_secrets_error_subtitle":
      "Vérifiez votre clé de récupération et réessayez. Pour associer un appareil, la récupération doit être configurée dans Paramètres → Sécurité.",
  "qr_login_error_cancelled_title": "Demande de connexion annulée",
  "qr_login_error_cancelled_subtitle":
      "La connexion a été annulée sur l'autre appareil.",
  "qr_login_error_declined_title": "Connexion refusée",
  "qr_login_error_declined_subtitle":
      "La connexion a été refusée sur l'autre appareil.",
  "qr_login_error_expired_title": "La connexion n'a pas été terminée à temps",
  "qr_login_error_expired_subtitle":
      "La connexion a expiré. Veuillez réessayer.",
  "qr_login_error_unsupported_title": "Code QR non pris en charge",
  "qr_login_error_provider_unsupported_subtitle":
      "Votre fournisseur de compte ne permet pas de se connecter sur un nouvel appareil avec un code QR.",
  "qr_login_error_linking_unsupported_subtitle":
      "Votre autre appareil ne permet pas de se connecter à Parallax avec un code QR.",
  "qr_login_error_insecure_title": "Connexion non sécurisée",
  "qr_login_error_insecure_subtitle":
      "Impossible d'établir une connexion sécurisée avec le nouvel appareil. Vos appareils existants restent en sécurité ; vous n'avez pas à vous en inquiéter.",
  "qr_login_error_check_code_title": "Les nombres ne correspondent pas",
  "qr_login_error_check_code_subtitle":
      "Réessayez en vous assurant de saisir correctement le code à 2 chiffres. Si les nombres ne correspondent toujours pas, contactez votre fournisseur de compte.",
  "qr_login_error_something_went_wrong": "Une erreur s'est produite",
  "qr_login_error_connection_lost_subtitle":
      "Cela peut être dû à un problème de réseau ou de serveur. Vérifiez votre connexion Internet.",
  "qr_login_error_unexpected_subtitle":
      "Une erreur inattendue s'est produite. Veuillez réessayer.",
  "qr_login_error_other_not_signed_in_title": "Autre appareil non connecté",
  "qr_login_error_other_not_signed_in_subtitle":
      "Connectez-vous sur votre autre appareil, puis réessayez, ou utilisez un autre appareil déjà connecté.",
  "qr_login_windows_scanner_unavailable":
      "La lecture de codes QR avec la caméra n'est pas encore disponible sur Windows. Connectez-vous avec votre mot de passe ou votre clé de récupération, ou scannez ce code depuis votre téléphone.",
  "qr_login_intro_title":
      "Ouvrez Element ou Parallax sur un autre appareil pour obtenir le code QR",
  "qr_login_intro_subtitle":
      "Disponible uniquement si votre fournisseur de compte le prend en charge.",
  "qr_login_intro_step_1":
      "Ouvrez Element sur un ordinateur, ou Parallax sur un autre téléphone",
  "qr_login_intro_step_2":
      "Cliquez sur votre avatar (dans Parallax, ouvrez Paramètres)",
  "qr_login_intro_step_3": "Sélectionnez « Associer un nouvel appareil »",
  "qr_login_intro_step_4": "Scannez le code QR avec cet appareil",
  "qr_login_ready_to_scan": "Prêt à scanner",
  "qr_login_camera_permission_title":
      "Autorisez l'accès à la caméra pour scanner le code QR",
  "qr_login_camera_permission_subtitle":
      "Pour continuer, vous devez autoriser Parallax à utiliser la caméra de votre appareil.",
  "qr_login_check_code_title":
      "Saisissez le nombre ci-dessous sur votre autre appareil",
  "qr_login_check_code_subtitle":
      "Vous devrez saisir les deux chiffres affichés sur cet appareil.",
  "qr_login_verification_code_title": "Votre code de vérification",
  "qr_login_verification_code_subtitle":
      "Votre fournisseur de compte peut vous demander ce code pour vérifier la connexion.",
  "qr_login_scan_title": "Scannez le code QR",
  "qr_login_establishing_connection": "Établissement d'une connexion sécurisée",
  "qr_login_wrong_qr_code_title": "Mauvais code QR",
  "qr_login_wrong_qr_code_subtitle":
      "Utilisez le code QR affiché sur l'autre appareil.",
  "qr_login_what_now": "Et maintenant ?",
  "qr_login_insecure_step_1":
      "Réessayez de vous connecter avec un code QR, au cas où il s'agirait d'un problème de réseau",
  "qr_login_insecure_step_2":
      "Si le problème persiste, essayez un autre réseau Wi-Fi ou utilisez vos données mobiles à la place du Wi-Fi",
  "qr_login_insecure_step_3":
      "Si cela ne fonctionne pas, connectez-vous manuellement",
  "qr_login_waiting_other_device": "En attente de votre autre appareil",
  "backend_error_init_storage":
      "Impossible d'initialiser le stockage local Matrix ou le chiffrement.",
  "backend_error_outbox_open_failed":
      "Impossible d'ouvrir la boîte d'envoi chiffrée. Aucun message enregistré n'a été remplacé.",
  "backend_error_reauthenticate":
      "Connectez-vous à nouveau pour rétablir la session Matrix existante.",
  "backend_failure_account_reconnecting":
      "le compte était en cours de reconnexion",
  "backend_failure_cannot_edit": "ce message ne peut plus être modifié",
  "backend_failure_devices_unapproved":
      "les nouveaux appareils n'ont pas été approuvés",
  "backend_failure_encryption_recipients":
      "impossible de confirmer qui peut le lire (chiffrement)",
  "backend_failure_no_connection": "aucune connexion au serveur",
  "backend_failure_not_acknowledged": "le serveur ne l'a pas confirmé",
  "backend_failure_not_in_room": "vous n'êtes plus dans ce salon",
  "backend_failure_rate_limited": "le serveur a demandé de ralentir",
  "backend_failure_reconnecting":
      "reconnexion à votre compte toujours en cours",
  "backend_failure_reply_unavailable":
      "le message auquel vous avez répondu n'est pas disponible",
  "backend_failure_server_refused": "le serveur l'a refusé",
  "backend_failure_sign_in_again": "vous devez vous reconnecter",
  "backend_failure_still_sending":
      "un autre message était encore en cours d'envoi",
  "backend_failure_timeout": "le serveur a mis trop de temps à répondre",
  "backend_failure_too_large": "trop volumineux pour le serveur",
  "backend_failure_undo_save_failed":
      "l'annulation n'a pas pu être enregistrée",
  "backend_failure_unknown": "erreur inconnue",
  "backend_preview_chat_theme_changed": "Thème de la discussion modifié",
  "backend_preview_deleted_message": "Message supprimé",
  "backend_preview_encrypted_message": "Message chiffré",
  "backend_preview_file": "Fichier",
  "backend_preview_photo": "Photo",
  "backend_preview_sender_you": "Vous",
  "backend_preview_sent_file": "{sender} a envoyé un fichier",
  "backend_preview_sent_photo": "{sender} a envoyé une photo",
  "backend_preview_sent_video": "{sender} a envoyé une vidéo",
  "backend_preview_video": "Vidéo",
  "backend_push_action_mark_as_read": "Marquer comme lu",
  "backend_push_active_firebase":
      "Appareil enregistré. La réception des notifications push en conditions réelles n'a pas été vérifiée.",
  "backend_push_active_in_app_android_foreground":
      "Les notifications sont activées, mais Android n'a pas autorisé la connexion en arrière-plan ; elles n'arrivent donc que lorsque Parallax est en cours d'exécution.",
  "backend_push_active_in_app_apple_foreground":
      "Les notifications sont activées. Elles arrivent lorsque Parallax est en cours d'exécution ; iPhone, iPad et Mac n'autorisent pas la connexion permanente en arrière-plan utilisée par Android.",
  "backend_push_active_in_app_background":
      "Les notifications sont activées. Parallax reste connecté à votre serveur d'accueil en arrière-plan.",
  "backend_push_active_unified_push":
      "Les notifications sont activées avec UnifiedPush via {host}.",
  "backend_push_channel_description":
      "Alertes de message génériques de Parallax",
  "backend_push_cleanup_failed":
      "Les notifications push sont désactivées localement, mais le nettoyage a échoué. Réessayez avant de vous déconnecter ; si nécessaire, supprimez le pusher de cet appareil dans les paramètres de votre serveur d'accueil.",
  "backend_push_error_firebase_start":
      "Impossible de démarrer les notifications push. Vérifiez votre application Android Firebase, l'association passerelle/projet, l'autorisation et la connexion au serveur d'accueil. Aucune réception n'est confirmée.",
  "backend_push_error_in_app_start":
      "Impossible de démarrer les notifications. Autorisez les notifications de Parallax dans {settings}, puis réessayez.",
  "backend_push_error_no_gateway":
      "Aucune passerelle push Matrix utilisable n'a été trouvée pour ce point de terminaison.",
  "backend_push_error_setup_unconfirmed":
      "{message} Aucune réception n'est confirmée.",
  "backend_push_error_stopped":
      "Les notifications push se sont arrêtées après un échec d'enregistrement ou de notification. Relancez le nettoyage, vérifiez votre configuration et réactivez-les.",
  "backend_push_error_unified_push_start":
      "Impossible de démarrer UnifiedPush. Vérifiez votre application distributrice (par exemple ntfy), sa passerelle Matrix, l'autorisation de notification et la connexion au serveur d'accueil. Aucune réception n'est confirmée.",
  "backend_push_issue_app_id":
      "Définissez un identifiant d'application de pusher Matrix en DNS inversé correspondant à votre passerelle (64 caractères maximum).",
  "backend_push_issue_choose_distributor":
      "Choisissez un distributeur UnifiedPush installé.",
  "backend_push_issue_firebase_app_id":
      "L'identifiant d'application Android Firebase doit correspondre à l'identifiant d'expéditeur de messagerie fourni. Utilisez le même projet Firebase que votre passerelle.",
  "backend_push_issue_firebase_options":
      "Fournissez vos propres FirebaseOptions : clé d'API, identifiant d'application Android, identifiant d'expéditeur de messagerie et identifiant de projet.",
  "backend_push_issue_gateway_path":
      "L'URL de la passerelle doit se terminer par /_matrix/push/v1/notify.",
  "backend_push_issue_gateway_url":
      "Définissez l'URL HTTPS de votre propre passerelle push Matrix (sans identifiants, requête ni fragment).",
  "backend_push_notification_body": "Ouvrez Parallax pour lire vos messages.",
  "backend_push_notification_title": "Nouveau message",
  "backend_push_provider_built_in": "Intégré",
  "backend_push_status_blocked_android":
      "Les notifications sont bloquées. Autorisez-les dans les paramètres de l'application Android, puis réactivez les notifications push.",
  "backend_push_status_blocked_in_app":
      "Les notifications sont bloquées. Autorisez-les pour Parallax dans {settings}, puis réactivez-les.",
  "backend_push_status_configured_off":
      "Configuré mais désactivé. Vérifiez le consentement pour activer les notifications push.",
  "backend_push_status_disabled":
      "Les notifications push sont désactivées. Aucun nouvel enregistrement ni aucune navigation ne sont autorisés.",
  "backend_push_status_off":
      "Les notifications push sont désactivées. Utilisez uniquement votre propre passerelle et votre propre projet Firebase.",
  "backend_push_status_registering_device":
      "Demande d'autorisation de notification et enregistrement de votre appareil…",
  "backend_push_status_registering_unified_push":
      "Demande d'autorisation de notification et enregistrement auprès de votre distributeur UnifiedPush…",
  "backend_push_status_signed_out":
      "Connectez-vous à un compte Matrix avant d'activer les notifications push.",
  "backend_push_status_turning_on": "Activation des notifications…",
  "backend_push_status_updating": "Mise à jour de votre enregistrement push…",
  "backend_room_address_in_use":
      "Cette adresse de salon est déjà prise. Choisissez-en une autre.",
  "backend_room_creation_encryption_unavailable":
      "Le chiffrement n'est pas disponible. Configurez-le ou désactivez explicitement « Salon chiffré », puis réessayez.",
  "backend_room_creation_invalid_name":
      "Le nom du salon doit contenir entre 1 et 255 caractères. Réessayez.",
  "backend_room_creation_rejected":
      "Le serveur a rejeté cette demande de salon. Vérifiez vos paramètres ou vos autorisations, puis réessayez.",
  "backend_room_creation_sign_in_first":
      "Connectez-vous avant de créer un salon et vérifiez votre connexion, puis réessayez.",
  "backend_room_details_unavailable": "Détails du salon indisponibles",
  "backend_system_settings_android": "les paramètres Android",
  "backend_system_settings_browser": "les paramètres de votre navigateur",
  "backend_system_settings_ios": "l'application Réglages",
  "backend_system_settings_macos": "les Réglages Système",
  "backend_system_settings_windows": "les Paramètres Windows",
  "backend_unable_to_decrypt": "🔒 Impossible de déchiffrer ce message",
  "backend_verification_step_failed":
      "Impossible de terminer cette étape. Réessayez ou annulez.",
  "room_media_could_not_load_room_details":
      "Impossible de charger les détails du salon. Vérifiez votre connexion et réessayez.",
  "room_media_invitations_sent":
      "{count, plural, one{{count} invitation envoyée.} other{{count} invitations envoyées.}}",
  "room_media_could_not_open_sharing": "Impossible d'ouvrir le partage.",
  "room_media_could_not_update_favourites":
      "Impossible de mettre à jour les favoris. Réessayez.",
  "room_media_failed_unmuting_room":
      "Impossible de réactiver les notifications de ce salon, veuillez réessayer.",
  "room_media_failed_muting_room":
      "Impossible de mettre ce salon en sourdine, veuillez réessayer.",
  "room_media_space_settings": "Paramètres de l'espace",
  "room_media_room_info": "Infos du salon",
  "room_media_back_to_room": "Retour au salon",
  "room_media_edit_details": "Modifier les détails",
  "room_media_refresh_room_details": "Actualiser les détails du salon",
  "room_media_room_details_unavailable": "Détails du salon indisponibles",
  "room_media_people_count":
      "{count, plural, one{{count} personne} other{{count} personnes}}",
  "room_media_badge_space": "Espace",
  "room_media_encrypted": "Chiffré",
  "room_media_not_encrypted": "Non chiffré",
  "room_media_public_space": "Espace public",
  "room_media_public_room": "Salon public",
  "room_media_unfavourite": "Retirer des favoris",
  "room_media_favourite": "Favori",
  "room_media_unmute": "Réactiver",
  "room_media_mute": "Sourdine",
  "room_media_call": "Appeler",
  "room_media_invite": "Inviter",
  "room_media_topic": "Sujet",
  "room_media_add_topic": "Ajouter un sujet",
  "room_media_people": "Personnes",
  "room_media_requests_to_join": "Demandes d'accès",
  "room_media_roles_permissions": "Rôles et autorisations",
  "room_media_notifications_default": "Par défaut · {mode}",
  "room_media_notifications_custom": "Personnalisé · {mode}",
  "room_media_security_privacy": "Sécurité et confidentialité",
  "room_media_message_encryption_enabled": "Chiffrement des messages activé",
  "room_media_message_encryption_subtitle":
      "Les messages sont protégés par des cadenas. Seuls vous et les destinataires avez les clés uniques pour les déverrouiller.",
  "room_media_report_room": "Signaler le salon",
  "room_media_leave_space": "Quitter l'espace",
  "room_media_leave_conversation": "Quitter la conversation",
  "room_media_leave_room": "Quitter le salon",
  "room_media_account_changed": "Compte modifié",
  "room_media_joining_room": "Accès au salon…",
  "room_media_join_not_confirmed": "Accès non confirmé",
  "room_media_join_account_changed_body":
      "Fermez cette fenêtre et rouvrez le salon avec votre compte actuel.",
  "room_media_join_waiting_body":
      "Attente de l'envoi et de la synchronisation du salon, jusqu'à 30 secondes. Vous pouvez arrêter d'attendre.",
  "room_media_join_unconfirmed_body":
      "La demande est peut-être déjà parvenue à votre serveur. Vérifiez à nouveau pour récupérer l'accès existant. En cas de refus du serveur, une invitation peut être nécessaire.",
  "room_media_stop_waiting": "Arrêter d'attendre",
  "room_media_chat_picture_subtitle":
      "Image de la discussion · visible uniquement sur ce téléphone",
  "room_media_change_picture": "Changer l'image",
  "room_media_choose_picture": "Choisir une image",
  "room_media_remove_picture": "Retirer l'image",
  "room_media_app_logo_ellipsis": "Logo de l'application…",
  "room_media_app_logo_menu_subtitle":
      "Logo d'application affiché lorsque la discussion n'a pas d'image",
  "room_media_invalid_picture_file":
      "Ce fichier n'est pas une image lisible par l'application.",
  "room_media_could_not_update_picture":
      "Impossible de mettre à jour l'image de cette discussion.",
  "room_media_logo_automatic": "Automatique",
  "room_media_logo_none": "Aucun logo — afficher la lettre",
  "room_media_app_logo": "Logo de l'application",
  "room_media_app_logo_picker_subtitle":
      "Utilisé lorsque cette discussion n'a pas d'image et que l'option Logos d'applications est activée dans Paramètres → Apparence.",
  "room_media_logo_nothing_detected": "Rien de détecté pour cette discussion",
  "room_media_logo_detected": "Détecté : {network}",
  "room_media_sync_issue_network":
      "Impossible de joindre votre serveur d'accueil. Vérifiez votre connexion et réessayez.",
  "room_media_sync_issue_homeserver":
      "Votre serveur d'accueil a rejeté la synchronisation des salons. Réessayez.",
  "room_media_sync_issue_processing":
      "Impossible de traiter les mises à jour des salons. Réessayez.",
  "room_media_sync_large_accounts":
      "Le chargement peut prendre un peu plus de temps pour les comptes volumineux.",
  "room_media_sync_failed": "Impossible de synchroniser vos salons",
  "room_media_syncing_rooms": "Synchronisation de vos salons…",
  "room_media_retry_sync": "Relancer la synchronisation",
  "room_media_pause": "Pause",
  "room_media_play": "Lire",
  "room_media_session_ended": "Cette session multimédia est terminée.",
  "room_media_could_not_open": "Impossible d'ouvrir le média.",
  "room_media_open_failed_detail":
      "Le fichier est peut-être indisponible, trop volumineux ou non pris en charge sur cet appareil.",
  "room_media_attachment_fallback": "Pièce jointe",
  "room_media_image_semantic_label": "Image : {name}. Pincez pour zoomer.",
  "room_media_close_media": "Fermer le média",
  "room_media_reaction_to_photo_suffix": " à la photo {number}",
  "room_media_could_not_load_receipts":
      "Impossible de charger les accusés de lecture.",
  "room_media_read_receipts": "Accusés de lecture",
  "room_media_read_receipts_description":
      "Derniers accusés de lecture partagés pour ce message. L'absence d'accusé ne signifie pas que le message n'a pas été lu.",
  "room_media_receipts_account_changed":
      "Le compte a changé. Rouvrez les accusés de lecture.",
  "room_media_receipts_unavailable":
      "Les accusés de lecture ne sont pas disponibles pour ce compte.",
  "room_media_no_read_receipts":
      "Aucun accusé de lecture partagé pour ce message.",
  "room_media_file_too_large": "Choisissez un fichier de moins de 100 Mo.",
  "room_media_send_file_title": "Envoyer le fichier ?",
  "room_media_send_file_action": "Envoyer le fichier",
  "room_media_file_upload_failed":
      "Échec de l'envoi du fichier. Il a peut-être été envoyé.",
  "room_media_file_saved": "Fichier enregistré.",
  "room_media_could_not_save_attachment":
      "Impossible d'enregistrer cette pièce jointe.",
  "room_media_max_photos": "Sélectionnez 10 photos au maximum.",
  "room_media_photo_count":
      "{count, plural, one{{count} photo} other{{count} photos}}",
  "room_media_photos_order_hint":
      "Les photos sont envoyées dans l'ordre. Appuyez sur l'icône de modification pour recadrer, faire pivoter ou annoter une photo. Si un envoi échoue, les photos précédentes peuvent rester dans le salon.",
  "room_media_edit_photo_number": "Modifier la photo {number}",
  "room_media_send_photos": "Envoyer les photos",
  "room_media_photo_upload_failed":
      "Échec de l'envoi des photos. Certaines ont peut-être été envoyées.",
  "room_media_attachments_max_size":
      "Les pièces jointes ne doivent pas dépasser 100 Mo.",
  "room_media_attachment_empty": "La pièce jointe sélectionnée est vide.",
  "room_media_no_recording_produced":
      "Le microphone n’a produit aucun enregistrement.",
  "room_media_voice_preview_size":
      "Les aperçus vocaux doivent faire entre 1 octet et 100 Mo.",
  "room_media_tap_to_open_image": "Touchez pour ouvrir l’image",
  "room_media_image_unavailable": "Image indisponible",
  "room_media_loading_image": "Chargement de l’image…",
};
