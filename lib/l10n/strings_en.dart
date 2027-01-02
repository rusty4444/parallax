// English (Australian) UI strings for Parallax.
const stringsEn = <String, String>{
  'account': 'Account',
  'notifications': 'Notifications',
  'appearance': 'Appearance',
  'chats': 'Chats',
  'media': 'Media',
  'privacy': 'Privacy',
  'security': 'Security',
  'advanced': 'Advanced',
  'about': 'About & help',
  'signOut': 'Sign out',
  'language': 'Language',
  'systemDefault': 'System default',
  'search': 'Search',
  'newChat': 'New chat',
  'settings': 'Settings',
  'rooms': 'Rooms',
  'common_cancel': 'Cancel',
  'common_back': 'Back',
  'common_retry': 'Retry',
  'common_save': 'Save',
  'common_saving': 'Saving…',
  'common_close': 'Close',
  'common_try_again': 'Try again',
  'common_delete': 'Delete',
  'common_accept': 'Accept',
  'common_decline': 'Decline',
  'common_reject': 'Reject',
  'common_done': 'Done',
  'common_refresh': 'Refresh',
  'common_share': 'Share',
  'common_clear': 'Clear',
  'common_copy': 'Copy',
  'common_remove': 'Remove',
  'common_add': 'Add',
  'common_create': 'Create',
  'common_continue': 'Continue',
  'common_ok': 'OK',
  'common_got_it': 'Got it',
  'common_open': 'Open',
  'common_leave': 'Leave',
  'common_join': 'Join',
  'common_send': 'Send',
  'common_reply': 'Reply',
  'common_forward': 'Forward',
  'common_reset': 'Reset',
  'common_apply': 'Apply',
  'common_skip': 'Skip',
  'common_no': 'No',
  'common_off': 'Off',
  'common_loading': 'Loading…',
  'common_load_more': 'Load more',
  'common_check_again': 'Check again',
  'common_password': 'Password',
  'common_message': 'Message',
  'common_messages': 'Messages',
  'common_message_removed': 'Message removed',
  'common_emoji': 'Emoji',
  'common_could_not_save_setting': 'Couldn’t save this setting.',
  'common_something_went_wrong': 'Something went wrong.',
  'common_dismiss': 'Dismiss',
  'core_push_unavailable':
      'Push notifications are unavailable: local notification storage could not be cleared. Push stays off. Retry to enable notification settings.',
  'core_startup_storage_error':
      'Could not initialize local Matrix storage or encryption. Try again; if this continues, check device storage and permissions.',
  'core_push_cleanup_failed':
      'Push cleanup failed. Retry before enabling push or signing out; you may need to remove this device’s pusher on your homeserver.',
  'core_push_room_unavailable':
      'This notification’s room is not joined or is unavailable.',
  'core_push_room_open_failed':
      'Could not open the notification’s room. Try again.',
  'core_push_room_resolve_failed':
      'Could not resolve the notification’s room. Refresh and retry.',
  'core_retry_notifications': 'Retry notifications',
  'core_could_not_start': 'Couldn’t start Parallax',
  'login_error_invalid_provider':
      'Enter a Matrix ID, server name or HTTPS URL.',
  'login_error_discover_failed':
      'Couldn’t discover sign-in options. Check the provider and connection.',
  'login_error_browser_failed':
      'Browser sign-in did not complete. You can try again.',
  'login_error_provider_mismatch':
      'This Matrix ID belongs to {domain}. Choose Other and enter that provider to sign in there.',
  'login_error_sign_in_failed':
      'Couldn’t sign in. Check your server, credentials and connection.',
  'login_eyebrow': 'Matrix messaging, in depth',
  'login_headline_wide': 'Every angle of\nthe conversation.',
  'login_headline': 'Every angle\nof the\nconversation.',
  'login_tagline':
      'Parallax keeps your conversations close — encrypted, quick and warm.',
  'login_panel_heading': 'SIGN IN TO MATRIX',
  'login_account_provider': 'Account provider',
  'login_matrix_org_description':
      'Matrix.org is a large, free server on the public Matrix network for secure, decentralised communication, run by the Matrix.org Foundation.',
  'login_provider_other': 'Other',
  'login_provider_other_description':
      'Use a different account provider, such as your own private server or a work account.',
  'login_about_to_sign_in': 'You’re about to sign in to {host}',
  'login_homeserver_label': 'Homeserver',
  'login_homeserver_or_id_label': 'Homeserver URL or Matrix ID',
  'login_homeserver_url_label': 'Homeserver URL',
  'login_homeserver_helper':
      'If your account is provided by your company or a community, enter its address (example: companyname.com).',
  'login_validate_provider': 'Enter a Matrix ID or HTTPS homeserver',
  'login_validate_https_url': 'Enter an HTTPS homeserver URL',
  'login_find_options': 'Find sign-in options',
  'login_continue_sso': 'Continue with SSO',
  'login_continue_oidc': 'Continue with OpenID Connect',
  'login_no_supported_methods': 'No supported sign-in methods were advertised.',
  'login_username_label': 'Matrix ID or username',
  'login_validate_username': 'Enter your username',
  'login_hide_password': 'Hide password',
  'login_show_password': 'Show password',
  'login_validate_password': 'Enter your password',
  'login_connecting': 'Connecting…',
  'login_submit': 'Enter the matrix',
  'login_qr_code': 'Sign in with QR code',
  'login_footer_features':
      'Choose the sign-in methods advertised by your provider. Browser sign-in returns to this app.',
  'login_footer_basic': 'Your account must already exist on the homeserver.',
  'settings_connected_to_matrix': 'CONNECTED TO MATRIX',
  'settings_matrix_account': 'Matrix account',
  'settings_security_restore_required': 'Recovery required on this device',
  'settings_security_setup_account': 'Set up encryption for this account',
  'settings_security_finish_identity': 'Finish setting up your identity',
  'settings_security_needs_attention': 'Encryption needs attention',
  'settings_security_subtitle': 'Keys, recovery, verification',
  'settings_eyebrow': 'Make it yours',
  'settings_account_subtitle': 'Profile, devices, deletion',
  'settings_notifications_subtitle': 'Chats, mentions and calls',
  'settings_appearance_theme_summary': 'Theme: {theme}',
  'settings_chats_subtitle': 'Undo send, reactions, emoji',
  'settings_media_subtitle': 'Thumbnails and upload quality',
  'settings_privacy_subtitle': 'Screen lock, read receipts',
  'settings_advanced_subtitle': 'Calls, links and server setup',
  'settings_about_subtitle': 'Version, licences, feedback',
  'settings_version_footer':
      'Parallax {version} · Every angle of the conversation.',
  'settings_account_manage': 'Manage account',
  'settings_account_profile_password': 'Profile and password',
  'settings_account_profile_password_sub': 'Display name, avatar and password',
  'settings_account_eyebrow': 'Who you are',
  'settings_account_profile_group': 'Profile',
  'settings_account_devices_group': 'Devices',
  'settings_account_devices_sub': 'This and other sessions',
  'settings_account_danger_zone': 'Danger zone',
  'settings_account_danger_footer':
      'Deleting your account can’t be undone. To switch accounts, sign out from the main Settings screen instead.',
  'settings_account_delete': 'Delete account',
  'settings_account_delete_sub':
      'Permanently deactivate your account on this homeserver',
  'settings_chats_eyebrow': 'Say it your way',
  'settings_chats_touch_group': 'Touch',
  'settings_media_eyebrow': 'Photos, videos and files',
  'settings_media_in_chats_group': 'In chats',
  'settings_privacy_eyebrow': 'Your business',
  'settings_privacy_this_device_group': 'This device',
  'settings_privacy_screen_lock': 'Screen lock',
  'settings_privacy_pin_biometric': 'PIN and biometric unlock',
  'settings_privacy_pin': 'PIN',
  'settings_privacy_activity_group': 'Activity',
  'settings_privacy_invites_blocking_group': 'Invites and blocking',
  'settings_privacy_blocked_users': 'Blocked users',
  'settings_privacy_blocked_users_sub': 'People whose messages you don’t see',
  'settings_advanced_eyebrow': 'Under the hood',
  'settings_advanced_required_group': 'Required for advanced features',
  'settings_advanced_required_footer':
      'Optional additions for your own homeserver. Normal chats do not require a custom server.',
  'settings_advanced_server_setup': 'Server & bridge setup',
  'settings_advanced_server_setup_sub':
      'Video thumbnails, compatibility and setup instructions',
  'appearance_could_not_save_pref': 'Couldn’t save this preference. Try again.',
  'appearance_double_tap_reaction': 'Double-tap reaction',
  'appearance_more_emoji': 'More emoji…',
  'appearance_single_emoji_required': 'Choose a single standard emoji.',
  'appearance_font': 'Font',
  'appearance_text_size': 'Text size',
  'appearance_percent_semantic': '{percent} percent',
  'appearance_compact_layout': 'Compact layout',
  'appearance_compact_layout_sub': 'Reduce spacing in conversations.',
  'appearance_sync_all_devices': 'Same settings on all devices',
  'appearance_sync_all_devices_sub':
      'Uses your Matrix account. Theme, font, chat colours and backgrounds, and your chat, media, privacy and notification settings follow you to every device. Text size, app lock and how notifications arrive stay on each device. Turning this on takes the settings from your other devices.',
  'appearance_show_chat_themes': 'Show chat themes',
  'appearance_show_chat_themes_sub':
      'Bubble colours and backgrounds other Parallax users set for everyone in a chat. Your own choice for a chat always wins.',
  'appearance_chat_row_style': 'Chat row style',
  'appearance_chat_row_style_sub':
      'Cards, a flat list, or compact rows that fit more chats.',
  'appearance_row_style_cards': 'Cards',
  'appearance_row_style_list': 'List',
  'appearance_row_style_compact': 'Compact',
  'appearance_message_preview': 'Message preview',
  'appearance_message_preview_sub':
      'How much of the last message each chat shows: none, one line or two.',
  'appearance_preview_none': 'None',
  'appearance_preview_small': 'Small',
  'appearance_preview_long': 'Long',
  'appearance_show_all_home_options': 'Show all home options',
  'appearance_show_all_home_options_sub':
      'Keep filters, Spaces and folders above your chats. When off, they’re in the options menu at the top.',
  'appearance_app_logos': 'App logos instead of letters',
  'appearance_app_logos_sub':
      'Chats without a picture show the app they come from: WhatsApp, Messenger, Google Messages, Discord, LinkedIn, Xbox or Matrix. Long-press a chat to set your own picture.',
  'appearance_double_tap_reaction_sub': 'Double-tap any message to react.',
  'appearance_haptic_feedback': 'Haptic feedback',
  'appearance_haptic_feedback_sub':
      'Vibrate when you long-press a message, send, react or pick a filter. Also follows your phone’s touch feedback setting.',
  'appearance_show_media_timeline': 'Show media in timeline',
  'appearance_show_media_timeline_sub':
      'Hidden media can always be shown by tapping on it. Loading media uses data.',
  'appearance_media_always_show': 'Always show',
  'appearance_media_private_rooms': 'Show in private rooms',
  'appearance_media_always_hide': 'Always hide',
  'appearance_send_read_receipts': 'Send read receipts',
  'appearance_send_read_receipts_sub':
      'Let others know when you’ve read messages. When off, receipts stay private to your account.',
  'appearance_send_typing': 'Send typing notifications',
  'appearance_send_typing_sub':
      'Let others see when you’re typing. Never sent in encrypted rooms.',
  'appearance_hide_invite_avatars': 'Hide avatars in room invites',
  'appearance_hide_invite_avatars_sub':
      'Don’t load pictures from people and rooms that invite you until you accept.',
  'appearance_theme_group': 'Theme',
  'appearance_match_system': 'Match system',
  'appearance_match_system_caption':
      'Parallax or Parallax Day, following your device',
  'appearance_eyebrow': 'Pick your frequency',
  'appearance_themes_group': 'Themes',
  'appearance_reading_group': 'Reading',
  'appearance_home_screen_group': 'Home screen',
  'theme_parallax_day_label': 'Parallax Day',
  'theme_ultraviolet_label': 'Ultraviolet',
  'theme_ember_label': 'Afterglow',
  'theme_daylight_label': 'Daybreak',
  'theme_parallax_caption': 'Ember ink · vermilion · amber',
  'theme_parallax_day_caption': 'Warm paper · vermilion · rust',
  'theme_ultraviolet_caption': 'Electric violet · mint',
  'theme_ember_caption': 'Midnight ink · warm coral',
  'theme_daylight_caption': 'Soft ivory · cobalt',
  'security_restore_identity_title': 'Restore encryption identity',
  'security_restore_identity_desc':
      'Enter your existing recovery key or passphrase. It will not be saved by Parallax. Never share it.',
  'security_screen_protection_unavailable': 'Screen protection is unavailable.',
  'security_repair_title': 'Repair incomplete identity',
  'security_repair_desc':
      'Enter the existing recovery key or passphrase. This keeps the current secret storage key and never resets it.',
  'security_identity_repaired': 'Encryption identity repaired.',
  'security_repair_failed':
      'Couldn’t repair the identity. Keep your existing recovery key; nothing was reset.',
  'security_verify_other_device': 'Verify with another device',
  'security_verify_other_device_sub': 'Your other signed-in devices',
  'security_retry_loading_devices': 'Retry loading devices',
  'security_loading_other_devices': 'Loading your other devices…',
  'security_no_other_devices':
      'No other device found. Sign in on a second client first.',
  'security_device_verified': '{id} · Verified',
  'security_device_not_verified': '{id} · Not verified',
  'security_refresh_devices': 'Refresh devices',
  'security_start_verification_failed':
      'Couldn’t start device verification. Try again.',
  'security_identity_restored': 'Encryption identity restored on this device.',
  'security_recovery_failed': 'Recovery failed. Check your key or passphrase.',
  'security_restore_history_title': 'Restore message history?',
  'security_restore_history_body':
      'Downloading backed-up encryption keys may take time and use mobile data.',
  'security_restore_action': 'Restore',
  'security_keys_restored': 'Backed-up message keys restored.',
  'security_keys_restore_failed': 'Couldn’t restore backed-up keys.',
  'security_eyebrow': 'Keep it yours',
  'security_encryption_group': 'Encryption',
  'security_status_unavailable': 'Status unavailable',
  'security_checking_identity': 'Checking encryption identity…',
  'security_status_connected': 'Identity connected on this device',
  'security_status_create': 'Set up encryption for this new account',
  'security_status_repair': 'Finish setting up your existing identity',
  'security_status_other_devices': 'Other devices are signed in',
  'security_status_blocked': 'Existing identity needs careful recovery',
  'security_key_backup_cross_signing':
      'Key backup: {backup} · Cross-signing: {crossSigning}',
  'security_state_on': 'on',
  'security_state_off': 'off',
  'security_detail_create':
      'Create secret storage, cross-signing and key backup. You must save a recovery phrase first.',
  'security_detail_repair':
      'Use your existing recovery credential to complete setup without rotating keys.',
  'security_detail_other_devices':
      'New identity setup is only available when this is your sole signed-in device. Sign out other devices, then refresh.',
  'security_detail_blocked':
      'Existing keys or backup cannot be repaired safely here. Keep your recovery phrase; this app will not rotate them automatically.',
  'security_detail_incomplete': 'Encryption identity is incomplete.',
  'security_setup_button': 'Set up encryption',
  'security_repairing': 'Repairing…',
  'security_repair_button': 'Repair with existing key',
  'security_restoring': 'Restoring…',
  'security_enter_recovery_key': 'Enter recovery key',
  'security_restore_history_button': 'Restore backed-up history',
  'security_recovery_key_or_passphrase': 'Recovery key or passphrase',
  'push_cleanup_failed': 'Push cleanup failed. Retry before signing out.',
  'push_sign_in_first': 'Sign in before turning on notifications.',
  'push_save_config_first':
      'Save your complete HTTPS gateway/Firebase configuration and sign in before enabling push.',
  'push_consent_title': 'Enable push with your own services?',
  'push_consent_body':
      'Your Matrix homeserver will send event/room identifiers and a device push token to your configured gateway. That gateway uses your matching Firebase project and Google FCM to deliver notifications.\n\nNo message content passes through them: Parallax fetches and decrypts each notified message on this device to show the sender, text and media previews (hide content under Settings → Notifications). Your gateway must send data-only payloads and echo the registration ID. Never use a friend’s service without authorization.\n\nContinue only if you own or are authorized to use this gateway and Firebase project. Android will also ask for notification permission. Live delivery is unverified.',
  'push_keep_off': 'Keep off',
  'push_agree_enable': 'I agree — enable',
  'push_firebase_heading': 'Your gateway and Firebase configuration',
  'push_firebase_desc':
      'No service credentials are bundled. Use a gateway you control or are authorized to use, configured for the same Firebase project. Client identifiers below are not gateway service-account keys. Configuration alone never enables push.',
  'push_gateway_url_label': 'HTTPS Matrix gateway URL',
  'push_matrix_app_id_label': 'Matrix pusher app ID',
  'push_firebase_project_id_label': 'Firebase project ID',
  'push_firebase_sender_id_label': 'Firebase messaging sender ID',
  'push_firebase_android_app_id_label': 'Firebase Android app ID',
  'push_firebase_api_key_label': 'Firebase client API key',
  'push_save_config_keep_off': 'Save configuration (keep push off)',
  'push_looking_for_distributors': 'Looking for UnifiedPush distributors…',
  'push_no_distributor_found':
      'No UnifiedPush distributor found. Install one, such as ntfy, connect it to its server, then refresh.',
  'push_find_distributor': 'Find a distributor',
  'push_built_in_heading': 'Built into Parallax',
  'push_built_in_desc':
      'Parallax stays connected to your homeserver in the background and shows new messages itself, like Element does but without Google, a push gateway or another app. Messages are fetched and decrypted on this device.',
  'push_get_ntfy_title': 'Get push through ntfy',
  'push_get_ntfy_sub':
      'Install ntfy from Google Play and open it once. Parallax then uses it automatically, with no ongoing notification and less battery use.',
  'push_get_ntfy_button': 'Get ntfy',
  'push_battery_title': 'Background activity',
  'push_battery_allowed':
      'Allowed. Android won’t stop the connection to save battery.',
  'push_battery_restricted':
      'Android may pause Parallax to save battery, which can delay notifications. Allow background activity to keep them on time.',
  'push_battery_allow_button': 'Allow',
  'push_up_heading': 'UnifiedPush distributor',
  'push_up_desc':
      'UnifiedPush delivers notifications through a distributor app you choose, such as ntfy, instead of Google. Parallax registers with it automatically, then checks its server for a Matrix gateway, as Element X does.',
  'push_up_gateway_label': 'Matrix gateway URL (optional)',
  'push_up_gateway_hint': 'Leave empty to use your distributor’s gateway',
  'push_up_save': 'Save UnifiedPush settings',
  'push_screen_title': 'Notifications on this device',
  'push_enable_push_notifications': 'Enable push notifications',
  'push_on_by_default_sub':
      'On by default. Turn off to stop notifications on this device.',
  'push_off_by_default_sub':
      'Off by default. Requires your own configured services and consent.',
  'push_status_on': 'Notifications are on',
  'push_status_off': 'Notifications are off',
  'push_status_registered_unverified': 'Registered — delivery unverified',
  'push_status_not_active': 'Push is not active',
  'push_how_arrive_heading': 'How notifications arrive',
  'push_non_android_windows':
      'Built-in connection: Parallax keeps its own Matrix sync running and shows notifications fetched and decrypted on this device. It keeps running in the notification area when you close the window. UnifiedPush and Firebase delivery are Android-only.',
  'push_non_android_apple':
      'Built-in connection: Parallax keeps its own Matrix sync running and shows notifications fetched and decrypted on this device. On iPhone, iPad and Mac this works while Parallax is running; iOS does not allow the persistent background connection Android uses. UnifiedPush and Firebase delivery are Android-only for now.',
  'push_provider_built_in': 'Built in',
  'push_retry_cleanup': 'Retry push cleanup',
  'push_footer_windows':
      'Parallax keeps its Matrix connection running while the app is open, and keeps running in the notification area when you close the window, so notifications still arrive. Use the tray icon’s Quit to stop it completely. Notifications show content fetched and decrypted on this device; you can hide it under Settings → Notifications.',
  'push_footer_apple':
      'Notifications show content fetched and decrypted on this device; you can hide it under Settings → Notifications. While Parallax is closed, new messages appear when you next open it.',
  'push_footer_in_app':
      'Android shows a small “Parallax is connected” notification while the connection runs; you can hide it in Android’s notification settings without stopping it. Some phone makers stop background apps anyway. Notifications show content fetched and decrypted on this device; you can hide it under Settings → Notifications.',
  'push_footer_unified_push':
      'Parallax uses UnifiedPush automatically when a distributor app such as ntfy is installed, and its built-in connection otherwise or if UnifiedPush can’t start. Your homeserver sends only room and event IDs through your distributor’s server and its Matrix gateway (or the UnifiedPush project’s public gateway when it has none); Parallax fetches and decrypts each message on this device.',
  'push_footer_firebase':
      'Android only. Permission is not proof of delivery. A live test with your own Firebase project, gateway and Matrix account is still required. Configuration is kept for this app session; foreground restarts and account changes require enabling again. Notifications show content fetched on this device, falling back to a generic alert when it can’t be decrypted in time; stale notification taps are discarded.',
  'crypto_setup_screen_protection_unavailable':
      'Screen protection is unavailable. Setup did not start.',
  'crypto_setup_stopped':
      'Setup stopped. Keep your saved phrase. Go back and refresh the identity status. Repair only if offered; otherwise do not reset existing keys.',
  'crypto_setup_leave_title': 'Leave incomplete setup?',
  'crypto_setup_leave_body':
      'Keep the phrase you saved. Refresh Settings before trying again; a partial identity must be repaired, not reset.',
  'crypto_setup_stay': 'Stay',
  'crypto_setup_title_setup': 'Set up your identity',
  'crypto_setup_title_save_key': 'Save your recovery key',
  'crypto_setup_phrase_instructions':
      'Save this generated phrase outside Parallax before continuing. It may help repair a partially completed setup and can restore a completed identity on another device. Some failures cannot be repaired without another trusted client. Never share it. Keep other Matrix clients signed out during setup; simultaneous setup on another device is not atomic.',
  'crypto_setup_saved_phrase_check': 'I saved this phrase outside the app',
  'crypto_setup_confirm_phrase_label': 'Re-enter the phrase to confirm',
  'crypto_setup_setting_up': 'Setting up…',
  'crypto_setup_create_button': 'Create encryption identity',
  'crypto_setup_creating_progress':
      'Creating secret storage, cross-signing and key backup. Keep the app open; this can take a while.',
  'crypto_setup_ready_message':
      'Secret storage, cross-signing and key backup are connected.',
  'crypto_setup_unconfirmed_message':
      'The identity was created, but completion could not be confirmed. Keep both credentials and refresh Settings.',
  'crypto_setup_recovery_key_heading':
      'Recovery key (alternative to the phrase you saved):',
  'crypto_setup_saved_credentials_check': 'I saved my recovery credentials',
  'crypto_setup_finish_button': 'Finish setup',
  'security_overlay_step_failed': 'This step failed. Try again or cancel.',
  'security_overlay_verify_identity': 'Verify identity',
  'security_overlay_device_id': 'Device: {id}',
  'security_overlay_stage_accept':
      'This device received a verification request. Only accept if you started it on another device or are speaking to this person now.',
  'security_overlay_stage_waiting':
      'Waiting for the other device. Keep both clients open. Do not confirm until you can compare the codes on both screens.',
  'security_overlay_stage_choose':
      'Start a short authentication string comparison on both devices.',
  'security_overlay_stage_secret':
      'Unlock your existing recovery key or passphrase to sign the verified keys. This is not sent to the other device.',
  'security_overlay_stage_done_skipped':
      'The comparison completed, but signing was skipped. Some keys may remain unverified on other devices.',
  'security_overlay_stage_done':
      'Verification completed. The devices agreed on their keys.',
  'security_overlay_stage_error':
      'Verification did not complete. Do not treat this device as verified.',
  'security_overlay_stage_error_detail':
      'Verification did not complete: {error} Do not treat this device as verified.',
  'security_overlay_accept_request': 'Accept request',
  'security_overlay_compare_button': 'Compare emoji or numbers',
  'security_overlay_match': 'They match exactly',
  'security_overlay_no_match': 'They do not match',
  'security_overlay_unlock_sign': 'Unlock and sign',
  'security_overlay_skip_signing': 'Continue without signing',
  'security_overlay_cancel_verification': 'Cancel verification',
  'security_overlay_compare_instructions':
      'Compare these on BOTH devices, in the same order. If even one differs, choose “They do not match”. Never confirm based only on a screenshot or message.',
  'security_overlay_no_code':
      'No comparison code available. Cancel and try again.',
  'security_overlay_show_emoji': 'Show emoji instead',
  'security_overlay_show_numbers': 'Show numbers instead',
  'security_overlay_unverified_recipients': 'Unverified recipients',
  'security_overlay_room_id': 'Room: {roomId}',
  'security_overlay_unverified_body':
      'This encrypted room includes identities you have not verified. Encryption alone does not prove who controls their keys. To verify first, choose Do not send, verify a participant from the room, then retry. Continuing trusts the displayed keys on first use; missing keys cannot be trusted and will prompt again.',
  'security_overlay_no_master_key': 'No cross-signing master key available',
  'security_overlay_do_not_send': 'Do not send',
  'security_overlay_send_without_verification': 'Send without verification',
  'directory_search_failed': 'Couldn’t search this server’s public rooms.',
  'directory_load_more_failed': 'Couldn’t load more rooms.',
  'directory_join_failed': 'Couldn’t join this room.',
  'directory_explore_rooms': 'Explore rooms',
  'directory_eyebrow': 'Public room directory',
  'directory_search_hint': 'Search published rooms',
  'directory_privacy_note':
      'Searches public rooms on your homeserver. Private rooms and encrypted messages are not indexed here.',
  'directory_empty': 'No public rooms found.',
  'directory_members_count': '{count} members',
  'directory_join_tooltip': 'Join {name}',
  'space_browser_load_failed': 'Couldn’t load this Space. Try again.',
  'space_browser_load_more_failed': 'Couldn’t load more rooms. Try again.',
  'space_browser_already_open':
      'This Space is already open in the current path.',
  'space_browser_join_invite_required':
      'Couldn’t join this room. Your server may require an invitation.',
  'space_browser_space_label': 'Space',
  'space_browser_leave_title': 'Leave this Space?',
  'space_browser_leave_body':
      'You will leave the Space itself. Rooms you joined through it stay in your chat list until you leave them too.',
  'space_browser_leave_space': 'Leave Space',
  'space_browser_leave_failed': 'Couldn’t leave this Space.',
  'space_browser_title_spaces': 'Spaces',
  'space_browser_title_browse': 'Browse Space',
  'space_browser_new_space': 'New space',
  'space_browser_manage_rooms': 'Manage rooms',
  'space_browser_space_settings': 'Space settings',
  'space_browser_account_changed': 'Account changed. Reopen Spaces.',
  'space_browser_unavailable': 'Spaces are unavailable for this account.',
  'space_browser_empty_admin':
      'No joined Spaces yet. Create one, or join a Space from the room directory to browse its rooms.',
  'space_browser_empty':
      'No joined Spaces yet. Join a Space from the room directory to browse its rooms.',
  'space_browser_empty_rooms': 'No accessible rooms in this Space.',
  'space_browser_joining': 'Joining…',
  'user_directory_search_failed':
      'Couldn’t search the user directory. Try again.',
  'user_directory_title': 'Find people',
  'user_directory_field_label': 'Name or Matrix user ID',
  'user_directory_account_changed': 'Account changed. Reopen the directory.',
  'user_directory_unavailable': 'User search is unavailable for this account.',
  'user_directory_empty_prompt': 'Search your server’s user directory.',
  'user_directory_no_results': 'No people found. Try a full Matrix user ID.',
  'home_app_lock_allow_biometric': 'Allow biometric unlock',
  'home_app_lock_biometric_confirm_reason':
      'Confirm biometric to unlock Parallax',
  'home_app_lock_biometric_not_confirmed': 'Biometric unlock wasn’t confirmed.',
  'home_app_lock_biometric_prompt_body':
      'Save yourself some time and use biometric unlock to open the app each time.',
  'home_app_lock_biometric_unlock_reason': 'Unlock Parallax',
  'home_app_lock_change_pin': 'Change PIN',
  'home_app_lock_choose_pin': 'Choose PIN',
  'home_app_lock_choose_pin_subtitle':
      'Lock Parallax to add extra security to your chats.',
  'home_app_lock_confirm_pin': 'Confirm PIN',
  'home_app_lock_confirm_pin_subtitle': 'Enter the same PIN again.',
  'home_app_lock_delete_digit': 'Delete digit',
  'home_app_lock_device_removing': 'This device is being removed',
  'home_app_lock_digits_entered': '{entered} of {total} digits entered',
  'home_app_lock_enter_current_pin': 'Enter your current PIN',
  'home_app_lock_enter_pin': 'Enter your PIN to unlock Parallax',
  'home_app_lock_entry_subtitle': 'Your PIN keeps Parallax private.',
  'home_app_lock_eyebrow': 'Privacy & security',
  'home_app_lock_footer':
      '{count, plural, one{Parallax locks after two minutes in the background. After {count} wrong PIN you are signed out.} other{Parallax locks after two minutes in the background. After {count} wrong PINs you are signed out.}}',
  'home_app_lock_forgot_pin': 'Forgot PIN?',
  'home_app_lock_forgot_pin_body':
      'You’ll need to sign in again and create a new PIN to proceed. Make sure you have your recovery key so you can read encrypted history afterwards.',
  'home_app_lock_forgot_pin_title': 'Forgot your PIN?',
  'home_app_lock_load_error': 'Screen lock settings could not be read.',
  'home_app_lock_locked_title': 'Parallax is locked',
  'home_app_lock_pin_forbidden':
      'You cannot choose this as your PIN code for security reasons. Choose a different PIN.',
  'home_app_lock_pin_length':
      '{count, plural, one{Enter {count} digit.} other{Enter {count} digits.}}',
  'home_app_lock_pin_mismatch':
      'PINs don’t match. Please enter the same PIN twice.',
  'home_app_lock_pin_save_error': 'Couldn’t save your PIN. Try again.',
  'home_app_lock_prefer_pin': 'I’d rather use PIN',
  'home_app_lock_remove_pin': 'Remove PIN',
  'home_app_lock_remove_pin_body': 'Are you sure you want to remove PIN?',
  'home_app_lock_remove_pin_title': 'Remove PIN?',
  'home_app_lock_set_up_pin': 'Set up PIN',
  'home_app_lock_setup_intro':
      'Lock Parallax to add extra security to your chats. Choose something memorable: if you forget this PIN, you’ll be signed out.',
  'home_app_lock_sign_out_error':
      'Couldn’t sign out. Check your connection and try again.',
  'home_app_lock_signing_out': 'Signing out…',
  'home_app_lock_title': 'Screen lock',
  'home_app_lock_too_many_attempts':
      'Too many wrong attempts. You need to sign in again.',
  'home_app_lock_too_many_attempts_short': 'Too many wrong attempts.',
  'home_app_lock_use_biometric': 'Use biometric',
  'home_app_lock_wrong_pin_chances':
      '{count, plural, one{Wrong PIN. You have {count} more chance} other{Wrong PIN. You have {count} more chances}}',
  'home_app_lock_wrong_pin_left':
      '{count, plural, one{Wrong PIN. {count} chance left} other{Wrong PIN. {count} chances left}}',
  'home_blocked_empty': 'You have no blocked users',
  'home_blocked_footer':
      'Blocked users can’t message you and their messages are hidden. Block someone from their profile in a room.',
  'home_blocked_title': 'Blocked users',
  'home_blocked_unblock': 'Unblock',
  'home_blocked_unblock_body':
      'You’ll be able to see all messages from {userId} again.',
  'home_blocked_unblock_error': 'Couldn’t unblock this user.',
  'home_blocked_unblock_title': 'Unblock user',
  'home_blocked_unblocking': 'Unblocking…',
  'home_delete_account_bullet_disable':
      'Permanently disable your account (you can’t log back in, and your ID can’t be reused).',
  'home_delete_account_bullet_identity':
      'Delete your account information from your identity server.',
  'home_delete_account_bullet_messages':
      'Make your messages invisible to future members if you choose to delete them. Existing members can still see them.',
  'home_delete_account_bullet_rooms': 'Remove you from all chat rooms.',
  'home_delete_account_confirm_body':
      'Please confirm that you want to delete your account. This action cannot be undone.',
  'home_delete_account_delegated_footer':
      'Your account is managed by your provider, so it must be deleted there.',
  'home_delete_account_deleting': 'Deleting…',
  'home_delete_account_erase_subtitle':
      'Warning: future users may see incomplete conversations.',
  'home_delete_account_erase_title': 'Delete all my messages',
  'home_delete_account_error':
      'Couldn’t delete your account. Check your password.',
  'home_delete_account_eyebrow': 'Danger zone',
  'home_delete_account_intro': 'Deleting your account is {emphasis}, it will:',
  'home_delete_account_irreversible_word': 'irreversible',
  'home_delete_account_open_page': 'Open account page',
  'home_delete_account_title': 'Delete account',
  'home_delete_account_unsupported_auth':
      'Your homeserver needs a different confirmation step. Delete your account from your provider’s account page instead.',
  'home_empty_deselect_filters':
      'You can deselect filters in order to see your other chats',
  'home_empty_favourites_subtitle':
      'You can add a chat to your favourites from its long-press menu.',
  'home_empty_favourites_title': 'You don’t have favourite chats yet',
  'home_empty_invites_title': 'You don’t have any pending invites',
  'home_empty_low_priority_title': 'You don’t have any low priority chats yet',
  'home_empty_people_title': 'You don’t have any DMs yet',
  'home_empty_rooms_title': 'You’re not in any room yet',
  'home_empty_selection_title': 'You don’t have chats for this selection',
  'home_empty_space_subtitle': 'Chats you join in this Space will appear here.',
  'home_empty_space_title': 'No chats in this Space yet',
  'home_empty_unread_title': 'Congrats! You don’t have any unread messages!',
  'home_external_no_email_app': 'No email app found. Write to {address}.',
  'home_external_open_error': 'Couldn’t open {target}.',
  'home_filter_favourites': 'Favourites',
  'home_filter_invites': 'Invites',
  'home_filter_low_priority': 'Low priority',
  'home_filter_people': 'People',
  'home_filter_unread': 'Unread',
  'home_leave_dm_confirm_body':
      'Are you sure you want to leave this conversation? This conversation is not public and you won’t be able to rejoin without an invite.',
  'home_leave_room_confirm_body':
      'You will no longer see new messages in this room. You may need another invitation to rejoin.',
  'home_leave_room_confirm_title': 'Leave {name}?',
  'home_notif_account_rules_footer':
      'These rules are saved to your account, so they apply on all your devices.',
  'home_notif_additional_settings': 'Additional settings',
  'home_notif_all_messages': 'All messages',
  'home_notif_calls': 'Audio and video calls',
  'home_notif_delivery_in_app_on': 'On · built in, no Google or push service',
  'home_notif_delivery_provider_off': '{provider} · off',
  'home_notif_delivery_provider_on': '{provider} · on',
  'home_notif_direct_chats': 'Direct chats',
  'home_notif_direct_sheet_title': 'On direct chats, notify me for',
  'home_notif_enable_device': 'Enable notifications on this device',
  'home_notif_eyebrow': 'Stay in the loop',
  'home_notif_group_chats': 'Group chats',
  'home_notif_group_sheet_title': 'On group chats, notify me for',
  'home_notif_invitations': 'Invitations',
  'home_notif_load_error': 'Couldn’t load notification settings.',
  'home_notif_mentions_and_keywords': 'Mentions and keywords',
  'home_notif_mentions_encrypted_hint':
      'In encrypted chats your homeserver can’t see mentions, so you may not be notified for some of them.',
  'home_notif_mentions_only': 'Mentions and keywords only',
  'home_notif_mentions_section': 'Mentions',
  'home_notif_mismatch_body':
      'Encrypted and unencrypted chats currently use different settings. Choosing a mode below applies it to both.',
  'home_notif_mismatch_title': 'Configuration mismatch',
  'home_notif_notify_me_for': 'Notify me for',
  'home_notif_push_unavailable': 'Push setup is unavailable right now',
  'home_notif_room_mentions': 'Mentions of @room',
  'home_notif_update_error':
      'An error occurred while updating the notification setting.',
  'home_profile_avatar_remove_error': 'Couldn’t remove your avatar.',
  'home_profile_avatar_too_large': 'Choose an image smaller than 10 MB.',
  'home_profile_avatar_update_error': 'Couldn’t update your avatar.',
  'home_profile_change_password': 'Change password',
  'home_profile_change_photo': 'Change photo',
  'home_profile_confirm_new_password': 'Confirm new password',
  'home_profile_copy_matrix_id': 'Copy Matrix ID',
  'home_profile_current_password': 'Current password',
  'home_profile_delegated_footer':
      'Your account is managed by your provider. Change your password, email and sessions there.',
  'home_profile_display_name': 'Display name',
  'home_profile_load_error':
      'Couldn’t load your profile. Check your connection.',
  'home_profile_manage_account': 'Manage account',
  'home_profile_matrix_id': 'Matrix ID',
  'home_profile_matrix_id_copied': 'Matrix ID copied',
  'home_profile_name_error': 'Couldn’t update your display name.',
  'home_profile_new_password': 'New password',
  'home_profile_other_sessions_stay': 'Your other sessions stay signed in.',
  'home_profile_password_change_error':
      'Couldn’t change your password. Check your current password.',
  'home_profile_password_changed': 'Password changed.',
  'home_profile_password_disallowed_footer':
      'Your homeserver does not allow password changes here.',
  'home_profile_password_too_short': 'Use at least 8 characters.',
  'home_profile_passwords_mismatch': 'Passwords don’t match.',
  'home_profile_photos_error': 'Couldn’t open your photos.',
  'home_profile_remove_photo': 'Remove photo',
  'home_profile_save_display_name': 'Save display name',
  'home_profile_title': 'Profile',
  'home_profile_unavailable': 'Profile unavailable',
  'home_room_menu_add_favourite': 'Add favourite',
  'home_room_menu_add_to_folder': 'Add to folder…',
  'home_room_menu_chat_picture': 'Chat picture…',
  'home_room_menu_copy_link': 'Copy room link',
  'home_room_menu_leave_conversation': 'Leave conversation',
  'home_room_menu_leave_room': 'Leave room',
  'home_room_menu_lock_chat': 'Lock chat',
  'home_room_menu_mark_low_priority': 'Mark as low priority',
  'home_room_menu_mark_read': 'Mark as read',
  'home_room_menu_mark_unread': 'Mark as unread',
  'home_room_menu_mute': 'Mute notifications',
  'home_room_menu_pin': 'Pin to top',
  'home_room_menu_remove_favourite': 'Remove favourite',
  'home_room_menu_remove_low_priority': 'Remove from low priority',
  'home_room_menu_subtitle': 'Room actions',
  'home_room_menu_unlock_chat': 'Unlock chat',
  'home_room_menu_unmute': 'Unmute notifications',
  'home_room_menu_unpin': 'Unpin from top',
  'home_sessions_confirm_password_body':
      'Enter your account password to sign out sessions.',
  'home_sessions_confirm_password_title': 'Confirm it’s you',
  'home_sessions_current_section': 'Current session',
  'home_sessions_delegated_footer':
      'Your account provider manages sign-outs; you’ll be taken to its page.',
  'home_sessions_last_active_days': 'Last active {count} days ago',
  'home_sessions_last_active_hours': 'Last active {count} h ago',
  'home_sessions_last_active_inactive':
      'Last active over 90 days ago (inactive)',
  'home_sessions_last_active_just_now': 'Last active just now',
  'home_sessions_last_active_minutes': 'Last active {count} min ago',
  'home_sessions_last_activity_unknown': 'Last activity unknown',
  'home_sessions_load_error': 'Couldn’t load your sessions.',
  'home_sessions_no_others': 'No other sessions',
  'home_sessions_not_verified': 'Not verified',
  'home_sessions_options_tooltip': 'Session options',
  'home_sessions_other_footer': 'Sign out any session you don’t recognise.',
  'home_sessions_other_section': 'Other sessions',
  'home_sessions_refresh_tooltip': 'Refresh sessions',
  'home_sessions_rename': 'Rename',
  'home_sessions_rename_error': 'Couldn’t rename the session.',
  'home_sessions_rename_label': 'Session name',
  'home_sessions_rename_title': 'Rename session',
  'home_sessions_sign_out_all_others': 'Sign out of all other sessions',
  'home_sessions_sign_out_error':
      'Couldn’t sign out. Check your password and try again.',
  'home_sessions_sign_out_one_body':
      'This session will be signed out and lose access to encrypted messages unless its keys are backed up.',
  'home_sessions_sign_out_one_title': 'Sign out {name}?',
  'home_sessions_sign_out_others_body':
      '{count, plural, one{All {count} other session will be signed out.} other{All {count} other sessions will be signed out.}}',
  'home_sessions_sign_out_others_title': 'Sign out others?',
  'home_sessions_signed_out_one': 'Session signed out.',
  'home_sessions_signed_out_others': 'Other sessions signed out.',
  'home_sessions_title': 'Devices',
  'home_sessions_unsupported_auth':
      'Your homeserver needs a different sign-in step. Use another client or your account page.',
  'home_sessions_verified': 'Verified',
  'home_sign_out_anyway': 'Sign out anyway',
  'home_sign_out_backup_ok_body':
      'Make sure you always have access to another verified device or your recovery key to avoid losing your encrypted chat history.',
  'home_sign_out_checking_backup': 'Checking your key backup…',
  'home_sign_out_error': 'Couldn’t sign out. Try again.',
  'home_sign_out_no_backup_body':
      'Key backup is not turned on. If you sign out, you’ll need a recovery key to confirm your digital identity and restore your encrypted chats the next time you sign in. Set up recovery in Settings → Security first.',
  'home_sign_out_no_backup_title':
      'You’re about to lose access to your encrypted chats',
  'home_sign_out_title': 'Sign out?',
  'home_sign_out_unknown_backup_body':
      'Parallax couldn’t check your key backup. Make sure you have your recovery key before signing out, or you may lose access to encrypted history.',
  'home_spaces_all_chats': 'All chats',
  'home_spaces_new_space': 'New space',
  'home_spaces_options_tooltip': 'Long-press for Space options',
  'home_this_device': 'This device',
  'home_tile_broadcast_tooltip': 'Broadcast channel',
  'home_tile_copy_code_button': 'Copy ‘{code}’',
  'home_tile_copy_code_semantic': 'Copy code {code}',
  'home_tile_failed_send_tooltip': 'Message not sent',
  'home_tile_invite_badge': 'INVITE',
  'home_tile_invited_dm': 'Invited you to chat',
  'home_tile_invited_room': 'Invited you to join',
  'home_tile_locked_chat': 'Locked chat',
  'home_tile_mentioned_tooltip': 'Mentioned',
  'home_tile_muted_tooltip': 'Notifications muted',
  'home_tile_no_messages': 'No messages yet',
  'home_time_yesterday': 'Yesterday',
  'home_unavailable': 'Unavailable',
  'home_weekday_fri': 'Fri',
  'home_weekday_mon': 'Mon',
  'home_weekday_sat': 'Sat',
  'home_weekday_sun': 'Sun',
  'home_weekday_thu': 'Thu',
  'home_weekday_tue': 'Tue',
  'home_weekday_wed': 'Wed',
  'home_whats_new_title': 'What’s new in {version}',
  'inbox_decline_invite_title': 'Decline invite to {name}?',
  'inbox_decline_invite_body':
      'You won’t be able to join unless you are invited again.',
  'inbox_decline_invite_action': 'Decline invite',
  'inbox_decline_invite_failed': 'Couldn’t decline this invitation.',
  'inbox_app_lock_pin_required':
      'Set up an app lock PIN in Settings → Security first.',
  'inbox_room_link_copied': 'Room link copied',
  'inbox_copy_link_failed': 'Couldn’t copy the link.',
  'inbox_leave_room_failed': 'Couldn’t leave this room.',
  'inbox_update_favourites_failed': 'Couldn’t update favourites.',
  'inbox_update_low_priority_failed': 'Couldn’t update low priority.',
  'inbox_pin_note_failed': 'Couldn’t change whether Note to self is pinned.',
  'inbox_change_notifications_failed':
      'Couldn’t change notifications for this room.',
  'inbox_update_unread_failed': 'Couldn’t update this room’s unread status.',
  'inbox_dismiss_suggestion_failed':
      'Couldn’t dismiss this suggestion. Try again.',
  'inbox_explore_space_rooms': 'Explore rooms in this Space',
  'inbox_leave_space_title': 'Leave {name}?',
  'inbox_start_chat_failed': 'Couldn’t start this conversation. Try again.',
  'inbox_new_conversation': 'New conversation',
  'inbox_matrix_user_id_label': 'Matrix user ID',
  'inbox_start_chat': 'Start chat',
  'inbox_invalid_user_id':
      'Enter a full Matrix user ID, like @alex:example.org.',
  'inbox_room_creation_unconfirmed_snack':
      'Room creation was not confirmed. Check the inbox before trying again.',
  'inbox_room_created_sync_wait':
      'Room created. Sync is not ready yet; check the created room again.',
  'inbox_copy_code_failed': 'Couldn’t copy the code.',
  'inbox_code_copied': 'Code copied',
  'inbox_search_local_failed': 'Couldn’t search this device’s history.',
  'inbox_search_server_failed': 'Couldn’t search messages on this server.',
  'inbox_load_more_matches_failed': 'Couldn’t load more matches.',
  'inbox_jump_to_message_failed':
      'Couldn’t jump to that message. Opening the room instead.',
  'inbox_no_matches_title': 'No matches yet',
  'inbox_no_matches_sub': 'Try another search.',
  'inbox_show_all_chats': 'Show all {count} chats',
  'inbox_message_matches': 'Message matches',
  'inbox_search_min_chars': 'Type at least two characters to search messages.',
  'inbox_no_matching_messages': 'No matching messages.',
  'inbox_load_more_messages': 'Load more messages',
  'inbox_opening': 'Opening…',
  'inbox_in_thread': 'In a thread',
  'inbox_select_conversation': 'Select a conversation',
  'inbox_select_conversation_sub':
      'Choose a chat from the list to start reading.',
  'inbox_tagline': 'YOUR SPACE TO CONNECT',
  'inbox_hide_search': 'Hide conversation search',
  'inbox_search_conversations': 'Search conversations',
  'inbox_create_room': 'Create room',
  'inbox_hide_options': 'Hide options',
  'inbox_show_options': 'Show options',
  'inbox_rooms_pill': '{count} ROOMS',
  'inbox_syncing_pill': 'SYNCING',
  'inbox_sync_error_pill': 'SYNC ERROR',
  'inbox_zero_rooms_pill': '0 ROOMS',
  'inbox_folder_empty_title': 'No chats in this folder yet',
  'inbox_folder_empty_sub':
      'Long-press a chat and choose Add to folder…, or long-press the folder tab to edit it.',
  'inbox_room_not_created': 'Room not created',
  'inbox_room_creation_not_confirmed': 'Room creation not confirmed',
  'inbox_waiting_room_ack': 'Waiting for room acknowledgement…',
  'inbox_room_creation_uncertain_body':
      'The request may already have created a room. Check the inbox; no second request will be sent. A late acknowledgement will be retained.',
  'inbox_waiting_room_sync': 'Waiting for room sync…',
  'inbox_room_created': 'Room created',
  'inbox_open_created_room': 'Open created room',
  'inbox_saved_messages': 'Saved messages',
  'inbox_search_hint': 'Search people, rooms and messages',
  'inbox_clear_search': 'Clear search',
  'inbox_clear_filters': 'Clear filters',
  'inbox_expanded_eyebrow': 'The good stuff',
  'inbox_showing_narrowing': 'Showing {filters}',
  'inbox_no_rooms_title': 'No rooms found',
  'inbox_no_rooms_sub':
      'Synced as {account}. No joined rooms or invitations were returned.',
  'inbox_this_account': 'this account',
  'inbox_refresh_rooms': 'Refresh rooms',
  'inbox_edit_folder': 'Edit folder',
  'inbox_room_name_label': 'Room name',
  'inbox_encrypted_room': 'Encrypted room',
  'inbox_encrypted_room_on_sub':
      'Private room. Encryption cannot be disabled later.',
  'inbox_encrypted_room_off_sub': 'Private room without end-to-end encryption.',
  'inbox_message_requests_count':
      '{count, plural, one{{count} message request} other{{count} message requests}}',
  'inbox_searching': 'Searching…',
  'file_preview_opening_preview': 'Opening preview…',
  'file_preview_load_failed': 'Couldn’t load this file.',
  'file_preview_check_connection': 'Check your connection and try again.',
  'file_preview_truncated_note':
      'This preview shows the start of the file. Save or share it to see the rest.',
  'file_preview_slide_number': 'Slide {number}',
  'file_preview_more_rows': '{count} more rows',
  'file_preview_showing_rows': 'Showing {shown} of {total} rows',
  'file_preview_row_count':
      '{count, plural, one{{count} row} other{{count} rows}}',
  'file_preview_column_count':
      '{count, plural, one{{count} column} other{{count} columns}}',
  'file_preview_start_of_sheet': 'start of the sheet',
  'file_preview_sheet_number': 'Sheet {number}',
  'file_preview_cell_ref': 'Cell {cell}',
  'file_preview_sheet_empty': 'This sheet is empty.',
  'file_preview_loading_preview': 'Loading preview',
  'file_preview_preview_of': 'Preview of {name}',
  'file_preview_opening_pdf': 'Opening PDF…',
  'file_preview_pdf_locked_title': 'This PDF is locked with a password.',
  'file_preview_pdf_locked_detail':
      'Save or share it to open it in another app.',
  'file_preview_page_number': 'Page {page}',
  'file_preview_page_of_total': 'Page {page} of {total}',
  'file_preview_page_draw_failed': 'Couldn’t draw Page {page}. Tap to retry.',
  'media_editor_edit_failed': 'Couldn’t edit this image.',
  'media_editor_cancel_tooltip': 'Cancel image edit',
  'media_editor_title': 'Edit image',
  'media_editor_unsupported_format': 'This image format can’t be edited.',
  'media_editor_markup_colour_tooltip': 'Markup colour {colour}',
  'media_editor_crop_tooltip': 'Crop image',
  'media_editor_draw_tooltip': 'Draw on image',
  'media_editor_rotate_tooltip': 'Rotate image',
  'media_editor_undo_tooltip': 'Undo markup',
  'media_editor_reset_crop_tooltip': 'Reset crop',
  'media_editor_crop_hint': 'Drag the crop corners or move the selection',
  'media_editor_draw_hint': 'Draw inside the selected crop',
  'media_preparing_to_share': 'Preparing to share…',
  'media_share_failed': 'Couldn’t share this file.',
  'media_delete_file_title': 'Delete file?',
  'media_delete_file_body':
      'This file will be removed from the room and members won’t have access to it.',
  'media_delete_failed': 'Couldn’t delete this file.',
  'media_month_1': 'January',
  'media_month_2': 'February',
  'media_month_3': 'March',
  'media_month_4': 'April',
  'media_month_5': 'May',
  'media_month_6': 'June',
  'media_month_7': 'July',
  'media_month_8': 'August',
  'media_month_9': 'September',
  'media_month_10': 'October',
  'media_month_11': 'November',
  'media_month_12': 'December',
  'media_am': 'am',
  'media_pm': 'pm',
  'media_uploaded_date_format':
      '{day} {month} {year}, {hour}:{minute} {period}',
  'media_gallery_month_year': '{month} {year}',
  'media_file_info': 'File info',
  'media_info_name': 'Name',
  'media_info_uploaded_by': 'Uploaded by',
  'media_info_uploaded_on': 'Uploaded on',
  'media_info_format': 'Format',
  'media_info_size': 'Size',
  'media_info_dimensions': 'Dimensions',
  'media_info_duration': 'Duration',
  'media_info_caption': 'Caption',
  'media_video_play_failed': 'Couldn’t play this video.',
  'media_pause_video': 'Pause video',
  'media_play_video': 'Play video',
  'media_fullscreen_video': 'Full screen video',
  'media_pause': 'Pause',
  'media_play': 'Play',
  'media_voice_message': 'Voice message',
  'media_voice_message_semantics': 'Voice message, {duration}',
  'media_playback_speed_semantics': 'Playback speed {speed}. Tap to change.',
  'media_sticker_semantics': 'Sticker: {description}',
  'media_save_file_tooltip': 'Save {name}',
  'media_attachment_fallback': 'Attachment',
  'media_file_type_fallback': 'FILE',
  'media_and_files': 'Media and files',
  'media_and_files_subtitle': 'Images, videos, files and voice messages',
  'media_save_image': 'Save image',
  'media_gallery_tab_files': 'Files',
  'media_gallery_loading_media': 'Loading media…',
  'media_gallery_loading_files': 'Loading files…',
  'media_gallery_load_failed': 'Check your internet connection and try again.',
  'media_gallery_empty_media_title': 'No media uploaded yet',
  'media_gallery_empty_files_title': 'No files uploaded yet',
  'media_gallery_empty_media_body':
      'Images and videos uploaded to this room will be shown here.',
  'media_gallery_empty_files_body':
      'Documents, audio files, and voice messages uploaded to this room will be shown here.',
  'media_gallery_no_more_media': 'No more media to show',
  'media_gallery_no_more_files': 'No more files to show',
  'media_gallery_video_semantics': 'Video: {name}',
  'media_gallery_image_semantics': 'Image: {name}',
  'media_gallery_more_options_for': 'More options for {name}',
  'media_settings_uploads': 'Uploads',
  'media_settings_optimise_images_title': 'Optimise image upload quality',
  'media_settings_optimise_images_subtitle':
      'Automatically optimise images for faster uploads and smaller file sizes.',
  'media_settings_video_quality_title': 'Video upload quality',
  'media_settings_video_quality_subtitle':
      'Videos up to 100 MB and 1080p are sent as recorded. Larger ones are compressed to 720p so they fit (up to about 20 minutes).',
  'media_viewer_close_tooltip': 'Close media',
  'media_viewer_sender_position': '{sender} · {current} of {total}',
  'media_viewer_session_ended': 'This media session has ended.',
  'media_viewer_cannot_preview':
      'This file can’t be previewed. Save or share it to open it in another app.',
  'media_thumbnails_signed_out_error':
      'Thumbnails can’t be saved right now. Check you’re signed in.',
  'media_thumbnails_stopped_signed_out': 'Stopped because you signed out.',
  'media_thumbnails_clear_title': 'Clear saved thumbnails?',
  'media_thumbnails_clear_body':
      'Pictures and previews download again as you open chats, or the next time you sync thumbnails.',
  'media_thumbnails_clear_failed': 'Couldn’t clear saved thumbnails.',
  'media_thumbnails_section': 'Offline thumbnails',
  'media_thumbnails_sync_title': 'Sync thumbnails',
  'media_thumbnails_sync_subtitle':
      'Save chat and profile pictures and photo, sticker and video previews from every chat on this device, so they show straight away, even offline. Uses data; best on Wi-Fi.',
  'media_thumbnails_saved_on_device': 'Saved on this device',
  'media_thumbnails_checking': 'Checking…',
  'media_thumbnails_nothing_saved': 'Nothing saved yet',
  'media_thumbnails_usage':
      '{size} · {count, plural, one{{formattedCount} file} other{{formattedCount} files}}',
  'media_thumbnails_footnote':
      'Pictures you see are saved automatically too. Previews from encrypted chats stay encrypted on the device, and everything saved is deleted when you sign out.',
  'media_thumbnails_finding_chats': 'Finding your chats…',
  'media_thumbnails_progress_chats': '{done} of {total} chats · {counts}',
  'media_thumbnails_stop': 'Stop',
  'media_thumbnails_sync_again': 'Sync again',
  'media_thumbnails_start_sync': 'Start sync',
  'media_thumbnails_count_saved': '{count} saved',
  'media_thumbnails_count_already_saved': '{count} already saved',
  'media_thumbnails_count_failed': '{count} failed',
  'media_thumbnails_error_with_counts': '{error} {counts}.',
  'media_thumbnails_stopped_summary':
      'Stopped after {done} of {total} chats: {counts}.',
  'media_thumbnails_done': 'Done: {counts}.',
  'media_thumbnails_done_with_failures':
      'Done: {counts}. Failed ones are tried again next time.',
  'media_video_note_record_failed': 'Couldn’t record the video note.',
  'media_video_note': 'Video note',
  'media_video_compression_failed': 'Video compression failed',
  'media_video_compression_unavailable':
      'Video compression is not available here',
  'media_room_limit': 'This chat accepts attachments up to {max}.',
  'media_minutes_count':
      '{count, plural, one{{count} minute} other{{count} minutes}}',
  'media_video_too_large_no_compress':
      'This video is larger than 100 MB and can’t be compressed here.',
  'media_video_too_long':
      'This video is too long to send. Videos can be up to about {maxLength}.',
  'accounts_add': 'Add account',
  'accounts_count_on_device':
      '{count, plural, one{{count} account on this device} other{{count} accounts on this device}}',
  'accounts_new_account': 'New account',
  'accounts_sign_in_another': 'Sign in to another Matrix account',
  'accounts_switch_or_add': 'Switch or add account',
  'accounts_title': 'Accounts',
  'app_fonts_desc_atkinson': 'Made for low-vision readers',
  'app_fonts_desc_bitter': 'Sturdy slab serif',
  'app_fonts_desc_caveat': 'Handwritten',
  'app_fonts_desc_comicneue': 'Casual comic lettering',
  'app_fonts_desc_figtree': 'Clean and friendly',
  'app_fonts_desc_jetbrainsmono': 'Monospaced, like code',
  'app_fonts_desc_josefinsans': 'Elegant and vintage',
  'app_fonts_desc_karla': 'Quirky grotesque',
  'app_fonts_desc_lexend': 'Wide and easy to read',
  'app_fonts_desc_librebaskerville': 'Classic book serif',
  'app_fonts_desc_lora': 'Calligraphic serif',
  'app_fonts_desc_manrope': 'Crisp and open',
  'app_fonts_desc_nunito': 'Soft and rounded',
  'app_fonts_desc_outfit': 'Geometric and modern',
  'app_fonts_desc_quicksand': 'Light and rounded',
  'app_fonts_desc_spacegrotesk': 'Parallax’s own font',
  'app_fonts_desc_system': 'Your device’s own font',
  'app_fonts_subtitle':
      'Used on every screen of Parallax. Messages sent in a message font keep it.',
  'app_fonts_system_label': 'System',
  'app_fonts_title': 'Font',
  'auto_self_name': 'Me',
  'bug_report_copied': 'Report copied to clipboard.',
  'bug_report_copy': 'Copy report',
  'bug_report_description_hint':
      'Describe the problem and steps to reproduce it…',
  'bug_report_description_label': 'What went wrong?',
  'bug_report_hide_logs':
      '{count, plural, one{Hide {count} log line} other{Hide {count} log lines}}',
  'bug_report_include_logs': 'Include diagnostic logs',
  'bug_report_include_logs_subtitle':
      'Sanitised on your device — tokens, passwords and keys are redacted.',
  'bug_report_no_logs': '(no logs captured yet)',
  'bug_report_prepare_error': 'Couldn’t prepare the report.',
  'bug_report_preparing': 'Preparing…',
  'bug_report_preview_logs':
      '{count, plural, one{Preview {count} log line} other{Preview {count} log lines}}',
  'bug_report_row_subtitle': 'Describe an issue and attach sanitised logs',
  'bug_report_shake_subtitle':
      'Open the report screen when you shake the phone',
  'bug_report_shake_title': 'Shake to report a problem',
  'bug_report_share': 'Share report',
  'bug_report_share_subject': 'Parallax problem report',
  'bug_report_title': 'Report a problem',
  'catch_up_banner':
      '{count, plural, one{Catch up on {count} unread message} other{Catch up on {count} unread messages}}',
  'catch_up_empty_highlights':
      'No mentions, questions or polls — just conversation.',
  'catch_up_media_and_links':
      '{media} media · {links, plural, one{{links} link} other{{links} links}} shared',
  'catch_up_most_active': 'Most active: {senders}',
  'catch_up_privacy_note':
      'Summarised on your device. Nothing was sent to a server.',
  'catch_up_section_mentions': 'Mentioned you',
  'catch_up_section_polls': 'Polls',
  'catch_up_section_questions': 'Questions',
  'catch_up_section_threads': 'Active threads',
  'catch_up_sheet_title': 'Catch up · {room}',
  'catch_up_summary_counts':
      '{messages, plural, one{{messages} unread message} other{{messages} unread messages}} from {senders, plural, one{{senders} person} other{{senders} people}}.',
  'catch_up_thread_replies':
      '{snippet} ({count, plural, one{{count} reply} other{{count} replies}})',
  'chat_export_confirm_action': 'Export',
  'chat_export_confirm_body':
      'The exported file is plaintext and is no longer end-to-end encrypted. Anyone who gets the file can read it. Continue?',
  'chat_export_confirm_title': 'Export is unencrypted',
  'chat_export_error': 'Couldn’t export the chat. Try again.',
  'chat_export_exporting': 'Exporting…',
  'chat_export_format_heading': 'Format',
  'chat_export_format_html': 'Styled HTML (.html)',
  'chat_export_format_text': 'Plain text (.txt)',
  'chat_export_format_zip': 'ZIP with media (.zip)',
  'chat_export_format_zip_subtitle':
      'Includes up to 50 photos, videos and files',
  'chat_export_html_meta':
      'Exported {time} · {count, plural, one{{count} message} other{{count} messages}}',
  'chat_export_html_title': '{room} — Parallax export',
  'chat_export_html_warning':
      'This export is unencrypted plaintext. Keep it safe.',
  'chat_export_intro': 'Export {room} as a file you can save or share.',
  'chat_export_last_n': 'Last {count}',
  'chat_export_no_messages': 'No messages to export.',
  'chat_export_text_exported': 'Exported: {time}',
  'chat_export_text_header': 'Parallax chat export',
  'chat_export_text_messages': 'Messages: {count}',
  'chat_export_text_room': 'Room: {room}',
  'chat_export_text_warning':
      'NOTE: This export is unencrypted plaintext. Keep it safe.',
  'chat_export_this_room': 'this room',
  'chat_export_tile_subtitle': 'Save the conversation as text, HTML or ZIP',
  'chat_export_title': 'Export chat',
  'chat_export_warning':
      'Exports are unencrypted plaintext. Keep the file safe — anyone who gets it can read the conversation.',
  'chat_lock_biometric_failed': 'Biometric unlock failed. Use your PIN.',
  'chat_lock_biometric_reason': 'Unlock chat',
  'chat_lock_chat_locked': 'Chat locked',
  'chat_lock_lock_chat': 'Lock chat',
  'chat_lock_locked_row_subtitle': 'Preview hidden; unlock to read',
  'chat_lock_locked_subtitle': 'This chat is locked',
  'chat_lock_pin_label': 'PIN',
  'chat_lock_setup_first':
      'Set up an app lock PIN in Settings → Security first.',
  'chat_lock_setup_hint':
      'Set up an app lock PIN in Settings → Security to lock chats.',
  'chat_lock_unlock': 'Unlock',
  'chat_lock_unlock_biometrics': 'Unlock with biometrics',
  'chat_lock_unlocked_row_subtitle': 'Require biometrics or your PIN to open',
  'chat_lock_unlocking': 'Unlocking…',
  'chat_lock_wrong_pin': 'Wrong PIN. Try again.',
  'gif_animated_emoji': 'Animated emoji',
  'gif_catalog_unavailable': 'The GIF catalogue isn’t available in this build.',
  'gif_clear_search': 'Clear search',
  'gif_footer_hint': 'Tap to send · works offline',
  'gif_licenses_title': 'GIF artwork licenses',
  'gif_no_matches': 'No reactions match “{query}”.',
  'gif_reactions_count':
      '{count, plural, one{{count} reaction} other{{count} reactions}}',
  'gif_search_hint': 'Search animated emoji',
  'gif_semantics_label': 'GIF: {label}',
  'gif_send_error': 'Couldn’t send this GIF.',
  'link_preview_close_fullscreen': 'Close full screen video',
  'link_preview_encrypted_subtitle':
      'Off by default. Turning this on lets your homeserver see the links in your encrypted messages.',
  'link_preview_encrypted_title': 'Preview links in encrypted chats',
  'link_preview_fullscreen_video': 'Full screen video',
  'link_preview_pause_video': 'Pause video',
  'link_preview_play_video': 'Play video',
  'link_preview_semantics': 'Link preview: {title}',
  'link_preview_settings_title': 'Link previews',
  'link_preview_show_subtitle':
      'Show the page title and image for links in messages. Your homeserver fetches the preview, not your phone.',
  'link_preview_show_title': 'Show link previews',
  'link_preview_video_error':
      'Couldn’t play this video. Open the link instead.',
  'theme_custom_automatic': 'Automatic',
  'theme_custom_automatic_note':
      'Automatic picks black or white, whichever reads best.',
  'theme_custom_brightness': 'Brightness',
  'theme_custom_bubble_colours_title': 'Bubble colours',
  'theme_custom_bubble_heading': 'Bubble',
  'theme_custom_hex_colour': 'Hex colour',
  'theme_custom_hex_error': 'Use #RRGGBB',
  'theme_custom_hue': 'Hue',
  'theme_custom_preview_incoming': 'Are we still on for Saturday?',
  'theme_custom_preview_outgoing': 'Yes! See you at 10 👋',
  'theme_custom_preview_time': '9:41 am',
  'theme_custom_room_sync_note':
      'For {room}. Colours sync across your devices.',
  'theme_custom_saturation': 'Saturation',
  'theme_custom_save_colours_error': 'Couldn’t save the colours. Try again.',
  'theme_custom_sender_changed_background':
      '{sender} changed the chat background',
  'theme_custom_sender_changed_colours': '{sender} changed the chat colours',
  'theme_custom_sender_changed_theme': '{sender} changed the chat theme',
  'theme_custom_sender_removed_theme': '{sender} removed the chat theme',
  'theme_custom_text_heading': 'Text',
  'theme_custom_their_messages': 'Their messages',
  'theme_custom_theme_colour': 'Theme colour',
  'theme_custom_you_changed_background': 'You changed the chat background',
  'theme_custom_you_changed_colours': 'You changed the chat colours',
  'theme_custom_you_changed_theme': 'You changed the chat theme',
  'theme_custom_you_removed_theme': 'You removed the chat theme',
  'theme_custom_your_messages': 'Your messages',
  'msg_fonts_default': 'Default',
  'msg_fonts_title': 'Message font',
  'msg_fonts_description':
      'Your messages are sent in this font. People using Parallax see it; other apps show the default.',
  'msg_history_removed_by': 'Removed by {remover}',
  'msg_history_removed': 'Removed',
  'msg_history_deleted_title': 'Deleted message',
  'msg_history_edit_title': 'Edit history',
  'msg_history_empty': 'No earlier version is available on this device.',
  'msg_history_original': 'Original',
  'msg_history_edited': 'Edited',
  'msg_requests_separate_title': 'Separate message requests',
  'msg_requests_separate_subtitle':
      'Review invitations from unknown senders in their own inbox',
  'msg_requests_accept_error': 'Couldn’t accept the invitation.',
  'msg_requests_decline_error': 'Couldn’t decline the invitation.',
  'msg_requests_title': 'Message requests',
  'msg_requests_empty_title': 'No message requests',
  'msg_requests_empty_body':
      'Invitations from people you don’t share a room with appear here.',
  'msg_requests_invited_chat': 'Invited you to chat',
  'msg_requests_invited_join': 'Invited you to join',
  'msg_requests_from_sender': 'From {sender}',
  'msg_requests_from_unknown': 'From an unknown sender',
  'msg_requests_hidden_hint':
      'Avatar and sender hidden. Tap the avatar to reveal.',
  'msg_requests_decline_block': 'Decline & block',
  'reminders_notification_title': 'Reminder',
  'reminders_notification_default_body': 'You asked to be reminded',
  'reminders_title': 'Reminders',
  'reminders_channel_description': 'Message reminders you set',
  'reminders_action_remind_me': 'Remind me…',
  'reminders_pending_summary':
      '{count, plural, =0{No pending reminders} one{{count} pending} other{{count} pending}}',
  'reminders_sheet_title': 'Remind me about this message',
  'reminders_in_20_min': 'In 20 minutes',
  'reminders_in_1_hour': 'In 1 hour',
  'reminders_in_3_hours': 'In 3 hours',
  'reminders_tomorrow_morning': 'Tomorrow morning',
  'reminders_pick_date_time': 'Pick date & time…',
  'reminders_set_confirmation': 'Reminder set.',
  'reminders_due_now': 'Due now',
  'reminders_in_minutes':
      '{count, plural, one{In {count} min} other{In {count} min}}',
  'reminders_in_hours':
      '{count, plural, one{In {count} h} other{In {count} h}}',
  'reminders_empty':
      'No reminders yet.\nLong-press a message and choose “Remind me”.',
  'reminders_fallback_title': 'Message reminder',
  'retention_this_room': 'this room',
  'retention_title': 'Disappearing messages',
  'retention_subtitle_after': 'Messages disappear after {duration}',
  'retention_banner_text': 'Disappearing messages: {duration}',
  'retention_duration_days':
      '{count, plural, one{{count} day} other{{count} days}}',
  'retention_duration_hours':
      '{count, plural, one{{count} hour} other{{count} hours}}',
  'retention_duration_minutes':
      '{count, plural, one{{count} minute} other{{count} minutes}}',
  'retention_load_error': 'Couldn’t read the current setting.',
  'retention_custom_hours_error': 'Enter a number of hours between 1 and 8760.',
  'retention_save_error':
      'Couldn’t save. Check your permissions and try again.',
  'retention_room_intro': 'Messages in {room} disappear after the chosen time.',
  'retention_custom': 'Custom',
  'retention_hours_label': 'Hours',
  'retention_hours_suffix': 'hours',
  'retention_disclaimer':
      'Disappearing messages are best-effort. Your homeserver purges old events and Parallax hides them here, but other clients, federated servers and screenshots can keep copies. Don’t rely on this for sensitive secrets.',
  'stories_not_signed_in': 'Not signed in',
  'stories_encryption_required': 'Set up encryption before posting a story.',
  'stories_my_story_room_name': 'My story',
  'stories_session_changed': 'Session changed',
  'stories_story_label': 'Story',
  'stories_write_first': 'Write a story first.',
  'stories_your_story': 'Your story',
  'stories_pick_photo_error': 'Couldn’t pick that photo.',
  'stories_empty_post_error': 'Write a story or add a photo first.',
  'stories_post_error': 'Couldn’t post your story. Try again.',
  'stories_new_title': 'New story',
  'stories_hint': 'Share a moment…',
  'stories_remove_photo': 'Remove photo',
  'stories_add_photo': 'Add photo',
  'stories_privacy_note':
      'Stories disappear after 24 hours. They’re end-to-end encrypted and only visible to people you share them with.',
  'stories_posting': 'Posting…',
  'stories_post_button': 'Post story',
  'stories_add_story': 'Add story',
  'stories_title': 'Stories',
  'stories_toggle_subtitle':
      'Show 24-hour photo and text updates at the top of your inbox',
  'stories_load_error': 'Couldn’t load stories.',
  'stories_no_active': 'No active stories',
  'transcription_unavailable': 'On-device transcription is unavailable here.',
  'transcription_mic_permission_needed':
      'Android’s speech recogniser needs microphone access, even though nothing is recorded.',
  'transcription_no_recognizer':
      'This device has no on-device speech recogniser.',
  'transcription_no_speech': 'No speech was recognised.',
  'transcription_language_unavailable':
      '{reason}. Try again in a little while.',
  'transcription_language_fallback': 'This language isn’t available',
  'transcription_failed': 'Couldn’t transcribe this message.',
  'transcription_transcribe': 'Transcribe',
  'transcription_working': 'Transcribing…',
  'transcription_semantics_label': 'Transcript: {text}',
  'translation_unavailable': 'On-device translation is unavailable here.',
  'translation_detect_failed': 'Language detection failed.',
  'translation_no_result': 'No translation returned.',
  'translation_failed': 'Translation failed.',
  'translation_lang_en': 'English',
  'translation_lang_es': 'Spanish',
  'translation_lang_fr': 'French',
  'translation_lang_de': 'German',
  'translation_lang_pt': 'Portuguese',
  'translation_lang_it': 'Italian',
  'translation_lang_nl': 'Dutch',
  'translation_lang_ja': 'Japanese',
  'translation_lang_zh': 'Chinese',
  'translation_lang_ru': 'Russian',
  'translation_lang_ar': 'Arabic',
  'translation_lang_hi': 'Hindi',
  'translation_translate': 'Translate',
  'translation_consent_title': 'On-device translation',
  'translation_consent_body':
      'Translation runs entirely on your phone. The first time you translate into a language, a small model (~30 MB) downloads. Your messages never leave the device.',
  'translation_failed_retry': 'Translation failed. Try again.',
  'translation_into': 'Into',
  'translation_working': 'Translating…',
  'user_status_expiry_never': 'Don’t clear',
  'user_status_expiry_1_hour': '1 hour',
  'user_status_expiry_4_hours': '4 hours',
  'user_status_expiry_today': 'Today',
  'user_status_label': 'Status',
  'user_status_set_prompt': 'Set a status or note',
  'user_status_title': 'Your status',
  'user_status_hint': 'What’s happening?',
  'user_status_clear_after': 'Clear after',
  'user_status_save': 'Save status',
  'widgets_host_title': 'Apps & widgets',
  'widgets_host_count_summary':
      '{count, plural, =0{Integrations and custom widgets} one{{count} widget} other{{count} widgets}}',
  'widgets_host_this_room': 'this room',
  'widgets_host_add_title': 'Add widget',
  'widgets_host_name_label': 'Name',
  'widgets_host_url_label': 'HTTPS URL',
  'widgets_host_personal_title': 'Only for me',
  'widgets_host_personal_subtitle': 'Otherwise added for everyone in the room',
  'widgets_host_invalid_input': 'Enter a name and a valid HTTPS URL.',
  'widgets_host_add_error': 'Couldn’t add the widget. Check your permissions.',
  'widgets_host_remove_error': 'Couldn’t remove the widget.',
  'widgets_host_empty':
      'No widgets yet.\nAdd an integration or custom widget with the + button.',
  'widgets_host_host_personal': '{host} · only for me',
  'widgets_host_load_error': 'Couldn’t load the widget.',
  'widgets_host_consent_room_title':
      'Allow this widget to read room information?',
  'widgets_host_consent_room_body':
      'The widget "{name}" wants to interact with this room. Only grant access to widgets you trust.',
  'widgets_host_consent_openid_title':
      'Share your account token with this widget?',
  'widgets_host_consent_openid_body':
      'The widget "{name}" is requesting an OpenID token that identifies your account. Only approve trusted widgets.',
  'widgets_host_deny': 'Deny',
  'widgets_host_allow': 'Allow',
  'widgets_host_sandbox_banner':
      'Sandboxed widget — access is denied until you approve it.',
  'live_loc_am': 'am',
  'live_loc_background_note':
      'Parallax keeps sharing while it is in the background and shows a notification until you stop or the time runs out.',
  'live_loc_card_live_ends': 'Live location · ends {time}',
  'live_loc_choose_duration': 'Choose how long to share your live location.',
  'live_loc_date_time': '{day}/{month} {time}',
  'live_loc_disclaimer':
      'Your live location history will be stored in the room and visible to members after the session ends.',
  'live_loc_duration_15m': '15 minutes',
  'live_loc_duration_1h': '1 hour',
  'live_loc_duration_8h': '8 hours',
  'live_loc_ended': 'Live location ended',
  'live_loc_ends_at': 'Ends {time}',
  'live_loc_first_and_others':
      '{count, plural, one{{name} and 1 other} other{{name} and {count} others}}',
  'live_loc_gps_disabled':
      'Please enable your GPS to access location-based features.',
  'live_loc_marker_last': '{name}’s last known location',
  'live_loc_marker_live': '{name}’s live location',
  'live_loc_name_you': '{name} (you)',
  'live_loc_no_maps_app': 'No app could open this location.',
  'live_loc_no_permission':
      'You do not have permissions to share your live location in this room',
  'live_loc_nobody_sharing': 'Nobody is sharing their location',
  'live_loc_notif_channel': 'Live location sharing',
  'live_loc_notif_text': 'Open Parallax to stop sharing.',
  'live_loc_notif_title': 'Parallax is sharing your live location',
  'live_loc_on_the_map': 'On the map',
  'live_loc_open_in_maps': 'Open in maps',
  'live_loc_open_settings': 'Open settings',
  'live_loc_others_sharing':
      '{count, plural, one{1 other person sharing} other{{count} others sharing}}',
  'live_loc_people_count':
      '{count, plural, one{1 person} other{{count} people}}',
  'live_loc_people_sharing':
      '{count, plural, one{1 person is sharing live location} other{{count} people are sharing live location}}',
  'live_loc_permission_denied':
      'Parallax needs access to your location to share it live. Allow location access when asked, then try again.',
  'live_loc_permission_denied_forever':
      'Parallax does not have permission to access your location. You can enable access in Settings.',
  'live_loc_permission_unavailable':
      'Parallax could not access your location. Please try again later.',
  'live_loc_pm': 'pm',
  'live_loc_send_retrying': 'Couldn’t send your location. Retrying…',
  'live_loc_share_action': 'Share live location',
  'live_loc_shared_other_device': 'Shared from another device',
  'live_loc_show_on_map': 'Show live location on the map',
  'live_loc_start_error':
      'Couldn’t start sharing your live location. Check your connection and try again.',
  'live_loc_starting': 'Starting live location…',
  'live_loc_stop': 'Stop',
  'live_loc_stop_error':
      'Couldn’t stop sharing your live location. Check your connection and try again.',
  'live_loc_stop_sharing': 'Stop sharing',
  'live_loc_title': 'Live location',
  'live_loc_tomorrow_time': 'tomorrow {time}',
  'live_loc_two_sharers': '{first} and {second}',
  'live_loc_until_time': 'Until {time}',
  'live_loc_updated_and_ends': '{updated} · ends {time}',
  'live_loc_updated_days_ago': 'Updated {count} d ago',
  'live_loc_updated_hours_ago': 'Updated {count} h ago',
  'live_loc_updated_just_now': 'Updated just now',
  'live_loc_updated_min_ago': 'Updated {count} min ago',
  'live_loc_waiting': 'Waiting for live location…',
  'live_loc_you_are_sharing': 'You’re sharing your live location',
  'notifs_audio': 'Audio',
  'notifs_call_started': 'Call started',
  'notifs_channel_calls': 'Calls',
  'notifs_channel_calls_desc': 'Incoming calls',
  'notifs_channel_messages_desc': 'Messages and mentions',
  'notifs_check_battery_error': 'Could not read battery optimisation state.',
  'notifs_check_battery_exempt':
      'Parallax is exempt from battery optimisation.',
  'notifs_check_battery_fix': 'Exempt',
  'notifs_check_battery_na': 'No battery optimisation on this platform.',
  'notifs_check_battery_restricted':
      'Android may stop Parallax in the background.',
  'notifs_check_battery_title': 'Battery optimisation',
  'notifs_check_connection_fix': 'Start',
  'notifs_check_connection_na': 'Not applicable on this platform.',
  'notifs_check_connection_running': 'The background connection is running.',
  'notifs_check_connection_stopped':
      'The background connection is not running.',
  'notifs_check_connection_title': 'Background connection',
  'notifs_check_permission_allowed': 'Notifications are allowed.',
  'notifs_check_permission_blocked': 'Notifications are blocked for Parallax.',
  'notifs_check_permission_error': 'Could not read the permission state.',
  'notifs_check_permission_fix': 'Allow',
  'notifs_check_permission_platform': 'Managed by the platform on this device.',
  'notifs_check_permission_title': 'Notification permission',
  'notifs_check_pushers_count':
      '{count, plural, one{1 pusher(s) registered with your homeserver.} other{{count} pusher(s) registered with your homeserver.}}',
  'notifs_check_pushers_error':
      'Could not reach the homeserver to list pushers.',
  'notifs_check_pushers_none':
      'No pushers registered — the built-in connection delivers notifications.',
  'notifs_check_pushers_signed_out': 'Sign in to check pushers.',
  'notifs_check_pushers_title': 'Homeserver pushers',
  'notifs_conversation': 'Conversation',
  'notifs_copy_code': 'Copy code',
  'notifs_copy_number': 'Copy number',
  'notifs_file': 'File',
  'notifs_image': 'Image',
  'notifs_incoming_call': 'Incoming call',
  'notifs_invited_chat': '{sender} invited you to chat',
  'notifs_invited_room': '{sender} invited you to {room}',
  'notifs_location': '📍 Location',
  'notifs_locked_chat': 'Locked chat',
  'notifs_mark_as_read': 'Mark as read',
  'notifs_me': 'Me',
  'notifs_missed_call': 'Missed call',
  'notifs_poll': 'Poll',
  'notifs_poll_ended': 'Poll ended',
  'notifs_poll_question': 'Poll: {question}',
  'notifs_privacy_note':
      'Push notifications carry only room and event IDs. Parallax fetches and decrypts each message on this device before showing it. On a secure lock screen, Android hides notification content when you choose to hide sensitive notifications in system settings.',
  'notifs_quick_reply': 'Quick reply',
  'notifs_quick_reply_failed':
      'Couldn’t send your reply. Open the room to try again.',
  'notifs_quick_reply_pending': 'Reply not sent yet. Open Parallax to send it.',
  'notifs_reacted_with': 'Reacted with {reaction}',
  'notifs_save_error': 'Couldn’t save notification settings.',
  'notifs_show_content_subtitle':
      'Sender, message text and room name. When off, notifications only say you have a new message.',
  'notifs_show_content_title': 'Show message content',
  'notifs_show_media_subtitle':
      'Photos, stickers and video thumbnails, downloaded and decrypted on this device.',
  'notifs_show_media_title': 'Show media previews in notifications',
  'notifs_someone': 'Someone',
  'notifs_started_live_location': 'Started sharing their live location',
  'notifs_sticker': 'Sticker',
  'notifs_summary_count':
      '{count, plural, one{1 notification} other{{count} notifications}}',
  'notifs_test_body': 'If you can see this, notifications are working.',
  'notifs_test_channel_desc':
      'Test notifications from the troubleshooting screen',
  'notifs_test_channel_name': 'Troubleshooting test',
  'notifs_test_title': 'Parallax test notification',
  'notifs_troubleshoot_intro':
      'Live checks of how this device receives notifications.',
  'notifs_troubleshoot_rerun': 'Re-run checks',
  'notifs_troubleshoot_send_test': 'Send test notification',
  'notifs_troubleshoot_sending': 'Sending…',
  'notifs_troubleshoot_subtitle':
      'Check permissions, background sync and pushers',
  'notifs_troubleshoot_title': 'Troubleshoot notifications',
  'notifs_unavailable_note':
      'Notification settings are unavailable on this device.',
  'notifs_verification_request': 'Verification request',
  'notifs_video': 'Video',
  'notifs_voice_message': 'Voice message',
  'platform_accept_invitation': 'Accept invitation',
  'platform_cant_open_link': 'Parallax can’t open that link.',
  'platform_chat_unavailable': 'That chat is no longer available.',
  'platform_direct_chat': 'Direct chat',
  'platform_encrypted': 'Encrypted',
  'platform_files_unreadable': 'Those files couldn’t be read.',
  'platform_invalid_matrix_link':
      'Enter a matrix.to link or a matrix: link to a room or person.',
  'platform_invite_accept_error': 'Couldn’t accept the invitation. Try again.',
  'platform_join_error':
      'Couldn’t join this room. Check your connection and try again.',
  'platform_join_forbidden':
      'You can’t join this room. It may need an invitation.',
  'platform_join_not_found': 'This room couldn’t be found from your server.',
  'platform_join_room': 'Join room',
  'platform_join_space': 'Join space',
  'platform_join_timeout':
      'Joining is taking longer than expected. The room will appear in your list once your server confirms it.',
  'platform_link_label': 'Link',
  'platform_link_own_account': 'That link is to your own account.',
  'platform_link_points_to_message':
      'This link points to a message in this room.',
  'platform_links_and_sharing': 'Links and sharing',
  'platform_mark_read_error': 'Couldn’t mark that conversation as read.',
  'platform_marked_as_read': 'Marked as read.',
  'platform_matrix_user': 'Matrix user',
  'platform_member_count':
      '{count, plural, one{1 member} other{{count} members}}',
  'platform_no_rooms_match': 'No rooms match “{query}”.',
  'platform_no_rooms_yet': 'No rooms yet. Join or start a conversation first.',
  'platform_open_matrix_link': 'Open a Matrix link',
  'platform_open_matrix_link_subtitle': 'Paste a room, message or user link',
  'platform_room_alias_unsupported':
      'Room addresses can’t be opened in this session.',
  'platform_room_fallback': 'Room',
  'platform_room_invite_only':
      'This room is invite-only, so joining may not work without an invitation.',
  'platform_room_invited': 'You’ve been invited to this room.',
  'platform_room_link': 'Room link',
  'platform_room_not_found':
      'Couldn’t find {room}. Check the address or try again later.',
  'platform_search_rooms': 'Search rooms',
  'platform_send_another_room': 'Or send to another room',
  'platform_send_to_room': 'Send to a room',
  'platform_send_to_target': 'Send to {room}',
  'platform_share_dropped_size':
      '{count, plural, one{1 item left out: files must be 100 MB or smaller, up to {max} at a time.} other{{count} items left out: files must be 100 MB or smaller, up to {max} at a time.}}',
  'platform_share_dropped_unreadable':
      '{count, plural, one{1 item couldn’t be read and will be left out.} other{{count} items couldn’t be read and will be left out.}}',
  'platform_share_files': '{count, plural, one{1 file} other{{count} files}}',
  'platform_share_partial_error': 'Some items couldn’t be shared.',
  'platform_share_photos':
      '{count, plural, one{1 photo} other{{count} photos}}',
  'platform_share_room_error': 'Couldn’t share to {room}. Try again.',
  'platform_share_too_large': 'Files must be 100 MB or smaller to share.',
  'platform_share_unreadable': 'Nothing that was shared could be read.',
  'platform_share_videos':
      '{count, plural, one{1 video} other{{count} videos}}',
  'platform_sharing_desc_android':
      'Share photos, videos, files and text to Parallax from other apps. Android’s share menu suggests your most recent chats, unless a screen lock PIN is set. matrix.to and matrix: links open here too.',
  'platform_sharing_desc_apple':
      'On iPhone and iPad, share photos, videos, files and text to Parallax from the share sheet. On Mac, drag-and-drop sharing is not available yet. matrix.to and matrix: links open here on both.',
  'platform_sharing_desc_windows':
      'Share photos, videos, files and text to Parallax by dragging them onto the window or opening them with Parallax. Your most recent chats appear in the taskbar jump list, unless a screen lock PIN is set. matrix.to and matrix: links open here too.',
  'platform_space_link': 'Space link',
  'platform_start_dm_error': 'Couldn’t start this conversation. Try again.',
  'platform_up_android_only': 'UnifiedPush is available on Android only.',
  'platform_up_choose_distributor':
      'Choose which UnifiedPush distributor to use, then enable push again.',
  'platform_up_distributor_removed':
      'The chosen UnifiedPush distributor is no longer installed. Choose another one.',
  'platform_up_endpoint_timeout':
      'Your distributor did not provide a push endpoint within 30 seconds. Open it, make sure it is connected, then try again.',
  'platform_up_fcm_distributor': 'FCM distributor',
  'platform_up_gateway_unreachable':
      'Couldn’t reach {host} to check its Matrix gateway. Check your connection, or enter a gateway URL manually.',
  'platform_up_invalid_endpoint':
      'Your distributor returned an invalid endpoint.',
  'platform_up_no_distributor':
      'No UnifiedPush distributor is installed. Install one such as ntfy, then try again.',
  'platform_up_no_gateway':
      'Your distributor’s server does not offer a Matrix gateway. Enter a Matrix gateway URL (for example https://matrix.gateway.unifiedpush.org/_matrix/push/v1/notify) and try again.',
  'platform_up_non_https':
      'Your distributor gave a non-HTTPS endpoint. Enter an HTTPS Matrix gateway URL manually.',
  'platform_up_reg_action_required':
      'Your distributor needs attention (for example signing in). Open it, then try again.',
  'platform_up_reg_failed':
      'Your distributor could not register Parallax. Try again.',
  'platform_up_reg_network':
      'Your distributor could not register: it has no network connection. Try again when you are online.',
  'platform_up_reg_vapid':
      'This distributor requires VAPID keys, which Matrix gateways do not use. Choose another distributor.',
  'platform_up_turned_off': 'Push was turned off.',
  'platform_up_unregistered':
      'Your UnifiedPush distributor removed Parallax’s registration. Enable push again to re-register.',
  'platform_window_maximize': 'Maximize',
  'platform_window_minimize': 'Minimize',
  'platform_window_restore': 'Restore',
  'scheduled_am': 'am',
  'scheduled_cancel_dialog_body': 'It won’t be sent.',
  'scheduled_cancel_dialog_title': 'Cancel this scheduled message?',
  'scheduled_cancel_message': 'Cancel message',
  'scheduled_cancelled': 'Scheduled message cancelled.',
  'scheduled_count':
      '{count, plural, one{1 scheduled message} other{{count} scheduled messages}}',
  'scheduled_date_time': '{weekday} {day} {month}, {time}',
  'scheduled_date_year_time': '{weekday} {day} {month} {year}, {time}',
  'scheduled_duration_days': '{count, plural, one{1 day} other{{count} days}}',
  'scheduled_duration_hours':
      '{count, plural, one{1 hour} other{{count} hours}}',
  'scheduled_duration_minutes':
      '{count, plural, one{1 minute} other{{count} minutes}}',
  'scheduled_duration_seconds':
      '{count, plural, one{1 second} other{{count} seconds}}',
  'scheduled_empty': 'No scheduled messages in this room.',
  'scheduled_encrypted_list_note':
      'Encrypted messages were encrypted when you scheduled them. People who joined after that won’t be able to read them.',
  'scheduled_encrypted_note':
      'Encrypted now. People who join the room after you schedule it won’t be able to read it.',
  'scheduled_err_cant_reschedule':
      'This message can’t be rescheduled from this device.',
  'scheduled_err_empty': 'Write a message first.',
  'scheduled_err_encryption_unavailable':
      'Encryption isn’t available right now, so nothing was scheduled.',
  'scheduled_err_future': 'Choose a time in the future.',
  'scheduled_err_generic': 'Couldn’t schedule this message. Try again.',
  'scheduled_err_invalid_response':
      'Your homeserver gave an unexpected answer. Check the scheduled messages list before trying again.',
  'scheduled_err_limited':
      'Your homeserver isn’t accepting more scheduled messages right now. Try again later, or cancel one you no longer need.',
  'scheduled_err_max_delay':
      'Your homeserver only lets you schedule messages up to {duration} ahead.',
  'scheduled_err_no_edits': 'Edits can’t be scheduled.',
  'scheduled_err_not_found': 'This message was already sent or cancelled.',
  'scheduled_err_not_in_room': 'You’re no longer in this room.',
  'scheduled_err_probe_failed':
      'Couldn’t check whether your homeserver supports scheduled messages.',
  'scheduled_err_reply_unavailable':
      'The message you’re replying to is no longer available.',
  'scheduled_err_reschedule_both':
      'The original was already sent, and the new copy is still scheduled. Cancel it from the list.',
  'scheduled_err_reschedule_original_remaining':
      'Rescheduled, but the original is still scheduled. Cancel it from the list.',
  'scheduled_err_sent_immediately':
      'Your homeserver sent this message straight away instead of scheduling it.',
  'scheduled_err_too_far':
      'That’s further ahead than your homeserver allows. Choose an earlier time.',
  'scheduled_err_unsupported':
      'Your homeserver doesn’t support scheduled messages.',
  'scheduled_err_within_year': 'Choose a time within the next year.',
  'scheduled_keep': 'Keep',
  'scheduled_message_fallback': 'Scheduled message',
  'scheduled_month_apr': 'Apr',
  'scheduled_month_aug': 'Aug',
  'scheduled_month_dec': 'Dec',
  'scheduled_month_feb': 'Feb',
  'scheduled_month_jan': 'Jan',
  'scheduled_month_jul': 'Jul',
  'scheduled_month_jun': 'Jun',
  'scheduled_month_mar': 'Mar',
  'scheduled_month_may': 'May',
  'scheduled_month_nov': 'Nov',
  'scheduled_month_oct': 'Oct',
  'scheduled_month_sep': 'Sep',
  'scheduled_next': 'Next: {time}',
  'scheduled_pick_date_time': 'Pick date and time…',
  'scheduled_pm': 'pm',
  'scheduled_preset_30m': 'In 30 minutes',
  'scheduled_preset_monday': 'Monday, 9 am',
  'scheduled_preset_tomorrow': 'Tomorrow, 9 am',
  'scheduled_preset_tonight': 'Tonight, 6 pm',
  'scheduled_preset_too_far': 'Further ahead than your homeserver allows',
  'scheduled_preview_unavailable':
      'Message preview isn’t available on this device.',
  'scheduled_refresh_failed':
      'Couldn’t refresh from your homeserver. Showing what’s saved on this device.',
  'scheduled_reschedule': 'Reschedule',
  'scheduled_rescheduled_for': 'Rescheduled for {time}.',
  'scheduled_scheduled_for': 'Scheduled for {time}.',
  'scheduled_send_at': 'Send at',
  'scheduled_send_later': 'Send later',
  'scheduled_send_later_ellipsis': 'Send later…',
  'scheduled_send_now': 'Send now',
  'scheduled_send_on': 'Send on',
  'scheduled_sending_eyebrow': 'Sending',
  'scheduled_sent': 'Message sent.',
  'scheduled_title': 'Scheduled messages',
  'scheduled_today_time': 'Today, {time}',
  'scheduled_tomorrow_time': 'Tomorrow, {time}',
  'scheduled_unconfirmed': 'Not confirmed with your homeserver yet.',
  'scheduled_undo_seconds_short': '{seconds} s',
  'scheduled_undo_send_off_desc': 'Messages are sent straight away.',
  'scheduled_undo_send_on_desc':
      '{seconds, plural, one{Messages wait 1 second before sending, so you can take them back. They send straight away if you leave the app.} other{Messages wait {seconds} seconds before sending, so you can take them back. They send straight away if you leave the app.}}',
  'scheduled_undo_send_title': 'Undo send',
  'scheduled_weekday_fri': 'Fri',
  'scheduled_weekday_mon': 'Mon',
  'scheduled_weekday_sat': 'Sat',
  'scheduled_weekday_sun': 'Sun',
  'scheduled_weekday_thu': 'Thu',
  'scheduled_weekday_tue': 'Tue',
  'scheduled_weekday_wed': 'Wed',
  'threads_account_changed': 'Account changed. Reopen this room.',
  'threads_browse_subtitle': 'Browse every thread in this room',
  'threads_empty_all':
      'No threads in this room yet. Start one from any message.',
  'threads_empty_mine':
      'You haven’t taken part in any threads in this room yet.',
  'threads_filter_all': 'All threads',
  'threads_filter_mine': 'My threads',
  'threads_in_room_semantics': 'Threads in {room}',
  'threads_jump_to_latest': 'Jump to latest',
  'threads_jump_to_latest_error': 'Couldn’t load the latest messages.',
  'threads_jumped_to_message': 'Jumped to this message',
  'threads_load_error': 'Couldn’t load threads. Try again.',
  'threads_load_more': 'Load more threads',
  'threads_load_more_error': 'Couldn’t load more threads.',
  'threads_open_semantics': 'Open thread, {count}',
  'threads_preview_audio': 'Audio',
  'threads_preview_file': 'File',
  'threads_preview_image': 'Image',
  'threads_preview_location': 'Location',
  'threads_preview_poll': 'Poll',
  'threads_preview_sticker': 'Sticker',
  'threads_preview_video': 'Video',
  'threads_preview_voice': 'Voice message',
  'threads_reply_count': '{count, plural, one{1 reply} other{{count} replies}}',
  'threads_search_clear_body':
      'Messages already indexed on this device are deleted. New messages are indexed again while device search is on.',
  'threads_search_clear_button': 'Clear search index',
  'threads_search_clear_error': 'Couldn’t clear the search index.',
  'threads_search_clear_title': 'Clear device search index?',
  'threads_search_eyebrow': 'Message search',
  'threads_search_off_body':
      'This deletes the search index stored on this device. Encrypted messages will no longer appear in message search.',
  'threads_search_off_title': 'Turn off device search?',
  'threads_search_privacy_note':
      'Encrypted messages can’t be searched on the server, so Parallax keeps a search index of the messages this device decrypts. The index never leaves this device. Like Parallax’s message store, it is kept unencrypted inside the app’s private storage, and it is deleted when you sign out or turn this off. Only messages received while this is on are indexed.',
  'threads_search_toggle_error': 'Couldn’t change device search.',
  'threads_search_toggle_subtitle': 'Include encrypted rooms in message search',
  'threads_search_toggle_title': 'Search this device’s history',
  'threads_search_turn_off': 'Turn off',
  'threads_title': 'Threads',
  'threads_unable_to_decrypt': '🔒 Unable to decrypt this message',
  'threads_unavailable': 'Threads are unavailable for this account.',
  'threads_unread_replies': 'Unread replies',
  'threads_unsupported':
      'This homeserver doesn’t provide a threads list. Open a thread from its message in the room instead.',
  'threads_weekday_fri': 'Fri',
  'threads_weekday_mon': 'Mon',
  'threads_weekday_sat': 'Sat',
  'threads_weekday_sun': 'Sun',
  'threads_weekday_thu': 'Thu',
  'threads_weekday_tue': 'Tue',
  'threads_weekday_wed': 'Wed',
  'threads_yesterday': 'Yesterday',
  'composer_chat_effects': 'Chat effects',
  'composer_create_link': 'Create a link',
  'composer_edit_link': 'Edit link',
  'composer_effect_confetti_desc': 'Sends the given message with confetti',
  'composer_effect_fireworks_desc': 'Sends the given message with fireworks',
  'composer_effect_hearts_desc': 'Sends the given message with hearts',
  'composer_effect_rainfall_desc': 'Sends the given message with rainfall',
  'composer_effect_snowfall_desc': 'Sends the given message with snowfall',
  'composer_effect_space_invaders_desc':
      'Sends the given message with a space themed effect',
  'composer_format_bold': 'Apply bold format',
  'composer_format_bullet_list': 'Toggle bullet list',
  'composer_format_code_block': 'Toggle code block',
  'composer_format_indent': 'Indent',
  'composer_format_inline_code': 'Apply inline code format',
  'composer_format_italic': 'Apply italic format',
  'composer_format_link': 'Set link',
  'composer_format_numbered_list': 'Toggle numbered list',
  'composer_format_quote': 'Toggle quote',
  'composer_format_strikethrough': 'Apply strikethrough format',
  'composer_format_underline': 'Apply underline format',
  'composer_format_unindent': 'Unindent',
  'composer_link_invalid':
      'Enter a valid link starting with https://, http:// or mailto:.',
  'composer_link_text_label': 'Text',
  'composer_link_url_label': 'Link',
  'composer_remove_link': 'Remove link',
  'composer_show_chat_effects': 'Show chat effects',
  'composer_show_chat_effects_subtitle':
      'Play animations such as confetti when a message like /confetti or 🎉 arrives. Off while your device’s reduce motion setting is on.',
  'composer_slash_arg_message': '<message>',
  'composer_slash_me_desc': 'Displays action',
  'composer_slash_plain_desc':
      'Sends a message as plain text, without interpreting it as markdown',
  'composer_slash_prepend_emoticon_desc':
      'Prepends {emoticon} to a plain-text message',
  'composer_slash_spoiler_desc': 'Sends the given message as a spoiler',
  'composer_slash_unrecognised':
      'Unrecognised command: /{command}. Begin your message with // to start it with a slash.',
  'composer_slash_usage': 'Usage: /{command} {args}',
  'reactions_account_changed_reopen_message':
      'Account changed. Reopen this message.',
  'reactions_account_changed_reopen_room': 'Account changed. Reopen this room.',
  'reactions_add_reaction': 'Add a reaction',
  'reactions_block_user': 'Block user',
  'reactions_block_user_subtitle':
      'Hide this person’s future messages from you. Messages already on this device may stay visible until the room reloads.',
  'reactions_choose_rooms': 'Choose rooms',
  'reactions_could_not_load_message_retry':
      'Couldn’t load this message. Tap to retry.',
  'reactions_could_not_pin': 'Couldn’t pin this message.',
  'reactions_could_not_remove_message': 'Couldn’t remove this message.',
  'reactions_could_not_unpin': 'Couldn’t unpin this message.',
  'reactions_encrypted': 'Encrypted',
  'reactions_enter_reason': 'Enter reason…',
  'reactions_forward_account_changed':
      'Account changed. Forward again from the message.',
  'reactions_forward_all_rooms': 'All rooms',
  'reactions_forward_failed': 'Couldn’t forward to {rooms}. Try again.',
  'reactions_forward_max_rooms':
      'You can forward to up to {max} rooms at once.',
  'reactions_forward_more_count': '+{count} more',
  'reactions_forward_no_matches': 'No rooms match your search.',
  'reactions_forward_no_rooms': 'No rooms you can post in yet.',
  'reactions_forward_partial_failed':
      '{sentCount, plural, one{Couldn’t forward to {rooms}. Sent to {sentCount} other room. Try again.} other{Couldn’t forward to {rooms}. Sent to {sentCount} other rooms. Try again.}}',
  'reactions_forward_suggestions': 'Suggestions',
  'reactions_forward_title':
      '{count, plural, one{Forward message} other{Forward {count} messages}}',
  'reactions_forward_to_rooms':
      '{count, plural, one{Forward to {count} room} other{Forward to {count} rooms}}',
  'reactions_forwarded': 'Forwarded',
  'reactions_forwarded_count':
      '{count, plural, one{{count} message forwarded} other{{count} messages forwarded}}',
  'reactions_forwarding': 'Forwarding…',
  'reactions_load_failed':
      'Couldn’t load who reacted. The counts above are from this device.',
  'reactions_loading_message': 'Loading message…',
  'reactions_message_from': 'Message from {sender}',
  'reactions_message_not_available': 'Message not available',
  'reactions_no_details': 'No details for this reaction yet.',
  'reactions_not_encrypted': 'Not encrypted',
  'reactions_pin': 'Pin',
  'reactions_pinned_empty_subtitle':
      'Press on a message and choose “Pin” to include here.',
  'reactions_pinned_empty_title':
      'Pin important messages so that they can be easily discovered',
  'reactions_pinned_message': 'Pinned message',
  'reactions_pinned_message_of': 'Pinned message · {current} of {total}',
  'reactions_pinned_messages': 'Pinned messages',
  'reactions_pinned_messages_title':
      '{count, plural, =0{Pinned messages} one{{count} Pinned message} other{{count} Pinned messages}}',
  'reactions_pinned_options': 'Pinned message options',
  'reactions_preview_audio': 'Audio',
  'reactions_preview_file': 'File',
  'reactions_preview_image': 'Image',
  'reactions_preview_location': 'Location',
  'reactions_preview_poll': 'Poll',
  'reactions_preview_sticker': 'Sticker',
  'reactions_preview_undecryptable': 'Unable to decrypt this message',
  'reactions_preview_video': 'Video',
  'reactions_preview_voice': 'Voice message',
  'reactions_quick_mode_manual': 'Manual',
  'reactions_quick_mode_manual_desc': 'A list you choose yourself.',
  'reactions_quick_mode_most_used': 'Most used',
  'reactions_quick_mode_most_used_desc':
      'Your most used reactions, left to right.',
  'reactions_quick_mode_recent': 'Recent',
  'reactions_quick_mode_recent_desc':
      'Your most recently used reactions first.',
  'reactions_quick_reactions': 'Quick reactions',
  'reactions_quick_reactions_footer':
      'The emoji row shown when you long-press a message.',
  'reactions_reason_optional': 'Reason (optional)',
  'reactions_remove_message_body':
      'This removes the message for everyone in the room.',
  'reactions_remove_message_title': 'Remove message?',
  'reactions_report_content': 'Report content',
  'reactions_report_helper':
      'This message will be reported to your account provider. They will not be able to read any encrypted messages.',
  'reactions_report_reason_hint': 'Reason for reporting this content',
  'reactions_report_send_failed': 'Couldn’t send this report. Try again.',
  'reactions_report_submitted': 'Report submitted',
  'reactions_report_submitted_block_failed':
      'Report submitted, but couldn’t block this user.',
  'reactions_report_submitted_blocked': 'Report submitted. User blocked.',
  'reactions_search_emoji': 'Search emoji',
  'reactions_search_rooms': 'Search rooms',
  'reactions_select_messages': 'Select messages',
  'reactions_selected_of_max': '{selected} of up to {max} selected',
  'reactions_send_report': 'Send report',
  'reactions_sender_you': '{name} (you)',
  'reactions_sending': 'Sending…',
  'reactions_title': 'Reactions',
  'reactions_unable_to_decrypt_lock': '🔒 Unable to decrypt this message',
  'reactions_unpin': 'Unpin',
  'reactions_view_all': 'View all',
  'rich_timeline_call': 'Call',
  'rich_timeline_check_link_body':
      'The link {text} is taking you to another site {target}\n\nAre you sure you want to continue?',
  'rich_timeline_check_link_title': 'Double-check this link',
  'rich_timeline_copy_kind_code': 'Code',
  'rich_timeline_copy_kind_ip': 'IP address',
  'rich_timeline_copy_kind_phone': 'Phone number',
  'rich_timeline_copy_link': 'Copy link to message',
  'rich_timeline_copy_text': 'Copy text',
  'rich_timeline_could_not_open_link': 'Couldn’t open this link.',
  'rich_timeline_could_not_start_call': 'Couldn’t start the call.',
  'rich_timeline_date_day_month': '{day} {month}',
  'rich_timeline_date_day_month_year': '{day} {month} {year}',
  'rich_timeline_date_weekday_day_month': '{weekday} {day} {month}',
  'rich_timeline_decrypted_source_note':
      'Decrypted content shown. Edits are applied.',
  'rich_timeline_details_summary': 'Details',
  'rich_timeline_jump_to_latest': 'Jump to latest messages',
  'rich_timeline_link_copied': 'Link copied',
  'rich_timeline_mention_everyone': 'Everyone',
  'rich_timeline_message_copied': 'Message copied',
  'rich_timeline_month_apr': 'April',
  'rich_timeline_month_aug': 'August',
  'rich_timeline_month_dec': 'December',
  'rich_timeline_month_feb': 'February',
  'rich_timeline_month_jan': 'January',
  'rich_timeline_month_jul': 'July',
  'rich_timeline_month_jun': 'June',
  'rich_timeline_month_mar': 'March',
  'rich_timeline_month_may': 'May',
  'rich_timeline_month_nov': 'November',
  'rich_timeline_month_oct': 'October',
  'rich_timeline_month_sep': 'September',
  'rich_timeline_read_by_many':
      '{others, plural, one{Read by {first}, {second} and {others} other} other{Read by {first}, {second} and {others} others}}',
  'rich_timeline_read_by_one': 'Read by {name}',
  'rich_timeline_read_by_two': 'Read by {first} and {second}',
  'rich_timeline_removed_messages':
      '{count, plural, one{{count} removed message} other{{count} removed messages}}',
  'rich_timeline_role_admin': 'admin',
  'rich_timeline_role_member': 'member',
  'rich_timeline_role_moderator': 'moderator',
  'rich_timeline_room_changes':
      '{count, plural, one{{count} room change} other{{count} room changes}}',
  'rich_timeline_room_pill_fallback': 'Room',
  'rich_timeline_sent': 'Sent',
  'rich_timeline_show_read_receipts': 'Show all read receipts',
  'rich_timeline_state_accepted_invite': '{target} accepted the invite',
  'rich_timeline_state_allowed_guests':
      '{sender} allowed guests to join the room',
  'rich_timeline_state_avatar_changed_too': '{change} (avatar was changed too)',
  'rich_timeline_state_banned': '{sender} banned {target}',
  'rich_timeline_state_cancelled_knock':
      '{sender} is no longer interested in joining',
  'rich_timeline_state_changed_avatar': '{sender} changed their avatar',
  'rich_timeline_state_changed_display_name':
      '{sender} changed their display name from {oldName} to {newName}',
  'rich_timeline_state_changed_permissions':
      '{sender} changed the room permissions',
  'rich_timeline_state_changed_pins': '{sender} changed the pinned messages',
  'rich_timeline_state_changed_room_avatar': '{sender} changed the room avatar',
  'rich_timeline_state_changed_room_name':
      '{sender} changed the room name to: {name}',
  'rich_timeline_state_changed_server_acl':
      '{sender} changed the server access rules for this room',
  'rich_timeline_state_changed_topic': '{sender} changed the topic to: {topic}',
  'rich_timeline_state_created_room': '{sender} created the room',
  'rich_timeline_state_demoted': '{name} was demoted to {role}',
  'rich_timeline_state_encryption_enabled': 'Encryption enabled',
  'rich_timeline_state_granted_access': '{sender} granted access to {target}',
  'rich_timeline_state_history_changed':
      '{sender} changed who can read the room history',
  'rich_timeline_state_history_invited':
      '{sender} made future room history visible to all room members, from the point they are invited',
  'rich_timeline_state_history_joined':
      '{sender} made future room history visible to all room members, from the point they joined',
  'rich_timeline_state_history_shared':
      '{sender} made future room history visible to all room members',
  'rich_timeline_state_history_world':
      '{sender} made future room history visible to anyone',
  'rich_timeline_state_invited': '{sender} invited {target}',
  'rich_timeline_state_invited_you': '{sender} invited you',
  'rich_timeline_state_join_changed': '{sender} changed who can join this room',
  'rich_timeline_state_join_invite': '{sender} made the room invite only',
  'rich_timeline_state_join_knock': '{sender} changed the room to ask to join',
  'rich_timeline_state_join_public':
      '{sender} made the room public to anyone who knows the link',
  'rich_timeline_state_join_restricted':
      '{sender} limited who can join this room',
  'rich_timeline_state_joined': '{sender} joined the room',
  'rich_timeline_state_left': '{sender} left the room',
  'rich_timeline_state_no_changes': '{sender} made no changes',
  'rich_timeline_state_pinned': '{sender} pinned a message',
  'rich_timeline_state_power_level_changed':
      '{name}’s power level was changed to {level}',
  'rich_timeline_state_prevented_guests':
      '{sender} prevented guests from joining the room',
  'rich_timeline_state_promoted': '{name} was promoted to {role}',
  'rich_timeline_state_rejected_invite': '{target} rejected the invitation',
  'rich_timeline_state_rejected_knock':
      '{sender} rejected {target}’s request to join',
  'rich_timeline_state_rejected_your_knock':
      '{sender} rejected your request to join',
  'rich_timeline_state_removed_alias':
      '{sender} removed the main address for this room',
  'rich_timeline_state_removed_display_name':
      '{sender} removed their display name (it was {oldName})',
  'rich_timeline_state_removed_member': '{sender} removed {target}',
  'rich_timeline_state_removed_room_avatar': '{sender} removed the room avatar',
  'rich_timeline_state_removed_room_name': '{sender} removed the room name',
  'rich_timeline_state_removed_topic': '{sender} removed the room topic',
  'rich_timeline_state_requested_join': '{sender} is requesting to join',
  'rich_timeline_state_revoked_invite':
      '{sender} revoked the invitation for {target} to join the room',
  'rich_timeline_state_room_replaced':
      'This room has been replaced and is no longer active',
  'rich_timeline_state_set_alias':
      '{sender} set the main address for this room to {alias}',
  'rich_timeline_state_set_display_name':
      '{sender} set their display name to {newName}',
  'rich_timeline_state_unbanned': '{sender} unbanned {target}',
  'rich_timeline_state_unpinned': '{sender} unpinned a message',
  'rich_timeline_state_you_accepted_invite': 'You accepted the invite',
  'rich_timeline_state_you_allowed_guests':
      'You allowed guests to join the room',
  'rich_timeline_state_you_allowed_join': 'You allowed {target} to join',
  'rich_timeline_state_you_banned': 'You banned {target}',
  'rich_timeline_state_you_cancelled_knock':
      'You cancelled your request to join',
  'rich_timeline_state_you_changed_avatar': 'You changed your avatar',
  'rich_timeline_state_you_changed_display_name':
      'You changed your display name from {oldName} to {newName}',
  'rich_timeline_state_you_changed_permissions':
      'You changed the room permissions',
  'rich_timeline_state_you_changed_pins': 'You changed the pinned messages',
  'rich_timeline_state_you_changed_room_avatar': 'You changed the room avatar',
  'rich_timeline_state_you_changed_room_name':
      'You changed the room name to: {name}',
  'rich_timeline_state_you_changed_server_acl':
      'You changed the server access rules for this room',
  'rich_timeline_state_you_changed_topic': 'You changed the topic to: {topic}',
  'rich_timeline_state_you_created_room': 'You created the room',
  'rich_timeline_state_you_history_changed':
      'You changed who can read the room history',
  'rich_timeline_state_you_history_invited':
      'You made future room history visible to all room members, from the point they are invited',
  'rich_timeline_state_you_history_joined':
      'You made future room history visible to all room members, from the point they joined',
  'rich_timeline_state_you_history_shared':
      'You made future room history visible to all room members',
  'rich_timeline_state_you_history_world':
      'You made future room history visible to anyone',
  'rich_timeline_state_you_invited': 'You invited {target}',
  'rich_timeline_state_you_join_changed': 'You changed who can join this room',
  'rich_timeline_state_you_join_invite': 'You made the room invite only',
  'rich_timeline_state_you_join_knock': 'You changed the room to ask to join',
  'rich_timeline_state_you_join_public':
      'You made the room public to anyone who knows the link',
  'rich_timeline_state_you_join_restricted':
      'You limited who can join this room',
  'rich_timeline_state_you_joined': 'You joined the room',
  'rich_timeline_state_you_left': 'You left the room',
  'rich_timeline_state_you_no_changes': 'You made no changes',
  'rich_timeline_state_you_pinned': 'You pinned a message',
  'rich_timeline_state_you_prevented_guests':
      'You prevented guests from joining the room',
  'rich_timeline_state_you_rejected_invite': 'You rejected the invitation',
  'rich_timeline_state_you_rejected_knock':
      'You rejected {target}’s request to join',
  'rich_timeline_state_you_removed_alias':
      'You removed the main address for this room',
  'rich_timeline_state_you_removed_display_name':
      'You removed your display name (it was {oldName})',
  'rich_timeline_state_you_removed_member': 'You removed {target}',
  'rich_timeline_state_you_removed_room_avatar': 'You removed the room avatar',
  'rich_timeline_state_you_removed_room_name': 'You removed the room name',
  'rich_timeline_state_you_removed_topic': 'You removed the room topic',
  'rich_timeline_state_you_requested_join': 'You requested to join',
  'rich_timeline_state_you_revoked_invite':
      'You revoked the invitation for {target} to join the room',
  'rich_timeline_state_you_set_alias':
      'You set the main address for this room to {alias}',
  'rich_timeline_state_you_set_display_name':
      'You set your display name to {newName}',
  'rich_timeline_state_you_unbanned': 'You unbanned {target}',
  'rich_timeline_state_you_unpinned': 'You unpinned a message',
  'rich_timeline_today': 'Today',
  'rich_timeline_unable_to_decrypt_detail':
      'Unable to decrypt. This device doesn’t have the key yet — it can arrive from your other devices or key backup once this device is verified.',
  'rich_timeline_user_removed_messages':
      '{count, plural, one{{who} removed {count} message} other{{who} removed {count} messages}}',
  'rich_timeline_view_source': 'View source',
  'rich_timeline_waiting_for_message': 'Waiting for this message',
  'rich_timeline_weekday_fri': 'Friday',
  'rich_timeline_weekday_mon': 'Monday',
  'rich_timeline_weekday_sat': 'Saturday',
  'rich_timeline_weekday_sun': 'Sunday',
  'rich_timeline_weekday_thu': 'Thursday',
  'rich_timeline_weekday_tue': 'Tuesday',
  'rich_timeline_weekday_wed': 'Wednesday',
  'rich_timeline_yesterday': 'Yesterday',
  'rich_timeline_you_removed_messages':
      '{count, plural, one{You removed {count} message} other{You removed {count} messages}}',
  'timeline_action_failed': 'Couldn’t {action}.',
  'timeline_close_message_actions': 'Close message actions',
  'timeline_could_not_jump': 'Couldn’t jump to that message.',
  'timeline_edited': '(edited)',
  'timeline_in_reply_to_earlier': 'In reply to an earlier message',
  'timeline_list_and': '{first} and {last}',
  'timeline_load_earlier_messages': 'Load earlier messages',
  'timeline_reacted_count':
      '{count, plural, one{{count} person reacted with {emoji}{suffix}} other{{count} people reacted with {emoji}{suffix}}}',
  'timeline_reacted_with': '{who} reacted with {emoji}{suffix}',
  'timeline_reaction_others':
      '{count, plural, one{{count} other} other{{count} others}}',
  'timeline_reply_to_message': 'Reply to message',
  'timeline_you': 'You',
  'room_default_name': 'Chat',
  'room_draft_save_failed': 'Couldn’t save this draft on this device.',
  'room_chat_theme_title': 'Chat theme for everyone',
  'room_chat_theme_desc':
      'Other Parallax users in this chat see it, and the chat shows who changed it. Other apps don’t show chat themes. Your own colours and background for this chat become the chat theme.',
  'room_chat_theme_share_colours': 'Share my bubble colours',
  'room_chat_theme_share_background': 'Share my background',
  'room_chat_theme_share_both': 'Share both',
  'room_chat_theme_remove': 'Remove the chat theme',
  'room_chat_theme_empty_hint':
      'Choose bubble colours or a background for this chat first, then share them here.',
  'room_chat_theme_set_failed':
      'Couldn’t set the chat theme. Check you’re online and can send messages here.',
  'room_background_update_failed': 'Couldn’t update this room’s background.',
  'room_background_fallback_to_chat_theme':
      'This chat’s theme has a background, so that shows now. Remove it in “Chat theme for everyone…”.',
  'room_load_failed': 'Couldn’t load this room.',
  'room_send_failed': 'Message not sent. Try again.',
  'room_react_not_allowed': 'You can’t react to messages in this room.',
  'room_react_failed': 'Couldn’t react to this message.',
  'room_action_add_reaction': 'Add reaction',
  'room_action_open_thread': 'Open thread',
  'room_action_edit_message': 'Edit message',
  'room_action_more_actions': 'More actions',
  'room_action_more': 'More',
  'room_action_verify_sender': 'Verify sender',
  'room_action_read_receipts': 'Read receipts',
  'room_action_open_media': 'Open media',
  'room_action_save_attachment': 'Save attachment',
  'room_action_discard_unsent': 'Discard unsent message',
  'room_action_delete_message': 'Delete message',
  'room_action_less': 'Less',
  'room_action_hook_failed': 'Couldn’t {action}.',
  'room_start_verification_failed': 'Couldn’t start verification.',
  'room_discard_unsent_title': 'Discard unsent message?',
  'room_delete_message_title': 'Delete this message?',
  'room_discard_unsent_body':
      'This removes the unsent message only from this device.',
  'room_delete_message_body':
      'This removes the message for everyone in the room.',
  'room_discard_action': 'Discard',
  'room_discard_unsent_failed': 'Couldn’t discard this unsent message.',
  'room_delete_message_failed': 'Couldn’t delete this message.',
  'room_load_older_failed': 'Couldn’t load older messages.',
  'room_pending_update_failed': 'Couldn’t update this pending message.',
  'room_why_not_sent_title': 'Why it wasn’t sent',
  'room_no_error_recorded': 'No error was recorded.',
  'room_undo_too_late': 'Too late to undo. This message is already sending.',
  'room_undo_failed': 'Couldn’t undo this message.',
  'room_undo_attachment_removed':
      'Attachment removed. Attach it again to send it.',
  'room_undo_attachment_removed_caption':
      'Attachment removed. Its caption is back in the composer.',
  'room_channel_read_only': 'Only channel admins can post here',
  'room_sending_in_seconds': 'Sending in {seconds} s ·',
  'room_undo_action': 'Undo',
  'room_not_sent_reason': 'Not sent: {reason}',
  'room_delivery_queued': 'Queued',
  'room_delivery_sending': 'Sending…',
  'room_delivery_failed': 'Not sent',
  'room_delivery_sent': 'Sent',
  'room_back_to_rooms': 'Back to rooms',
  'room_encryption_not_enabled': 'Encryption not enabled',
  'room_details_tooltip': 'Room details',
  'room_background_tooltip': 'Room background',
  'room_this_room': 'this room',
  'room_menu_bubble_colours': 'Bubble colours…',
  'room_menu_choose_background': 'Choose background',
  'room_menu_remove_background': 'Remove background',
  'room_menu_chat_theme': 'Chat theme for everyone…',
  'room_menu_background_device_only': 'Background on this device only',
  'room_empty_title': 'Start something good.',
  'room_empty_sub': 'Messages in this room will appear here.',
  'room_load_earlier_messages': 'Load earlier messages',
  'room_draft_unavailable': 'Saved draft unavailable. Not overwriting storage.',
  'room_retry_draft': 'Retry draft',
  'room_typing_users': '{users} typing…',
  'room_photo_gallery': 'Photo gallery',
  'room_editing_preview': 'Editing: {body}',
  'room_replying_preview': 'Replying to {sender}: {body}',
  'room_attach_file': 'Attach file',
  'room_attach_photos': 'Attach photos',
  'room_cancel_reply_or_edit': 'Cancel reply or edit',
  'room_write_message': 'Write a message…',
  'room_send_message': 'Send message',
  'room_react_emoji_tooltip': 'React {emoji}',
  'room_more_reactions_tooltip': 'More reactions',
  'invite_accept_failed': 'Couldn’t accept the invitation.',
  'invite_reject_failed': 'Couldn’t reject the invitation.',
  'invite_default_title': 'Invitation',
  'invite_direct_subtitle': 'Invited you to chat',
  'invite_room_subtitle': 'Invited you to join',
  'invite_unavailable': 'This invitation is no longer available.',
  'composer_attachment_empty': 'The selected attachment is empty.',
  'composer_attachments_total_too_large':
      'Together these attachments are over 200 MB. Send some of them first.',
  'composer_attachment_too_large': 'Attachments must be 100 MB or smaller.',
  'composer_finish_voice_before_attach':
      'Finish or discard the voice recording before attaching media.',
  'composer_too_many_images': 'You can attach up to {max} images at a time.',
  'composer_too_many_attachments':
      'You can attach up to {max} attachments at a time.',
  'composer_pick_photo_dialog': 'Attach a photo',
  'composer_pick_photo_video_dialog': 'Attach a photo or video',
  'composer_pick_video_dialog': 'Attach a video',
  'composer_pick_file_dialog': 'Attach a file',
  'composer_pick_any_dialog': 'Attach a photo, video or file',
  'composer_attach_media': 'Attach media',
  'composer_attach_media_sub':
      'One attachment · up to 100 MB · longer videos are compressed to fit',
  'composer_source_any': 'Photo, video or file',
  'composer_source_photo_or_video': 'Photo or video',
  'composer_source_take_photo': 'Take photo',
  'composer_source_record_video': 'Record video',
  'composer_source_file': 'File',
  'composer_open_attachment_failed': 'Could not open attachment: {error}',
  'composer_attach_file_failed': 'Could not attach {name}: {error}',
  'composer_keyboard_images_only':
      'Only images, GIFs and image stickers can be inserted from the keyboard.',
  'composer_keyboard_no_bytes':
      'The keyboard did not provide image bytes. Try attaching the image from Gallery.',
  'composer_save_font_failed': 'Couldn’t save the message font.',
  'composer_send_failed_detail':
      'Could not send. Your draft is kept; try again. {error}',
  'composer_send_options': 'Send options',
  'composer_voice_preview_failed': 'Could not play voice preview: {error}',
  'composer_mic_permission':
      'Microphone permission is needed to record a voice message. Enable it in app settings.',
  'composer_voice_record_failed': 'Could not record voice: {error}',
  'composer_voice_finish_failed': 'Could not finish voice recording: {error}',
  'composer_voice_discard_failed': 'Could not discard voice recording: {error}',
  'composer_voice_discarded_background':
      'Voice recording discarded when the app moved to the background.',
  'composer_remove_image_n': 'Remove image {index}',
  'composer_remove_attachment_n': 'Remove attachment {index}',
  'composer_staged_images_count': '{count} images',
  'composer_staged_attachments_count': '{count} attachments',
  'composer_remove_all_images': 'Remove all images',
  'composer_remove_all_attachments': 'Remove all attachments',
  'composer_voice_duration': 'Voice message · {duration}',
  'composer_attachment_kb_mime': '{kb} KB · {mime}',
  'composer_stop_voice_preview': 'Stop voice preview',
  'composer_play_voice_preview': 'Play voice preview',
  'composer_edit_image': 'Edit image',
  'composer_replace_attachment': 'Replace attachment',
  'composer_remove_attachment': 'Remove attachment',
  'composer_dismiss_error': 'Dismiss error',
  'composer_preparing_video': 'Preparing video…',
  'composer_preparing_mic': 'Preparing microphone…',
  'composer_recording_time': 'Recording {duration}',
  'composer_finishing_voice': 'Finishing voice recording…',
  'composer_stop_recording': 'Stop recording',
  'composer_discard_recording': 'Discard recording',
  'composer_close_formatting': 'Close text formatting',
  'composer_text_formatting': 'Text formatting',
  'composer_message_font': 'Message font',
  'composer_record_voice': 'Record voice message',
  'composer_add_caption': 'Add a caption…',
  'composer_add_message': 'Add a message…',
  'thread_load_failed': 'Couldn’t load this thread. Try again.',
  'thread_load_older_failed': 'Couldn’t load older replies. Try again.',
  'thread_send_reply_failed':
      'Couldn’t send this reply. Your draft is kept; tap send to retry.',
  'thread_quote_in_reply': 'Quote in reply',
  'thread_copy_text': 'Copy text',
  'thread_jump_failed': 'Couldn’t jump to that message.',
  'thread_in_reply_to_earlier': 'In reply to an earlier message',
  'thread_replies_label': 'Replies',
  'thread_title': 'Thread',
  'thread_account_changed': 'Account changed. Reopen this thread.',
  'thread_unavailable': 'Threads are unavailable for this account.',
  'thread_load_older_replies': 'Load older replies',
  'thread_empty': 'No replies yet. Start the conversation.',
  'thread_cancel_reply': 'Cancel reply',
  'thread_reply_label': 'Reply in thread',
  'thread_send_reply': 'Send reply',
  'rooms_admin_accept_all': 'Accept all',
  'rooms_admin_accept_all_requests_message':
      'Are you sure you want to accept all requests to join?',
  'rooms_admin_accept_all_requests_title': 'Accept all requests',
  'rooms_admin_accept_invite': 'Accept invite',
  'rooms_admin_access': 'Access',
  'rooms_admin_access_anyone': 'Anyone',
  'rooms_admin_access_ask_everyone_desc': 'Everyone must request access.',
  'rooms_admin_access_ask_space_members':
      'Ask to join (space members join directly)',
  'rooms_admin_access_ask_to_join': 'Ask to join',
  'rooms_admin_access_ask_to_join_desc':
      'Anyone can ask to join but an administrator or a moderator must accept the request.',
  'rooms_admin_access_invite_only': 'Invite only',
  'rooms_admin_access_invite_only_desc': 'Only invited people can join.',
  'rooms_admin_access_private': 'Private',
  'rooms_admin_access_private_desc':
      'Only people invited can join. Messages are end-to-end encrypted.',
  'rooms_admin_access_public': 'Public',
  'rooms_admin_access_public_desc':
      'Anyone can join, including people outside your organisation.',
  'rooms_admin_access_space_members': 'Space members',
  'rooms_admin_add_address': 'Add address',
  'rooms_admin_add_admin': 'Add Admin',
  'rooms_admin_add_admin_message':
      'You will not be able to undo this action. You are promoting the user to have the same power level as you.',
  'rooms_admin_add_admin_title': 'Add Admin?',
  'rooms_admin_add_description_hint': 'Add description…',
  'rooms_admin_add_name_hint': 'Add name…',
  'rooms_admin_address': 'Address',
  'rooms_admin_address_example': 'e.g. #room-name:matrix.org',
  'rooms_admin_address_example_server': 'e.g. #room-name:{server}',
  'rooms_admin_admins': 'Admins',
  'rooms_admin_admins_auto_moderator':
      'Admins automatically have moderator privileges.',
  'rooms_admin_already_a_member': 'Already a member',
  'rooms_admin_authorised_spaces_count':
      '{count, plural, one{{count} authorised space} other{{count} authorised spaces}}',
  'rooms_admin_ban': 'Ban',
  'rooms_admin_ban_from_room': 'Ban from room',
  'rooms_admin_ban_user': 'Ban user',
  'rooms_admin_banned': 'Banned',
  'rooms_admin_banned_from_room': 'You were banned from this room.',
  'rooms_admin_banning_member': 'Banning {name}…',
  'rooms_admin_block': 'Block',
  'rooms_admin_block_inviter_desc':
      'You will not see any messages or room invites from {userId}.',
  'rooms_admin_block_user': 'Block user',
  'rooms_admin_block_user_message':
      'Blocked users won’t be able to send you messages and all their messages will be hidden. You can unblock them anytime.',
  'rooms_admin_blocked': 'Blocked',
  'rooms_admin_broadcast_channel': 'Broadcast channel',
  'rooms_admin_broadcast_channel_footer':
      'In a broadcast channel only administrators can post; everyone else reads the announcements.',
  'rooms_admin_broadcast_channel_subtitle': 'Admins post, members read',
  'rooms_admin_call': 'Call',
  'rooms_admin_cancel_join_request_message':
      'Are you sure that you want to cancel your request to join this room?',
  'rooms_admin_cancel_join_request_title': 'Cancel request to join',
  'rooms_admin_cancel_request': 'Cancel request',
  'rooms_admin_change_avatar': 'Change avatar',
  'rooms_admin_change_my_role': 'Change my role',
  'rooms_admin_channel': 'Channel',
  'rooms_admin_check_spelling_or_search':
      'Check the spelling or try a new search',
  'rooms_admin_choose_admins': 'Choose admins',
  'rooms_admin_choose_photo': 'Choose a photo',
  'rooms_admin_choose_room_avatar': 'Choose room avatar',
  'rooms_admin_confirm_ban_member_message':
      'They won’t be able to join again if invited.',
  'rooms_admin_confirm_ban_member_title':
      'Are you sure you want to ban this member?',
  'rooms_admin_confirm_remove_member_message':
      'They will be able to join this room again if invited.',
  'rooms_admin_confirm_remove_member_title':
      'Are you sure you want to remove this member?',
  'rooms_admin_confirm_unban_member_message':
      'They would be able to join again if invited.',
  'rooms_admin_confirm_unban_member_title':
      'Are you sure you want to unban this member?',
  'rooms_admin_could_not_accept_all_knocks':
      'We couldn’t accept all requests. Try again.',
  'rooms_admin_could_not_accept_knock':
      'We couldn’t accept this request. Try again.',
  'rooms_admin_could_not_accept_knock_retry':
      'We couldn’t accept this request. Would you like to try again?',
  'rooms_admin_could_not_ban_member':
      'Couldn’t ban {name}. Your permissions or the room may have changed.',
  'rooms_admin_could_not_block_user': 'Couldn’t block this user.',
  'rooms_admin_could_not_cancel_request': 'Couldn’t cancel the request.',
  'rooms_admin_could_not_change_directory':
      'Couldn’t change the directory listing.',
  'rooms_admin_could_not_change_history':
      'Couldn’t change who can read history.',
  'rooms_admin_could_not_change_join_rule': 'Couldn’t change who can join.',
  'rooms_admin_could_not_change_own_role': 'Couldn’t change your role.',
  'rooms_admin_could_not_change_role': 'Couldn’t change the role.',
  'rooms_admin_could_not_check_directory': 'Couldn’t check the directory.',
  'rooms_admin_could_not_decline_and_ban_knock':
      'We couldn’t decline and ban this request. Try again.',
  'rooms_admin_could_not_decline_knock':
      'We couldn’t decline this request. Try again.',
  'rooms_admin_could_not_enable_encryption': 'Couldn’t enable encryption.',
  'rooms_admin_could_not_invite_people':
      '{count, plural, one{Couldn’t invite {count} person. Try again.} other{Couldn’t invite {count} people. Try again.}}',
  'rooms_admin_could_not_invite_user':
      'Couldn’t invite {userId}. Check the ID and your permissions, then try again.',
  'rooms_admin_could_not_leave_room': 'Couldn’t leave this room. Try again.',
  'rooms_admin_could_not_load_knocks':
      'Couldn’t load requests to join. Check your connection.',
  'rooms_admin_could_not_load_people':
      'Couldn’t load people. Check your connection and retry.',
  'rooms_admin_could_not_load_roles':
      'Couldn’t load roles. Check your connection and retry.',
  'rooms_admin_could_not_load_room_settings':
      'Couldn’t load room settings. Check your connection.',
  'rooms_admin_could_not_open_sharing': 'Couldn’t open sharing.',
  'rooms_admin_could_not_remove_address': 'Couldn’t remove the address.',
  'rooms_admin_could_not_remove_member':
      'Couldn’t remove {name}. Your permissions or the room may have changed.',
  'rooms_admin_could_not_remove_message':
      'Couldn’t remove this message. Your permissions may have changed.',
  'rooms_admin_could_not_reset_permissions': 'Couldn’t reset permissions.',
  'rooms_admin_could_not_save_role_changes': 'Couldn’t save role changes.',
  'rooms_admin_could_not_search_directory':
      'Couldn’t search the user directory. Try again.',
  'rooms_admin_could_not_send_report':
      'Couldn’t send the report. Check your connection and retry.',
  'rooms_admin_could_not_send_request':
      'Couldn’t send your request. Try again.',
  'rooms_admin_could_not_set_address':
      'Couldn’t set that address. It may already be taken.',
  'rooms_admin_could_not_start_verification': 'Couldn’t start verification.',
  'rooms_admin_could_not_unban_member':
      'Couldn’t unban {name}. Your permissions or the room may have changed.',
  'rooms_admin_could_not_unblock_user': 'Couldn’t unblock this user.',
  'rooms_admin_could_not_update_permission': 'Couldn’t update this permission.',
  'rooms_admin_could_not_use_image': 'Couldn’t use that image. Try another.',
  'rooms_admin_create_room': 'Create room',
  'rooms_admin_creating': 'Creating…',
  'rooms_admin_decline_access_message':
      'Are you sure you want to decline {name}’s request to join this room?',
  'rooms_admin_decline_access_title': 'Decline access',
  'rooms_admin_decline_and_ban': 'Decline and ban',
  'rooms_admin_decline_and_ban_message':
      'Are you sure you want to decline and ban {name}? This user won’t be able to request access to join this room again.',
  'rooms_admin_decline_and_ban_title': 'Decline and ban from accessing',
  'rooms_admin_decline_and_block': 'Decline and block',
  'rooms_admin_decline_error': 'Something went wrong. Try again.',
  'rooms_admin_decline_error_blocked':
      'Something went wrong. The user is blocked. Try again.',
  'rooms_admin_decline_error_reported':
      'Something went wrong. The report was sent. Try again.',
  'rooms_admin_decline_error_reported_and_blocked':
      'Something went wrong. The report was sent. The user is blocked. Try again.',
  'rooms_admin_demote': 'Demote',
  'rooms_admin_demote_yourself_message':
      'You will not be able to undo this change as you are demoting yourself. If you are the last privileged user in the room it will be impossible to regain privileges.',
  'rooms_admin_demote_yourself_title': 'Demote yourself?',
  'rooms_admin_describe_report_reason': 'Describe the reason to report…',
  'rooms_admin_edit_address': 'Edit address',
  'rooms_admin_edit_admins': 'Edit Admins',
  'rooms_admin_edit_details': 'Edit details',
  'rooms_admin_edit_moderators': 'Edit Moderators',
  'rooms_admin_enable_e2ee': 'Enable end-to-end encryption',
  'rooms_admin_enable_encryption_message':
      'Once enabled, encryption for a room cannot be disabled. Message history will only be visible for room members since they were invited or since they joined the room. No one besides the room members will be able to read messages. This may prevent bots and bridges from working correctly.',
  'rooms_admin_enable_encryption_title': 'Enable encryption?',
  'rooms_admin_encryption': 'Encryption',
  'rooms_admin_encryption_footer':
      'Once enabled, encryption cannot be disabled.',
  'rooms_admin_enter_address_hint': 'Enter address…',
  'rooms_admin_enter_full_matrix_id':
      'Enter a full Matrix ID, like @alex:example.org.',
  'rooms_admin_err_avatar_too_large':
      'That image is too large for a room avatar. Choose a smaller one.',
  'rooms_admin_err_avatar_upload_failed':
      'Couldn’t upload the room avatar. Try again or remove it.',
  'rooms_admin_err_encryption_unavailable':
      'Encryption is unavailable. Set up encryption before creating a private room, then try again.',
  'rooms_admin_err_name_length':
      'Room name must be between 1 and 255 characters. Try again.',
  'rooms_admin_err_public_address_invalid':
      'Public rooms need a valid address. Check it and try again.',
  'rooms_admin_err_session_changed': 'Your session changed. Try again.',
  'rooms_admin_err_sign_in_before_create':
      'Sign in and connect before creating a room, then try again.',
  'rooms_admin_filter_count': '{label} ({count})',
  'rooms_admin_history_footer':
      'Changes won’t affect past messages, only new ones.',
  'rooms_admin_history_invited': 'Members since invited',
  'rooms_admin_history_joined': 'Members since joining',
  'rooms_admin_history_shared': 'Members (full history)',
  'rooms_admin_history_world_readable': 'Anyone (history is public)',
  'rooms_admin_in_this_room': 'In this room',
  'rooms_admin_invalid_address': 'Not a valid address',
  'rooms_admin_invitations_sent':
      '{count, plural, one{Invitation sent.} other{{count} invitations sent.}}',
  'rooms_admin_invite': 'Invite',
  'rooms_admin_invite_count': 'Invite ({count})',
  'rooms_admin_invite_people': 'Invite people',
  'rooms_admin_invite_people_to_parallax': 'Invite people to Parallax',
  'rooms_admin_invite_required_to_join': 'You need an invite in order to join.',
  'rooms_admin_invite_share_subject': 'Chat with me on Parallax',
  'rooms_admin_invite_share_text': 'Hey, talk to me on Parallax: {link}',
  'rooms_admin_invited': 'Invited',
  'rooms_admin_inviter_unknown': 'The inviter isn’t known.',
  'rooms_admin_join_room_by_address': 'Join room by address',
  'rooms_admin_joining_failed':
      'Joining failed. You either need to be invited to join or there might be restrictions to access.',
  'rooms_admin_knock_instructions':
      'Tap the button below and a room administrator will be notified. You’ll be able to join the conversation once approved.',
  'rooms_admin_leave_anyway': 'Leave anyway',
  'rooms_admin_leave_conversation': 'Leave conversation',
  'rooms_admin_leave_room': 'Leave room',
  'rooms_admin_leave_warning_conversation':
      'Are you sure that you want to leave this conversation? This conversation is not public and you won’t be able to rejoin without an invite.',
  'rooms_admin_leave_warning_empty':
      'Are you sure that you want to leave this room? You’re the only person here. If you leave, no one will be able to join in the future, including you.',
  'rooms_admin_leave_warning_last_admin':
      'You’re the only admin of this room. If you leave, nobody will be able to change its settings or moderate it. Promote someone first, or leave anyway.',
  'rooms_admin_leave_warning_plain':
      'Are you sure that you want to leave the room?',
  'rooms_admin_leave_warning_private':
      'Are you sure that you want to leave this room? This room is not public and you won’t be able to rejoin without an invite.',
  'rooms_admin_leaving': 'Leaving…',
  'rooms_admin_looking_up_room': 'Looking up the room…',
  'rooms_admin_manage_spaces': 'Manage spaces',
  'rooms_admin_matching_room_found': 'Matching room found',
  'rooms_admin_member_count':
      '{count, plural, one{{count} member} other{{count} members}}',
  'rooms_admin_member_id_pending': '{userId} · Pending',
  'rooms_admin_member_pending': '{name} (Pending)',
  'rooms_admin_member_you': '{name} (you)',
  'rooms_admin_members': 'Members',
  'rooms_admin_message_optional': 'Message (optional)',
  'rooms_admin_moderate_user_tooltip': 'Moderate {userId}',
  'rooms_admin_moderators': 'Moderators',
  'rooms_admin_needs_newer_room_version': 'Needs a newer room version.',
  'rooms_admin_new_room': 'New room',
  'rooms_admin_new_space': 'New space',
  'rooms_admin_no_banned_users': 'There are no banned users.',
  'rooms_admin_no_members': 'No members.',
  'rooms_admin_no_pending_invitations': 'No pending invitations.',
  'rooms_admin_no_pending_knocks': 'No pending request to join',
  'rooms_admin_no_pending_knocks_desc':
      'When somebody asks to join the room, you’ll be able to see their request here.',
  'rooms_admin_no_people_found': 'No people found',
  'rooms_admin_no_results_for_query': 'No results for “{query}”',
  'rooms_admin_not_verified': 'Not verified',
  'rooms_admin_notif_all_messages': 'All messages',
  'rooms_admin_notif_allow_custom': 'Allow custom setting',
  'rooms_admin_notif_custom_footer':
      'Turning this on will override your default setting.',
  'rooms_admin_notif_default_footer':
      'You can change the default in your global notification settings.',
  'rooms_admin_notif_default_setting': 'Default setting',
  'rooms_admin_notif_load_error':
      'An error occurred while loading notification settings.',
  'rooms_admin_notif_mentions_and_keywords': 'Mentions and keywords only',
  'rooms_admin_notif_mute': 'Mute',
  'rooms_admin_notif_notify_me_for': 'In this room, notify me for',
  'rooms_admin_notif_remove_custom': 'Remove custom setting',
  'rooms_admin_notif_restore_default_error':
      'Failed restoring the default mode, please try again.',
  'rooms_admin_notif_set_mode_error':
      'Failed setting the mode, please try again.',
  'rooms_admin_notif_unavailable_desc':
      'Notification settings are unavailable.',
  'rooms_admin_notif_unavailable_title': 'Notification settings unavailable',
  'rooms_admin_open_room': 'Open room',
  'rooms_admin_owners': 'Owners',
  'rooms_admin_owners_auto_admin':
      'Owners automatically have admin privileges.',
  'rooms_admin_people': 'People',
  'rooms_admin_people_unavailable': 'People unavailable',
  'rooms_admin_people_want_to_join':
      '{count, plural, one{{count} person wants to join this room} other{{count} people want to join this room}}',
  'rooms_admin_perm_ban_people': 'Ban people',
  'rooms_admin_perm_change_avatar': 'Change avatar',
  'rooms_admin_perm_change_name': 'Change name',
  'rooms_admin_perm_change_topic': 'Change topic',
  'rooms_admin_perm_remove_messages': 'Remove messages',
  'rooms_admin_perm_remove_people': 'Remove people',
  'rooms_admin_perm_section_members': 'Manage members',
  'rooms_admin_perm_section_messages': 'Messages and content',
  'rooms_admin_perm_send_messages': 'Send messages',
  'rooms_admin_preparing_invitations':
      'Preparing invitations… Don’t close the app until finished.',
  'rooms_admin_preview_unavailable':
      'Preview is not available. You may still be able to join.',
  'rooms_admin_profile': 'Profile',
  'rooms_admin_public_address_footer':
      'You’ll need an address in order to make it visible in the public directory. Public rooms are not end-to-end encrypted.',
  'rooms_admin_reason': 'Reason',
  'rooms_admin_reason_optional': 'Reason (optional)',
  'rooms_admin_recent': 'Recent',
  'rooms_admin_remove_address': 'Remove address',
  'rooms_admin_remove_address_message':
      'People will no longer be able to find or join this room with its address. The room will also need an address to stay in the public directory.',
  'rooms_admin_remove_address_title': 'Remove address?',
  'rooms_admin_remove_avatar': 'Remove avatar',
  'rooms_admin_remove_ellipsis': 'Remove…',
  'rooms_admin_remove_from_room': 'Remove from room',
  'rooms_admin_remove_message_desc':
      'This removes the message for everyone in the room. You can add a reason, which other people can see.',
  'rooms_admin_remove_message_title': 'Remove message?',
  'rooms_admin_remove_user': 'Remove user',
  'rooms_admin_remove_user_tooltip': 'Remove {userId}',
  'rooms_admin_removing_member': 'Removing {name}…',
  'rooms_admin_report': 'Report',
  'rooms_admin_report_room': 'Report room',
  'rooms_admin_report_room_encryption_note':
      'Report this chat to your account provider. If the messages are encrypted, your account provider will not be able to read them.',
  'rooms_admin_report_room_to_provider':
      'Report this room to your account provider.',
  'rooms_admin_report_room_unsupported':
      'Your account provider doesn’t support reporting rooms yet. You can still leave the room or block people in it.',
  'rooms_admin_report_sent': 'Report sent.',
  'rooms_admin_report_sent_and_left': 'Report sent. You left the room.',
  'rooms_admin_report_sent_leave_failed':
      'Your report was submitted successfully, but we encountered an issue while trying to leave the room. Please try again.',
  'rooms_admin_report_unsupported_decline_block':
      'Your account provider doesn’t support reporting rooms. Turn off “Report room” to decline and block.',
  'rooms_admin_request_to_join_sent': 'Request to join sent',
  'rooms_admin_request_to_join_sent_desc':
      'You will receive an invite to join the room if your request is accepted.',
  'rooms_admin_requests_to_join': 'Requests to join',
  'rooms_admin_requests_unavailable': 'Requests unavailable',
  'rooms_admin_reset_permissions': 'Reset permissions',
  'rooms_admin_reset_permissions_message':
      'Once you reset permissions, you will lose the current settings.',
  'rooms_admin_reset_permissions_title': 'Reset permissions?',
  'rooms_admin_role': 'Role',
  'rooms_admin_role_admin': 'Admin',
  'rooms_admin_role_admin_desc': 'Full control of the room.',
  'rooms_admin_role_custom': 'Custom ({level})',
  'rooms_admin_role_for_user': 'Role for {name}',
  'rooms_admin_role_member': 'Member',
  'rooms_admin_role_member_desc': 'Can chat and take part.',
  'rooms_admin_role_moderator': 'Moderator',
  'rooms_admin_role_moderator_desc': 'Can remove people and messages.',
  'rooms_admin_roles': 'Roles',
  'rooms_admin_roles_and_permissions': 'Roles & permissions',
  'rooms_admin_roles_unavailable': 'Roles unavailable',
  'rooms_admin_room_address': 'Room address',
  'rooms_admin_room_created': 'Room created',
  'rooms_admin_room_creation_not_confirmed': 'Room creation not confirmed',
  'rooms_admin_room_creation_uncertain_desc':
      'The request may already have reached your server. Check your rooms before trying again.',
  'rooms_admin_room_directory': 'Room directory',
  'rooms_admin_room_name': 'Room name',
  'rooms_admin_room_not_created': 'Room not created',
  'rooms_admin_room_not_found': 'Room not found',
  'rooms_admin_room_still_creating': 'A room is still being created',
  'rooms_admin_search_for_someone': 'Search for someone',
  'rooms_admin_search_people': 'Search people',
  'rooms_admin_search_people_to_invite': 'Search for people to invite',
  'rooms_admin_search_user_hint': 'Name or @user:server',
  'rooms_admin_searching': 'Searching…',
  'rooms_admin_security_and_privacy': 'Security & privacy',
  'rooms_admin_send_request_to_join': 'Send request to join',
  'rooms_admin_settings_unavailable': 'Settings unavailable',
  'rooms_admin_space_members_multi': 'Anyone in authorised spaces can join.',
  'rooms_admin_space_members_multi_ask':
      'Anyone in authorised spaces can join, but everyone else must request access.',
  'rooms_admin_space_members_single': 'Anyone in {space} can join.',
  'rooms_admin_space_members_single_ask':
      'Anyone in {space} can join, but everyone else must request access.',
  'rooms_admin_space_name': 'Space name',
  'rooms_admin_start_chat': 'Start chat',
  'rooms_admin_start_chat_confirm': 'Start a chat with {name}?',
  'rooms_admin_start_chat_error':
      'An error occurred when trying to start a chat.',
  'rooms_admin_sync_not_ready':
      'Sync is not ready yet. Check again in a moment.',
  'rooms_admin_the_authorised_space': 'the authorised space',
  'rooms_admin_topic': 'Topic',
  'rooms_admin_topic_optional': 'Topic (optional)',
  'rooms_admin_try_full_matrix_id':
      'Try a full Matrix ID, like @alex:example.org.',
  'rooms_admin_unable_to_update_room':
      'Unable to update room. There was an unknown error and the information couldn’t be changed.',
  'rooms_admin_unban': 'Unban',
  'rooms_admin_unban_user': 'Unban user',
  'rooms_admin_unbanning_member': 'Unbanning {name}…',
  'rooms_admin_unblock': 'Unblock',
  'rooms_admin_unblock_user': 'Unblock user',
  'rooms_admin_unblock_user_message':
      'You’ll be able to see all messages from them again.',
  'rooms_admin_user_wants_to_join': '{name} wants to join this room',
  'rooms_admin_verification_request_sent':
      'Verification request sent. Follow the prompts to compare emoji.',
  'rooms_admin_verified': 'Verified',
  'rooms_admin_verify_user': 'Verify {name}',
  'rooms_admin_verify_user_subtitle':
      'Compare emoji to confirm it’s really them.',
  'rooms_admin_view': 'View',
  'rooms_admin_view_all': 'View all',
  'rooms_admin_view_profile': 'View profile',
  'rooms_admin_visibility': 'Visibility',
  'rooms_admin_visibility_footer':
      'Addresses are a way to find and access rooms. You’ll need an address in order to make it visible in the public directory.',
  'rooms_admin_visible_in_public_directory': 'Visible in public directory',
  'rooms_admin_visible_in_public_directory_desc':
      'Allow to be found by searching the public directory.',
  'rooms_admin_voice_room': 'Voice room',
  'rooms_admin_voice_room_subtitle': 'Drop-in audio anyone can join',
  'rooms_admin_wait_previous_request':
      'Wait for the previous request to finish.',
  'rooms_admin_who_can_read_history': 'Who can read history',
  'rooms_admin_who_has_access': 'Who has access',
  'rooms_admin_yes_accept_all': 'Yes, accept all',
  'rooms_admin_yes_cancel': 'Yes, cancel',
  'rooms_admin_yes_decline': 'Yes, decline',
  'rooms_admin_yes_decline_and_ban': 'Yes, decline and ban',
  'rooms_admin_yes_enable_encryption': 'Yes, enable encryption',
  'rooms_admin_your_server': 'your server',
  'packs_add_image': 'Add image',
  'packs_added_image': 'Added :{shortcode}:',
  'packs_cannot_edit_pack':
      'Only people allowed to change room settings can edit this pack.',
  'packs_change_avatar': 'Change pack avatar',
  'packs_create_pack': 'Create pack',
  'packs_custom_emoji': 'custom emoji',
  'packs_default_title': 'Pack',
  'packs_delete_image_message': 'It will no longer be available in this pack.',
  'packs_delete_image_title': 'Delete :{shortcode}:?',
  'packs_delete_pack': 'Delete pack',
  'packs_delete_pack_message':
      'Its custom emoji and stickers will no longer be available to anyone in this room. Messages that already use them still show them.',
  'packs_delete_pack_title': 'Delete this pack?',
  'packs_description_label': 'Description (optional)',
  'packs_edit_image': 'Edit :{shortcode}:',
  'packs_error_image_empty': 'The image is empty.',
  'packs_error_image_too_large': 'Images must be 2 MB or smaller.',
  'packs_error_image_type': 'Use a PNG, GIF, WebP or JPEG image.',
  'packs_error_image_unreadable': 'This image couldn’t be read.',
  'packs_error_save_pack':
      'Couldn’t save the pack. Check your connection and permissions, then try again.',
  'packs_error_send_sticker': 'Couldn’t send this sticker.',
  'packs_error_shortcode_used': 'That shortcode is already used in this pack.',
  'packs_global_pack_count':
      '{count, plural, one{{count} room pack everywhere} other{{count} room packs everywhere}}',
  'packs_global_section_footer':
      'Turn on “Use in all rooms” in a room’s pack to add it here.',
  'packs_global_section_title': 'Room packs in all rooms',
  'packs_image_count':
      '{count, plural, one{{count} image} other{{count} images}}',
  'packs_images_footer':
      'Type :shortcode: in a message to use an emoji. Stickers are sent from the attachment menu.',
  'packs_images_section': 'Images',
  'packs_in_all_your_rooms': 'In all your rooms',
  'packs_name_label': 'Name',
  'packs_no_images_subtitle': 'Add PNG, GIF, WebP or JPEG images up to 2 MB.',
  'packs_no_images_yet': 'No images yet',
  'packs_no_packs_can_edit': 'Create a pack to add custom emoji and stickers.',
  'packs_no_packs_cannot_edit':
      'Only people allowed to change room settings can add packs.',
  'packs_no_packs_yet': 'No packs yet',
  'packs_no_sticker_packs':
      'No sticker packs yet. Add stickers to your own pack in Settings, or to this room’s packs in Room details › Emoji & stickers.',
  'packs_none_yet': 'None yet',
  'packs_none_yet_subtitle': 'Room packs you use everywhere appear here.',
  'packs_pack_count': '{count, plural, one{{count} pack} other{{count} packs}}',
  'packs_pack_name': 'Pack name',
  'packs_personal_image_count':
      '{count, plural, one{{count} image in your pack} other{{count} images in your pack}}',
  'packs_room_details_empty': 'Custom emoji and sticker packs',
  'packs_room_section_footer':
      'Everyone in this room can use these custom emoji and stickers. Pack images are uploaded unencrypted so every member’s app can show them.',
  'packs_room_section_title': 'Packs in this room',
  'packs_settings_tile_title': 'Custom emoji & stickers',
  'packs_shortcode_already_used': 'Already used in this pack',
  'packs_shortcode_invalid': 'Use letters, numbers, _ - + or .',
  'packs_shortcode_label': 'Shortcode',
  'packs_sticker_semantic': 'Sticker: {description}',
  'packs_stickers_heading': 'Stickers',
  'packs_title': 'Emoji & stickers',
  'packs_usage_both': 'Emoji and sticker',
  'packs_usage_both_short': 'Both',
  'packs_usage_not_shown': 'Not shown',
  'packs_usage_sticker': 'Sticker',
  'packs_use_as': 'Use as',
  'packs_use_in_all_rooms': 'Use in all rooms',
  'packs_use_in_all_rooms_subtitle':
      'Make this pack available to you in every room.',
  'packs_your_emoji': 'Your emoji',
  'packs_your_pack_footer':
      'Your own custom emoji and stickers, available in every room. Saved to your account, so your other Matrix apps that support packs can use them too.',
  'packs_your_pack_section': 'Your pack',
  'polls_add_option': 'Add option',
  'polls_cannot_display': 'This poll can’t be displayed.',
  'polls_choose_up_to': 'Choose up to {count} options',
  'polls_create_poll': 'Create Poll',
  'polls_decrease_votes': 'Decrease votes allowed per person',
  'polls_delete_confirm': 'Are you sure you want to delete this poll?',
  'polls_delete_option': 'Delete option {number}',
  'polls_delete_poll': 'Delete Poll',
  'polls_discard_message':
      'Your changes have not been saved. Are you sure you want to go back?',
  'polls_edit_poll': 'Edit poll',
  'polls_edited_tag': '(edited)',
  'polls_end_confirm': 'Are you sure you want to end this poll?',
  'polls_end_poll': 'End poll',
  'polls_ended_poll': 'Ended poll',
  'polls_error_create':
      'Couldn’t create this poll. Check your connection and try again.',
  'polls_error_delete': 'Couldn’t delete this poll. Try again.',
  'polls_error_end': 'Couldn’t end this poll. Try again.',
  'polls_error_load_older': 'Couldn’t load older polls.',
  'polls_error_load_votes': 'Couldn’t load all votes. Retry',
  'polls_error_open_location': 'No app could open this location.',
  'polls_error_save':
      'Couldn’t save this poll. Check your connection and try again.',
  'polls_error_share_location':
      'Couldn’t share this location. Check your connection and try again.',
  'polls_error_vote': 'Couldn’t send your vote. Try again.',
  'polls_filter_ongoing': 'Ongoing',
  'polls_filter_past': 'Past',
  'polls_final_results':
      'Final results based on {count, plural, one{{count} vote} other{{count} votes}}',
  'polls_hide_votes': 'Hide votes',
  'polls_hide_votes_subtitle': 'Show results only after poll ends',
  'polls_increase_votes': 'Increase votes allowed per person',
  'polls_location_denied':
      'Parallax does not have permission to access your location. You can still drop a pin by moving the map.',
  'polls_location_denied_forever':
      'Parallax does not have permission to access your location. You can enable access in Settings.',
  'polls_location_gps_disabled':
      'Please enable your GPS to access location-based features.',
  'polls_location_sharing_title': 'Location sharing',
  'polls_location_title': 'Location',
  'polls_location_unavailable':
      'Parallax could not access your location. Please try again later.',
  'polls_marker_me': 'Me',
  'polls_move_map_to_my_location': 'Move the map to my location',
  'polls_move_map_to_place_pin': 'Move the map to place the pin',
  'polls_no_ongoing': 'Can’t find any ongoing polls.',
  'polls_no_past': 'Can’t find any past polls.',
  'polls_on_the_map': 'On the map',
  'polls_open_in_maps': 'Open in maps',
  'polls_open_room_to_browse': 'Open this room to browse its polls.',
  'polls_open_settings': 'Open settings',
  'polls_option_label': 'Option {number}',
  'polls_options_section': 'Options',
  'polls_osm_attribution': '© OpenStreetMap contributors',
  'polls_percent_of_votes': '{percent} percent of total votes',
  'polls_pinned_location': 'Pinned location',
  'polls_poll': 'Poll',
  'polls_question_hint': 'What is the poll about?',
  'polls_question_label': 'Question',
  'polls_question_section': 'Question or topic',
  'polls_results_after_end': 'Results will show after the poll has ended',
  'polls_room_details_subtitle': 'Ongoing and past polls in this room',
  'polls_sender_location': 'Sender location',
  'polls_sender_location_caption': '{sender}’s location',
  'polls_share_location': 'Share location',
  'polls_share_my_location': 'Share my location',
  'polls_share_selected_location': 'Share selected location',
  'polls_shared_at_coords': 'Shared {when} · {lat}, {lon}',
  'polls_shared_location': 'Shared location',
  'polls_show_location_on_map': 'Show location on the map',
  'polls_title': 'Polls',
  'polls_total_votes': 'Total votes: {count}',
  'polls_vote_count': '{count, plural, one{{count} vote} other{{count} votes}}',
  'polls_votes_per_person': 'Votes allowed per person',
  'polls_winning_answer': 'This is the winning answer',
  'polls_your_current_location': 'Your current location',
  'saved_add_chats': 'Add chats',
  'saved_add_icon': 'Add an icon',
  'saved_add_to_folder_title': 'Add “{room}” to a folder',
  'saved_all_rooms': 'All rooms',
  'saved_change_icon': 'Change icon',
  'saved_chat_count': '{count, plural, one{{count} chat} other{{count} chats}}',
  'saved_chat_direct': 'Direct chat',
  'saved_chat_folder_singular': 'Chat folder',
  'saved_chat_folders': 'Chat folders',
  'saved_chat_invitation': 'Invitation',
  'saved_chat_room': 'Room',
  'saved_chat_types': 'Chat types',
  'saved_chat_types_footer':
      'Chats of these types appear in the folder automatically.',
  'saved_create_folder': 'Create folder',
  'saved_delete_folder': 'Delete folder',
  'saved_delete_folder_message':
      'The folder is removed on all your devices. The chats in it are not affected.',
  'saved_delete_folder_title': 'Delete “{name}”?',
  'saved_done_count': 'Done ({count})',
  'saved_edit_folder': 'Edit folder',
  'saved_exclude_chats': 'Exclude chats',
  'saved_excluded_chats': 'Excluded chats',
  'saved_excluded_chats_footer':
      'Never shown in this folder, even when they match a chat type.',
  'saved_eyebrow': 'Saved',
  'saved_find_chat_hint': 'Find a chat',
  'saved_folder_all': 'All',
  'saved_folder_count':
      '{count, plural, one{{count} folder} other{{count} folders}}',
  'saved_folder_delete_error': 'Couldn’t delete this folder. Try again.',
  'saved_folder_empty': 'Empty',
  'saved_folder_full': 'This folder can’t hold any more chats.',
  'saved_folder_name_hint': 'Work, Family, Projects…',
  'saved_folder_name_label': 'Folder name',
  'saved_folder_save_error': 'Couldn’t save this folder. Try again.',
  'saved_folder_sync_footer':
      'Folders sync across your devices. Only folder names and chat IDs are stored on your homeserver.',
  'saved_folder_tab_unread': '{label}, {count} unread',
  'saved_folder_too_large':
      'You have too many folders or chats in folders. Remove some, then try again.',
  'saved_folder_update_error': 'Couldn’t update this folder. Try again.',
  'saved_folder_validation_hint':
      'Choose at least one chat type or add a chat.',
  'saved_folders_reorder_error': 'Couldn’t reorder your folders. Try again.',
  'saved_folders_screen_footer':
      'Folders appear as tabs above your chats. Long-press a tab to edit it. Folders sync across your devices; only folder names and chat IDs are stored on your homeserver.',
  'saved_folders_sync_short': 'Folders sync across your devices.',
  'saved_folders_update_error': 'Couldn’t update your folders. Try again.',
  'saved_go_to_message': 'Go to message',
  'saved_group_chats_into_tabs': 'Group chats into tabs',
  'saved_icon_subtitle': 'Optional emoji shown on the folder tab',
  'saved_included_chats': 'Included chats',
  'saved_included_chats_footer': 'Always shown in this folder.',
  'saved_jump_failed':
      'Couldn’t jump to that message. Opening the room instead.',
  'saved_load_failed_subtitle': 'Tap to try again.',
  'saved_load_failed_title': 'Couldn’t load this message',
  'saved_message_count':
      '{count, plural, one{{count} message} other{{count} messages}}',
  'saved_message_saved': 'Message saved',
  'saved_message_unavailable_subtitle': 'This message may have been deleted.',
  'saved_message_unavailable_title': 'Message unavailable',
  'saved_messages_footer':
      'Saved messages sync across your devices. Only links to them are stored on your homeserver, never their text. Swipe a message to remove it.',
  'saved_messages_title': 'Saved messages',
  'saved_move_left': 'Move left',
  'saved_move_right': 'Move right',
  'saved_new_folder': 'New folder',
  'saved_new_folder_ellipsis': 'New folder…',
  'saved_no_chats_found': 'No chats found',
  'saved_no_folders_subtitle': 'Group chats into tabs such as Work or Family.',
  'saved_no_folders_yet': 'No folders yet',
  'saved_no_longer_in_room': 'You’re no longer in this room.',
  'saved_no_saved_messages': 'No saved messages yet',
  'saved_no_saved_messages_body':
      'Long-press any message and choose Save to keep it here. Saved messages sync across your devices; only links to them are stored, never their text.',
  'saved_note_to_self': 'Note to self',
  'saved_note_to_self_empty_preview': 'Notes, links and files just for you',
  'saved_note_to_self_encryption_unavailable':
      'Encryption isn’t available on this device yet, so your note to self wasn’t created. Set up encryption, then try again.',
  'saved_note_to_self_not_synced':
      'Your note to self is ready but hasn’t synced yet. Try again in a moment.',
  'saved_note_to_self_open_error':
      'Couldn’t open your note to self. Try again.',
  'saved_note_to_self_subtitle_exists': 'Your private, encrypted notes',
  'saved_note_to_self_subtitle_new':
      'Start a private, encrypted chat with just you',
  'saved_nothing_saved_yet': 'Nothing saved yet',
  'saved_pinned': 'Pinned',
  'saved_remove_error': 'Couldn’t remove this saved message.',
  'saved_remove_from_saved': 'Remove from saved',
  'saved_remove_icon': 'Remove icon',
  'saved_removed_from_saved': 'Removed from saved messages',
  'saved_reorder_folders': 'Reorder folders',
  'saved_restore_error': 'Couldn’t restore this saved message.',
  'saved_room_unavailable_subtitle':
      'You’re no longer in this room. Rejoin it to see this message, or remove it from saved messages.',
  'saved_room_unavailable_title': 'Room unavailable',
  'saved_save_changes': 'Save changes',
  'saved_settings_footer':
      'Saved messages and folders sync across your devices through your account. Only chat and message IDs and folder names are stored, never message text.',
  'saved_start_note_to_self': 'Start your note to self',
  'saved_start_note_to_self_subtitle':
      'A private, encrypted chat just for you, synced across your devices.',
  'saved_type_favourites': 'Favourites',
  'saved_type_favourites_subtitle': 'Chats you marked as favourite',
  'saved_type_invites': 'Invites',
  'saved_type_invites_subtitle': 'Pending invitations',
  'saved_type_people': 'People',
  'saved_type_people_subtitle': 'Direct chats',
  'saved_type_rooms_subtitle': 'Group chats',
  'saved_type_unread': 'Unread',
  'saved_type_unread_subtitle': 'Chats with unread messages',
  'saved_undo': 'Undo',
  'saved_unknown_room': 'Unknown room',
  'saved_update_error': 'Couldn’t update your saved messages.',
  'saved_view': 'View',
  'sec_account_password': 'Account password',
  'sec_account_password_helper':
      'Leave blank if you sign in through a browser; you’ll be asked to approve the reset there.',
  'sec_action_failed': 'That didn’t work. Check your connection and try again.',
  'sec_allow_key_storage': 'Allow key storage',
  'sec_approve_reset_body':
      'Your account provider needs you to confirm this reset in your browser ({host}). Approve it there, then come back and continue.',
  'sec_approve_reset_title': 'Approve the reset',
  'sec_cancel_reset': 'Cancel reset',
  'sec_cant_confirm': 'Can’t confirm?',
  'sec_change': 'Change',
  'sec_change_recovery_key': 'Change recovery key',
  'sec_change_recovery_key_failed':
      'Your recovery key was not changed. Check the current key or passphrase and your connection; your old key still works.',
  'sec_change_recovery_key_intro':
      'After changing your recovery key, your old one will no longer work. Every secret is copied to the new key and checked before the switch, so an interrupted change leaves your current key working. Keep other Matrix clients from changing recovery at the same time.',
  'sec_change_recovery_key_question': 'Change recovery key?',
  'sec_changing': 'Changing…',
  'sec_checking_security': 'Checking security…',
  'sec_choose_file': 'Choose file',
  'sec_choose_how_to_verify':
      'Choose how to verify to set up secure messaging.',
  'sec_choose_room_key_file': 'Choose a room key file',
  'sec_confirm_digital_identity': 'Confirm your digital identity',
  'sec_confirm_later_body':
      'Element X requires this step; Parallax lets you continue for now. Until you confirm, this device can’t read encrypted history from your other devices or key storage, and people you chat with may see it as unverified. You’ll be asked again next time you open Parallax, or confirm any time in Settings → Security.',
  'sec_confirm_later_title': 'Confirm later?',
  'sec_confirm_passphrase': 'Confirm passphrase',
  'sec_continue_without_confirming': 'Continue without confirming',
  'sec_could_not_check_identity': 'Couldn’t check your identity. Try again.',
  'sec_could_not_open_file': 'Couldn’t open that file.',
  'sec_could_not_start_verification': 'Couldn’t start verification. Try again.',
  'sec_could_not_update_identity':
      'Couldn’t update this identity. Review it again.',
  'sec_current_recovery_key_label': 'Current recovery key or passphrase',
  'sec_delete_key_storage': 'Delete key storage',
  'sec_delete_key_storage_dialog_body':
      'You will lose your encrypted chat history if you remove all your devices.',
  'sec_delete_key_storage_dialog_title':
      'Are you sure you want to delete key storage?',
  'sec_delete_key_storage_failed':
      'Key storage was not fully deleted. Check your connection and try again.',
  'sec_deleting': 'Deleting…',
  'sec_device_is_verified': 'This device is verified',
  'sec_device_not_verified': 'This device is not verified',
  'sec_device_unverified_subtitle':
      'Confirm it to read encrypted history and be trusted by people you chat with.',
  'sec_device_verified': 'Device verified',
  'sec_device_verified_body':
      'Now you can read or send messages securely, and anyone you chat with can also trust this device.',
  'sec_device_verified_subtitle': 'Signed by your digital identity.',
  'sec_digital_identity': 'Digital identity',
  'sec_disable_key_storage_bullet_history':
      'You will not have encrypted message history on new devices',
  'sec_disable_key_storage_bullet_recovery':
      'Your recovery key still confirms your digital identity on new devices',
  'sec_disable_key_storage_bullet_signed_out':
      'You will lose access to your encrypted messages if you are signed out of Parallax everywhere',
  'sec_disable_key_storage_intro':
      'Deleting key storage removes your message keys from the server and turns off the following security features:',
  'sec_disable_key_storage_title':
      'Are you sure you want to turn off key storage and delete it?',
  'sec_encrypted_keys_count':
      '{count, plural, one{Your {count} key are encrypted} other{Your {count} keys are encrypted}}',
  'sec_encryption': 'Encryption',
  'sec_enter_passphrase': 'Enter passphrase',
  'sec_enter_recovery_key_desc':
      'Make sure nobody can see this screen. If you have a security key or security phrase, this will work too.',
  'sec_enter_recovery_key_title': 'Enter your recovery key',
  'sec_export': 'Export',
  'sec_export_room_keys': 'Export room keys',
  'sec_export_room_keys_subtitle': 'Save them to an encrypted file',
  'sec_exported_keys_count':
      '{count, plural, one{Exported {count} key} other{Exported {count} keys}}',
  'sec_exporting': 'Exporting…',
  'sec_finish_turning_off_key_storage': 'Finish turning off key storage',
  'sec_go_back': 'Go back',
  'sec_identity_reset': '{name}’s {userId} digital identity was reset. ',
  'sec_identity_verified_reset':
      '{name}’s {userId} verified digital identity was reset. ',
  'sec_import': 'Import',
  'sec_import_room_keys': 'Import room keys',
  'sec_import_room_keys_subtitle': 'Restore keys from an exported file',
  'sec_imported_keys_count':
      '{total, plural, one{Imported {imported} of {total} key} other{Imported {imported} of {total} keys}}',
  'sec_importing': 'Importing…',
  'sec_incorrect_recovery_key':
      'Incorrect recovery key, or the identity couldn’t be confirmed. Please try again.',
  'sec_ive_approved_it': 'I’ve approved it',
  'sec_key_error_bad_passphrase':
      'Couldn’t decrypt this file. Check the passphrase and try again. If it’s right, the file may have been changed.',
  'sec_key_error_damaged': 'This key file is incomplete or damaged.',
  'sec_key_error_export_generic':
      'Couldn’t export your keys. Nothing was saved.',
  'sec_key_error_import_generic': 'Couldn’t import keys from this file.',
  'sec_key_error_interrupted':
      'The import stopped before it finished. {kept} Try again to import the rest.',
  'sec_key_error_invalid_content':
      'The file was decrypted, but it doesn’t contain room keys.',
  'sec_key_error_no_keys':
      'There are no room keys on this device to export yet.',
  'sec_key_error_not_key_file':
      'This isn’t a room key file. Choose a file exported from Parallax, Element or another Matrix app.',
  'sec_key_error_session_changed_export':
      'You signed out or switched accounts, so nothing was exported.',
  'sec_key_error_session_changed_import':
      'You signed out or switched accounts, so the import stopped. {kept}',
  'sec_key_error_too_large': 'This file is too large to be a key file.',
  'sec_key_error_unavailable':
      'Encryption is busy or unavailable. Finish any verification or key storage change, then try again.',
  'sec_key_error_unreadable': 'Couldn’t read this key file.',
  'sec_key_error_unsupported':
      'This key file uses a format Parallax doesn’t support.',
  'sec_key_export_intro':
      'This process allows you to export the keys for messages you have received in encrypted rooms to a local file. You will then be able to import the file into another Matrix client in the future, so that client will also be able to decrypt these messages.',
  'sec_key_export_not_saved':
      'The file wasn’t saved. Choose where to save it to finish.',
  'sec_key_export_save_failed': 'Couldn’t save the file. Try another place.',
  'sec_key_export_save_prompt': 'Save the file to finish exporting.',
  'sec_key_export_saved_body':
      'Saved as {fileName}. Keep the file and its passphrase somewhere safe, and delete the file once you’ve imported it.',
  'sec_key_export_warning':
      'The exported file will allow anyone who can read it to decrypt any encrypted messages that you can see, so be careful to keep it secure. Enter a unique passphrase below; it is only used to encrypt this file, and the same passphrase is needed to import it.',
  'sec_key_import_intro':
      'This process allows you to import encryption keys that you had previously exported from another Matrix client. You will then be able to decrypt any messages that the other client could decrypt.',
  'sec_key_import_passphrase_hint':
      'The export file is protected with a passphrase. Enter the passphrase here to decrypt the file.',
  'sec_key_import_skipped':
      'Keys you already had, or that couldn’t be used, were skipped.',
  'sec_key_import_unlocked_note':
      'Messages these keys unlock are decrypted as they load. Imported keys are treated like keys shared by another device, not as verified.',
  'sec_key_storage': 'Key storage',
  'sec_key_storage_and_recovery': 'Key storage and recovery',
  'sec_key_storage_deleted': 'Key storage deleted.',
  'sec_key_storage_incomplete_desc':
      'Key storage is only partly set up, for example after an interrupted change.',
  'sec_key_storage_off_desc':
      'Key storage is off. New devices won’t be able to read your encrypted history.',
  'sec_key_storage_on': 'Key storage is on.',
  'sec_key_storage_on_desc':
      'Message keys are backed up with end-to-end encryption, so new devices can read your chat history.',
  'sec_keys_kept':
      '{count, plural, =0{No keys were imported.} one{{count} key imported so far are kept.} other{{count} keys imported so far are kept.}}',
  'sec_later': 'Later',
  'sec_learn_more': 'Learn more',
  'sec_new_recovery_key_active': 'Your new recovery key is now active',
  'sec_new_recovery_phrase_warning':
      'Your new recovery phrase. Do not share this with anyone!',
  'sec_no_file_chosen': 'No file chosen',
  'sec_no_other_device_or_key':
      'You don’t have access to any other verified devices or a recovery key, so you’ll need to reset your digital identity to use secure messaging on this device.',
  'sec_old_recovery_key_partial':
      'The new key is active, but some secrets are still also readable with your old key. Change the key again later to finish retiring it.',
  'sec_old_recovery_key_retired': 'Your old recovery key no longer works.',
  'sec_open_browser': 'Open browser',
  'sec_other_identities_changed':
      '{count, plural, one{{count} other person’s identity also changed.} other{{count} other people’s identities also changed.}}',
  'sec_passphrase_fair': 'Fair: a longer passphrase is stronger',
  'sec_passphrase_strong': 'Strong passphrase',
  'sec_passphrase_weak': 'Too weak: use a longer passphrase with more variety',
  'sec_passphrases_must_match': 'Passphrases must match',
  'sec_progress_collecting': 'Collecting keys…',
  'sec_progress_collecting_count': 'Collecting keys… {done} of {total}',
  'sec_progress_decrypting': 'Checking the passphrase and decrypting…',
  'sec_progress_encrypting': 'Encrypting the file…',
  'sec_progress_importing': 'Importing keys…',
  'sec_progress_importing_count': 'Importing keys… {done} of {total}',
  'sec_progress_starting': 'Starting…',
  'sec_recovery': 'Recovery',
  'sec_recovery_cannot_be_changed':
      'Recovery can’t be changed until your identity is complete on this account.',
  'sec_recovery_key_confirmed_syncing':
      'Recovery key confirmed. Waiting for this device’s new signature to sync…',
  'sec_recovery_key_instead_of_phrase':
      'Recovery key (works instead of the phrase you saved):',
  'sec_recovery_key_or_passphrase_label': 'Recovery key or passphrase',
  'sec_recovery_not_setup_desc':
      'Set up recovery to keep your digital identity and chat history if you lose all your devices.',
  'sec_recovery_setup_desc':
      'Your recovery key restores your digital identity and key storage if you lose access to all your devices.',
  'sec_reenter_phrase_label': 'Re-enter the phrase to confirm',
  'sec_reset_bullet_devices':
      'Any devices you’re signed in to will need to be reconfirmed',
  'sec_reset_bullet_history':
      'You will lose any message history that’s stored only on the server',
  'sec_reset_bullet_kept':
      'Your account details, contacts, preferences, and chat list will be kept',
  'sec_reset_bullet_others':
      'Other users will see that your digital identity has been reset',
  'sec_reset_confirm_dialog_body': 'This process is irreversible.',
  'sec_reset_confirm_dialog_title':
      'Are you sure you want to reset your digital identity?',
  'sec_reset_digital_identity': 'Reset digital identity',
  'sec_reset_digital_identity_subtitle':
      'Only if you’ve lost your recovery key and every verified device.',
  'sec_reset_done_body':
      'New cross-signing keys, secret storage and key storage are set up. Verify your other devices again; people you chat with will see that your identity was reset.',
  'sec_reset_done_title': 'Your digital identity was reset',
  'sec_reset_explain_note':
      'Only reset your digital identity if you don’t have access to another verified device and you don’t have your recovery key.',
  'sec_reset_explain_title':
      'Can’t confirm? You’ll need to reset your digital identity.',
  'sec_reset_failed':
      'The reset did not complete. Check your account password and connection, then try again. Keep the new phrase you saved: if the server accepted part of the reset, it will be needed.',
  'sec_reset_form_title': 'Reset your digital identity',
  'sec_reset_in_progress_note':
      'Creating new cross-signing keys, secret storage and key storage. Keep Parallax open.',
  'sec_reset_step_1':
      '1. Save a new recovery phrase. It replaces your old recovery key and is shown before anything changes.',
  'sec_reset_step_2':
      '2. Type {word} to confirm you understand this cannot be undone.',
  'sec_reset_step_3': '3. Enter your account password to continue.',
  'sec_resetting': 'Resetting…',
  'sec_room_keys': 'Room keys',
  'sec_room_keys_desc':
      'Keep a passphrase-protected copy of your message keys, or bring in keys exported from Element or another Matrix app.',
  'sec_save_file': 'Save file',
  'sec_saved_phrase_outside_parallax': 'I saved this phrase outside Parallax',
  'sec_saved_recovery_credentials': 'I saved my recovery credentials',
  'sec_screen_protection_step_blocked':
      'Screen protection is unavailable, so this step did not start.',
  'sec_screen_protection_unavailable': 'Screen protection is unavailable.',
  'sec_secure_messaging': 'Secure messaging',
  'sec_setup_desc_blocked':
      'Existing keys can’t be completed safely here. Keep any recovery phrase you have. If none of your devices or keys can be recovered, you can reset your digital identity.',
  'sec_setup_desc_create':
      'Your account doesn’t have a digital identity yet. Create one to verify your devices and back up your message keys. You’ll save a recovery phrase first.',
  'sec_setup_desc_repair':
      'Part of your identity already exists. Enter your recovery key or passphrase to finish setting it up without replacing it.',
  'sec_setup_desc_single_device':
      'Other devices are signed in to your account. A new identity can only be created when this is your only signed-in device. Sign out the others, then check again.',
  'sec_setup_encryption': 'Set up encryption',
  'sec_setup_recovery': 'Set up recovery',
  'sec_setup_secure_messaging': 'Set up secure messaging',
  'sec_status_unavailable': 'Security status unavailable',
  'sec_turn_on': 'Turn on',
  'sec_turn_on_key_storage_desc':
      'Enter your recovery key or passphrase. A new backup is created and protected by your existing recovery key.',
  'sec_turn_on_key_storage_failed':
      'Couldn’t turn on key storage. Check your recovery key; nothing was reset.',
  'sec_turn_on_key_storage_title': 'Turn on key storage',
  'sec_type_word_label': 'Type {word}',
  'sec_use_another_device': 'Use another device',
  'sec_use_recovery_key': 'Use recovery key',
  'sec_verify': 'Verify',
  'sec_verify_again': 'Verify again',
  'sec_verify_this_device': 'Verify this device',
  'sec_waiting_for_other_device':
      'Open the app on another verified device and accept the request. Make sure both devices stay open while you compare emojis.',
  'sec_withdraw_verification': 'Withdraw verification',
  'sec_yes_reset_now': 'Yes, reset now',
  'spaces_admin_add_rooms_title': 'Add rooms',
  'spaces_admin_add_rooms_failed':
      '{count, plural, one{Couldn’t add {count} room. Check your permissions and try again.} other{Couldn’t add {count} rooms. Check your permissions and try again.}}',
  'spaces_admin_search_rooms_hint': 'Search rooms',
  'spaces_admin_no_rooms_to_add': 'No rooms to add',
  'spaces_admin_no_rooms_found': 'No rooms found',
  'spaces_admin_no_rooms_to_add_message':
      'Rooms you’ve joined that aren’t in this space yet appear here. Direct chats and spaces can’t be added.',
  'spaces_admin_add_room_access_footer':
      'Adding a room will not affect the room access. To change the access go to Room info › Security & privacy.',
  'spaces_admin_member_count':
      '{count, plural, one{{count} member} other{{count} members}}',
  'spaces_admin_suggest_to_members': 'Suggest to space members',
  'spaces_admin_add_rooms_button':
      '{count, plural, one{Add {count} room} other{Add {count} rooms}}',
  'spaces_admin_avatar_pick_failed': 'Couldn’t use that image. Try another.',
  'spaces_admin_the_space_fallback': 'the space',
  'spaces_admin_access_space_members': 'Space members',
  'spaces_admin_access_space_members_desc': 'Anyone in {space} can join.',
  'spaces_admin_access_ask_to_join': 'Ask to join',
  'spaces_admin_access_ask_to_join_space_desc':
      'Anyone in {space} can join but everyone else must request access.',
  'spaces_admin_access_private': 'Private',
  'spaces_admin_access_private_room_desc':
      'Only people invited can join. Messages are end-to-end encrypted.',
  'spaces_admin_access_public': 'Public',
  'spaces_admin_access_public_desc':
      'Anyone can join, including people outside your organisation.',
  'spaces_admin_access_private_space_desc': 'Only people invited can join.',
  'spaces_admin_access_ask_to_join_space_root_desc':
      'Anyone can ask to join but an administrator or a moderator must accept the request.',
  'spaces_admin_your_server_fallback': 'your server',
  'spaces_admin_new_room_title': 'New room',
  'spaces_admin_new_space_title': 'New space',
  'spaces_admin_spaces_unavailable': 'Spaces are unavailable for this account.',
  'spaces_admin_choose_room_avatar': 'Choose room avatar',
  'spaces_admin_choose_space_avatar': 'Choose space avatar',
  'spaces_admin_room_name_label': 'Room name',
  'spaces_admin_space_name_label': 'Space name',
  'spaces_admin_add_name_hint': 'Add name…',
  'spaces_admin_topic_label': 'Topic (optional)',
  'spaces_admin_add_description_hint': 'Add description…',
  'spaces_admin_who_has_access': 'Who has access',
  'spaces_admin_address_section': 'Address',
  'spaces_admin_address_footer':
      'You’ll need an address in order to make it visible in the public directory.',
  'spaces_admin_room_address_label': 'Room address',
  'spaces_admin_space_address_label': 'Space address',
  'spaces_admin_invalid_address': 'Not a valid address',
  'spaces_admin_room_not_created': 'Room not created',
  'spaces_admin_space_not_created': 'Space not created',
  'spaces_admin_creation_not_confirmed': 'Creation not confirmed',
  'spaces_admin_creation_not_confirmed_message':
      'The request may already have reached your server. Check your rooms before trying again.',
  'spaces_admin_room_created': 'Room created',
  'spaces_admin_space_created': 'Space created',
  'spaces_admin_sync_not_ready':
      'Sync is not ready yet. Check again in a moment.',
  'spaces_admin_room_link_failed': 'It couldn’t be added to the space yet.',
  'spaces_admin_creation_in_progress': 'A room is still being created',
  'spaces_admin_creation_in_progress_message':
      'Wait for the previous request to finish.',
  'spaces_admin_creating': 'Creating…',
  'spaces_admin_create_room': 'Create room',
  'spaces_admin_create_space': 'Create space',
  'spaces_admin_leave_load_error':
      'Couldn’t load this space’s rooms. Check your connection.',
  'spaces_admin_leave_anyway_title': 'Leave anyway?',
  'spaces_admin_leave_anyway_message':
      'You’re the only administrator of {spaceName}. If you leave, nobody will be able to change its settings or manage its rooms.',
  'spaces_admin_leave_anyway': 'Leave anyway',
  'spaces_admin_leave_room_failed': 'Couldn’t leave {name}. Try again.',
  'spaces_admin_leave_space_failed': 'Couldn’t leave the space. Try again.',
  'spaces_admin_leave_space_title': 'Leave space',
  'spaces_admin_leave_prepare_failed': 'Couldn’t prepare to leave',
  'spaces_admin_leave_only_admin_heading':
      'You are the only administrator for {spaceName}',
  'spaces_admin_leave_space_heading': 'Leave {spaceName}?',
  'spaces_admin_leave_assign_admin_warning':
      'You need to assign another administrator for this space before you can leave.',
  'spaces_admin_leave_assign_admin_subtitle':
      'Otherwise nobody will be able to manage it.',
  'spaces_admin_choose_admins': 'Choose admins',
  'spaces_admin_leave_select_rooms_footer':
      'Select the rooms you’d like to leave which you’re not the only administrator for.',
  'spaces_admin_rooms_selected_count':
      '{count, plural, one{{count} room selected} other{{count} rooms selected}}',
  'spaces_admin_deselect_all': 'Deselect all',
  'spaces_admin_select_all': 'Select all',
  'spaces_admin_space_label': 'Space',
  'spaces_admin_rooms_stay_in_title': 'Rooms you’ll stay in',
  'spaces_admin_rooms_stay_in_footer':
      'You will not be removed from these rooms because you’re the only administrator.',
  'spaces_admin_room_admin_suffix': '{name} (Admin)',
  'spaces_admin_leave_rooms_and_space':
      '{count, plural, one{Leave {count} room and space} other{Leave {count} rooms and space}}',
  'spaces_admin_manage_spaces_title': 'Manage spaces',
  'spaces_admin_authorised_spaces_intro':
      'Spaces where members can join the room without an invitation.',
  'spaces_admin_your_spaces': 'Your spaces',
  'spaces_admin_other_spaces_not_member': 'Other spaces you’re not a member of',
  'spaces_admin_unknown_space': '(Unknown space)',
  'spaces_admin_no_spaces_to_choose': 'No spaces to choose from',
  'spaces_admin_no_spaces_to_choose_message':
      'Add this room to a space you’ve joined, then try again.',
  'spaces_admin_load_space_error':
      'Couldn’t load this space. Check your connection.',
  'spaces_admin_update_suggestion_failed':
      'Couldn’t update the suggestion. Try again.',
  'spaces_admin_move_room_failed': 'Couldn’t move the room. Try again.',
  'spaces_admin_remove_room_confirm_title':
      'Remove {roomName} from {spaceName}?',
  'spaces_admin_remove_room_confirm_message':
      'Removing a room will not affect the room access. To change the access go to Room info › Security & privacy.',
  'spaces_admin_remove_room_failed': 'Couldn’t remove the room. Try again.',
  'spaces_admin_space_settings': 'Space settings',
  'spaces_admin_space_unavailable': 'Space unavailable',
  'spaces_admin_add_existing_rooms': 'Add existing rooms',
  'spaces_admin_create_new_room': 'Create a new room',
  'spaces_admin_add_first_room': 'Add your first room',
  'spaces_admin_no_rooms_in_space': 'No rooms in this space yet',
  'spaces_admin_manage_rooms_admin_footer':
      'Suggested rooms are highlighted to space members. Use the menu to reorder or remove rooms.',
  'spaces_admin_manage_rooms_readonly_footer':
      'Only space admins can add, remove or reorder rooms.',
  'spaces_admin_room_count':
      '{count, plural, one{{count} room} other{{count} rooms}}',
  'spaces_admin_suggested_badge': 'Suggested',
  'spaces_admin_not_joined_badge': 'Not joined',
  'spaces_admin_options_for_room': 'Options for {name}',
  'spaces_admin_remove_suggestion': 'Remove suggestion',
  'spaces_admin_mark_as_suggested': 'Mark as suggested',
  'spaces_admin_move_up': 'Move up',
  'spaces_admin_move_down': 'Move down',
  'spaces_admin_remove_from_space': 'Remove from space',
  'spaces_admin_error_name_length':
      'The name must be between 1 and 255 characters. Try again.',
  'spaces_admin_error_address_required':
      'Public and ask-to-join access need a valid address. Check it and try again.',
  'spaces_admin_error_offline': 'Sign in and connect, then try again.',
  'spaces_admin_error_encryption_unavailable':
      'Encryption is unavailable. Set up encryption before creating a private room, then try again.',
  'spaces_admin_error_avatar_too_large':
      'That image is too large for an avatar. Choose a smaller one.',
  'spaces_admin_error_avatar_upload':
      'Couldn’t upload the avatar. Try again or remove it.',
  'spaces_admin_error_session_changed': 'Your session changed. Try again.',
  'spaces_admin_error_choose_access':
      'Choose who can join the Space, then try again.',
  'spaces_admin_error_join_space_first':
      'Join the Space before creating rooms in it.',
  'spaces_admin_error_no_add_permission':
      'You don’t have permission to add rooms to this Space.',
  'spaces_admin_error_access_not_supported':
      'Your server doesn’t support this kind of access. Choose another.',
  'spaces_admin_explore_rooms': 'Explore rooms',
  'spaces_admin_manage_rooms': 'Manage rooms',
  'spaces_admin_manage_rooms_subtitle':
      'Add, remove, suggest and reorder this space’s rooms',
  'spaces_admin_add_to_space': 'Add to space',
  'spaces_admin_add_room_access_note':
      'Adding a room will not affect the room access.',
  'spaces_admin_added_to_space': 'Added to {spaceName}.',
  'spaces_admin_add_to_space_failed':
      'Couldn’t add the room to {spaceName}. Try again.',
  'qr_login_link_recovery_description':
      'Parallax shares your encryption keys with the new device so it is verified straight away. Make sure nobody can see this screen.',
  'qr_login_enter_2_digit_code': 'Enter 2-digit code',
  'qr_login_link_new_device': 'Link new device',
  'qr_login_link_new_device_subtitle':
      'Sign in on another phone with a QR code',
  'qr_login_new_device_linked': 'New device linked.',
  'qr_login_link_intro_subtitle':
      'Sign in on another phone by scanning a QR code shown here. The new device is verified and can read your message history.',
  'qr_login_link_step_1': 'Open Parallax or Element X on the other device',
  'qr_login_link_step_2': 'Select “Sign in with QR code”',
  'qr_login_link_step_3': 'Scan the QR code shown here with the other device',
  'qr_login_show_qr_code': 'Show QR code',
  'qr_login_loading_qr_code': 'Loading QR code…',
  'qr_login_qr_semantics_label': 'Sign-in QR code',
  'qr_login_enter_number_title': 'Enter the number shown on your other device',
  'qr_login_enter_number_subtitle':
      'This will verify that the connection to your other device is secure.',
  'qr_login_finish_in_browser_title': 'Finish in your browser',
  'qr_login_finish_in_browser_subtitle':
      'Confirm the new sign-in with your account provider. If it shows a code, check that it matches the one on your other device.',
  'qr_login_open_browser_again': 'Open browser again',
  'qr_login_sharing_encryption_keys': 'Sharing your encryption keys',
  'qr_login_secrets_error_title': 'Couldn’t read your encryption keys',
  'qr_login_secrets_error_subtitle':
      'Check your recovery key and try again. Linking a device needs recovery to be set up in Settings → Security.',
  'qr_login_error_cancelled_title': 'Sign in request cancelled',
  'qr_login_error_cancelled_subtitle':
      'The sign in was cancelled on the other device.',
  'qr_login_error_declined_title': 'Sign in declined',
  'qr_login_error_declined_subtitle':
      'The sign in was declined on the other device.',
  'qr_login_error_expired_title': 'The sign in was not completed in time',
  'qr_login_error_expired_subtitle': 'Sign in expired. Please try again.',
  'qr_login_error_unsupported_title': 'QR code not supported',
  'qr_login_error_provider_unsupported_subtitle':
      'Your account provider doesn’t support signing into a new device with a QR code.',
  'qr_login_error_linking_unsupported_subtitle':
      'Your other device does not support signing in to Parallax with a QR code.',
  'qr_login_error_insecure_title': 'Connection not secure',
  'qr_login_error_insecure_subtitle':
      'A secure connection could not be made to the new device. Your existing devices are still safe and you don’t need to worry about them.',
  'qr_login_error_check_code_title': 'The numbers don’t match',
  'qr_login_error_check_code_subtitle':
      'Please try again and make sure that you’ve entered the 2-digit code correctly. If the numbers still don’t match then contact your account provider.',
  'qr_login_error_something_went_wrong': 'Something went wrong',
  'qr_login_error_connection_lost_subtitle':
      'This may be due to network or server issues. Please check your internet connection.',
  'qr_login_error_unexpected_subtitle':
      'An unexpected error occurred. Please try again.',
  'qr_login_error_other_not_signed_in_title': 'Other device not signed in',
  'qr_login_error_other_not_signed_in_subtitle':
      'Sign in to your other device and then try again, or use another device that’s already signed in.',
  'qr_login_windows_scanner_unavailable':
      'Camera QR scanning isn’t available on Windows yet. Sign in with your password or recovery key instead, or scan this code from your phone.',
  'qr_login_intro_title':
      'Open Element or Parallax on another device to get the QR code',
  'qr_login_intro_subtitle':
      'Only available if your account provider supports it.',
  'qr_login_intro_step_1':
      'Open Element on a desktop device, or Parallax on another phone',
  'qr_login_intro_step_2': 'Click on your avatar (in Parallax, open Settings)',
  'qr_login_intro_step_3': 'Select “Link new device”',
  'qr_login_intro_step_4': 'Scan the QR code with this device',
  'qr_login_ready_to_scan': 'Ready to scan',
  'qr_login_camera_permission_title': 'Allow camera access to scan the QR code',
  'qr_login_camera_permission_subtitle':
      'You need to give permission for Parallax to use your device’s camera in order to continue.',
  'qr_login_check_code_title': 'Enter the number below on your other device',
  'qr_login_check_code_subtitle':
      'You’ll be asked to enter the two digits shown on this device.',
  'qr_login_verification_code_title': 'Your verification code',
  'qr_login_verification_code_subtitle':
      'Your account provider may ask for the following code to verify the sign in.',
  'qr_login_scan_title': 'Scan the QR code',
  'qr_login_establishing_connection': 'Establishing a secure connection',
  'qr_login_wrong_qr_code_title': 'Wrong QR code',
  'qr_login_wrong_qr_code_subtitle':
      'Use the QR code shown on the other device.',
  'qr_login_what_now': 'What now?',
  'qr_login_insecure_step_1':
      'Try signing in again with a QR code in case this was a network problem',
  'qr_login_insecure_step_2':
      'If you encounter the same problem, try a different wifi network or use your mobile data instead of wifi',
  'qr_login_insecure_step_3': 'If that doesn’t work, sign in manually',
  'qr_login_waiting_other_device': 'Waiting for your other device',
  'backend_error_init_storage':
      'Could not initialise local Matrix storage or encryption.',
  'backend_error_outbox_open_failed':
      'The encrypted outbox could not be opened. No saved messages were replaced.',
  'backend_error_reauthenticate':
      'Sign in again to reconnect the existing Matrix session.',
  'backend_failure_account_reconnecting': 'the account was reconnecting',
  'backend_failure_cannot_edit': 'that message can no longer be edited',
  'backend_failure_devices_unapproved': 'new devices weren’t approved',
  'backend_failure_encryption_recipients':
      'couldn’t confirm who can read it (encryption)',
  'backend_failure_no_connection': 'no connection to the server',
  'backend_failure_not_acknowledged': 'the server didn’t confirm it',
  'backend_failure_not_in_room': 'you’re no longer in this room',
  'backend_failure_rate_limited': 'the server asked to slow down',
  'backend_failure_reconnecting': 'still reconnecting to your account',
  'backend_failure_reply_unavailable':
      'the message you replied to isn’t available',
  'backend_failure_server_refused': 'the server refused it',
  'backend_failure_sign_in_again': 'you need to sign in again',
  'backend_failure_still_sending': 'another message was still sending',
  'backend_failure_timeout': 'the server took too long',
  'backend_failure_too_large': 'too large for the server',
  'backend_failure_undo_save_failed': 'undo couldn’t be saved',
  'backend_failure_unknown': 'unknown error',
  'backend_preview_chat_theme_changed': 'Chat theme changed',
  'backend_preview_deleted_message': 'Deleted a Message',
  'backend_preview_encrypted_message': 'Encrypted message',
  'backend_preview_file': 'File',
  'backend_preview_photo': 'Photo',
  'backend_preview_sender_you': 'You',
  'backend_preview_sent_file': '{sender} sent a file',
  'backend_preview_sent_photo': '{sender} sent a photo',
  'backend_preview_sent_video': '{sender} sent a video',
  'backend_preview_video': 'Video',
  'backend_push_action_mark_as_read': 'Mark as read',
  'backend_push_active_firebase':
      'Device registered. Live push delivery has not been verified.',
  'backend_push_active_in_app_android_foreground':
      'Notifications are on, but Android did not allow the background connection, so they arrive only while Parallax is running.',
  'backend_push_active_in_app_apple_foreground':
      'Notifications are on. They arrive while Parallax is running; iPhone, iPad and Mac do not allow the persistent background connection Android uses.',
  'backend_push_active_in_app_background':
      'Notifications are on. Parallax stays connected to your homeserver in the background.',
  'backend_push_active_unified_push':
      'Notifications are on through UnifiedPush via {host}.',
  'backend_push_channel_description': 'Generic Parallax message alerts',
  'backend_push_cleanup_failed':
      'Push is locally disabled, but cleanup failed. Retry before signing out; remove this device pusher in your homeserver settings if necessary.',
  'backend_push_error_firebase_start':
      'Push could not start. Check your Firebase Android app, gateway/project pairing, permission and homeserver connectivity. No delivery is confirmed.',
  'backend_push_error_in_app_start':
      'Notifications could not start. Allow notifications for Parallax in {settings}, then try again.',
  'backend_push_error_no_gateway':
      'No usable Matrix push gateway was found for this endpoint.',
  'backend_push_error_setup_unconfirmed': '{message} No delivery is confirmed.',
  'backend_push_error_stopped':
      'Push stopped after a registration or notification failure. Retry cleanup, check your configuration and enable again.',
  'backend_push_error_unified_push_start':
      'UnifiedPush could not start. Check your distributor app (for example ntfy), its Matrix gateway, notification permission and homeserver connectivity. No delivery is confirmed.',
  'backend_push_issue_app_id':
      'Set a reverse-DNS Matrix pusher app ID matching your gateway (maximum 64 characters).',
  'backend_push_issue_choose_distributor':
      'Choose an installed UnifiedPush distributor.',
  'backend_push_issue_firebase_app_id':
      'Firebase Android app ID must belong to the supplied messaging sender ID. Use the same Firebase project as your gateway.',
  'backend_push_issue_firebase_options':
      'Supply your own FirebaseOptions: API key, Android app ID, messaging sender ID and project ID.',
  'backend_push_issue_gateway_path':
      'Gateway URL must end in /_matrix/push/v1/notify.',
  'backend_push_issue_gateway_url':
      'Set your own HTTPS Matrix push gateway URL (no credentials, query or fragment).',
  'backend_push_notification_body': 'Open Parallax to read your messages.',
  'backend_push_notification_title': 'New message',
  'backend_push_provider_built_in': 'Built in',
  'backend_push_status_blocked_android':
      'Notifications are blocked. Allow them in Android app settings, then enable push again.',
  'backend_push_status_blocked_in_app':
      'Notifications are blocked. Allow them for Parallax in {settings}, then turn them on again.',
  'backend_push_status_configured_off':
      'Configured but off. Review consent to enable push.',
  'backend_push_status_disabled':
      'Push is off. No new registration or navigation is allowed.',
  'backend_push_status_off':
      'Push is off. Use only your own gateway and Firebase project.',
  'backend_push_status_registering_device':
      'Requesting notification permission and registering your device…',
  'backend_push_status_registering_unified_push':
      'Requesting notification permission and registering with your UnifiedPush distributor…',
  'backend_push_status_signed_out':
      'Sign in to a Matrix account before enabling push.',
  'backend_push_status_turning_on': 'Turning on notifications…',
  'backend_push_status_updating': 'Updating your push registration…',
  'backend_room_address_in_use':
      'That room address is already taken. Choose another address.',
  'backend_room_creation_encryption_unavailable':
      'Encryption is unavailable. Set up encryption or explicitly turn off Encrypted room, then try again.',
  'backend_room_creation_invalid_name':
      'Room name must be between 1 and 255 characters. Try again.',
  'backend_room_creation_rejected':
      'The server rejected this room request. Check your settings or permissions, then try again.',
  'backend_room_creation_sign_in_first':
      'Sign in and connect before creating a room, then try again.',
  'backend_room_details_unavailable': 'Room details unavailable',
  'backend_system_settings_android': 'Android settings',
  'backend_system_settings_browser': 'your browser settings',
  'backend_system_settings_ios': 'the Settings app',
  'backend_system_settings_macos': 'System Settings',
  'backend_system_settings_windows': 'Windows Settings',
  'backend_unable_to_decrypt': '🔒 Unable to decrypt this message',
  'backend_verification_step_failed':
      'Could not complete this step. Try again or cancel.',
  'room_media_could_not_load_room_details':
      'Couldn’t load room details. Check your connection and retry.',
  'room_media_invitations_sent':
      '{count, plural, one{Invitation sent.} other{{count} invitations sent.}}',
  'room_media_could_not_open_sharing': 'Couldn’t open sharing.',
  'room_media_could_not_update_favourites':
      'Couldn’t update favourites. Try again.',
  'room_media_failed_unmuting_room':
      'Failed unmuting this room, please try again.',
  'room_media_failed_muting_room': 'Failed muting this room, please try again.',
  'room_media_space_settings': 'Space settings',
  'room_media_room_info': 'Room info',
  'room_media_back_to_room': 'Back to room',
  'room_media_edit_details': 'Edit details',
  'room_media_refresh_room_details': 'Refresh room details',
  'room_media_room_details_unavailable': 'Room details unavailable',
  'room_media_people_count':
      '{count, plural, one{{count} person} other{{count} people}}',
  'room_media_badge_space': 'Space',
  'room_media_encrypted': 'Encrypted',
  'room_media_not_encrypted': 'Not encrypted',
  'room_media_public_space': 'Public space',
  'room_media_public_room': 'Public room',
  'room_media_unfavourite': 'Unfavourite',
  'room_media_favourite': 'Favourite',
  'room_media_unmute': 'Unmute',
  'room_media_mute': 'Mute',
  'room_media_call': 'Call',
  'room_media_invite': 'Invite',
  'room_media_topic': 'Topic',
  'room_media_add_topic': 'Add topic',
  'room_media_people': 'People',
  'room_media_requests_to_join': 'Requests to join',
  'room_media_roles_permissions': 'Roles & permissions',
  'room_media_notifications_default': 'Default · {mode}',
  'room_media_notifications_custom': 'Custom · {mode}',
  'room_media_security_privacy': 'Security & privacy',
  'room_media_message_encryption_enabled': 'Message encryption enabled',
  'room_media_message_encryption_subtitle':
      'Messages are secured with locks. Only you and the recipients have the unique keys to unlock them.',
  'room_media_report_room': 'Report room',
  'room_media_leave_space': 'Leave space',
  'room_media_leave_conversation': 'Leave conversation',
  'room_media_leave_room': 'Leave room',
  'room_media_account_changed': 'Account changed',
  'room_media_joining_room': 'Joining room…',
  'room_media_join_not_confirmed': 'Join not confirmed',
  'room_media_join_account_changed_body':
      'Close this window and reopen the room for your current account.',
  'room_media_join_waiting_body':
      'Waiting up to 30 seconds for delivery and room sync. You can stop waiting.',
  'room_media_join_unconfirmed_body':
      'The request may already have reached your server. Check again to recover the existing join. A server rejection may require an invitation.',
  'room_media_stop_waiting': 'Stop waiting',
  'room_media_chat_picture_subtitle': 'Chat picture · only shown on this phone',
  'room_media_change_picture': 'Change picture',
  'room_media_choose_picture': 'Choose picture',
  'room_media_remove_picture': 'Remove picture',
  'room_media_app_logo_ellipsis': 'App logo…',
  'room_media_app_logo_menu_subtitle':
      'Which app’s logo shows when the chat has no picture',
  'room_media_invalid_picture_file':
      'That file isn’t a picture the app can read.',
  'room_media_could_not_update_picture': 'Couldn’t update this chat’s picture.',
  'room_media_logo_automatic': 'Automatic',
  'room_media_logo_none': 'No logo — show the letter',
  'room_media_app_logo': 'App logo',
  'room_media_app_logo_picker_subtitle':
      'Used when this chat has no picture, while App logos is on in Settings → Appearance.',
  'room_media_logo_nothing_detected': 'Nothing detected for this chat',
  'room_media_logo_detected': 'Detected: {network}',
  'room_media_sync_issue_network':
      'Can’t reach your homeserver. Check your connection and retry.',
  'room_media_sync_issue_homeserver':
      'Your homeserver rejected the room sync. Try again.',
  'room_media_sync_issue_processing':
      'Room updates could not be processed. Try again.',
  'room_media_sync_large_accounts':
      'Large accounts may take a little longer to load.',
  'room_media_sync_failed': 'Couldn’t sync your rooms',
  'room_media_syncing_rooms': 'Syncing your rooms…',
  'room_media_retry_sync': 'Retry sync',
  'room_media_pause': 'Pause',
  'room_media_play': 'Play',
  'room_media_session_ended': 'This media session has ended.',
  'room_media_could_not_open': 'Could not open media.',
  'room_media_open_failed_detail':
      'The file may be unavailable, too large, or unsupported on this device.',
  'room_media_attachment_fallback': 'Attachment',
  'room_media_image_semantic_label': 'Image: {name}. Pinch to zoom.',
  'room_media_close_media': 'Close media',
  'room_media_reaction_to_photo_suffix': ' to photo {number}',
  'room_media_could_not_load_receipts': 'Couldn’t load read receipts.',
  'room_media_read_receipts': 'Read receipts',
  'room_media_read_receipts_description':
      'Latest shared receipt pointers for this message. Missing receipts do not mean a message is unread.',
  'room_media_receipts_account_changed':
      'Account changed. Reopen read receipts.',
  'room_media_receipts_unavailable':
      'Read receipts are unavailable for this account.',
  'room_media_no_read_receipts': 'No shared read receipts for this message.',
  'room_media_file_too_large': 'Choose a file smaller than 100 MB.',
  'room_media_send_file_title': 'Send file?',
  'room_media_send_file_action': 'Send file',
  'room_media_file_upload_failed': 'File upload failed. It may have sent.',
  'room_media_file_saved': 'File saved.',
  'room_media_could_not_save_attachment': 'Couldn’t save this attachment.',
  'room_media_max_photos': 'Select no more than 10 photos.',
  'room_media_photo_count':
      '{count, plural, one{{count} photo} other{{count} photos}}',
  'room_media_photos_order_hint':
      'Photos are sent in order. Tap the edit icon to crop, rotate or mark up a photo. A failed upload may leave earlier photos in the room.',
  'room_media_edit_photo_number': 'Edit photo {number}',
  'room_media_send_photos': 'Send photos',
  'room_media_photo_upload_failed':
      'Photo upload failed. Some photos may have sent.',
  'room_media_attachments_max_size': 'Attachments must be 100 MB or smaller.',
  'room_media_attachment_empty': 'The selected attachment is empty.',
  'room_media_no_recording_produced': 'The microphone produced no recording.',
  'room_media_voice_preview_size':
      'Voice previews must be between 1 byte and 100 MB.',
  'room_media_tap_to_open_image': 'Tap to open image',
  'room_media_image_unavailable': 'Image unavailable',
  'room_media_loading_image': 'Loading image…',
};
