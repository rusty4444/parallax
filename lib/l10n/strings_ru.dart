// Russian UI strings for Parallax.
const stringsRu = <String, String>{
  "account": "Аккаунт",
  "notifications": "Уведомления",
  "appearance": "Внешний вид",
  "chats": "Чаты",
  "media": "Медиа",
  "privacy": "Приватность",
  "security": "Безопасность",
  "advanced": "Дополнительно",
  "about": "О приложении и помощь",
  "signOut": "Выйти",
  "language": "Язык",
  "systemDefault": "Системный по умолчанию",
  "search": "Поиск",
  "newChat": "Новый чат",
  "settings": "Настройки",
  "rooms": "Комнаты",
  "common_cancel": "Отмена",
  "common_back": "Назад",
  "common_retry": "Повторить",
  "common_save": "Сохранить",
  "common_saving": "Сохранение…",
  "common_close": "Закрыть",
  "common_try_again": "Попробовать снова",
  "common_delete": "Удалить",
  "common_accept": "Принять",
  "common_decline": "Отклонить",
  "common_reject": "Отказать",
  "common_done": "Готово",
  "common_refresh": "Обновить",
  "common_share": "Поделиться",
  "common_clear": "Очистить",
  "common_copy": "Копировать",
  "common_remove": "Убрать",
  "common_add": "Добавить",
  "common_create": "Создать",
  "common_continue": "Продолжить",
  "common_ok": "ОК",
  "common_got_it": "Понятно",
  "common_open": "Открыть",
  "common_leave": "Покинуть",
  "common_join": "Присоединиться",
  "common_send": "Отправить",
  "common_reply": "Ответить",
  "common_forward": "Переслать",
  "common_reset": "Сбросить",
  "common_apply": "Применить",
  "common_skip": "Пропустить",
  "common_no": "Нет",
  "common_off": "Выкл.",
  "common_loading": "Загрузка…",
  "common_load_more": "Загрузить ещё",
  "common_check_again": "Проверить снова",
  "common_password": "Пароль",
  "common_message": "Сообщение",
  "common_messages": "Сообщения",
  "common_message_removed": "Сообщение удалено",
  "common_emoji": "Эмодзи",
  "common_could_not_save_setting": "Не удалось сохранить эту настройку.",
  "common_something_went_wrong": "Что-то пошло не так.",
  "common_dismiss": "Скрыть",
  "core_push_unavailable":
      "Push-уведомления недоступны: не удалось очистить локальное хранилище уведомлений. Push остаётся выключенным. Повторите попытку, чтобы включить настройки уведомлений.",
  "core_startup_storage_error":
      "Не удалось инициализировать локальное хранилище Matrix или шифрование. Попробуйте снова. Если ошибка повторится, проверьте память устройства и разрешения.",
  "core_push_cleanup_failed":
      "Не удалось выполнить очистку push. Повторите попытку, прежде чем включать push или выходить из аккаунта. Возможно, потребуется удалить push-клиент этого устройства на домашнем сервере.",
  "core_push_room_unavailable":
      "Вы не состоите в комнате из этого уведомления, или она недоступна.",
  "core_push_room_open_failed":
      "Не удалось открыть комнату из уведомления. Попробуйте снова.",
  "core_push_room_resolve_failed":
      "Не удалось найти комнату из уведомления. Обновите и повторите попытку.",
  "core_retry_notifications": "Повторить настройку уведомлений",
  "core_could_not_start": "Не удалось запустить Parallax",
  "login_error_invalid_provider":
      "Введите Matrix ID, имя сервера или HTTPS URL.",
  "login_error_discover_failed":
      "Не удалось получить способы входа. Проверьте провайдера и подключение.",
  "login_error_browser_failed":
      "Вход через браузер не завершён. Можно попробовать снова.",
  "login_error_provider_mismatch":
      "Этот Matrix ID относится к {domain}. Чтобы войти там, выберите «Другой» и укажите этого провайдера.",
  "login_error_sign_in_failed":
      "Не удалось войти. Проверьте сервер, данные для входа и подключение.",
  "login_eyebrow": "Общение в Matrix во всей глубине",
  "login_headline_wide": "Разговор\nпод любым углом.",
  "login_headline": "Разговор\nпод любым\nуглом.",
  "login_tagline":
      "Parallax держит ваши разговоры рядом — с шифрованием, быстро и по-доброму.",
  "login_panel_heading": "ВОЙТИ В MATRIX",
  "login_account_provider": "Провайдер аккаунта",
  "login_matrix_org_description":
      "Matrix.org — крупный бесплатный сервер в открытой сети Matrix для безопасного децентрализованного общения. Им управляет Matrix.org Foundation.",
  "login_provider_other": "Другой",
  "login_provider_other_description":
      "Используйте другого провайдера, например собственный сервер или рабочий аккаунт.",
  "login_about_to_sign_in": "Вы собираетесь войти на {host}",
  "login_homeserver_label": "Домашний сервер",
  "login_homeserver_or_id_label": "URL домашнего сервера или Matrix ID",
  "login_homeserver_url_label": "URL домашнего сервера",
  "login_homeserver_helper":
      "Если аккаунт вам предоставила компания или сообщество, введите их адрес (например, companyname.com).",
  "login_validate_provider": "Введите Matrix ID или домашний сервер с HTTPS",
  "login_validate_https_url": "Введите HTTPS URL домашнего сервера",
  "login_find_options": "Найти способы входа",
  "login_continue_sso": "Продолжить через SSO",
  "login_continue_oidc": "Продолжить через OpenID Connect",
  "login_no_supported_methods":
      "Сервер не предлагает поддерживаемых способов входа.",
  "login_username_label": "Matrix ID или имя пользователя",
  "login_validate_username": "Введите имя пользователя",
  "login_hide_password": "Скрыть пароль",
  "login_show_password": "Показать пароль",
  "login_validate_password": "Введите пароль",
  "login_connecting": "Подключение…",
  "login_submit": "Войти в Matrix",
  "login_qr_code": "Войти по QR-коду",
  "login_footer_features":
      "Выберите один из способов входа, которые предлагает провайдер. После входа через браузер вы вернётесь в приложение.",
  "login_footer_basic": "У вас уже должен быть аккаунт на домашнем сервере.",
  "settings_connected_to_matrix": "ПОДКЛЮЧЕНО К MATRIX",
  "settings_matrix_account": "Аккаунт Matrix",
  "settings_security_restore_required":
      "На этом устройстве требуется восстановление",
  "settings_security_setup_account": "Настройте шифрование для этого аккаунта",
  "settings_security_finish_identity": "Завершите настройку личности",
  "settings_security_needs_attention": "Шифрование требует внимания",
  "settings_security_subtitle": "Ключи, восстановление, подтверждение",
  "settings_eyebrow": "Настройте под себя",
  "settings_account_subtitle": "Профиль, устройства, удаление",
  "settings_notifications_subtitle": "Чаты, упоминания и звонки",
  "settings_appearance_theme_summary": "Тема: {theme}",
  "settings_chats_subtitle": "Отмена отправки, реакции, эмодзи",
  "settings_media_subtitle": "Миниатюры и качество загрузки",
  "settings_privacy_subtitle": "Блокировка экрана, отчёты о прочтении",
  "settings_advanced_subtitle": "Звонки, ссылки и настройка сервера",
  "settings_about_subtitle": "Версия, лицензии, отзывы",
  "settings_version_footer": "Parallax {version} · Разговор под любым углом.",
  "settings_account_manage": "Управление аккаунтом",
  "settings_account_profile_password": "Профиль и пароль",
  "settings_account_profile_password_sub": "Отображаемое имя, аватар и пароль",
  "settings_account_eyebrow": "Кто вы",
  "settings_account_profile_group": "Профиль",
  "settings_account_devices_group": "Устройства",
  "settings_account_devices_sub": "Этот и другие сеансы",
  "settings_account_danger_zone": "Опасная зона",
  "settings_account_danger_footer":
      "Удаление аккаунта нельзя отменить. Чтобы сменить аккаунт, выйдите из текущего на главном экране настроек.",
  "settings_account_delete": "Удалить аккаунт",
  "settings_account_delete_sub":
      "Навсегда деактивировать аккаунт на этом домашнем сервере",
  "settings_chats_eyebrow": "Говорите по-своему",
  "settings_chats_touch_group": "Касания",
  "settings_media_eyebrow": "Фото, видео и файлы",
  "settings_media_in_chats_group": "В чатах",
  "settings_privacy_eyebrow": "Ваше личное дело",
  "settings_privacy_this_device_group": "Это устройство",
  "settings_privacy_screen_lock": "Блокировка экрана",
  "settings_privacy_pin_biometric": "Разблокировка по PIN и биометрии",
  "settings_privacy_pin": "PIN",
  "settings_privacy_activity_group": "Активность",
  "settings_privacy_invites_blocking_group": "Приглашения и блокировка",
  "settings_privacy_blocked_users": "Заблокированные пользователи",
  "settings_privacy_blocked_users_sub": "Люди, чьи сообщения вы не видите",
  "settings_advanced_eyebrow": "Как всё устроено",
  "settings_advanced_required_group": "Нужно для расширенных функций",
  "settings_advanced_required_footer":
      "Необязательные дополнения для собственного домашнего сервера. Для обычных чатов свой сервер не нужен.",
  "settings_advanced_server_setup": "Настройка сервера и мостов",
  "settings_advanced_server_setup_sub":
      "Миниатюры видео, совместимость и инструкции по настройке",
  "appearance_could_not_save_pref":
      "Не удалось сохранить эту настройку. Попробуйте снова.",
  "appearance_double_tap_reaction": "Реакция по двойному касанию",
  "appearance_more_emoji": "Другие эмодзи…",
  "appearance_single_emoji_required": "Выберите один стандартный эмодзи.",
  "appearance_font": "Шрифт",
  "appearance_text_size": "Размер текста",
  "appearance_percent_semantic": "{percent} процентов",
  "appearance_compact_layout": "Компактный вид",
  "appearance_compact_layout_sub": "Уменьшить отступы в переписке.",
  "appearance_sync_all_devices": "Одинаковые настройки на всех устройствах",
  "appearance_sync_all_devices_sub":
      "Используется ваш аккаунт Matrix. Тема, шрифт, цвета и фоны чатов, а также настройки чатов, медиа, конфиденциальности и уведомлений будут одинаковыми на всех ваших устройствах. Размер текста, блокировка приложения и способ доставки уведомлений остаются отдельными для каждого устройства. При включении будут взяты настройки с других ваших устройств.",
  "appearance_show_chat_themes": "Показывать темы чатов",
  "appearance_show_chat_themes_sub":
      "Цвета сообщений и фоны, которые другие пользователи Parallax задали для всех в чате. Ваш собственный выбор для чата всегда важнее.",
  "appearance_chat_row_style": "Стиль списка чатов",
  "appearance_chat_row_style_sub":
      "Карточки, простой список или компактные строки, чтобы помещалось больше чатов.",
  "appearance_row_style_cards": "Карточки",
  "appearance_row_style_list": "Список",
  "appearance_row_style_compact": "Компактный",
  "appearance_message_preview": "Предпросмотр сообщений",
  "appearance_message_preview_sub":
      "Сколько текста последнего сообщения показывать в каждом чате: ничего, одну строку или две.",
  "appearance_preview_none": "Нет",
  "appearance_preview_small": "Короткий",
  "appearance_preview_long": "Длинный",
  "appearance_show_all_home_options":
      "Показывать все параметры главного экрана",
  "appearance_show_all_home_options_sub":
      "Фильтры, пространства и папки всегда видны над чатами. Если выключено, они находятся в меню параметров вверху.",
  "appearance_app_logos": "Логотипы приложений вместо букв",
  "appearance_app_logos_sub":
      "В чатах без картинки показывается приложение, из которого они пришли: WhatsApp, Messenger, Google Messages, Discord, LinkedIn, Xbox или Matrix. Удерживайте чат, чтобы задать свою картинку.",
  "appearance_double_tap_reaction_sub":
      "Дважды коснитесь любого сообщения, чтобы поставить реакцию.",
  "appearance_haptic_feedback": "Виброотклик",
  "appearance_haptic_feedback_sub":
      "Вибрация при удержании сообщения, отправке, реакции или выборе фильтра. Также учитывается настройка виброотклика вашего телефона.",
  "appearance_show_media_timeline": "Показывать медиа в ленте",
  "appearance_show_media_timeline_sub":
      "Скрытые медиа всегда можно показать касанием. Загрузка медиа расходует трафик.",
  "appearance_media_always_show": "Показывать всегда",
  "appearance_media_private_rooms": "Показывать в закрытых комнатах",
  "appearance_media_always_hide": "Скрывать всегда",
  "appearance_send_read_receipts": "Отправлять отчёты о прочтении",
  "appearance_send_read_receipts_sub":
      "Другие будут знать, что вы прочитали сообщения. Если выключено, отчёты видны только в вашем аккаунте.",
  "appearance_send_typing": "Отправлять уведомления о наборе текста",
  "appearance_send_typing_sub":
      "Другие будут видеть, когда вы печатаете. Никогда не отправляется в зашифрованных комнатах.",
  "appearance_hide_invite_avatars": "Скрывать аватары в приглашениях в комнаты",
  "appearance_hide_invite_avatars_sub":
      "Не загружать картинки приглашающих вас людей и комнат, пока вы не примете приглашение.",
  "appearance_theme_group": "Тема",
  "appearance_match_system": "Как в системе",
  "appearance_match_system_caption":
      "Parallax или Parallax Day в зависимости от настроек устройства",
  "appearance_eyebrow": "Выберите свою частоту",
  "appearance_themes_group": "Темы",
  "appearance_reading_group": "Чтение",
  "appearance_home_screen_group": "Главный экран",
  "theme_parallax_day_label": "Parallax Day",
  "theme_ultraviolet_label": "Ультрафиолет",
  "theme_ember_label": "Закатное зарево",
  "theme_daylight_label": "Рассвет",
  "theme_parallax_caption": "Тлеющие чернила · киноварь · янтарь",
  "theme_parallax_day_caption": "Тёплая бумага · киноварь · ржавчина",
  "theme_ultraviolet_caption": "Электрический фиолетовый · мята",
  "theme_ember_caption": "Полуночные чернила · тёплый коралл",
  "theme_daylight_caption": "Мягкая слоновая кость · кобальт",
  "security_restore_identity_title": "Восстановить личность для шифрования",
  "security_restore_identity_desc":
      "Введите существующий ключ восстановления или парольную фразу. Parallax их не сохранит. Никому их не сообщайте.",
  "security_screen_protection_unavailable": "Защита экрана недоступна.",
  "security_repair_title": "Исправить неполную личность",
  "security_repair_desc":
      "Введите существующий ключ восстановления или парольную фразу. Текущий ключ секретного хранилища останется прежним и не будет сброшен.",
  "security_identity_repaired": "Личность для шифрования исправлена.",
  "security_repair_failed":
      "Не удалось исправить личность. Сохраните существующий ключ восстановления: ничего не было сброшено.",
  "security_verify_other_device": "Подтвердить с другого устройства",
  "security_verify_other_device_sub": "Другие устройства, на которых вы вошли",
  "security_retry_loading_devices": "Загрузить устройства ещё раз",
  "security_loading_other_devices": "Загрузка других ваших устройств…",
  "security_no_other_devices":
      "Другие устройства не найдены. Сначала войдите во втором клиенте.",
  "security_device_verified": "{id} · Подтверждено",
  "security_device_not_verified": "{id} · Не подтверждено",
  "security_refresh_devices": "Обновить список устройств",
  "security_start_verification_failed":
      "Не удалось начать подтверждение устройства. Попробуйте снова.",
  "security_identity_restored":
      "Личность для шифрования восстановлена на этом устройстве.",
  "security_recovery_failed":
      "Не удалось выполнить восстановление. Проверьте ключ или парольную фразу.",
  "security_restore_history_title": "Восстановить историю сообщений?",
  "security_restore_history_body":
      "Загрузка ключей шифрования из резервной копии может занять время и расходовать мобильный трафик.",
  "security_restore_action": "Восстановить",
  "security_keys_restored": "Ключи сообщений из резервной копии восстановлены.",
  "security_keys_restore_failed":
      "Не удалось восстановить ключи из резервной копии.",
  "security_eyebrow": "Пусть ваше остаётся вашим",
  "security_encryption_group": "Шифрование",
  "security_status_unavailable": "Статус недоступен",
  "security_checking_identity": "Проверка личности для шифрования…",
  "security_status_connected": "Личность подключена на этом устройстве",
  "security_status_create": "Настройте шифрование для этого нового аккаунта",
  "security_status_repair": "Завершите настройку существующей личности",
  "security_status_other_devices": "Вы вошли и на других устройствах",
  "security_status_blocked":
      "Существующую личность нужно восстанавливать осторожно",
  "security_key_backup_cross_signing":
      "Резервная копия ключей: {backup} · Кросс-подпись: {crossSigning}",
  "security_state_on": "вкл.",
  "security_state_off": "выкл.",
  "security_detail_create":
      "Создайте секретное хранилище, кросс-подпись и резервную копию ключей. Сначала нужно сохранить фразу восстановления.",
  "security_detail_repair":
      "Используйте существующие данные для восстановления, чтобы завершить настройку без смены ключей.",
  "security_detail_other_devices":
      "Настроить новую личность можно, только если вы вошли лишь на этом устройстве. Выйдите на других устройствах, затем обновите.",
  "security_detail_blocked":
      "Существующие ключи или резервную копию нельзя безопасно исправить здесь. Сохраните фразу восстановления: приложение не будет менять ключи автоматически.",
  "security_detail_incomplete":
      "Личность для шифрования настроена не полностью.",
  "security_setup_button": "Настроить шифрование",
  "security_repairing": "Исправление…",
  "security_repair_button": "Исправить с помощью существующего ключа",
  "security_restoring": "Восстановление…",
  "security_enter_recovery_key": "Ввести ключ восстановления",
  "security_restore_history_button": "Восстановить историю из резервной копии",
  "security_recovery_key_or_passphrase":
      "Ключ восстановления или парольная фраза",
  "push_cleanup_failed":
      "Не удалось выполнить очистку push. Повторите попытку перед выходом.",
  "push_sign_in_first": "Войдите в аккаунт, прежде чем включать уведомления.",
  "push_save_config_first":
      "Прежде чем включать push, сохраните полную конфигурацию HTTPS-шлюза и Firebase и войдите в аккаунт.",
  "push_consent_title": "Включить push через собственные сервисы?",
  "push_consent_body":
      "Ваш домашний сервер Matrix будет отправлять идентификаторы событий и комнат, а также push-токен устройства на указанный вами шлюз. Этот шлюз доставляет уведомления через соответствующий проект Firebase и Google FCM.\n\nСодержимое сообщений через них не проходит: Parallax загружает и расшифровывает каждое сообщение из уведомления на этом устройстве, чтобы показать отправителя, текст и предпросмотр медиа (содержимое можно скрыть в разделе «Настройки → Уведомления»). Ваш шлюз должен отправлять сообщения только с данными и возвращать регистрационный ID. Никогда не используйте сервис знакомых без разрешения.\n\nПродолжайте, только если этот шлюз и проект Firebase принадлежат вам или у вас есть разрешение их использовать. Android также запросит разрешение на уведомления. Реальная доставка не проверена.",
  "push_keep_off": "Не включать",
  "push_agree_enable": "Согласиться и включить",
  "push_firebase_heading": "Конфигурация вашего шлюза и Firebase",
  "push_firebase_desc":
      "Учётные данные сервисов не входят в приложение. Используйте шлюз, которым вы управляете или который вам разрешено использовать, настроенный для того же проекта Firebase. Идентификаторы клиента ниже не являются ключами сервисного аккаунта шлюза. Сама по себе конфигурация никогда не включает push.",
  "push_gateway_url_label": "HTTPS URL шлюза Matrix",
  "push_matrix_app_id_label": "ID приложения для push-клиента Matrix",
  "push_firebase_project_id_label": "ID проекта Firebase",
  "push_firebase_sender_id_label": "ID отправителя Firebase Messaging",
  "push_firebase_android_app_id_label": "ID приложения Firebase для Android",
  "push_firebase_api_key_label": "Клиентский ключ API Firebase",
  "push_save_config_keep_off": "Сохранить конфигурацию (не включая push)",
  "push_looking_for_distributors": "Поиск дистрибьюторов UnifiedPush…",
  "push_no_distributor_found":
      "Дистрибьютор UnifiedPush не найден. Установите его (например, ntfy), подключите к серверу и обновите список.",
  "push_find_distributor": "Найти дистрибьютор",
  "push_built_in_heading": "Встроено в Parallax",
  "push_built_in_desc":
      "Parallax поддерживает фоновое соединение с вашим домашним сервером и сам показывает новые сообщения, как Element, но без Google, push-шлюза и других приложений. Сообщения загружаются и расшифровываются на этом устройстве.",
  "push_get_ntfy_title": "Получать push через ntfy",
  "push_get_ntfy_sub":
      "Установите ntfy из Google Play и откройте его один раз. Дальше Parallax будет использовать его автоматически: без постоянного уведомления и с меньшим расходом заряда.",
  "push_get_ntfy_button": "Установить ntfy",
  "push_battery_title": "Работа в фоне",
  "push_battery_allowed":
      "Разрешена. Android не будет разрывать соединение ради экономии заряда.",
  "push_battery_restricted":
      "Android может приостанавливать Parallax для экономии заряда, из-за чего уведомления могут задерживаться. Разрешите работу в фоне, чтобы получать их вовремя.",
  "push_battery_allow_button": "Разрешить",
  "push_up_heading": "Дистрибьютор UnifiedPush",
  "push_up_desc":
      "UnifiedPush доставляет уведомления не через Google, а через выбранное вами приложение-дистрибьютор, например ntfy. Parallax автоматически регистрируется в нём, а затем проверяет, есть ли на его сервере шлюз Matrix, как это делает Element X.",
  "push_up_gateway_label": "URL шлюза Matrix (необязательно)",
  "push_up_gateway_hint":
      "Оставьте пустым, чтобы использовать шлюз дистрибьютора",
  "push_up_save": "Сохранить настройки UnifiedPush",
  "push_screen_title": "Уведомления на этом устройстве",
  "push_enable_push_notifications": "Включить push-уведомления",
  "push_on_by_default_sub":
      "Включены по умолчанию. Отключите, чтобы не получать уведомления на этом устройстве.",
  "push_off_by_default_sub":
      "Отключены по умолчанию. Нужны ваше согласие и собственные настроенные сервисы.",
  "push_status_on": "Уведомления включены",
  "push_status_off": "Уведомления отключены",
  "push_status_registered_unverified":
      "Зарегистрировано, доставка не проверена",
  "push_status_not_active": "Push-уведомления не активны",
  "push_how_arrive_heading": "Способ получения уведомлений",
  "push_non_android_windows":
      "Встроенное соединение: Parallax сам поддерживает синхронизацию с Matrix и показывает уведомления, загруженные и расшифрованные на этом устройстве. После закрытия окна он продолжает работать в области уведомлений. Доставка через UnifiedPush и Firebase доступна только на Android.",
  "push_non_android_apple":
      "Встроенное соединение: Parallax сам поддерживает синхронизацию с Matrix и показывает уведомления, загруженные и расшифрованные на этом устройстве. На iPhone, iPad и Mac это работает, пока Parallax запущен: iOS не разрешает постоянное фоновое соединение, которое используется на Android. Доставка через UnifiedPush и Firebase пока доступна только на Android.",
  "push_provider_built_in": "Встроенный",
  "push_retry_cleanup": "Повторить очистку push",
  "push_footer_windows":
      "Parallax поддерживает соединение с Matrix, пока приложение открыто, а после закрытия окна продолжает работать в области уведомлений, поэтому уведомления всё равно приходят. Чтобы полностью остановить его, выберите «Выход» в меню значка в области уведомлений. В уведомлениях показывается содержимое, загруженное и расшифрованное на этом устройстве; его можно скрыть в разделе «Настройки → Уведомления».",
  "push_footer_apple":
      "В уведомлениях показывается содержимое, загруженное и расшифрованное на этом устройстве; его можно скрыть в разделе «Настройки → Уведомления». Пока Parallax закрыт, новые сообщения не показываются: они появятся при следующем открытии.",
  "push_footer_in_app":
      "Пока соединение активно, Android показывает небольшое уведомление «Parallax подключён». Его можно скрыть в настройках уведомлений Android, соединение при этом не прервётся. Некоторые производители телефонов всё равно останавливают фоновые приложения. В уведомлениях показывается содержимое, загруженное и расшифрованное на этом устройстве; его можно скрыть в разделе «Настройки → Уведомления».",
  "push_footer_unified_push":
      "Если установлено приложение-дистрибьютор, например ntfy, Parallax автоматически использует UnifiedPush. Если его нет или UnifiedPush не запускается, используется встроенное соединение. Ваш домашний сервер передаёт только идентификаторы комнат и событий через сервер дистрибьютора и его шлюз Matrix (или через публичный шлюз проекта UnifiedPush, если своего нет); каждое сообщение Parallax загружает и расшифровывает на этом устройстве.",
  "push_footer_firebase":
      "Только для Android. Разрешение не гарантирует доставку. Всё равно нужна реальная проверка с вашим проектом Firebase, шлюзом и учётной записью Matrix. Конфигурация хранится в течение текущего сеанса приложения; после перезапуска на переднем плане или смены учётной записи push нужно включить снова. В уведомлениях показывается содержимое, загруженное на этом устройстве, или общее оповещение, если его не удалось вовремя расшифровать; нажатия на устаревшие уведомления игнорируются.",
  "crypto_setup_screen_protection_unavailable":
      "Защита экрана недоступна. Настройка не началась.",
  "crypto_setup_stopped":
      "Настройка остановлена. Сохраните записанную фразу. Вернитесь назад и обновите состояние личности. Восстанавливайте её, только если это предложено; в противном случае не сбрасывайте существующие ключи.",
  "crypto_setup_leave_title": "Выйти, не завершив настройку?",
  "crypto_setup_leave_body":
      "Не удаляйте сохранённую фразу. Перед новой попыткой обновите настройки: неполную личность нужно восстановить, а не сбросить.",
  "crypto_setup_stay": "Остаться",
  "crypto_setup_title_setup": "Настройка личности",
  "crypto_setup_title_save_key": "Сохраните ключ восстановления",
  "crypto_setup_phrase_instructions":
      "Прежде чем продолжить, сохраните эту сгенерированную фразу вне Parallax. Она может помочь исправить незавершённую настройку и позволяет восстановить готовую личность на другом устройстве. Некоторые сбои нельзя исправить без другого доверенного клиента. Никому её не сообщайте. Во время настройки не входите в другие клиенты Matrix: одновременная настройка на другом устройстве не атомарна.",
  "crypto_setup_saved_phrase_check": "Эта фраза сохранена вне приложения",
  "crypto_setup_confirm_phrase_label":
      "Введите фразу ещё раз для подтверждения",
  "crypto_setup_setting_up": "Настройка…",
  "crypto_setup_create_button": "Создать криптографическую личность",
  "crypto_setup_creating_progress":
      "Создаются секретное хранилище, кросс-подпись и резервная копия ключей. Не закрывайте приложение: это может занять некоторое время.",
  "crypto_setup_ready_message":
      "Секретное хранилище, кросс-подпись и резервная копия ключей подключены.",
  "crypto_setup_unconfirmed_message":
      "Личность создана, но подтвердить завершение не удалось. Сохраните оба средства восстановления и обновите настройки.",
  "crypto_setup_recovery_key_heading":
      "Ключ восстановления (вместо сохранённой фразы):",
  "crypto_setup_saved_credentials_check":
      "Мои данные для восстановления сохранены",
  "crypto_setup_finish_button": "Завершить настройку",
  "security_overlay_step_failed":
      "Этот шаг не выполнен. Попробуйте ещё раз или отмените.",
  "security_overlay_verify_identity": "Подтверждение личности",
  "security_overlay_device_id": "Устройство: {id}",
  "security_overlay_stage_accept":
      "На это устройство пришёл запрос на подтверждение. Принимайте его, только если вы сами начали подтверждение на другом устройстве или сейчас разговариваете с этим человеком.",
  "security_overlay_stage_waiting":
      "Ожидание другого устройства. Не закрывайте оба клиента. Не подтверждайте, пока не сможете сравнить коды на обоих экранах.",
  "security_overlay_stage_choose":
      "Начните сравнение короткого кода проверки подлинности на обоих устройствах.",
  "security_overlay_stage_secret":
      "Разблокируйте имеющийся ключ восстановления или парольную фразу, чтобы подписать подтверждённые ключи. На другое устройство они не отправляются.",
  "security_overlay_stage_done_skipped":
      "Сравнение завершено, но подписание пропущено. На других устройствах некоторые ключи могут остаться неподтверждёнными.",
  "security_overlay_stage_done":
      "Подтверждение завершено. Ключи устройств совпадают.",
  "security_overlay_stage_error":
      "Подтверждение не завершено. Не считайте это устройство подтверждённым.",
  "security_overlay_stage_error_detail":
      "Подтверждение не завершено: {error} Не считайте это устройство подтверждённым.",
  "security_overlay_accept_request": "Принять запрос",
  "security_overlay_compare_button": "Сравнить эмодзи или числа",
  "security_overlay_match": "Полностью совпадают",
  "security_overlay_no_match": "Не совпадают",
  "security_overlay_unlock_sign": "Разблокировать и подписать",
  "security_overlay_skip_signing": "Продолжить без подписи",
  "security_overlay_cancel_verification": "Отменить подтверждение",
  "security_overlay_compare_instructions":
      "Сравните их на ОБОИХ устройствах в одинаковом порядке. Если отличается хотя бы один элемент, выберите «Не совпадают». Никогда не подтверждайте только на основании снимка экрана или сообщения.",
  "security_overlay_no_code":
      "Нет кода для сравнения. Отмените и попробуйте ещё раз.",
  "security_overlay_show_emoji": "Показать эмодзи",
  "security_overlay_show_numbers": "Показать числа",
  "security_overlay_unverified_recipients": "Неподтверждённые получатели",
  "security_overlay_room_id": "Комната: {roomId}",
  "security_overlay_unverified_body":
      "В этой зашифрованной комнате есть участники, личность которых вы не подтвердили. Само по себе шифрование не доказывает, кто управляет их ключами. Чтобы сначала подтвердить их, выберите «Не отправлять», подтвердите участника из комнаты и повторите попытку. Если вы продолжите, показанные ключи станут доверенными при первом использовании; отсутствующим ключам доверять нельзя, поэтому запрос появится снова.",
  "security_overlay_no_master_key": "Нет главного ключа кросс-подписи",
  "security_overlay_do_not_send": "Не отправлять",
  "security_overlay_send_without_verification": "Отправить без подтверждения",
  "directory_search_failed":
      "Не удалось выполнить поиск публичных комнат на этом сервере.",
  "directory_load_more_failed": "Не удалось загрузить больше комнат.",
  "directory_join_failed": "Не удалось войти в эту комнату.",
  "directory_explore_rooms": "Обзор комнат",
  "directory_eyebrow": "Каталог публичных комнат",
  "directory_search_hint": "Поиск опубликованных комнат",
  "directory_privacy_note":
      "Поиск публичных комнат на вашем домашнем сервере. Закрытые комнаты и зашифрованные сообщения здесь не индексируются.",
  "directory_empty": "Публичные комнаты не найдены.",
  "directory_members_count": "Участников: {count}",
  "directory_join_tooltip": "Присоединиться: {name}",
  "space_browser_load_failed":
      "Не удалось загрузить это пространство. Попробуйте ещё раз.",
  "space_browser_load_more_failed":
      "Не удалось загрузить больше комнат. Попробуйте ещё раз.",
  "space_browser_already_open": "Это пространство уже открыто в текущем пути.",
  "space_browser_join_invite_required":
      "Не удалось войти в эту комнату. Возможно, ваш сервер требует приглашения.",
  "space_browser_space_label": "Пространство",
  "space_browser_leave_title": "Покинуть это пространство?",
  "space_browser_leave_body":
      "Вы покинете само пространство. Комнаты, в которые вы вошли через него, останутся в списке чатов, пока вы не покинете и их.",
  "space_browser_leave_space": "Покинуть пространство",
  "space_browser_leave_failed": "Не удалось покинуть это пространство.",
  "space_browser_title_spaces": "Пространства",
  "space_browser_title_browse": "Обзор пространства",
  "space_browser_new_space": "Новое пространство",
  "space_browser_manage_rooms": "Управление комнатами",
  "space_browser_space_settings": "Настройки пространства",
  "space_browser_account_changed":
      "Учётная запись изменилась. Откройте «Пространства» заново.",
  "space_browser_unavailable":
      "Пространства недоступны для этой учётной записи.",
  "space_browser_empty_admin":
      "Вы пока не состоите ни в одном пространстве. Создайте своё или присоединитесь к пространству из каталога комнат, чтобы просматривать его комнаты.",
  "space_browser_empty":
      "Вы пока не состоите ни в одном пространстве. Присоединитесь к пространству из каталога комнат, чтобы просматривать его комнаты.",
  "space_browser_empty_rooms": "В этом пространстве нет доступных комнат.",
  "space_browser_joining": "Вход…",
  "user_directory_search_failed":
      "Не удалось выполнить поиск в каталоге пользователей. Попробуйте ещё раз.",
  "user_directory_title": "Найти людей",
  "user_directory_field_label": "Имя или ID пользователя Matrix",
  "user_directory_account_changed":
      "Учётная запись изменилась. Откройте каталог заново.",
  "user_directory_unavailable":
      "Поиск пользователей недоступен для этой учётной записи.",
  "user_directory_empty_prompt":
      "Поиск в каталоге пользователей вашего сервера.",
  "user_directory_no_results":
      "Никого не найдено. Попробуйте ввести полный ID пользователя Matrix.",
  "home_app_lock_allow_biometric": "Разрешить разблокировку по биометрии",
  "home_app_lock_biometric_confirm_reason":
      "Подтвердите биометрию, чтобы разблокировать Parallax",
  "home_app_lock_biometric_not_confirmed":
      "Разблокировка по биометрии не подтверждена.",
  "home_app_lock_biometric_prompt_body":
      "Экономьте время: открывайте приложение с помощью биометрии.",
  "home_app_lock_biometric_unlock_reason": "Разблокировать Parallax",
  "home_app_lock_change_pin": "Изменить PIN",
  "home_app_lock_choose_pin": "Выберите PIN",
  "home_app_lock_choose_pin_subtitle":
      "Блокируйте Parallax, чтобы лучше защитить свои чаты.",
  "home_app_lock_confirm_pin": "Подтвердите PIN",
  "home_app_lock_confirm_pin_subtitle": "Введите тот же PIN ещё раз.",
  "home_app_lock_delete_digit": "Удалить цифру",
  "home_app_lock_device_removing": "Это устройство удаляется",
  "home_app_lock_digits_entered": "Введено цифр: {entered} из {total}",
  "home_app_lock_enter_current_pin": "Введите текущий PIN",
  "home_app_lock_enter_pin": "Введите PIN, чтобы разблокировать Parallax",
  "home_app_lock_entry_subtitle": "PIN защищает ваши данные в Parallax.",
  "home_app_lock_eyebrow": "Конфиденциальность и безопасность",
  "home_app_lock_footer":
      "{count, plural, one{Parallax блокируется через две минуты в фоне. После {count} неверного ввода PIN вы выйдете из учётной записи.} few{Parallax блокируется через две минуты в фоне. После {count} неверных вводов PIN вы выйдете из учётной записи.} many{Parallax блокируется через две минуты в фоне. После {count} неверных вводов PIN вы выйдете из учётной записи.} other{Parallax блокируется через две минуты в фоне. После {count} неверного ввода PIN вы выйдете из учётной записи.}}",
  "home_app_lock_forgot_pin": "Забыли PIN?",
  "home_app_lock_forgot_pin_body":
      "Чтобы продолжить, нужно снова войти в учётную запись и создать новый PIN. Убедитесь, что у вас есть ключ восстановления, чтобы потом прочитать зашифрованную историю.",
  "home_app_lock_forgot_pin_title": "Забыли свой PIN?",
  "home_app_lock_load_error":
      "Не удалось прочитать настройки блокировки экрана.",
  "home_app_lock_locked_title": "Parallax заблокирован",
  "home_app_lock_pin_forbidden":
      "Этот PIN нельзя использовать из соображений безопасности. Выберите другой.",
  "home_app_lock_pin_length":
      "{count, plural, one{Введите {count} цифру.} few{Введите {count} цифры.} many{Введите {count} цифр.} other{Введите {count} цифры.}}",
  "home_app_lock_pin_mismatch":
      "PIN не совпадают. Введите один и тот же PIN дважды.",
  "home_app_lock_pin_save_error":
      "Не удалось сохранить PIN. Попробуйте ещё раз.",
  "home_app_lock_prefer_pin": "Лучше использовать PIN",
  "home_app_lock_remove_pin": "Удалить PIN",
  "home_app_lock_remove_pin_body": "Вы действительно хотите удалить PIN?",
  "home_app_lock_remove_pin_title": "Удалить PIN?",
  "home_app_lock_set_up_pin": "Настроить PIN",
  "home_app_lock_setup_intro":
      "Блокируйте Parallax, чтобы лучше защитить свои чаты. Выберите то, что легко запомнить: если вы забудете этот PIN, вы выйдете из учётной записи.",
  "home_app_lock_sign_out_error":
      "Не удалось выйти. Проверьте соединение и попробуйте ещё раз.",
  "home_app_lock_signing_out": "Выход…",
  "home_app_lock_title": "Блокировка экрана",
  "home_app_lock_too_many_attempts":
      "Слишком много неверных попыток. Нужно войти снова.",
  "home_app_lock_too_many_attempts_short": "Слишком много неудачных попыток.",
  "home_app_lock_use_biometric": "Использовать биометрию",
  "home_app_lock_wrong_pin_chances":
      "{count, plural, one{Неверный PIN. У вас осталась {count} попытка} few{Неверный PIN. У вас осталось {count} попытки} many{Неверный PIN. У вас осталось {count} попыток} other{Неверный PIN. У вас осталось {count} попытки}}",
  "home_app_lock_wrong_pin_left":
      "{count, plural, one{Неверный PIN. Осталась {count} попытка} few{Неверный PIN. Осталось {count} попытки} many{Неверный PIN. Осталось {count} попыток} other{Неверный PIN. Осталось {count} попытки}}",
  "home_blocked_empty": "У вас нет заблокированных пользователей",
  "home_blocked_footer":
      "Заблокированные пользователи не могут вам писать, а их сообщения скрыты. Заблокировать человека можно в его профиле в комнате.",
  "home_blocked_title": "Заблокированные пользователи",
  "home_blocked_unblock": "Разблокировать",
  "home_blocked_unblock_body":
      "Вы снова будете видеть все сообщения от {userId}.",
  "home_blocked_unblock_error": "Не удалось разблокировать этого пользователя.",
  "home_blocked_unblock_title": "Разблокировать пользователя",
  "home_blocked_unblocking": "Разблокировка…",
  "home_delete_account_bullet_disable":
      "Аккаунт будет навсегда отключён (вы не сможете снова войти, а ваш ID нельзя будет использовать повторно).",
  "home_delete_account_bullet_identity":
      "Данные вашего аккаунта будут удалены с сервера идентификации.",
  "home_delete_account_bullet_messages":
      "Если вы решите удалить сообщения, будущие участники их не увидят. Текущие участники по-прежнему смогут их видеть.",
  "home_delete_account_bullet_rooms": "Вы будете удалены из всех комнат.",
  "home_delete_account_confirm_body":
      "Подтвердите, что хотите удалить аккаунт. Это действие нельзя отменить.",
  "home_delete_account_delegated_footer":
      "Вашим аккаунтом управляет провайдер, поэтому удалить его нужно там.",
  "home_delete_account_deleting": "Удаление…",
  "home_delete_account_erase_subtitle":
      "Внимание: будущие пользователи могут видеть неполную переписку.",
  "home_delete_account_erase_title": "Удалить все мои сообщения",
  "home_delete_account_error": "Не удалось удалить аккаунт. Проверьте пароль.",
  "home_delete_account_eyebrow": "Опасная зона",
  "home_delete_account_intro": "Удаление аккаунта {emphasis}. Что произойдёт:",
  "home_delete_account_irreversible_word": "необратимо",
  "home_delete_account_open_page": "Открыть страницу аккаунта",
  "home_delete_account_title": "Удалить аккаунт",
  "home_delete_account_unsupported_auth":
      "Ваш домашний сервер требует другой способ подтверждения. Удалите аккаунт на странице аккаунта у провайдера.",
  "home_empty_deselect_filters": "Снимите фильтры, чтобы увидеть другие чаты",
  "home_empty_favourites_subtitle":
      "Чтобы добавить чат в избранное, удерживайте его и выберите пункт в меню.",
  "home_empty_favourites_title": "У вас пока нет избранных чатов",
  "home_empty_invites_title": "У вас нет ожидающих приглашений",
  "home_empty_low_priority_title": "У вас пока нет чатов с низким приоритетом",
  "home_empty_people_title": "У вас пока нет личных сообщений",
  "home_empty_rooms_title": "Вы пока не состоите ни в одной комнате",
  "home_empty_selection_title": "Нет чатов по выбранным фильтрам",
  "home_empty_space_subtitle":
      "Здесь появятся чаты этого пространства, к которым вы присоединитесь.",
  "home_empty_space_title": "В этом пространстве пока нет чатов",
  "home_empty_unread_title": "Отлично! У вас нет непрочитанных сообщений!",
  "home_external_no_email_app":
      "Почтовое приложение не найдено. Напишите на {address}.",
  "home_external_open_error": "Не удалось открыть {target}.",
  "home_filter_favourites": "Избранное",
  "home_filter_invites": "Приглашения",
  "home_filter_low_priority": "Низкий приоритет",
  "home_filter_people": "Люди",
  "home_filter_unread": "Непрочитанные",
  "home_leave_dm_confirm_body":
      "Покинуть эту переписку? Она не публичная, и вернуться без приглашения не получится.",
  "home_leave_room_confirm_body":
      "Вы больше не будете видеть новые сообщения в этой комнате. Чтобы вернуться, может понадобиться новое приглашение.",
  "home_leave_room_confirm_title": "Покинуть {name}?",
  "home_notif_account_rules_footer":
      "Эти правила сохраняются в вашем аккаунте и действуют на всех ваших устройствах.",
  "home_notif_additional_settings": "Дополнительные настройки",
  "home_notif_all_messages": "Все сообщения",
  "home_notif_calls": "Аудио- и видеозвонки",
  "home_notif_delivery_in_app_on":
      "Вкл. · встроенные, без Google и push-сервиса",
  "home_notif_delivery_provider_off": "{provider} · выкл.",
  "home_notif_delivery_provider_on": "{provider} · вкл.",
  "home_notif_direct_chats": "Личные чаты",
  "home_notif_direct_sheet_title": "В личных чатах уведомлять меня о",
  "home_notif_enable_device": "Включить уведомления на этом устройстве",
  "home_notif_eyebrow": "Будьте в курсе",
  "home_notif_group_chats": "Групповые чаты",
  "home_notif_group_sheet_title": "В групповых чатах уведомлять меня о",
  "home_notif_invitations": "Приглашения",
  "home_notif_load_error": "Не удалось загрузить настройки уведомлений.",
  "home_notif_mentions_and_keywords": "Упоминания и ключевые слова",
  "home_notif_mentions_encrypted_hint":
      "В зашифрованных чатах домашний сервер не видит упоминаний, поэтому о некоторых из них вы можете не получить уведомление.",
  "home_notif_mentions_only": "Только упоминания и ключевые слова",
  "home_notif_mentions_section": "Упоминания",
  "home_notif_mismatch_body":
      "Для зашифрованных и незашифрованных чатов сейчас заданы разные настройки. Режим, выбранный ниже, применится к обоим видам.",
  "home_notif_mismatch_title": "Настройки не совпадают",
  "home_notif_notify_me_for": "Уведомлять меня о",
  "home_notif_push_unavailable": "Настройка push сейчас недоступна",
  "home_notif_room_mentions": "Упоминания @room",
  "home_notif_update_error":
      "При обновлении настройки уведомлений произошла ошибка.",
  "home_profile_avatar_remove_error": "Не удалось удалить аватар.",
  "home_profile_avatar_too_large":
      "Выберите изображение размером меньше 10 МБ.",
  "home_profile_avatar_update_error": "Не удалось обновить аватар.",
  "home_profile_change_password": "Изменить пароль",
  "home_profile_change_photo": "Изменить фото",
  "home_profile_confirm_new_password": "Подтвердите новый пароль",
  "home_profile_copy_matrix_id": "Копировать Matrix ID",
  "home_profile_current_password": "Текущий пароль",
  "home_profile_delegated_footer":
      "Вашим аккаунтом управляет провайдер. Изменить пароль, почту и сеансы можно там.",
  "home_profile_display_name": "Отображаемое имя",
  "home_profile_load_error":
      "Не удалось загрузить профиль. Проверьте подключение.",
  "home_profile_manage_account": "Управление аккаунтом",
  "home_profile_matrix_id": "Matrix ID",
  "home_profile_matrix_id_copied": "Matrix ID скопирован",
  "home_profile_name_error": "Не удалось обновить отображаемое имя.",
  "home_profile_new_password": "Новый пароль",
  "home_profile_other_sessions_stay": "Другие ваши сеансы останутся активными.",
  "home_profile_password_change_error":
      "Не удалось изменить пароль. Проверьте текущий пароль.",
  "home_profile_password_changed": "Пароль изменён.",
  "home_profile_password_disallowed_footer":
      "Ваш домашний сервер не позволяет менять пароль здесь.",
  "home_profile_password_too_short": "Используйте не менее 8 символов.",
  "home_profile_passwords_mismatch": "Пароли не совпадают.",
  "home_profile_photos_error": "Не удалось открыть ваши фото.",
  "home_profile_remove_photo": "Удалить фото",
  "home_profile_save_display_name": "Сохранить отображаемое имя",
  "home_profile_title": "Профиль",
  "home_profile_unavailable": "Профиль недоступен",
  "home_room_menu_add_favourite": "Добавить в избранное",
  "home_room_menu_add_to_folder": "Добавить в папку…",
  "home_room_menu_chat_picture": "Картинка чата…",
  "home_room_menu_copy_link": "Копировать ссылку на комнату",
  "home_room_menu_leave_conversation": "Покинуть переписку",
  "home_room_menu_leave_room": "Покинуть комнату",
  "home_room_menu_lock_chat": "Заблокировать чат",
  "home_room_menu_mark_low_priority": "Назначить низкий приоритет",
  "home_room_menu_mark_read": "Отметить как прочитанное",
  "home_room_menu_mark_unread": "Отметить как непрочитанное",
  "home_room_menu_mute": "Отключить уведомления",
  "home_room_menu_pin": "Закрепить вверху",
  "home_room_menu_remove_favourite": "Удалить из избранного",
  "home_room_menu_remove_low_priority": "Убрать низкий приоритет",
  "home_room_menu_subtitle": "Действия с комнатой",
  "home_room_menu_unlock_chat": "Разблокировать чат",
  "home_room_menu_unmute": "Включить уведомления",
  "home_room_menu_unpin": "Открепить",
  "home_sessions_confirm_password_body":
      "Введите пароль аккаунта, чтобы завершить сеансы.",
  "home_sessions_confirm_password_title": "Подтвердите, что это вы",
  "home_sessions_current_section": "Текущий сеанс",
  "home_sessions_delegated_footer":
      "Выходом из сеансов управляет провайдер аккаунта; вы перейдёте на его страницу.",
  "home_sessions_last_active_days": "Последняя активность {count} дн. назад",
  "home_sessions_last_active_hours": "Последняя активность {count} ч назад",
  "home_sessions_last_active_inactive":
      "Последняя активность более 90 дней назад (неактивен)",
  "home_sessions_last_active_just_now": "Последняя активность только что",
  "home_sessions_last_active_minutes": "Последняя активность {count} мин назад",
  "home_sessions_last_activity_unknown": "Последняя активность неизвестна",
  "home_sessions_load_error": "Не удалось загрузить ваши сеансы.",
  "home_sessions_no_others": "Других сеансов нет",
  "home_sessions_not_verified": "Не подтверждено",
  "home_sessions_options_tooltip": "Параметры сеанса",
  "home_sessions_other_footer": "Завершите все сеансы, которые вы не узнаёте.",
  "home_sessions_other_section": "Другие сеансы",
  "home_sessions_refresh_tooltip": "Обновить сеансы",
  "home_sessions_rename": "Переименовать",
  "home_sessions_rename_error": "Не удалось переименовать сеанс.",
  "home_sessions_rename_label": "Название сеанса",
  "home_sessions_rename_title": "Переименовать сеанс",
  "home_sessions_sign_out_all_others": "Завершить все другие сеансы",
  "home_sessions_sign_out_error":
      "Не удалось выйти. Проверьте пароль и попробуйте снова.",
  "home_sessions_sign_out_one_body":
      "Этот сеанс будет завершён и потеряет доступ к зашифрованным сообщениям, если для его ключей нет резервной копии.",
  "home_sessions_sign_out_one_title": "Завершить сеанс {name}?",
  "home_sessions_sign_out_others_body":
      "{count, plural, one{Будет завершён {count} другой сеанс.} few{Будут завершены {count} других сеанса.} many{Будут завершены {count} других сеансов.} other{Будут завершены {count} других сеанса.}}",
  "home_sessions_sign_out_others_title": "Завершить другие сеансы?",
  "home_sessions_signed_out_one": "Сеанс завершён.",
  "home_sessions_signed_out_others": "Другие сеансы завершены.",
  "home_sessions_title": "Устройства",
  "home_sessions_unsupported_auth":
      "Ваш домашний сервер требует другой способ входа. Используйте другой клиент или страницу аккаунта.",
  "home_sessions_verified": "Подтверждено",
  "home_sign_out_anyway": "Всё равно выйти",
  "home_sign_out_backup_ok_body":
      "Чтобы не потерять историю зашифрованных чатов, всегда сохраняйте доступ к другому подтверждённому устройству или ключу восстановления.",
  "home_sign_out_checking_backup": "Проверка резервной копии ключей…",
  "home_sign_out_error": "Не удалось выйти. Попробуйте снова.",
  "home_sign_out_no_backup_body":
      "Резервное копирование ключей выключено. Если вы выйдете, при следующем входе понадобится ключ восстановления, чтобы подтвердить цифровую личность и восстановить зашифрованные чаты. Сначала настройте восстановление в разделе «Настройки → Безопасность».",
  "home_sign_out_no_backup_title": "Вы потеряете доступ к зашифрованным чатам",
  "home_sign_out_title": "Выйти?",
  "home_sign_out_unknown_backup_body":
      "Parallax не удалось проверить резервную копию ключей. Перед выходом убедитесь, что у вас есть ключ восстановления, иначе вы можете потерять доступ к зашифрованной истории.",
  "home_spaces_all_chats": "Все чаты",
  "home_spaces_new_space": "Новое пространство",
  "home_spaces_options_tooltip":
      "Удерживайте, чтобы открыть параметры пространства",
  "home_this_device": "Это устройство",
  "home_tile_broadcast_tooltip": "Канал рассылки",
  "home_tile_copy_code_button": "Копировать «{code}»",
  "home_tile_copy_code_semantic": "Копировать код {code}",
  "home_tile_failed_send_tooltip": "Сообщение не отправлено",
  "home_tile_invite_badge": "ПРИГЛАШЕНИЕ",
  "home_tile_invited_dm": "Приглашение в чат",
  "home_tile_invited_room": "Приглашение присоединиться",
  "home_tile_locked_chat": "Заблокированный чат",
  "home_tile_mentioned_tooltip": "Вас упомянули",
  "home_tile_muted_tooltip": "Уведомления отключены",
  "home_tile_no_messages": "Сообщений пока нет",
  "home_time_yesterday": "Вчера",
  "home_unavailable": "Недоступно",
  "home_weekday_fri": "пт",
  "home_weekday_mon": "пн",
  "home_weekday_sat": "сб",
  "home_weekday_sun": "вс",
  "home_weekday_thu": "чт",
  "home_weekday_tue": "вт",
  "home_weekday_wed": "ср",
  "home_whats_new_title": "Что нового в версии {version}",
  "inbox_decline_invite_title": "Отклонить приглашение в {name}?",
  "inbox_decline_invite_body":
      "Вы не сможете присоединиться без нового приглашения.",
  "inbox_decline_invite_action": "Отклонить приглашение",
  "inbox_decline_invite_failed": "Не удалось отклонить это приглашение.",
  "inbox_app_lock_pin_required":
      "Сначала задайте PIN для блокировки приложения в разделе «Настройки → Безопасность».",
  "inbox_room_link_copied": "Ссылка на комнату скопирована",
  "inbox_copy_link_failed": "Не удалось скопировать ссылку.",
  "inbox_leave_room_failed": "Не удалось покинуть эту комнату.",
  "inbox_update_favourites_failed": "Не удалось обновить избранное.",
  "inbox_update_low_priority_failed": "Не удалось изменить низкий приоритет.",
  "inbox_pin_note_failed":
      "Не удалось изменить закрепление «Заметок для себя».",
  "inbox_change_notifications_failed":
      "Не удалось изменить уведомления для этой комнаты.",
  "inbox_update_unread_failed":
      "Не удалось изменить статус непрочитанного для этой комнаты.",
  "inbox_dismiss_suggestion_failed":
      "Не удалось скрыть эту подсказку. Попробуйте снова.",
  "inbox_explore_space_rooms": "Посмотреть комнаты этого пространства",
  "inbox_leave_space_title": "Покинуть {name}?",
  "inbox_start_chat_failed":
      "Не удалось начать эту переписку. Попробуйте снова.",
  "inbox_new_conversation": "Новая переписка",
  "inbox_matrix_user_id_label": "ID пользователя Matrix",
  "inbox_start_chat": "Начать чат",
  "inbox_invalid_user_id":
      "Введите полный ID пользователя Matrix, например @alex:example.org.",
  "inbox_room_creation_unconfirmed_snack":
      "Создание комнаты не подтверждено. Проверьте входящие, прежде чем пробовать снова.",
  "inbox_room_created_sync_wait":
      "Комната создана. Синхронизация ещё не готова; проверьте созданную комнату ещё раз.",
  "inbox_copy_code_failed": "Не удалось скопировать код.",
  "inbox_code_copied": "Код скопирован",
  "inbox_search_local_failed":
      "Не удалось выполнить поиск в истории этого устройства.",
  "inbox_search_server_failed":
      "Не удалось выполнить поиск сообщений на этом сервере.",
  "inbox_load_more_matches_failed": "Не удалось загрузить ещё результаты.",
  "inbox_jump_to_message_failed":
      "Не удалось перейти к этому сообщению. Открываем комнату.",
  "inbox_no_matches_title": "Пока ничего не найдено",
  "inbox_no_matches_sub": "Попробуйте другой запрос.",
  "inbox_show_all_chats": "Показать все чаты ({count})",
  "inbox_message_matches": "Найденные сообщения",
  "inbox_search_min_chars":
      "Введите не менее двух символов для поиска сообщений.",
  "inbox_no_matching_messages": "Подходящих сообщений нет.",
  "inbox_load_more_messages": "Загрузить ещё сообщения",
  "inbox_opening": "Открытие…",
  "inbox_in_thread": "В ветке",
  "inbox_select_conversation": "Выберите переписку",
  "inbox_select_conversation_sub":
      "Выберите чат из списка, чтобы начать чтение.",
  "inbox_tagline": "ВАШЕ МЕСТО ДЛЯ ОБЩЕНИЯ",
  "inbox_hide_search": "Скрыть поиск по перепискам",
  "inbox_search_conversations": "Поиск по перепискам",
  "inbox_create_room": "Создать комнату",
  "inbox_hide_options": "Скрыть параметры",
  "inbox_show_options": "Показать параметры",
  "inbox_rooms_pill": "КОМНАТЫ: {count}",
  "inbox_syncing_pill": "СИНХРОНИЗАЦИЯ",
  "inbox_sync_error_pill": "ОШИБКА СИНХРОНИЗАЦИИ",
  "inbox_zero_rooms_pill": "КОМНАТЫ: 0",
  "inbox_folder_empty_title": "В этой папке пока нет чатов",
  "inbox_folder_empty_sub":
      "Удерживайте чат и выберите «Добавить в папку…» или удерживайте вкладку папки, чтобы изменить её.",
  "inbox_room_not_created": "Комната не создана",
  "inbox_room_creation_not_confirmed": "Создание комнаты не подтверждено",
  "inbox_waiting_room_ack": "Ожидание подтверждения комнаты…",
  "inbox_room_creation_uncertain_body":
      "Возможно, комната по этому запросу уже создана. Проверьте входящие; второй запрос отправлен не будет. Если подтверждение придёт позже, оно сохранится.",
  "inbox_waiting_room_sync": "Ожидание синхронизации комнаты…",
  "inbox_room_created": "Комната создана",
  "inbox_open_created_room": "Открыть созданную комнату",
  "inbox_saved_messages": "Сохранённые сообщения",
  "inbox_search_hint": "Поиск людей, комнат и сообщений",
  "inbox_clear_search": "Очистить поиск",
  "inbox_clear_filters": "Сбросить фильтры",
  "inbox_expanded_eyebrow": "Самое интересное",
  "inbox_showing_narrowing": "Показано: {filters}",
  "inbox_no_rooms_title": "Комнаты не найдены",
  "inbox_no_rooms_sub":
      "Синхронизировано как {account}. Комнат и приглашений не получено.",
  "inbox_this_account": "этот аккаунт",
  "inbox_refresh_rooms": "Обновить комнаты",
  "inbox_edit_folder": "Изменить папку",
  "inbox_room_name_label": "Название комнаты",
  "inbox_encrypted_room": "Зашифрованная комната",
  "inbox_encrypted_room_on_sub":
      "Закрытая комната. Отключить шифрование позже нельзя.",
  "inbox_encrypted_room_off_sub": "Закрытая комната без сквозного шифрования.",
  "inbox_message_requests_count":
      "{count, plural, one{{count} запрос на переписку} few{{count} запроса на переписку} many{{count} запросов на переписку} other{{count} запроса на переписку}}",
  "inbox_searching": "Поиск…",
  "file_preview_opening_preview": "Открытие предпросмотра…",
  "file_preview_load_failed": "Не удалось загрузить этот файл.",
  "file_preview_check_connection": "Проверьте подключение и попробуйте снова.",
  "file_preview_truncated_note":
      "В предпросмотре показано начало файла. Сохраните его или поделитесь им, чтобы увидеть остальное.",
  "file_preview_slide_number": "Слайд {number}",
  "file_preview_more_rows": "Ещё строк: {count}",
  "file_preview_showing_rows": "Показано строк: {shown} из {total}",
  "file_preview_row_count":
      "{count, plural, one{{count} строка} few{{count} строки} many{{count} строк} other{{count} строки}}",
  "file_preview_column_count":
      "{count, plural, one{{count} столбец} few{{count} столбца} many{{count} столбцов} other{{count} столбца}}",
  "file_preview_start_of_sheet": "начало листа",
  "file_preview_sheet_number": "Лист {number}",
  "file_preview_cell_ref": "Ячейка {cell}",
  "file_preview_sheet_empty": "Этот лист пуст.",
  "file_preview_loading_preview": "Загрузка предпросмотра",
  "file_preview_preview_of": "Предпросмотр: {name}",
  "file_preview_opening_pdf": "Открытие PDF…",
  "file_preview_pdf_locked_title": "Этот PDF защищён паролем.",
  "file_preview_pdf_locked_detail":
      "Сохраните его или поделитесь им, чтобы открыть в другом приложении.",
  "file_preview_page_number": "Страница {page}",
  "file_preview_page_of_total": "Страница {page} из {total}",
  "file_preview_page_draw_failed":
      "Не удалось показать страницу {page}. Нажмите, чтобы повторить.",
  "media_editor_edit_failed": "Не удалось изменить это изображение.",
  "media_editor_cancel_tooltip": "Отменить редактирование изображения",
  "media_editor_title": "Изменить изображение",
  "media_editor_unsupported_format":
      "Изображения этого формата нельзя редактировать.",
  "media_editor_markup_colour_tooltip": "Цвет пометок: {colour}",
  "media_editor_crop_tooltip": "Обрезать изображение",
  "media_editor_draw_tooltip": "Рисовать на изображении",
  "media_editor_rotate_tooltip": "Повернуть изображение",
  "media_editor_undo_tooltip": "Отменить пометку",
  "media_editor_reset_crop_tooltip": "Сбросить обрезку",
  "media_editor_crop_hint": "Перетащите углы рамки или переместите выделение",
  "media_editor_draw_hint": "Рисуйте внутри выбранной области",
  "media_preparing_to_share": "Подготовка к отправке…",
  "media_share_failed": "Не удалось поделиться этим файлом.",
  "media_delete_file_title": "Удалить файл?",
  "media_delete_file_body":
      "Файл будет удалён из комнаты, и участники потеряют к нему доступ.",
  "media_delete_failed": "Не удалось удалить этот файл.",
  "media_month_1": "январь",
  "media_month_2": "февраль",
  "media_month_3": "март",
  "media_month_4": "апрель",
  "media_month_5": "май",
  "media_month_6": "июнь",
  "media_month_7": "июль",
  "media_month_8": "август",
  "media_month_9": "сентябрь",
  "media_month_10": "октябрь",
  "media_month_11": "ноябрь",
  "media_month_12": "декабрь",
  "media_am": "AM",
  "media_pm": "PM",
  "media_uploaded_date_format":
      "{day} · {month} {year}, {hour}:{minute} {period}",
  "media_gallery_month_year": "{month} {year}",
  "media_file_info": "Сведения о файле",
  "media_info_name": "Название",
  "media_info_uploaded_by": "Кто загрузил",
  "media_info_uploaded_on": "Дата загрузки",
  "media_info_format": "Формат",
  "media_info_size": "Размер",
  "media_info_dimensions": "Размеры",
  "media_info_duration": "Длительность",
  "media_info_caption": "Подпись",
  "media_video_play_failed": "Не удалось воспроизвести это видео.",
  "media_pause_video": "Приостановить видео",
  "media_play_video": "Воспроизвести видео",
  "media_fullscreen_video": "Видео на весь экран",
  "media_pause": "Пауза",
  "media_play": "Воспроизвести",
  "media_voice_message": "Голосовое сообщение",
  "media_voice_message_semantics": "Голосовое сообщение, {duration}",
  "media_playback_speed_semantics":
      "Скорость воспроизведения: {speed}. Нажмите, чтобы изменить.",
  "media_sticker_semantics": "Стикер: {description}",
  "media_save_file_tooltip": "Сохранить {name}",
  "media_attachment_fallback": "Вложение",
  "media_file_type_fallback": "ФАЙЛ",
  "media_and_files": "Медиа и файлы",
  "media_and_files_subtitle": "Изображения, видео, файлы и голосовые сообщения",
  "media_save_image": "Сохранить изображение",
  "media_gallery_tab_files": "Файлы",
  "media_gallery_loading_media": "Загрузка медиа…",
  "media_gallery_loading_files": "Загрузка файлов…",
  "media_gallery_load_failed":
      "Проверьте подключение к интернету и попробуйте ещё раз.",
  "media_gallery_empty_media_title": "Медиа пока нет",
  "media_gallery_empty_files_title": "Файлов пока нет",
  "media_gallery_empty_media_body":
      "Здесь появятся изображения и видео, загруженные в эту комнату.",
  "media_gallery_empty_files_body":
      "Здесь появятся документы, аудиофайлы и голосовые сообщения, загруженные в эту комнату.",
  "media_gallery_no_more_media": "Больше медиа нет",
  "media_gallery_no_more_files": "Больше файлов нет",
  "media_gallery_video_semantics": "Видео: {name}",
  "media_gallery_image_semantics": "Изображение: {name}",
  "media_gallery_more_options_for": "Другие действия: {name}",
  "media_settings_uploads": "Загрузка на сервер",
  "media_settings_optimise_images_title":
      "Оптимизировать качество изображений при отправке",
  "media_settings_optimise_images_subtitle":
      "Автоматически оптимизирует изображения, чтобы они отправлялись быстрее и занимали меньше места.",
  "media_settings_video_quality_title": "Качество отправляемых видео",
  "media_settings_video_quality_subtitle":
      "Видео до 100 МБ и 1080p отправляются без изменений. Более крупные сжимаются до 720p, чтобы уложиться в лимит (примерно до 20 минут).",
  "media_viewer_close_tooltip": "Закрыть медиа",
  "media_viewer_sender_position": "{sender} · {current} из {total}",
  "media_viewer_session_ended": "Этот медиасеанс завершён.",
  "media_viewer_cannot_preview":
      "Предпросмотр этого файла недоступен. Сохраните его или поделитесь им, чтобы открыть в другом приложении.",
  "media_thumbnails_signed_out_error":
      "Сейчас нельзя сохранить миниатюры. Проверьте, что вы вошли в учётную запись.",
  "media_thumbnails_stopped_signed_out":
      "Остановлено: вы вышли из учётной записи.",
  "media_thumbnails_clear_title": "Удалить сохранённые миниатюры?",
  "media_thumbnails_clear_body":
      "Изображения и миниатюры загрузятся снова, когда вы откроете чаты или при следующей синхронизации миниатюр.",
  "media_thumbnails_clear_failed": "Не удалось удалить сохранённые миниатюры.",
  "media_thumbnails_section": "Миниатюры офлайн",
  "media_thumbnails_sync_title": "Синхронизировать миниатюры",
  "media_thumbnails_sync_subtitle":
      "Сохраняет на этом устройстве изображения чатов и профилей, а также миниатюры фото, стикеров и видео из всех чатов, чтобы они сразу отображались даже без сети. Расходует трафик, лучше использовать Wi-Fi.",
  "media_thumbnails_saved_on_device": "Сохранено на этом устройстве",
  "media_thumbnails_checking": "Проверка…",
  "media_thumbnails_nothing_saved": "Пока ничего не сохранено",
  "media_thumbnails_usage":
      "{size} · {count, plural, one{{formattedCount} файл} few{{formattedCount} файла} many{{formattedCount} файлов} other{{formattedCount} файла}}",
  "media_thumbnails_footnote":
      "Просмотренные изображения тоже сохраняются автоматически. Миниатюры из зашифрованных чатов остаются зашифрованными на устройстве, а всё сохранённое удаляется при выходе из учётной записи.",
  "media_thumbnails_finding_chats": "Поиск ваших чатов…",
  "media_thumbnails_progress_chats": "Чаты: {done} из {total} · {counts}",
  "media_thumbnails_stop": "Остановить",
  "media_thumbnails_sync_again": "Синхронизировать снова",
  "media_thumbnails_start_sync": "Начать синхронизацию",
  "media_thumbnails_count_saved": "сохранено: {count}",
  "media_thumbnails_count_already_saved": "уже сохранено: {count}",
  "media_thumbnails_count_failed": "с ошибкой: {count}",
  "media_thumbnails_error_with_counts": "{error} {counts}.",
  "media_thumbnails_stopped_summary":
      "Остановлено, обработано чатов: {done} из {total}. Итог: {counts}.",
  "media_thumbnails_done": "Готово: {counts}.",
  "media_thumbnails_done_with_failures":
      "Готово: {counts}. Для неудачных попытка повторится в следующий раз.",
  "media_video_note_record_failed": "Не удалось записать видеосообщение.",
  "media_video_note": "Видеосообщение",
  "media_video_compression_failed": "Не удалось сжать видео",
  "media_video_compression_unavailable": "Сжатие видео здесь недоступно",
  "media_room_limit":
      "В этом чате можно отправлять вложения размером до {max}.",
  "media_minutes_count":
      "{count, plural, one{{count} минута} few{{count} минуты} many{{count} минут} other{{count} минуты}}",
  "media_video_too_large_no_compress":
      "Это видео больше 100 МБ, и сжать его здесь нельзя.",
  "media_video_too_long":
      "Это видео слишком длинное для отправки. Максимальная длительность примерно такая: {maxLength}.",
  "accounts_add": "Добавить учётную запись",
  "accounts_count_on_device":
      "{count, plural, one{{count} учётная запись на этом устройстве} few{{count} учётные записи на этом устройстве} many{{count} учётных записей на этом устройстве} other{{count} учётной записи на этом устройстве}}",
  "accounts_new_account": "Новая учётная запись",
  "accounts_sign_in_another": "Войти в другую учётную запись Matrix",
  "accounts_switch_or_add": "Сменить или добавить учётную запись",
  "accounts_title": "Учётные записи",
  "app_fonts_desc_atkinson": "Для читателей со слабым зрением",
  "app_fonts_desc_bitter": "Крепкий брусковый шрифт",
  "app_fonts_desc_caveat": "Рукописный",
  "app_fonts_desc_comicneue": "Непринуждённый шрифт в стиле комиксов",
  "app_fonts_desc_figtree": "Чистый и дружелюбный",
  "app_fonts_desc_jetbrainsmono": "Моноширинный, как в коде",
  "app_fonts_desc_josefinsans": "Элегантный и винтажный",
  "app_fonts_desc_karla": "Гротеск с характером",
  "app_fonts_desc_lexend": "Широкий и удобный для чтения",
  "app_fonts_desc_librebaskerville": "Классический книжный с засечками",
  "app_fonts_desc_lora": "Каллиграфический с засечками",
  "app_fonts_desc_manrope": "Чёткий и открытый",
  "app_fonts_desc_nunito": "Мягкий и округлый",
  "app_fonts_desc_outfit": "Геометричный и современный",
  "app_fonts_desc_quicksand": "Лёгкий и округлый",
  "app_fonts_desc_spacegrotesk": "Собственный шрифт Parallax",
  "app_fonts_desc_system": "Шрифт вашего устройства",
  "app_fonts_subtitle":
      "Используется на всех экранах Parallax. Сообщения, отправленные особым шрифтом, сохраняют его.",
  "app_fonts_system_label": "Системный",
  "app_fonts_title": "Шрифт",
  "auto_self_name": "Я",
  "bug_report_copied": "Отчёт скопирован в буфер обмена.",
  "bug_report_copy": "Скопировать отчёт",
  "bug_report_description_hint":
      "Опишите проблему и шаги для её воспроизведения…",
  "bug_report_description_label": "Что пошло не так?",
  "bug_report_hide_logs":
      "{count, plural, one{Скрыть {count} строку журнала} few{Скрыть {count} строки журнала} many{Скрыть {count} строк журнала} other{Скрыть {count} строки журнала}}",
  "bug_report_include_logs": "Включить диагностические журналы",
  "bug_report_include_logs_subtitle":
      "Очищаются на вашем устройстве: токены, пароли и ключи скрываются.",
  "bug_report_no_logs": "(журналов пока нет)",
  "bug_report_prepare_error": "Не удалось подготовить отчёт.",
  "bug_report_preparing": "Подготовка…",
  "bug_report_preview_logs":
      "{count, plural, one{Посмотреть {count} строку журнала} few{Посмотреть {count} строки журнала} many{Посмотреть {count} строк журнала} other{Посмотреть {count} строки журнала}}",
  "bug_report_row_subtitle": "Опишите проблему и приложите очищенные журналы",
  "bug_report_shake_subtitle":
      "Открывать экран отчёта при встряхивании телефона",
  "bug_report_shake_title": "Встряхнуть, чтобы сообщить о проблеме",
  "bug_report_share": "Поделиться отчётом",
  "bug_report_share_subject": "Отчёт о проблеме в Parallax",
  "bug_report_title": "Сообщить о проблеме",
  "catch_up_banner":
      "{count, plural, one{Кратко о {count} непрочитанном сообщении} few{Кратко о {count} непрочитанных сообщениях} many{Кратко о {count} непрочитанных сообщениях} other{Кратко о {count} непрочитанного сообщения}}",
  "catch_up_empty_highlights":
      "Ни упоминаний, ни вопросов, ни опросов: просто беседа.",
  "catch_up_media_and_links":
      "Отправлено: медиа {media} · {links, plural, one{{links} ссылка} few{{links} ссылки} many{{links} ссылок} other{{links} ссылки}}",
  "catch_up_most_active": "Самые активные: {senders}",
  "catch_up_privacy_note":
      "Сводка создана на вашем устройстве. На сервер ничего не отправлялось.",
  "catch_up_section_mentions": "Упоминания о вас",
  "catch_up_section_polls": "Опросы",
  "catch_up_section_questions": "Вопросы",
  "catch_up_section_threads": "Активные ветки",
  "catch_up_sheet_title": "Кратко · {room}",
  "catch_up_summary_counts":
      "{messages, plural, one{{messages} непрочитанное сообщение} few{{messages} непрочитанных сообщения} many{{messages} непрочитанных сообщений} other{{messages} непрочитанного сообщения}} от {senders, plural, one{{senders} человека} few{{senders} человек} many{{senders} человек} other{{senders} человека}}.",
  "catch_up_thread_replies":
      "{snippet} ({count, plural, one{{count} ответ} few{{count} ответа} many{{count} ответов} other{{count} ответа}})",
  "chat_export_confirm_action": "Экспортировать",
  "chat_export_confirm_body":
      "Экспортированный файл содержит открытый текст и больше не защищён сквозным шифрованием. Прочитать его сможет любой, кто его получит. Продолжить?",
  "chat_export_confirm_title": "Экспорт не зашифрован",
  "chat_export_error": "Не удалось экспортировать чат. Попробуйте ещё раз.",
  "chat_export_exporting": "Экспорт…",
  "chat_export_format_heading": "Формат",
  "chat_export_format_html": "HTML с оформлением (.html)",
  "chat_export_format_text": "Простой текст (.txt)",
  "chat_export_format_zip": "ZIP с медиа (.zip)",
  "chat_export_format_zip_subtitle": "Включает до 50 фото, видео и файлов",
  "chat_export_html_meta":
      "Экспортировано: {time} · {count, plural, one{{count} сообщение} few{{count} сообщения} many{{count} сообщений} other{{count} сообщения}}",
  "chat_export_html_title": "{room} — экспорт из Parallax",
  "chat_export_html_warning":
      "Этот экспорт содержит незашифрованный текст. Храните его в надёжном месте.",
  "chat_export_intro":
      "Экспортировать чат в файл, который можно сохранить или отправить: {room}.",
  "chat_export_last_n": "Последние {count}",
  "chat_export_no_messages": "Нет сообщений для экспорта.",
  "chat_export_text_exported": "Экспортировано: {time}",
  "chat_export_text_header": "Экспорт чата из Parallax",
  "chat_export_text_messages": "Сообщений: {count}",
  "chat_export_text_room": "Комната: {room}",
  "chat_export_text_warning":
      "ВНИМАНИЕ: этот экспорт содержит незашифрованный текст. Храните его в надёжном месте.",
  "chat_export_this_room": "эта комната",
  "chat_export_tile_subtitle":
      "Сохранить беседу в формате текста, HTML или ZIP",
  "chat_export_title": "Экспорт чата",
  "chat_export_warning":
      "Экспорт содержит незашифрованный текст. Храните файл в надёжном месте: любой, кто его получит, сможет прочитать беседу.",
  "chat_lock_biometric_failed":
      "Не удалось разблокировать по биометрии. Используйте PIN.",
  "chat_lock_biometric_reason": "Разблокировать чат",
  "chat_lock_chat_locked": "Чат заблокирован",
  "chat_lock_lock_chat": "Заблокировать чат",
  "chat_lock_locked_row_subtitle":
      "Содержимое скрыто; разблокируйте, чтобы прочитать",
  "chat_lock_locked_subtitle": "Этот чат заблокирован",
  "chat_lock_pin_label": "PIN",
  "chat_lock_setup_first":
      "Сначала настройте PIN для блокировки приложения в разделе «Настройки → Безопасность».",
  "chat_lock_setup_hint":
      "Чтобы блокировать чаты, настройте PIN для блокировки приложения в разделе «Настройки → Безопасность».",
  "chat_lock_unlock": "Разблокировать",
  "chat_lock_unlock_biometrics": "Разблокировать по биометрии",
  "chat_lock_unlocked_row_subtitle":
      "Запрашивать биометрию или PIN при открытии",
  "chat_lock_unlocking": "Разблокировка…",
  "chat_lock_wrong_pin": "Неверный PIN. Попробуйте ещё раз.",
  "gif_animated_emoji": "Анимированные эмодзи",
  "gif_catalog_unavailable": "Каталог GIF недоступен в этой сборке.",
  "gif_clear_search": "Очистить поиск",
  "gif_footer_hint": "Нажмите, чтобы отправить · работает офлайн",
  "gif_licenses_title": "Лицензии на изображения GIF",
  "gif_no_matches": "Нет реакций по запросу «{query}».",
  "gif_reactions_count":
      "{count, plural, one{{count} реакция} few{{count} реакции} many{{count} реакций} other{{count} реакции}}",
  "gif_search_hint": "Поиск анимированных эмодзи",
  "gif_semantics_label": "GIF: {label}",
  "gif_send_error": "Не удалось отправить этот GIF.",
  "link_preview_close_fullscreen": "Закрыть полноэкранное видео",
  "link_preview_encrypted_subtitle":
      "Отключено по умолчанию. Если включить, ваш домашний сервер сможет видеть ссылки в зашифрованных сообщениях.",
  "link_preview_encrypted_title": "Предпросмотр ссылок в зашифрованных чатах",
  "link_preview_fullscreen_video": "Видео на весь экран",
  "link_preview_pause_video": "Приостановить видео",
  "link_preview_play_video": "Воспроизвести видео",
  "link_preview_semantics": "Предпросмотр ссылки: {title}",
  "link_preview_settings_title": "Предпросмотр ссылок",
  "link_preview_show_subtitle":
      "Показывать заголовок и изображение страницы для ссылок в сообщениях. Данные загружает ваш домашний сервер, а не телефон.",
  "link_preview_show_title": "Показывать предпросмотр ссылок",
  "link_preview_video_error":
      "Не удалось воспроизвести это видео. Откройте ссылку.",
  "theme_custom_automatic": "Автоматически",
  "theme_custom_automatic_note":
      "В автоматическом режиме выбирается чёрный или белый, в зависимости от того, что лучше читается.",
  "theme_custom_brightness": "Яркость",
  "theme_custom_bubble_colours_title": "Цвета пузырей",
  "theme_custom_bubble_heading": "Пузырь",
  "theme_custom_hex_colour": "HEX-код цвета",
  "theme_custom_hex_error": "Используйте формат #RRGGBB",
  "theme_custom_hue": "Оттенок",
  "theme_custom_preview_incoming": "Суббота в силе?",
  "theme_custom_preview_outgoing": "Да! До встречи в 10 👋",
  "theme_custom_preview_time": "9:41 AM",
  "theme_custom_room_sync_note":
      "Для: {room}. Цвета синхронизируются на всех ваших устройствах.",
  "theme_custom_saturation": "Насыщенность",
  "theme_custom_save_colours_error":
      "Не удалось сохранить цвета. Попробуйте ещё раз.",
  "theme_custom_sender_changed_background": "{sender} меняет фон чата",
  "theme_custom_sender_changed_colours": "{sender} меняет цвета чата",
  "theme_custom_sender_changed_theme": "{sender} меняет тему чата",
  "theme_custom_sender_removed_theme": "{sender} удаляет тему чата",
  "theme_custom_text_heading": "Текст",
  "theme_custom_their_messages": "Сообщения собеседника",
  "theme_custom_theme_colour": "Цвет темы",
  "theme_custom_you_changed_background": "Вы изменили фон чата",
  "theme_custom_you_changed_colours": "Вы изменили цвета чата",
  "theme_custom_you_changed_theme": "Вы изменили тему чата",
  "theme_custom_you_removed_theme": "Вы удалили тему чата",
  "theme_custom_your_messages": "Ваши сообщения",
  "msg_fonts_default": "По умолчанию",
  "msg_fonts_title": "Шрифт сообщений",
  "msg_fonts_description":
      "Ваши сообщения отправляются этим шрифтом. Его видят пользователи Parallax; в других приложениях отображается шрифт по умолчанию.",
  "msg_history_removed_by": "Кто удалил: {remover}",
  "msg_history_removed": "Удалено",
  "msg_history_deleted_title": "Удалённое сообщение",
  "msg_history_edit_title": "История изменений",
  "msg_history_empty": "На этом устройстве нет более ранней версии.",
  "msg_history_original": "Оригинал",
  "msg_history_edited": "Изменено",
  "msg_requests_separate_title": "Отдельные запросы на переписку",
  "msg_requests_separate_subtitle":
      "Просматривайте приглашения от незнакомых отправителей в отдельном разделе входящих",
  "msg_requests_accept_error": "Не удалось принять приглашение.",
  "msg_requests_decline_error": "Не удалось отклонить приглашение.",
  "msg_requests_title": "Запросы на переписку",
  "msg_requests_empty_title": "Нет запросов на переписку",
  "msg_requests_empty_body":
      "Здесь появляются приглашения от людей, с которыми у вас нет общих комнат.",
  "msg_requests_invited_chat": "Приглашение в чат",
  "msg_requests_invited_join": "Приглашение присоединиться",
  "msg_requests_from_sender": "От {sender}",
  "msg_requests_from_unknown": "От неизвестного отправителя",
  "msg_requests_hidden_hint":
      "Аватар и отправитель скрыты. Коснитесь аватара, чтобы показать их.",
  "msg_requests_decline_block": "Отклонить и заблокировать",
  "reminders_notification_title": "Напоминание",
  "reminders_notification_default_body": "Вы просили напомнить",
  "reminders_title": "Напоминания",
  "reminders_channel_description": "Заданные вами напоминания о сообщениях",
  "reminders_action_remind_me": "Напомнить…",
  "reminders_pending_summary":
      "{count, plural, =0{Нет ожидающих напоминаний} one{{count} ожидает} few{{count} ожидают} many{{count} ожидают} other{{count} ожидают}}",
  "reminders_sheet_title": "Напомнить об этом сообщении",
  "reminders_in_20_min": "Через 20 минут",
  "reminders_in_1_hour": "Через 1 час",
  "reminders_in_3_hours": "Через 3 часа",
  "reminders_tomorrow_morning": "Завтра утром",
  "reminders_pick_date_time": "Выбрать дату и время…",
  "reminders_set_confirmation": "Напоминание установлено.",
  "reminders_due_now": "Пора",
  "reminders_in_minutes":
      "{count, plural, one{Через {count} мин} few{Через {count} мин} many{Через {count} мин} other{Через {count} мин}}",
  "reminders_in_hours":
      "{count, plural, one{Через {count} ч} few{Через {count} ч} many{Через {count} ч} other{Через {count} ч}}",
  "reminders_empty":
      "Напоминаний пока нет.\nУдерживайте сообщение и выберите «Напомнить».",
  "reminders_fallback_title": "Напоминание о сообщении",
  "retention_this_room": "эта комната",
  "retention_title": "Исчезающие сообщения",
  "retention_subtitle_after": "Срок хранения сообщений: {duration}",
  "retention_banner_text": "Исчезающие сообщения: {duration}",
  "retention_duration_days":
      "{count, plural, one{{count} день} few{{count} дня} many{{count} дней} other{{count} дня}}",
  "retention_duration_hours":
      "{count, plural, one{{count} час} few{{count} часа} many{{count} часов} other{{count} часа}}",
  "retention_duration_minutes":
      "{count, plural, one{{count} минута} few{{count} минуты} many{{count} минут} other{{count} минуты}}",
  "retention_load_error": "Не удалось прочитать текущую настройку.",
  "retention_custom_hours_error": "Введите количество часов от 1 до 8760.",
  "retention_save_error":
      "Не удалось сохранить. Проверьте свои права и попробуйте снова.",
  "retention_room_intro": "Сообщения в {room} исчезают через выбранное время.",
  "retention_custom": "Своё значение",
  "retention_hours_label": "Часы",
  "retention_hours_suffix": "ч",
  "retention_disclaimer":
      "Полное исчезновение сообщений не гарантируется. Домашний сервер удаляет старые события, а Parallax скрывает их здесь, но копии могут остаться в других клиентах, на федеративных серверах и снимках экрана. Не полагайтесь на эту функцию для важных секретов.",
  "stories_not_signed_in": "Вход не выполнен",
  "stories_encryption_required":
      "Прежде чем публиковать историю, настройте шифрование.",
  "stories_my_story_room_name": "Моя история",
  "stories_session_changed": "Сеанс изменился",
  "stories_story_label": "История",
  "stories_write_first": "Сначала напишите историю.",
  "stories_your_story": "Ваша история",
  "stories_pick_photo_error": "Не удалось выбрать это фото.",
  "stories_empty_post_error": "Сначала напишите историю или добавьте фото.",
  "stories_post_error": "Не удалось опубликовать историю. Попробуйте снова.",
  "stories_new_title": "Новая история",
  "stories_hint": "Поделитесь моментом…",
  "stories_remove_photo": "Убрать фото",
  "stories_add_photo": "Добавить фото",
  "stories_privacy_note":
      "Истории исчезают через 24 часа. Они защищены сквозным шифрованием и видны только тем, с кем вы ими поделились.",
  "stories_posting": "Публикация…",
  "stories_post_button": "Опубликовать историю",
  "stories_add_story": "Добавить историю",
  "stories_title": "Истории",
  "stories_toggle_subtitle":
      "Показывать фото и тексты за 24 часа вверху списка входящих",
  "stories_load_error": "Не удалось загрузить истории.",
  "stories_no_active": "Нет активных историй",
  "transcription_unavailable":
      "Расшифровка речи на устройстве здесь недоступна.",
  "transcription_mic_permission_needed":
      "Распознаванию речи Android нужен доступ к микрофону, хотя ничего не записывается.",
  "transcription_no_recognizer":
      "На этом устройстве нет встроенного распознавания речи.",
  "transcription_no_speech": "Речь не распознана.",
  "transcription_language_unavailable": "{reason}. Попробуйте немного позже.",
  "transcription_language_fallback": "Этот язык недоступен",
  "transcription_failed": "Не удалось расшифровать это голосовое сообщение.",
  "transcription_transcribe": "Расшифровать",
  "transcription_working": "Расшифровка речи…",
  "transcription_semantics_label": "Текст сообщения: {text}",
  "translation_unavailable": "Перевод на устройстве здесь недоступен.",
  "translation_detect_failed": "Не удалось определить язык.",
  "translation_no_result": "Перевод не получен.",
  "translation_failed": "Не удалось перевести.",
  "translation_lang_en": "Английский",
  "translation_lang_es": "Испанский",
  "translation_lang_fr": "Французский",
  "translation_lang_de": "Немецкий",
  "translation_lang_pt": "Португальский",
  "translation_lang_it": "Итальянский",
  "translation_lang_nl": "Нидерландский",
  "translation_lang_ja": "Японский",
  "translation_lang_zh": "Китайский",
  "translation_lang_ru": "Русский",
  "translation_lang_ar": "Арабский",
  "translation_lang_hi": "Хинди",
  "translation_translate": "Перевести",
  "translation_consent_title": "Перевод на устройстве",
  "translation_consent_body":
      "Перевод полностью выполняется на вашем телефоне. При первом переводе на новый язык загружается небольшая модель (~30 МБ). Ваши сообщения никогда не покидают устройство.",
  "translation_failed_retry": "Не удалось перевести. Попробуйте снова.",
  "translation_into": "На",
  "translation_working": "Перевод…",
  "user_status_expiry_never": "Не очищать",
  "user_status_expiry_1_hour": "1 час",
  "user_status_expiry_4_hours": "4 часа",
  "user_status_expiry_today": "Сегодня",
  "user_status_label": "Статус",
  "user_status_set_prompt": "Добавьте статус или заметку",
  "user_status_title": "Ваш статус",
  "user_status_hint": "Что происходит?",
  "user_status_clear_after": "Очистить через",
  "user_status_save": "Сохранить статус",
  "widgets_host_title": "Приложения и виджеты",
  "widgets_host_count_summary":
      "{count, plural, =0{Интеграции и свои виджеты} one{{count} виджет} few{{count} виджета} many{{count} виджетов} other{{count} виджета}}",
  "widgets_host_this_room": "эта комната",
  "widgets_host_add_title": "Добавить виджет",
  "widgets_host_name_label": "Название",
  "widgets_host_url_label": "HTTPS URL",
  "widgets_host_personal_title": "Только для меня",
  "widgets_host_personal_subtitle": "Иначе виджет добавится для всех в комнате",
  "widgets_host_invalid_input": "Введите название и правильный HTTPS URL.",
  "widgets_host_add_error": "Не удалось добавить виджет. Проверьте свои права.",
  "widgets_host_remove_error": "Не удалось удалить виджет.",
  "widgets_host_empty":
      "Виджетов пока нет.\nДобавьте интеграцию или свой виджет кнопкой +.",
  "widgets_host_host_personal": "{host} · только для меня",
  "widgets_host_load_error": "Не удалось загрузить виджет.",
  "widgets_host_consent_room_title":
      "Разрешить этому виджету читать данные комнаты?",
  "widgets_host_consent_room_body":
      "Виджет «{name}» хочет взаимодействовать с этой комнатой. Давайте доступ только виджетам, которым доверяете.",
  "widgets_host_consent_openid_title": "Передать токен аккаунта этому виджету?",
  "widgets_host_consent_openid_body":
      "Виджет «{name}» запрашивает токен OpenID, который идентифицирует ваш аккаунт. Разрешайте это только виджетам, которым доверяете.",
  "widgets_host_deny": "Запретить",
  "widgets_host_allow": "Разрешить",
  "widgets_host_sandbox_banner":
      "Изолированный виджет — доступ закрыт, пока вы его не разрешите.",
  "live_loc_am": "AM",
  "live_loc_background_note":
      "Parallax продолжает делиться геопозицией в фоновом режиме и показывает уведомление, пока вы не остановите передачу или не истечёт время.",
  "live_loc_card_live_ends": "Геопозиция в реальном времени · до {time}",
  "live_loc_choose_duration":
      "Выберите, как долго делиться геопозицией в реальном времени.",
  "live_loc_date_time": "{day}/{month} {time}",
  "live_loc_disclaimer":
      "История вашей геопозиции сохранится в комнате и будет видна участникам после окончания сеанса.",
  "live_loc_duration_15m": "15 минут",
  "live_loc_duration_1h": "1 час",
  "live_loc_duration_8h": "8 часов",
  "live_loc_ended": "Передача геопозиции завершена",
  "live_loc_ends_at": "До {time}",
  "live_loc_first_and_others":
      "{count, plural, one{{name} и ещё {count}} few{{name} и ещё {count}} many{{name} и ещё {count}} other{{name} и ещё {count}}}",
  "live_loc_gps_disabled":
      "Включите GPS, чтобы пользоваться функциями геопозиции.",
  "live_loc_marker_last": "Последняя известная геопозиция: {name}",
  "live_loc_marker_live": "Геопозиция в реальном времени: {name}",
  "live_loc_name_you": "{name} (вы)",
  "live_loc_no_maps_app":
      "Нет приложения, которое может открыть эту геопозицию.",
  "live_loc_no_permission":
      "У вас нет прав делиться геопозицией в реальном времени в этой комнате",
  "live_loc_nobody_sharing": "Никто не делится геопозицией",
  "live_loc_notif_channel": "Передача геопозиции в реальном времени",
  "live_loc_notif_text": "Откройте Parallax, чтобы прекратить передачу.",
  "live_loc_notif_title":
      "Parallax передаёт вашу геопозицию в реальном времени",
  "live_loc_on_the_map": "На карте",
  "live_loc_open_in_maps": "Открыть в картах",
  "live_loc_open_settings": "Открыть настройки",
  "live_loc_others_sharing":
      "{count, plural, one{Ещё {count} человек делится геопозицией} few{Ещё {count} человека делятся геопозицией} many{Ещё {count} человек делятся геопозицией} other{Ещё {count} человека делятся геопозицией}}",
  "live_loc_people_count":
      "{count, plural, one{{count} человек} few{{count} человека} many{{count} человек} other{{count} человека}}",
  "live_loc_people_sharing":
      "{count, plural, one{{count} человек делится геопозицией в реальном времени} few{{count} человека делятся геопозицией в реальном времени} many{{count} человек делятся геопозицией в реальном времени} other{{count} человека делятся геопозицией в реальном времени}}",
  "live_loc_permission_denied":
      "Parallax нужен доступ к вашей геопозиции, чтобы делиться ею в реальном времени. Разрешите доступ в появившемся запросе и попробуйте снова.",
  "live_loc_permission_denied_forever":
      "У Parallax нет разрешения на доступ к вашей геопозиции. Его можно включить в настройках.",
  "live_loc_permission_unavailable":
      "Parallax не удалось определить вашу геопозицию. Попробуйте позже.",
  "live_loc_pm": "PM",
  "live_loc_send_retrying":
      "Не удалось отправить геопозицию. Повторяем попытку…",
  "live_loc_share_action": "Делиться геопозицией",
  "live_loc_shared_other_device": "Передаётся с другого устройства",
  "live_loc_show_on_map": "Показать геопозицию в реальном времени на карте",
  "live_loc_start_error":
      "Не удалось начать передачу геопозиции. Проверьте подключение и попробуйте снова.",
  "live_loc_starting": "Запуск передачи геопозиции…",
  "live_loc_stop": "Остановить",
  "live_loc_stop_error":
      "Не удалось остановить передачу геопозиции. Проверьте подключение и попробуйте снова.",
  "live_loc_stop_sharing": "Прекратить передачу",
  "live_loc_title": "Геопозиция в реальном времени",
  "live_loc_tomorrow_time": "завтра {time}",
  "live_loc_two_sharers": "{first} и {second}",
  "live_loc_until_time": "До {time}",
  "live_loc_updated_and_ends": "{updated} · до {time}",
  "live_loc_updated_days_ago": "Обновлено {count} дн. назад",
  "live_loc_updated_hours_ago": "Обновлено {count} ч назад",
  "live_loc_updated_just_now": "Обновлено только что",
  "live_loc_updated_min_ago": "Обновлено {count} мин назад",
  "live_loc_waiting": "Ожидание геопозиции…",
  "live_loc_you_are_sharing": "Вы делитесь геопозицией в реальном времени",
  "notifs_audio": "Аудио",
  "notifs_call_started": "Звонок начался",
  "notifs_channel_calls": "Звонки",
  "notifs_channel_calls_desc": "Входящие звонки",
  "notifs_channel_messages_desc": "Сообщения и упоминания",
  "notifs_check_battery_error":
      "Не удалось прочитать состояние оптимизации батареи.",
  "notifs_check_battery_exempt":
      "Оптимизация батареи не действует на Parallax.",
  "notifs_check_battery_fix": "Исключить",
  "notifs_check_battery_na": "На этой платформе нет оптимизации батареи.",
  "notifs_check_battery_restricted":
      "Android может остановить Parallax в фоновом режиме.",
  "notifs_check_battery_title": "Оптимизация батареи",
  "notifs_check_connection_fix": "Запустить",
  "notifs_check_connection_na": "Не применяется на этой платформе.",
  "notifs_check_connection_running": "Фоновое подключение работает.",
  "notifs_check_connection_stopped": "Фоновое подключение не работает.",
  "notifs_check_connection_title": "Фоновое подключение",
  "notifs_check_permission_allowed": "Уведомления разрешены.",
  "notifs_check_permission_blocked": "Уведомления Parallax заблокированы.",
  "notifs_check_permission_error": "Не удалось прочитать состояние разрешения.",
  "notifs_check_permission_fix": "Разрешить",
  "notifs_check_permission_platform":
      "На этом устройстве управляется платформой.",
  "notifs_check_permission_title": "Разрешение на уведомления",
  "notifs_check_pushers_count":
      "{count, plural, one{На домашнем сервере зарегистрирован {count} push-клиент.} few{На домашнем сервере зарегистрировано {count} push-клиента.} many{На домашнем сервере зарегистрировано {count} push-клиентов.} other{На домашнем сервере зарегистрировано {count} push-клиента.}}",
  "notifs_check_pushers_error":
      "Не удалось связаться с домашним сервером, чтобы получить список push-клиентов.",
  "notifs_check_pushers_none":
      "Push-клиенты не зарегистрированы — уведомления доставляет встроенное подключение.",
  "notifs_check_pushers_signed_out": "Войдите, чтобы проверить push-клиенты.",
  "notifs_check_pushers_title": "Push-клиенты домашнего сервера",
  "notifs_conversation": "Переписка",
  "notifs_copy_code": "Копировать код",
  "notifs_copy_number": "Копировать номер",
  "notifs_file": "Файл",
  "notifs_image": "Изображение",
  "notifs_incoming_call": "Входящий звонок",
  "notifs_invited_chat": "{sender} приглашает вас в чат",
  "notifs_invited_room": "{sender} приглашает вас в {room}",
  "notifs_location": "📍 Геопозиция",
  "notifs_locked_chat": "Заблокированный чат",
  "notifs_mark_as_read": "Отметить как прочитанное",
  "notifs_me": "Я",
  "notifs_missed_call": "Пропущенный звонок",
  "notifs_poll": "Опрос",
  "notifs_poll_ended": "Опрос завершён",
  "notifs_poll_question": "Опрос: {question}",
  "notifs_privacy_note":
      "Push-уведомления содержат только ID комнаты и события. Parallax загружает и расшифровывает каждое сообщение на этом устройстве, прежде чем показать его. На защищённом экране блокировки Android скрывает содержимое уведомлений, если в настройках системы вы выбрали скрывать конфиденциальные уведомления.",
  "notifs_quick_reply": "Быстрый ответ",
  "notifs_quick_reply_failed":
      "Не удалось отправить ответ. Откройте комнату, чтобы попробовать снова.",
  "notifs_quick_reply_pending":
      "Ответ ещё не отправлен. Откройте Parallax, чтобы отправить его.",
  "notifs_reacted_with": "Реакция: {reaction}",
  "notifs_save_error": "Не удалось сохранить настройки уведомлений.",
  "notifs_show_content_subtitle":
      "Отправитель, текст сообщения и название комнаты. Если выключено, уведомления сообщают только о новом сообщении.",
  "notifs_show_content_title": "Показывать содержимое сообщений",
  "notifs_show_media_subtitle":
      "Фото, стикеры и миниатюры видео, загруженные и расшифрованные на этом устройстве.",
  "notifs_show_media_title": "Показывать предпросмотр медиа в уведомлениях",
  "notifs_someone": "Кто-то",
  "notifs_started_live_location":
      "Начата передача геопозиции в реальном времени",
  "notifs_sticker": "Стикер",
  "notifs_summary_count":
      "{count, plural, one{{count} уведомление} few{{count} уведомления} many{{count} уведомлений} other{{count} уведомления}}",
  "notifs_test_body": "Если вы это видите, уведомления работают.",
  "notifs_test_channel_desc":
      "Тестовые уведомления с экрана устранения неполадок",
  "notifs_test_channel_name": "Проверка неполадок",
  "notifs_test_title": "Тестовое уведомление Parallax",
  "notifs_troubleshoot_intro":
      "Проверка в реальном времени: как это устройство получает уведомления.",
  "notifs_troubleshoot_rerun": "Повторить проверку",
  "notifs_troubleshoot_send_test": "Отправить тестовое уведомление",
  "notifs_troubleshoot_sending": "Отправка…",
  "notifs_troubleshoot_subtitle":
      "Проверить разрешения, фоновую синхронизацию и push-клиенты",
  "notifs_troubleshoot_title": "Устранение неполадок с уведомлениями",
  "notifs_unavailable_note":
      "Настройки уведомлений недоступны на этом устройстве.",
  "notifs_verification_request": "Запрос на подтверждение",
  "notifs_video": "Видео",
  "notifs_voice_message": "Голосовое сообщение",
  "platform_accept_invitation": "Принять приглашение",
  "platform_cant_open_link": "Parallax не может открыть эту ссылку.",
  "platform_chat_unavailable": "Этот чат больше недоступен.",
  "platform_direct_chat": "Личный чат",
  "platform_encrypted": "Зашифровано",
  "platform_files_unreadable": "Не удалось прочитать эти файлы.",
  "platform_invalid_matrix_link":
      "Введите ссылку matrix.to или matrix: на комнату или человека.",
  "platform_invite_accept_error":
      "Не удалось принять приглашение. Попробуйте снова.",
  "platform_join_error":
      "Не удалось присоединиться к этой комнате. Проверьте подключение и попробуйте снова.",
  "platform_join_forbidden":
      "Вы не можете присоединиться к этой комнате. Возможно, нужно приглашение.",
  "platform_join_not_found": "Эту комнату не удалось найти с вашего сервера.",
  "platform_join_room": "Войти в комнату",
  "platform_join_space": "Присоединиться к пространству",
  "platform_join_timeout":
      "Вход занимает больше времени, чем обычно. Комната появится в списке, когда ваш сервер подтвердит его.",
  "platform_link_label": "Ссылка",
  "platform_link_own_account":
      "Эта ссылка ведёт на вашу собственную учётную запись.",
  "platform_link_points_to_message":
      "Эта ссылка ведёт на сообщение в этой комнате.",
  "platform_links_and_sharing": "Ссылки и обмен",
  "platform_mark_read_error": "Не удалось отметить эту беседу как прочитанную.",
  "platform_marked_as_read": "Отмечено как прочитанное.",
  "platform_matrix_user": "Пользователь Matrix",
  "platform_member_count":
      "{count, plural, one{{count} участник} few{{count} участника} many{{count} участников} other{{count} участника}}",
  "platform_no_rooms_match": "Нет комнат по запросу «{query}».",
  "platform_no_rooms_yet":
      "Комнат пока нет. Сначала присоединитесь к беседе или начните новую.",
  "platform_open_matrix_link": "Открыть ссылку Matrix",
  "platform_open_matrix_link_subtitle":
      "Вставьте ссылку на комнату, сообщение или пользователя",
  "platform_room_alias_unsupported":
      "В этом сеансе нельзя открывать адреса комнат.",
  "platform_room_fallback": "Комната",
  "platform_room_invite_only":
      "В эту комнату можно войти только по приглашению, поэтому без него войти может не получиться.",
  "platform_room_invited": "Вас пригласили в эту комнату.",
  "platform_room_link": "Ссылка на комнату",
  "platform_room_not_found":
      "Не удалось найти {room}. Проверьте адрес или повторите попытку позже.",
  "platform_search_rooms": "Поиск комнат",
  "platform_send_another_room": "Или отправить в другую комнату",
  "platform_send_to_room": "Отправить в комнату",
  "platform_send_to_target": "Отправить: {room}",
  "platform_share_dropped_size":
      "{count, plural, one{Пропущен {count} объект: размер файла не более 100 МБ, за один раз до {max}.} few{Пропущено {count} объекта: размер файла не более 100 МБ, за один раз до {max}.} many{Пропущено {count} объектов: размер файла не более 100 МБ, за один раз до {max}.} other{Пропущено {count} объекта: размер файла не более 100 МБ, за один раз до {max}.}}",
  "platform_share_dropped_unreadable":
      "{count, plural, one{{count} объект не удалось прочитать, он будет пропущен.} few{{count} объекта не удалось прочитать, они будут пропущены.} many{{count} объектов не удалось прочитать, они будут пропущены.} other{{count} объекта не удалось прочитать, они будут пропущены.}}",
  "platform_share_files":
      "{count, plural, one{{count} файл} few{{count} файла} many{{count} файлов} other{{count} файла}}",
  "platform_share_partial_error": "Некоторыми объектами не удалось поделиться.",
  "platform_share_photos":
      "{count, plural, one{{count} фотография} few{{count} фотографии} many{{count} фотографий} other{{count} фотографии}}",
  "platform_share_room_error":
      "Не удалось отправить в {room}. Попробуйте ещё раз.",
  "platform_share_too_large":
      "Размер отправляемых файлов не должен превышать 100 МБ.",
  "platform_share_unreadable": "Не удалось прочитать ничего из отправленного.",
  "platform_share_videos":
      "{count, plural, one{{count} видео} few{{count} видео} many{{count} видео} other{{count} видео}}",
  "platform_sharing_desc_android":
      "Отправляйте фото, видео, файлы и текст в Parallax из других приложений. В меню «Поделиться» Android предлагает ваши недавние чаты, если не задан PIN для блокировки экрана. Ссылки matrix.to и matrix: тоже открываются здесь.",
  "platform_sharing_desc_apple":
      "На iPhone и iPad отправляйте фото, видео, файлы и текст в Parallax через меню «Поделиться». На Mac отправка перетаскиванием пока недоступна. Ссылки matrix.to и matrix: открываются здесь на всех этих устройствах.",
  "platform_sharing_desc_windows":
      "Отправляйте фото, видео, файлы и текст в Parallax, перетаскивая их в окно или открывая с помощью Parallax. Недавние чаты отображаются в списке переходов на панели задач, если не задан PIN для блокировки экрана. Ссылки matrix.to и matrix: тоже открываются здесь.",
  "platform_space_link": "Ссылка на пространство",
  "platform_start_dm_error":
      "Не удалось начать эту беседу. Попробуйте ещё раз.",
  "platform_up_android_only": "UnifiedPush доступен только на Android.",
  "platform_up_choose_distributor":
      "Выберите дистрибьютор UnifiedPush и снова включите push-уведомления.",
  "platform_up_distributor_removed":
      "Выбранный дистрибьютор UnifiedPush больше не установлен. Выберите другой.",
  "platform_up_endpoint_timeout":
      "Дистрибьютор не предоставил push-адрес за 30 секунд. Откройте его, убедитесь, что он подключён, и попробуйте ещё раз.",
  "platform_up_fcm_distributor": "Дистрибьютор FCM",
  "platform_up_gateway_unreachable":
      "Не удалось связаться с {host}, чтобы проверить шлюз Matrix. Проверьте соединение или введите URL шлюза вручную.",
  "platform_up_invalid_endpoint": "Дистрибьютор вернул недопустимый адрес.",
  "platform_up_no_distributor":
      "Дистрибьютор UnifiedPush не установлен. Установите его, например ntfy, и попробуйте ещё раз.",
  "platform_up_no_gateway":
      "Сервер вашего дистрибьютора не предоставляет шлюз Matrix. Введите URL шлюза Matrix (например, https://matrix.gateway.unifiedpush.org/_matrix/push/v1/notify) и попробуйте ещё раз.",
  "platform_up_non_https":
      "Дистрибьютор предоставил адрес без HTTPS. Введите HTTPS-URL шлюза Matrix вручную.",
  "platform_up_reg_action_required":
      "Дистрибьютор требует вашего внимания (например, нужно войти). Откройте его и попробуйте ещё раз.",
  "platform_up_reg_failed":
      "Дистрибьютор не смог зарегистрировать Parallax. Попробуйте ещё раз.",
  "platform_up_reg_network":
      "Дистрибьютор не смог выполнить регистрацию: нет подключения к сети. Попробуйте ещё раз, когда появится соединение.",
  "platform_up_reg_vapid":
      "Этому дистрибьютору нужны ключи VAPID, которые шлюзы Matrix не используют. Выберите другой дистрибьютор.",
  "platform_up_turned_off": "Push-уведомления отключены.",
  "platform_up_unregistered":
      "Дистрибьютор UnifiedPush удалил регистрацию Parallax. Снова включите push-уведомления, чтобы зарегистрироваться повторно.",
  "platform_window_maximize": "Развернуть",
  "platform_window_minimize": "Свернуть",
  "platform_window_restore": "Восстановить",
  "scheduled_am": "AM",
  "scheduled_cancel_dialog_body": "Оно не будет отправлено.",
  "scheduled_cancel_dialog_title": "Отменить это запланированное сообщение?",
  "scheduled_cancel_message": "Отменить сообщение",
  "scheduled_cancelled": "Запланированное сообщение отменено.",
  "scheduled_count":
      "{count, plural, one{{count} запланированное сообщение} few{{count} запланированных сообщения} many{{count} запланированных сообщений} other{{count} запланированного сообщения}}",
  "scheduled_date_time": "{weekday}, {day} {month}, {time}",
  "scheduled_date_year_time": "{weekday}, {day} {month} {year}, {time}",
  "scheduled_duration_days":
      "{count, plural, one{{count} день} few{{count} дня} many{{count} дней} other{{count} дня}}",
  "scheduled_duration_hours":
      "{count, plural, one{{count} час} few{{count} часа} many{{count} часов} other{{count} часа}}",
  "scheduled_duration_minutes":
      "{count, plural, one{{count} минута} few{{count} минуты} many{{count} минут} other{{count} минуты}}",
  "scheduled_duration_seconds":
      "{count, plural, one{{count} секунда} few{{count} секунды} many{{count} секунд} other{{count} секунды}}",
  "scheduled_empty": "В этой комнате нет запланированных сообщений.",
  "scheduled_encrypted_list_note":
      "Зашифрованные сообщения были зашифрованы в момент планирования. Те, кто вошёл в комнату позже, не смогут их прочитать.",
  "scheduled_encrypted_note":
      "Шифруется сейчас. Те, кто войдёт в комнату после планирования, не смогут прочитать сообщение.",
  "scheduled_err_cant_reschedule":
      "Время отправки этого сообщения нельзя изменить с этого устройства.",
  "scheduled_err_empty": "Сначала напишите сообщение.",
  "scheduled_err_encryption_unavailable":
      "Шифрование сейчас недоступно, поэтому ничего не запланировано.",
  "scheduled_err_future": "Выберите время в будущем.",
  "scheduled_err_generic":
      "Не удалось запланировать это сообщение. Попробуйте ещё раз.",
  "scheduled_err_invalid_response":
      "Ваш домашний сервер дал неожиданный ответ. Прежде чем повторить попытку, проверьте список запланированных сообщений.",
  "scheduled_err_limited":
      "Ваш домашний сервер сейчас не принимает новые запланированные сообщения. Повторите попытку позже или отмените одно из ненужных.",
  "scheduled_err_max_delay":
      "Максимальный срок планирования на вашем домашнем сервере: {duration}.",
  "scheduled_err_no_edits": "Правки нельзя запланировать.",
  "scheduled_err_not_found": "Это сообщение уже отправлено или отменено.",
  "scheduled_err_not_in_room": "Вы больше не состоите в этой комнате.",
  "scheduled_err_probe_failed":
      "Не удалось проверить, поддерживает ли ваш домашний сервер запланированные сообщения.",
  "scheduled_err_reply_unavailable":
      "Сообщение, на которое вы отвечаете, больше недоступно.",
  "scheduled_err_reschedule_both":
      "Исходное сообщение уже отправлено, а новая копия всё ещё запланирована. Отмените её в списке.",
  "scheduled_err_reschedule_original_remaining":
      "Время изменено, но исходное сообщение всё ещё запланировано. Отмените его в списке.",
  "scheduled_err_sent_immediately":
      "Ваш домашний сервер сразу отправил это сообщение вместо того, чтобы запланировать его.",
  "scheduled_err_too_far":
      "Ваш домашний сервер не разрешает планировать так далеко вперёд. Выберите более раннее время.",
  "scheduled_err_unsupported":
      "Ваш домашний сервер не поддерживает запланированные сообщения.",
  "scheduled_err_within_year": "Выберите время в пределах года.",
  "scheduled_keep": "Оставить",
  "scheduled_message_fallback": "Запланированное сообщение",
  "scheduled_month_apr": "апр.",
  "scheduled_month_aug": "авг.",
  "scheduled_month_dec": "дек.",
  "scheduled_month_feb": "февр.",
  "scheduled_month_jan": "янв.",
  "scheduled_month_jul": "июл.",
  "scheduled_month_jun": "июн.",
  "scheduled_month_mar": "мар.",
  "scheduled_month_may": "мая",
  "scheduled_month_nov": "нояб.",
  "scheduled_month_oct": "окт.",
  "scheduled_month_sep": "сент.",
  "scheduled_next": "Следующее: {time}",
  "scheduled_pick_date_time": "Выбрать дату и время…",
  "scheduled_pm": "PM",
  "scheduled_preset_30m": "Через 30 минут",
  "scheduled_preset_monday": "Понедельник, 9:00",
  "scheduled_preset_tomorrow": "Завтра, 9:00",
  "scheduled_preset_tonight": "Сегодня вечером, 18:00",
  "scheduled_preset_too_far": "Дальше, чем разрешает ваш домашний сервер",
  "scheduled_preview_unavailable":
      "Предпросмотр сообщения недоступен на этом устройстве.",
  "scheduled_refresh_failed":
      "Не удалось обновить данные с домашнего сервера. Показано то, что сохранено на этом устройстве.",
  "scheduled_reschedule": "Изменить время",
  "scheduled_rescheduled_for": "Новое время отправки: {time}.",
  "scheduled_scheduled_for": "Запланировано: {time}.",
  "scheduled_send_at": "Время отправки",
  "scheduled_send_later": "Отправить позже",
  "scheduled_send_later_ellipsis": "Отправить позже…",
  "scheduled_send_now": "Отправить сейчас",
  "scheduled_send_on": "Дата отправки",
  "scheduled_sending_eyebrow": "Отправка",
  "scheduled_sent": "Сообщение отправлено.",
  "scheduled_title": "Запланированные сообщения",
  "scheduled_today_time": "Сегодня, {time}",
  "scheduled_tomorrow_time": "Завтра, {time}",
  "scheduled_unconfirmed": "Ещё не подтверждено вашим домашним сервером.",
  "scheduled_undo_seconds_short": "{seconds} с",
  "scheduled_undo_send_off_desc": "Сообщения отправляются сразу.",
  "scheduled_undo_send_on_desc":
      "{seconds, plural, one{Перед отправкой сообщения ждут {seconds} секунду, чтобы вы могли их отменить. Если вы выйдете из приложения, они отправятся сразу.} few{Перед отправкой сообщения ждут {seconds} секунды, чтобы вы могли их отменить. Если вы выйдете из приложения, они отправятся сразу.} many{Перед отправкой сообщения ждут {seconds} секунд, чтобы вы могли их отменить. Если вы выйдете из приложения, они отправятся сразу.} other{Перед отправкой сообщения ждут {seconds} секунды, чтобы вы могли их отменить. Если вы выйдете из приложения, они отправятся сразу.}}",
  "scheduled_undo_send_title": "Отмена отправки",
  "scheduled_weekday_fri": "Пт",
  "scheduled_weekday_mon": "Пн",
  "scheduled_weekday_sat": "Сб",
  "scheduled_weekday_sun": "Вс",
  "scheduled_weekday_thu": "Чт",
  "scheduled_weekday_tue": "Вт",
  "scheduled_weekday_wed": "Ср",
  "threads_account_changed":
      "Учётная запись изменилась. Откройте эту комнату заново.",
  "threads_browse_subtitle": "Просмотреть все ветки в этой комнате",
  "threads_empty_all":
      "В этой комнате пока нет веток. Начните ветку от любого сообщения.",
  "threads_empty_mine":
      "Вы пока не участвовали ни в одной ветке в этой комнате.",
  "threads_filter_all": "Все ветки",
  "threads_filter_mine": "Мои ветки",
  "threads_in_room_semantics": "Ветки: {room}",
  "threads_jump_to_latest": "К последним",
  "threads_jump_to_latest_error": "Не удалось загрузить последние сообщения.",
  "threads_jumped_to_message": "Выполнен переход к этому сообщению",
  "threads_load_error": "Не удалось загрузить ветки. Попробуйте ещё раз.",
  "threads_load_more": "Загрузить ещё ветки",
  "threads_load_more_error": "Не удалось загрузить больше веток.",
  "threads_open_semantics": "Открыть ветку, {count}",
  "threads_preview_audio": "Аудио",
  "threads_preview_file": "Файл",
  "threads_preview_image": "Изображение",
  "threads_preview_location": "Местоположение",
  "threads_preview_poll": "Опрос",
  "threads_preview_sticker": "Стикер",
  "threads_preview_video": "Видео",
  "threads_preview_voice": "Голосовое сообщение",
  "threads_reply_count":
      "{count, plural, one{{count} ответ} few{{count} ответа} many{{count} ответов} other{{count} ответа}}",
  "threads_search_clear_body":
      "Уже проиндексированные на этом устройстве сообщения будут удалены из индекса. Пока поиск на устройстве включён, новые сообщения будут индексироваться снова.",
  "threads_search_clear_button": "Очистить поисковый индекс",
  "threads_search_clear_error": "Не удалось очистить поисковый индекс.",
  "threads_search_clear_title": "Очистить поисковый индекс устройства?",
  "threads_search_eyebrow": "Поиск сообщений",
  "threads_search_off_body":
      "Поисковый индекс, сохранённый на этом устройстве, будет удалён. Зашифрованные сообщения больше не будут появляться в поиске.",
  "threads_search_off_title": "Отключить поиск на устройстве?",
  "threads_search_privacy_note":
      "Зашифрованные сообщения нельзя искать на сервере, поэтому Parallax хранит поисковый индекс сообщений, расшифрованных этим устройством. Индекс никогда не покидает это устройство. Как и хранилище сообщений Parallax, он хранится в незашифрованном виде в закрытом хранилище приложения и удаляется при выходе из учётной записи или отключении этой функции. Индексируются только сообщения, полученные, пока она включена.",
  "threads_search_toggle_error":
      "Не удалось изменить настройку поиска на устройстве.",
  "threads_search_toggle_subtitle":
      "Включить зашифрованные комнаты в поиск сообщений",
  "threads_search_toggle_title": "Поиск по истории на этом устройстве",
  "threads_search_turn_off": "Отключить",
  "threads_title": "Ветки",
  "threads_unable_to_decrypt": "🔒 Не удалось расшифровать это сообщение",
  "threads_unavailable": "Ветки недоступны для этой учётной записи.",
  "threads_unread_replies": "Непрочитанные ответы",
  "threads_unsupported":
      "Этот домашний сервер не предоставляет список веток. Откройте ветку из её сообщения в комнате.",
  "threads_weekday_fri": "Пт",
  "threads_weekday_mon": "Пн",
  "threads_weekday_sat": "Сб",
  "threads_weekday_sun": "Вс",
  "threads_weekday_thu": "Чт",
  "threads_weekday_tue": "Вт",
  "threads_weekday_wed": "Ср",
  "threads_yesterday": "Вчера",
  "composer_chat_effects": "Эффекты чата",
  "composer_create_link": "Создать ссылку",
  "composer_edit_link": "Изменить ссылку",
  "composer_effect_confetti_desc": "Отправляет сообщение с конфетти",
  "composer_effect_fireworks_desc": "Отправляет сообщение с фейерверком",
  "composer_effect_hearts_desc": "Отправляет сообщение с сердечками",
  "composer_effect_rainfall_desc": "Отправляет сообщение с дождём",
  "composer_effect_snowfall_desc": "Отправляет сообщение со снегопадом",
  "composer_effect_space_invaders_desc":
      "Отправляет сообщение с космическим эффектом",
  "composer_format_bold": "Полужирный",
  "composer_format_bullet_list": "Маркированный список",
  "composer_format_code_block": "Блок кода",
  "composer_format_indent": "Увеличить отступ",
  "composer_format_inline_code": "Код в строке",
  "composer_format_italic": "Курсив",
  "composer_format_link": "Добавить ссылку",
  "composer_format_numbered_list": "Нумерованный список",
  "composer_format_quote": "Цитата",
  "composer_format_strikethrough": "Зачёркнутый",
  "composer_format_underline": "Подчёркнутый",
  "composer_format_unindent": "Уменьшить отступ",
  "composer_link_invalid":
      "Введите действительную ссылку, начинающуюся с https://, http:// или mailto:.",
  "composer_link_text_label": "Текст",
  "composer_link_url_label": "Ссылка",
  "composer_remove_link": "Удалить ссылку",
  "composer_show_chat_effects": "Показывать эффекты чата",
  "composer_show_chat_effects_subtitle":
      "Воспроизводить анимацию, например конфетти, когда приходит сообщение вроде /confetti или 🎉. Не работает, пока на устройстве включено уменьшение движения.",
  "composer_slash_arg_message": "<сообщение>",
  "composer_slash_me_desc": "Показывает действие",
  "composer_slash_plain_desc":
      "Отправляет сообщение простым текстом, не обрабатывая его как Markdown",
  "composer_slash_prepend_emoticon_desc":
      "Добавляет {emoticon} в начало сообщения с простым текстом",
  "composer_slash_spoiler_desc": "Отправляет сообщение как спойлер",
  "composer_slash_unrecognised":
      "Неизвестная команда: /{command}. Чтобы сообщение начиналось с косой черты, введите в начале //.",
  "composer_slash_usage": "Использование: /{command} {args}",
  "reactions_account_changed_reopen_message":
      "Учётная запись изменилась. Откройте это сообщение заново.",
  "reactions_account_changed_reopen_room":
      "Учётная запись изменилась. Откройте эту комнату заново.",
  "reactions_add_reaction": "Добавить реакцию",
  "reactions_block_user": "Заблокировать пользователя",
  "reactions_block_user_subtitle":
      "Скрывать от вас будущие сообщения этого человека. Сообщения, уже сохранённые на этом устройстве, могут оставаться видимыми до перезагрузки комнаты.",
  "reactions_choose_rooms": "Выбрать комнаты",
  "reactions_could_not_load_message_retry":
      "Не удалось загрузить это сообщение. Нажмите, чтобы повторить.",
  "reactions_could_not_pin": "Не удалось закрепить это сообщение.",
  "reactions_could_not_remove_message": "Не удалось удалить это сообщение.",
  "reactions_could_not_unpin": "Не удалось открепить это сообщение.",
  "reactions_encrypted": "Зашифровано",
  "reactions_enter_reason": "Укажите причину…",
  "reactions_forward_account_changed":
      "Учётная запись изменилась. Перешлите сообщение ещё раз.",
  "reactions_forward_all_rooms": "Все комнаты",
  "reactions_forward_failed":
      "Не удалось переслать в {rooms}. Попробуйте ещё раз.",
  "reactions_forward_max_rooms":
      "Максимум комнат для одновременной пересылки: {max}.",
  "reactions_forward_more_count": "ещё {count}",
  "reactions_forward_no_matches": "Нет комнат, соответствующих вашему запросу.",
  "reactions_forward_no_rooms": "Пока нет комнат, в которые вы можете писать.",
  "reactions_forward_partial_failed":
      "{sentCount, plural, one{Не удалось переслать в {rooms}. Отправлено ещё в {sentCount} комнату. Попробуйте снова.} few{Не удалось переслать в {rooms}. Отправлено ещё в {sentCount} комнаты. Попробуйте снова.} many{Не удалось переслать в {rooms}. Отправлено ещё в {sentCount} комнат. Попробуйте снова.} other{Не удалось переслать в {rooms}. Отправлено ещё в {sentCount} комнаты. Попробуйте снова.}}",
  "reactions_forward_suggestions": "Рекомендации",
  "reactions_forward_title":
      "{count, plural, one{Переслать {count} сообщение} few{Переслать {count} сообщения} many{Переслать {count} сообщений} other{Переслать {count} сообщения}}",
  "reactions_forward_to_rooms":
      "{count, plural, one{Переслать в {count} комнату} few{Переслать в {count} комнаты} many{Переслать в {count} комнат} other{Переслать в {count} комнаты}}",
  "reactions_forwarded": "Переслано",
  "reactions_forwarded_count":
      "{count, plural, one{Переслано {count} сообщение} few{Переслано {count} сообщения} many{Переслано {count} сообщений} other{Переслано {count} сообщения}}",
  "reactions_forwarding": "Пересылка…",
  "reactions_load_failed":
      "Не удалось загрузить, кто поставил реакции. Числа выше получены с этого устройства.",
  "reactions_loading_message": "Загрузка сообщения…",
  "reactions_message_from": "Сообщение от {sender}",
  "reactions_message_not_available": "Сообщение недоступно",
  "reactions_no_details": "Подробностей об этой реакции пока нет.",
  "reactions_not_encrypted": "Не зашифровано",
  "reactions_pin": "Закрепить",
  "reactions_pinned_empty_subtitle":
      "Удерживайте сообщение и выберите «Закрепить», чтобы добавить его сюда.",
  "reactions_pinned_empty_title":
      "Закрепляйте важные сообщения, чтобы их было легко найти",
  "reactions_pinned_message": "Закреплённое сообщение",
  "reactions_pinned_message_of":
      "Закреплённое сообщение · {current} из {total}",
  "reactions_pinned_messages": "Закреплённые сообщения",
  "reactions_pinned_messages_title":
      "{count, plural, =0{Закреплённые сообщения} one{{count} закреплённое сообщение} few{{count} закреплённых сообщения} many{{count} закреплённых сообщений} other{{count} закреплённых сообщения}}",
  "reactions_pinned_options": "Параметры закреплённого сообщения",
  "reactions_preview_audio": "Аудио",
  "reactions_preview_file": "Файл",
  "reactions_preview_image": "Изображение",
  "reactions_preview_location": "Геопозиция",
  "reactions_preview_poll": "Опрос",
  "reactions_preview_sticker": "Стикер",
  "reactions_preview_undecryptable": "Не удалось расшифровать это сообщение",
  "reactions_preview_video": "Видео",
  "reactions_preview_voice": "Голосовое сообщение",
  "reactions_quick_mode_manual": "Вручную",
  "reactions_quick_mode_manual_desc": "Список, который вы составляете сами.",
  "reactions_quick_mode_most_used": "Самые частые",
  "reactions_quick_mode_most_used_desc":
      "Ваши самые частые реакции слева направо.",
  "reactions_quick_mode_recent": "Недавние",
  "reactions_quick_mode_recent_desc":
      "Сначала реакции, которые вы использовали недавно.",
  "reactions_quick_reactions": "Быстрые реакции",
  "reactions_quick_reactions_footer":
      "Ряд эмодзи, который появляется при удержании сообщения.",
  "reactions_reason_optional": "Причина (необязательно)",
  "reactions_remove_message_body":
      "Сообщение будет удалено для всех в комнате.",
  "reactions_remove_message_title": "Удалить сообщение?",
  "reactions_report_content": "Пожаловаться на содержимое",
  "reactions_report_helper":
      "Жалоба на это сообщение будет отправлена провайдеру вашего аккаунта. Он не сможет прочитать зашифрованные сообщения.",
  "reactions_report_reason_hint": "Причина жалобы на это содержимое",
  "reactions_report_send_failed":
      "Не удалось отправить жалобу. Попробуйте снова.",
  "reactions_report_submitted": "Жалоба отправлена",
  "reactions_report_submitted_block_failed":
      "Жалоба отправлена, но заблокировать пользователя не удалось.",
  "reactions_report_submitted_blocked":
      "Жалоба отправлена. Пользователь заблокирован.",
  "reactions_search_emoji": "Поиск эмодзи",
  "reactions_search_rooms": "Поиск комнат",
  "reactions_select_messages": "Выбрать сообщения",
  "reactions_selected_of_max": "Выбрано: {selected}, максимум {max}",
  "reactions_send_report": "Отправить жалобу",
  "reactions_sender_you": "{name} (вы)",
  "reactions_sending": "Отправка…",
  "reactions_title": "Реакции",
  "reactions_unable_to_decrypt_lock":
      "🔒 Не удалось расшифровать это сообщение",
  "reactions_unpin": "Открепить",
  "reactions_view_all": "Показать все",
  "rich_timeline_call": "Звонок",
  "rich_timeline_check_link_body":
      "Ссылка {text} ведёт на другой сайт: {target}\n\nПродолжить?",
  "rich_timeline_check_link_title": "Проверьте эту ссылку",
  "rich_timeline_copy_kind_code": "Код",
  "rich_timeline_copy_kind_ip": "IP-адрес",
  "rich_timeline_copy_kind_phone": "Номер телефона",
  "rich_timeline_copy_link": "Копировать ссылку на сообщение",
  "rich_timeline_copy_text": "Копировать текст",
  "rich_timeline_could_not_open_link": "Не удалось открыть эту ссылку.",
  "rich_timeline_could_not_start_call": "Не удалось начать звонок.",
  "rich_timeline_date_day_month": "{day} {month}",
  "rich_timeline_date_day_month_year": "{day} {month} {year}",
  "rich_timeline_date_weekday_day_month": "{weekday}, {day} {month}",
  "rich_timeline_decrypted_source_note":
      "Показано расшифрованное содержимое с учётом правок.",
  "rich_timeline_details_summary": "Подробности",
  "rich_timeline_jump_to_latest": "Перейти к последним сообщениям",
  "rich_timeline_link_copied": "Ссылка скопирована",
  "rich_timeline_mention_everyone": "Все",
  "rich_timeline_message_copied": "Сообщение скопировано",
  "rich_timeline_month_apr": "апреля",
  "rich_timeline_month_aug": "августа",
  "rich_timeline_month_dec": "декабря",
  "rich_timeline_month_feb": "февраля",
  "rich_timeline_month_jan": "января",
  "rich_timeline_month_jul": "июля",
  "rich_timeline_month_jun": "июня",
  "rich_timeline_month_mar": "марта",
  "rich_timeline_month_may": "мая",
  "rich_timeline_month_nov": "ноября",
  "rich_timeline_month_oct": "октября",
  "rich_timeline_month_sep": "сентября",
  "rich_timeline_read_by_many":
      "{others, plural, one{Прочитали {first}, {second} и ещё {others}} few{Прочитали {first}, {second} и ещё {others}} many{Прочитали {first}, {second} и ещё {others}} other{Прочитали {first}, {second} и ещё {others}}}",
  "rich_timeline_read_by_one": "Прочитано: {name}",
  "rich_timeline_read_by_two": "Прочитали {first} и {second}",
  "rich_timeline_removed_messages":
      "{count, plural, one{{count} удалённое сообщение} few{{count} удалённых сообщения} many{{count} удалённых сообщений} other{{count} удалённых сообщения}}",
  "rich_timeline_role_admin": "администратор",
  "rich_timeline_role_member": "участник",
  "rich_timeline_role_moderator": "модератор",
  "rich_timeline_room_changes":
      "{count, plural, one{{count} изменение в комнате} few{{count} изменения в комнате} many{{count} изменений в комнате} other{{count} изменения в комнате}}",
  "rich_timeline_room_pill_fallback": "Комната",
  "rich_timeline_sent": "Отправлено",
  "rich_timeline_show_read_receipts": "Показать все отчёты о прочтении",
  "rich_timeline_state_accepted_invite": "{target} принял(а) приглашение",
  "rich_timeline_state_allowed_guests":
      "{sender} разрешил(а) гостям присоединяться к комнате",
  "rich_timeline_state_avatar_changed_too": "{change} (аватар тоже изменён)",
  "rich_timeline_state_banned": "{sender} забанил(а) {target}",
  "rich_timeline_state_cancelled_knock":
      "{sender} больше не хочет присоединиться",
  "rich_timeline_state_changed_avatar": "{sender} изменил(а) свой аватар",
  "rich_timeline_state_changed_display_name":
      "{sender} изменил(а) отображаемое имя с {oldName} на {newName}",
  "rich_timeline_state_changed_permissions":
      "{sender} изменил(а) права в комнате",
  "rich_timeline_state_changed_pins":
      "{sender} изменил(а) закреплённые сообщения",
  "rich_timeline_state_changed_room_avatar":
      "{sender} изменил(а) аватар комнаты",
  "rich_timeline_state_changed_room_name":
      "{sender} изменил(а) название комнаты: {name}",
  "rich_timeline_state_changed_server_acl":
      "{sender} изменил(а) правила доступа серверов к этой комнате",
  "rich_timeline_state_changed_topic": "{sender} изменил(а) тему: {topic}",
  "rich_timeline_state_created_room": "{sender} создал(а) комнату",
  "rich_timeline_state_demoted": "{name}: роль понижена до «{role}»",
  "rich_timeline_state_encryption_enabled": "Шифрование включено",
  "rich_timeline_state_granted_access":
      "{sender} предоставил(а) доступ {target}",
  "rich_timeline_state_history_changed":
      "{sender} изменил(а), кто может читать историю комнаты",
  "rich_timeline_state_history_invited":
      "{sender} сделал(а) будущую историю видимой всем участникам комнаты с момента их приглашения",
  "rich_timeline_state_history_joined":
      "{sender} сделал(а) будущую историю видимой всем участникам комнаты с момента их присоединения",
  "rich_timeline_state_history_shared":
      "{sender} сделал(а) будущую историю видимой всем участникам комнаты",
  "rich_timeline_state_history_world":
      "{sender} сделал(а) будущую историю комнаты видимой всем",
  "rich_timeline_state_invited": "{sender} пригласил(а) {target}",
  "rich_timeline_state_invited_you": "{sender} пригласил(а) вас",
  "rich_timeline_state_join_changed":
      "{sender} изменил(а), кто может присоединиться к этой комнате",
  "rich_timeline_state_join_invite":
      "{sender} сделал(а) вход в комнату только по приглашению",
  "rich_timeline_state_join_knock":
      "{sender} сделал(а) вход в комнату по запросу",
  "rich_timeline_state_join_public":
      "{sender} открыл(а) комнату для всех, у кого есть ссылка",
  "rich_timeline_state_join_restricted":
      "{sender} ограничил(а), кто может присоединиться к этой комнате",
  "rich_timeline_state_joined": "{sender} присоединился(-ась) к комнате",
  "rich_timeline_state_left": "{sender} покинул(а) комнату",
  "rich_timeline_state_no_changes": "{sender}: без изменений",
  "rich_timeline_state_pinned": "{sender} закрепил(а) сообщение",
  "rich_timeline_state_power_level_changed":
      "Уровень прав {name} изменён на {level}",
  "rich_timeline_state_prevented_guests":
      "{sender} запретил(а) гостям присоединяться к комнате",
  "rich_timeline_state_promoted": "{name}: роль повышена до «{role}»",
  "rich_timeline_state_rejected_invite": "{target} отклонил(а) приглашение",
  "rich_timeline_state_rejected_knock":
      "{sender} отклонил(а) запрос {target} на присоединение",
  "rich_timeline_state_rejected_your_knock":
      "{sender} отклонил(а) ваш запрос на присоединение",
  "rich_timeline_state_removed_alias":
      "{sender} удалил(а) основной адрес этой комнаты",
  "rich_timeline_state_removed_display_name":
      "{sender} удалил(а) своё отображаемое имя (было {oldName})",
  "rich_timeline_state_removed_member": "{sender} исключил(а) {target}",
  "rich_timeline_state_removed_room_avatar":
      "{sender} удалил(а) аватар комнаты",
  "rich_timeline_state_removed_room_name":
      "{sender} удалил(а) название комнаты",
  "rich_timeline_state_removed_topic": "{sender} удалил(а) тему комнаты",
  "rich_timeline_state_requested_join":
      "{sender} просит разрешения присоединиться",
  "rich_timeline_state_revoked_invite":
      "{sender} отозвал(а) приглашение в комнату для {target}",
  "rich_timeline_state_room_replaced":
      "Эта комната заменена и больше не используется",
  "rich_timeline_state_set_alias":
      "{sender} установил(а) основной адрес этой комнаты: {alias}",
  "rich_timeline_state_set_display_name":
      "{sender} установил(а) отображаемое имя: {newName}",
  "rich_timeline_state_unbanned": "{sender} разбанил(а) {target}",
  "rich_timeline_state_unpinned": "{sender} открепил(а) сообщение",
  "rich_timeline_state_you_accepted_invite": "Вы приняли приглашение",
  "rich_timeline_state_you_allowed_guests":
      "Вы разрешили гостям присоединяться к комнате",
  "rich_timeline_state_you_allowed_join":
      "Вы разрешили {target} присоединиться",
  "rich_timeline_state_you_banned": "Вы забанили {target}",
  "rich_timeline_state_you_cancelled_knock":
      "Вы отменили запрос на присоединение",
  "rich_timeline_state_you_changed_avatar": "Вы изменили свой аватар",
  "rich_timeline_state_you_changed_display_name":
      "Вы изменили отображаемое имя с {oldName} на {newName}",
  "rich_timeline_state_you_changed_permissions": "Вы изменили права в комнате",
  "rich_timeline_state_you_changed_pins": "Вы изменили закреплённые сообщения",
  "rich_timeline_state_you_changed_room_avatar": "Вы изменили аватар комнаты",
  "rich_timeline_state_you_changed_room_name":
      "Вы изменили название комнаты: {name}",
  "rich_timeline_state_you_changed_server_acl":
      "Вы изменили правила доступа серверов к этой комнате",
  "rich_timeline_state_you_changed_topic": "Вы изменили тему: {topic}",
  "rich_timeline_state_you_created_room": "Вы создали комнату",
  "rich_timeline_state_you_history_changed":
      "Вы изменили, кто может читать историю комнаты",
  "rich_timeline_state_you_history_invited":
      "Вы сделали будущую историю видимой всем участникам комнаты с момента их приглашения",
  "rich_timeline_state_you_history_joined":
      "Вы сделали будущую историю видимой всем участникам комнаты с момента их присоединения",
  "rich_timeline_state_you_history_shared":
      "Вы сделали будущую историю видимой всем участникам комнаты",
  "rich_timeline_state_you_history_world":
      "Вы сделали будущую историю комнаты видимой всем",
  "rich_timeline_state_you_invited": "Вы пригласили {target}",
  "rich_timeline_state_you_join_changed":
      "Вы изменили, кто может присоединиться к этой комнате",
  "rich_timeline_state_you_join_invite":
      "Вы сделали вход в комнату только по приглашению",
  "rich_timeline_state_you_join_knock": "Вы сделали вход в комнату по запросу",
  "rich_timeline_state_you_join_public":
      "Вы открыли комнату для всех, у кого есть ссылка",
  "rich_timeline_state_you_join_restricted":
      "Вы ограничили, кто может присоединиться к этой комнате",
  "rich_timeline_state_you_joined": "Вы присоединились к комнате",
  "rich_timeline_state_you_left": "Вы покинули комнату",
  "rich_timeline_state_you_no_changes": "Вы ничего не изменили",
  "rich_timeline_state_you_pinned": "Вы закрепили сообщение",
  "rich_timeline_state_you_prevented_guests":
      "Вы запретили гостям присоединяться к комнате",
  "rich_timeline_state_you_rejected_invite": "Вы отклонили приглашение",
  "rich_timeline_state_you_rejected_knock":
      "Вы отклонили запрос {target} на присоединение",
  "rich_timeline_state_you_removed_alias":
      "Вы удалили основной адрес этой комнаты",
  "rich_timeline_state_you_removed_display_name":
      "Вы удалили своё отображаемое имя (было {oldName})",
  "rich_timeline_state_you_removed_member": "Вы исключили {target}",
  "rich_timeline_state_you_removed_room_avatar": "Вы удалили аватар комнаты",
  "rich_timeline_state_you_removed_room_name": "Вы удалили название комнаты",
  "rich_timeline_state_you_removed_topic": "Вы удалили тему комнаты",
  "rich_timeline_state_you_requested_join": "Вы запросили присоединение",
  "rich_timeline_state_you_revoked_invite":
      "Вы отозвали приглашение в комнату для {target}",
  "rich_timeline_state_you_set_alias":
      "Вы установили основной адрес этой комнаты: {alias}",
  "rich_timeline_state_you_set_display_name":
      "Вы установили отображаемое имя: {newName}",
  "rich_timeline_state_you_unbanned": "Вы разбанили {target}",
  "rich_timeline_state_you_unpinned": "Вы открепили сообщение",
  "rich_timeline_today": "Сегодня",
  "rich_timeline_unable_to_decrypt_detail":
      "Не удалось расшифровать. На этом устройстве пока нет ключа — он может прийти с других ваших устройств или из резервной копии ключей, когда это устройство будет подтверждено.",
  "rich_timeline_user_removed_messages":
      "{count, plural, one{{who} удалил(а) {count} сообщение} few{{who} удалил(а) {count} сообщения} many{{who} удалил(а) {count} сообщений} other{{who} удалил(а) {count} сообщения}}",
  "rich_timeline_view_source": "Показать исходный код",
  "rich_timeline_waiting_for_message": "Ожидание этого сообщения",
  "rich_timeline_weekday_fri": "пятница",
  "rich_timeline_weekday_mon": "понедельник",
  "rich_timeline_weekday_sat": "суббота",
  "rich_timeline_weekday_sun": "воскресенье",
  "rich_timeline_weekday_thu": "четверг",
  "rich_timeline_weekday_tue": "вторник",
  "rich_timeline_weekday_wed": "среда",
  "rich_timeline_yesterday": "Вчера",
  "rich_timeline_you_removed_messages":
      "{count, plural, one{Вы удалили {count} сообщение} few{Вы удалили {count} сообщения} many{Вы удалили {count} сообщений} other{Вы удалили {count} сообщения}}",
  "timeline_action_failed": "Не удалось выполнить действие: {action}.",
  "timeline_close_message_actions": "Закрыть действия с сообщением",
  "timeline_could_not_jump": "Не удалось перейти к этому сообщению.",
  "timeline_edited": "(изменено)",
  "timeline_in_reply_to_earlier": "В ответ на более раннее сообщение",
  "timeline_list_and": "{first} и {last}",
  "timeline_load_earlier_messages": "Загрузить более ранние сообщения",
  "timeline_reacted_count":
      "{count, plural, one{{count} человек поставил реакцию {emoji}{suffix}} few{{count} человека поставили реакцию {emoji}{suffix}} many{{count} человек поставили реакцию {emoji}{suffix}} other{{count} человека поставили реакцию {emoji}{suffix}}}",
  "timeline_reacted_with": "{who} · реакция {emoji}{suffix}",
  "timeline_reaction_others":
      "{count, plural, one{ещё {count}} few{ещё {count}} many{ещё {count}} other{ещё {count}}}",
  "timeline_reply_to_message": "Ответить на сообщение",
  "timeline_you": "Вы",
  "room_default_name": "Чат",
  "room_draft_save_failed": "Не удалось сохранить этот черновик на устройстве.",
  "room_chat_theme_title": "Тема чата для всех",
  "room_chat_theme_desc":
      "Её видят другие пользователи Parallax в этом чате, а в чате указано, кто её изменил. Другие приложения не показывают темы чатов. Ваши цвета и фон для этого чата станут темой чата.",
  "room_chat_theme_share_colours": "Поделиться цветами моих сообщений",
  "room_chat_theme_share_background": "Поделиться моим фоном",
  "room_chat_theme_share_both": "Поделиться и тем, и другим",
  "room_chat_theme_remove": "Удалить тему чата",
  "room_chat_theme_empty_hint":
      "Сначала выберите цвета сообщений или фон для этого чата, а затем поделитесь ими здесь.",
  "room_chat_theme_set_failed":
      "Не удалось задать тему чата. Проверьте, что вы в сети и можете отправлять сюда сообщения.",
  "room_background_update_failed": "Не удалось обновить фон этой комнаты.",
  "room_background_fallback_to_chat_theme":
      "В теме этого чата есть фон, поэтому сейчас показан он. Удалить его можно в разделе «Тема чата для всех…».",
  "room_load_failed": "Не удалось загрузить эту комнату.",
  "room_send_failed": "Сообщение не отправлено. Попробуйте снова.",
  "room_react_not_allowed":
      "В этой комнате нельзя ставить реакции на сообщения.",
  "room_react_failed": "Не удалось поставить реакцию на это сообщение.",
  "room_action_add_reaction": "Добавить реакцию",
  "room_action_open_thread": "Открыть ветку",
  "room_action_edit_message": "Изменить сообщение",
  "room_action_more_actions": "Другие действия",
  "room_action_more": "Ещё",
  "room_action_verify_sender": "Подтвердить отправителя",
  "room_action_read_receipts": "Отчёты о прочтении",
  "room_action_open_media": "Открыть медиа",
  "room_action_save_attachment": "Сохранить вложение",
  "room_action_discard_unsent": "Удалить неотправленное сообщение",
  "room_action_delete_message": "Удалить сообщение",
  "room_action_less": "Меньше",
  "room_action_hook_failed": "Не удалось выполнить действие: {action}.",
  "room_start_verification_failed": "Не удалось начать подтверждение.",
  "room_discard_unsent_title": "Удалить неотправленное сообщение?",
  "room_delete_message_title": "Удалить это сообщение?",
  "room_discard_unsent_body":
      "Неотправленное сообщение будет удалено только с этого устройства.",
  "room_delete_message_body": "Сообщение будет удалено для всех в комнате.",
  "room_discard_action": "Удалить",
  "room_discard_unsent_failed":
      "Не удалось удалить это неотправленное сообщение.",
  "room_delete_message_failed": "Не удалось удалить это сообщение.",
  "room_load_older_failed": "Не удалось загрузить более старые сообщения.",
  "room_pending_update_failed": "Не удалось обновить это ожидающее сообщение.",
  "room_why_not_sent_title": "Почему сообщение не отправлено",
  "room_no_error_recorded": "Ошибка не записана.",
  "room_undo_too_late": "Отменить уже нельзя. Сообщение отправляется.",
  "room_undo_failed": "Не удалось отменить это сообщение.",
  "room_undo_attachment_removed":
      "Вложение убрано. Прикрепите его снова, чтобы отправить.",
  "room_undo_attachment_removed_caption":
      "Вложение убрано. Подпись возвращена в поле ввода.",
  "room_channel_read_only": "Писать здесь могут только администраторы канала",
  "room_sending_in_seconds": "Отправка через {seconds} с ·",
  "room_undo_action": "Отменить",
  "room_not_sent_reason": "Не отправлено: {reason}",
  "room_delivery_queued": "В очереди",
  "room_delivery_sending": "Отправка…",
  "room_delivery_failed": "Не отправлено",
  "room_delivery_sent": "Отправлено",
  "room_back_to_rooms": "Назад к комнатам",
  "room_encryption_not_enabled": "Шифрование не включено",
  "room_details_tooltip": "Сведения о комнате",
  "room_background_tooltip": "Фон комнаты",
  "room_this_room": "эта комната",
  "room_menu_bubble_colours": "Цвета пузырей…",
  "room_menu_choose_background": "Выбрать фон",
  "room_menu_remove_background": "Убрать фон",
  "room_menu_chat_theme": "Тема чата для всех…",
  "room_menu_background_device_only": "Фон только на этом устройстве",
  "room_empty_title": "Начните что-то хорошее.",
  "room_empty_sub": "Здесь появятся сообщения этой комнаты.",
  "room_load_earlier_messages": "Загрузить более ранние сообщения",
  "room_draft_unavailable":
      "Сохранённый черновик недоступен. Хранилище не перезаписывается.",
  "room_retry_draft": "Повторить загрузку черновика",
  "room_typing_users": "{users} печатает…",
  "room_photo_gallery": "Галерея фото",
  "room_editing_preview": "Редактирование: {body}",
  "room_replying_preview": "Ответ {sender}: {body}",
  "room_attach_file": "Прикрепить файл",
  "room_attach_photos": "Прикрепить фото",
  "room_cancel_reply_or_edit": "Отменить ответ или правку",
  "room_write_message": "Напишите сообщение…",
  "room_send_message": "Отправить сообщение",
  "room_react_emoji_tooltip": "Отреагировать {emoji}",
  "room_more_reactions_tooltip": "Другие реакции",
  "invite_accept_failed": "Не удалось принять приглашение.",
  "invite_reject_failed": "Не удалось отклонить приглашение.",
  "invite_default_title": "Приглашение",
  "invite_direct_subtitle": "Приглашает вас в чат",
  "invite_room_subtitle": "Приглашает вас присоединиться",
  "invite_unavailable": "Это приглашение больше недоступно.",
  "composer_attachment_empty": "Выбранное вложение пустое.",
  "composer_attachments_total_too_large":
      "Общий размер вложений превышает 200 МБ. Сначала отправьте часть из них.",
  "composer_attachment_too_large":
      "Размер вложения не должен превышать 100 МБ.",
  "composer_finish_voice_before_attach":
      "Завершите или удалите голосовую запись, прежде чем прикреплять медиафайлы.",
  "composer_too_many_images": "Максимум изображений за один раз: {max}.",
  "composer_too_many_attachments": "Максимум вложений за один раз: {max}.",
  "composer_pick_photo_dialog": "Прикрепить фото",
  "composer_pick_photo_video_dialog": "Прикрепить фото или видео",
  "composer_pick_video_dialog": "Прикрепить видео",
  "composer_pick_file_dialog": "Прикрепить файл",
  "composer_pick_any_dialog": "Прикрепить фото, видео или файл",
  "composer_attach_media": "Прикрепить медиафайл",
  "composer_attach_media_sub":
      "Одно вложение · до 100 МБ · длинные видео сжимаются до нужного размера",
  "composer_source_any": "Фото, видео или файл",
  "composer_source_photo_or_video": "Фото или видео",
  "composer_source_take_photo": "Сделать фото",
  "composer_source_record_video": "Снять видео",
  "composer_source_file": "Файл",
  "composer_open_attachment_failed": "Не удалось открыть вложение: {error}",
  "composer_attach_file_failed": "Не удалось прикрепить {name}: {error}",
  "composer_keyboard_images_only":
      "С клавиатуры можно вставлять только изображения, GIF и стикеры-изображения.",
  "composer_keyboard_no_bytes":
      "Клавиатура не передала данные изображения. Попробуйте прикрепить его из галереи.",
  "composer_save_font_failed": "Не удалось сохранить шрифт сообщений.",
  "composer_send_failed_detail":
      "Не удалось отправить. Черновик сохранён, повторите попытку. {error}",
  "composer_send_options": "Параметры отправки",
  "composer_voice_preview_failed":
      "Не удалось воспроизвести голосовую запись: {error}",
  "composer_mic_permission":
      "Для записи голосового сообщения нужен доступ к микрофону. Разрешите его в настройках приложения.",
  "composer_voice_record_failed": "Не удалось записать голос: {error}",
  "composer_voice_finish_failed":
      "Не удалось завершить голосовую запись: {error}",
  "composer_voice_discard_failed":
      "Не удалось удалить голосовую запись: {error}",
  "composer_voice_discarded_background":
      "Голосовая запись удалена, так как приложение перешло в фоновый режим.",
  "composer_remove_image_n": "Убрать изображение {index}",
  "composer_remove_attachment_n": "Убрать вложение {index}",
  "composer_staged_images_count": "Изображений: {count}",
  "composer_staged_attachments_count": "Вложений: {count}",
  "composer_remove_all_images": "Убрать все изображения",
  "composer_remove_all_attachments": "Убрать все вложения",
  "composer_voice_duration": "Голосовое сообщение · {duration}",
  "composer_attachment_kb_mime": "{kb} КБ · {mime}",
  "composer_stop_voice_preview": "Остановить прослушивание",
  "composer_play_voice_preview": "Прослушать запись",
  "composer_edit_image": "Редактировать изображение",
  "composer_replace_attachment": "Заменить вложение",
  "composer_remove_attachment": "Убрать вложение",
  "composer_dismiss_error": "Скрыть ошибку",
  "composer_preparing_video": "Подготовка видео…",
  "composer_preparing_mic": "Подготовка микрофона…",
  "composer_recording_time": "Запись {duration}",
  "composer_finishing_voice": "Завершение голосовой записи…",
  "composer_stop_recording": "Остановить запись",
  "composer_discard_recording": "Удалить запись",
  "composer_close_formatting": "Закрыть форматирование текста",
  "composer_text_formatting": "Форматирование текста",
  "composer_message_font": "Шрифт сообщений",
  "composer_record_voice": "Записать голосовое сообщение",
  "composer_add_caption": "Добавьте подпись…",
  "composer_add_message": "Добавьте сообщение…",
  "thread_load_failed": "Не удалось загрузить эту ветку. Повторите попытку.",
  "thread_load_older_failed":
      "Не удалось загрузить более ранние ответы. Повторите попытку.",
  "thread_send_reply_failed":
      "Не удалось отправить ответ. Черновик сохранён; нажмите «Отправить», чтобы повторить.",
  "thread_quote_in_reply": "Цитировать в ответе",
  "thread_copy_text": "Копировать текст",
  "thread_jump_failed": "Не удалось перейти к этому сообщению.",
  "thread_in_reply_to_earlier": "В ответ на более раннее сообщение",
  "thread_replies_label": "Ответы",
  "thread_title": "Ветка",
  "thread_account_changed":
      "Учётная запись изменилась. Откройте эту ветку заново.",
  "thread_unavailable": "Ветки недоступны для этой учётной записи.",
  "thread_load_older_replies": "Загрузить более ранние ответы",
  "thread_empty": "Ответов пока нет. Начните разговор.",
  "thread_cancel_reply": "Отменить ответ",
  "thread_reply_label": "Ответить в ветке",
  "thread_send_reply": "Отправить ответ",
  "rooms_admin_accept_all": "Принять все",
  "rooms_admin_accept_all_requests_message":
      "Принять все запросы на вступление?",
  "rooms_admin_accept_all_requests_title": "Принять все запросы",
  "rooms_admin_accept_invite": "Принять приглашение",
  "rooms_admin_access": "Доступ",
  "rooms_admin_access_anyone": "Кто угодно",
  "rooms_admin_access_ask_everyone_desc": "Все должны запрашивать доступ.",
  "rooms_admin_access_ask_space_members":
      "По запросу (участники пространства вступают сразу)",
  "rooms_admin_access_ask_to_join": "По запросу",
  "rooms_admin_access_ask_to_join_desc":
      "Запросить вступление может кто угодно, но запрос должен принять администратор или модератор.",
  "rooms_admin_access_invite_only": "Только по приглашению",
  "rooms_admin_access_invite_only_desc": "Вступить могут только приглашённые.",
  "rooms_admin_access_private": "Закрытая",
  "rooms_admin_access_private_desc":
      "Вступить могут только приглашённые. Сообщения защищены сквозным шифрованием.",
  "rooms_admin_access_public": "Открытая",
  "rooms_admin_access_public_desc":
      "Вступить может кто угодно, в том числе люди не из вашей организации.",
  "rooms_admin_access_space_members": "Участники пространства",
  "rooms_admin_add_address": "Добавить адрес",
  "rooms_admin_add_admin": "Добавить администратора",
  "rooms_admin_add_admin_message":
      "Это действие нельзя отменить. Вы даёте пользователю такой же уровень прав, как у вас.",
  "rooms_admin_add_admin_title": "Добавить администратора?",
  "rooms_admin_add_description_hint": "Добавьте описание…",
  "rooms_admin_add_name_hint": "Добавьте название…",
  "rooms_admin_address": "Адрес",
  "rooms_admin_address_example": "напр., #room-name:matrix.org",
  "rooms_admin_address_example_server": "напр., #room-name:{server}",
  "rooms_admin_admins": "Администраторы",
  "rooms_admin_admins_auto_moderator":
      "Администраторы автоматически получают права модератора.",
  "rooms_admin_already_a_member": "Уже участник",
  "rooms_admin_authorised_spaces_count":
      "{count, plural, one{{count} разрешённое пространство} few{{count} разрешённых пространства} many{{count} разрешённых пространств} other{{count} разрешённого пространства}}",
  "rooms_admin_ban": "Забанить",
  "rooms_admin_ban_from_room": "Забанить в комнате",
  "rooms_admin_ban_user": "Забанить пользователя",
  "rooms_admin_banned": "Забанены",
  "rooms_admin_banned_from_room": "Вас забанили в этой комнате.",
  "rooms_admin_banning_member": "Бан: {name}…",
  "rooms_admin_block": "Заблокировать",
  "rooms_admin_block_inviter_desc":
      "Вы не будете видеть сообщения и приглашения в комнаты от {userId}.",
  "rooms_admin_block_user": "Заблокировать пользователя",
  "rooms_admin_block_user_message":
      "Заблокированные пользователи не смогут отправлять вам сообщения, а все их сообщения будут скрыты. Разблокировать их можно в любое время.",
  "rooms_admin_blocked": "Заблокирован",
  "rooms_admin_broadcast_channel": "Канал для объявлений",
  "rooms_admin_broadcast_channel_footer":
      "В канале для объявлений публикуют только администраторы, остальные читают.",
  "rooms_admin_broadcast_channel_subtitle":
      "Администраторы пишут, участники читают",
  "rooms_admin_call": "Позвонить",
  "rooms_admin_cancel_join_request_message":
      "Отменить ваш запрос на вступление в эту комнату?",
  "rooms_admin_cancel_join_request_title": "Отмена запроса на вступление",
  "rooms_admin_cancel_request": "Отменить запрос",
  "rooms_admin_change_avatar": "Изменить аватар",
  "rooms_admin_change_my_role": "Изменить мою роль",
  "rooms_admin_channel": "Канал",
  "rooms_admin_check_spelling_or_search":
      "Проверьте написание или попробуйте другой запрос",
  "rooms_admin_choose_admins": "Выбрать администраторов",
  "rooms_admin_choose_photo": "Выбрать фото",
  "rooms_admin_choose_room_avatar": "Выбрать аватар комнаты",
  "rooms_admin_confirm_ban_member_message":
      "Этот человек не сможет вернуться даже по приглашению.",
  "rooms_admin_confirm_ban_member_title": "Забанить этого участника?",
  "rooms_admin_confirm_remove_member_message":
      "Этот человек сможет вернуться в комнату по приглашению.",
  "rooms_admin_confirm_remove_member_title": "Удалить этого участника?",
  "rooms_admin_confirm_unban_member_message":
      "Этот человек снова сможет вступить по приглашению.",
  "rooms_admin_confirm_unban_member_title": "Разбанить этого участника?",
  "rooms_admin_could_not_accept_all_knocks":
      "Не удалось принять все запросы. Повторите попытку.",
  "rooms_admin_could_not_accept_knock":
      "Не удалось принять этот запрос. Повторите попытку.",
  "rooms_admin_could_not_accept_knock_retry":
      "Не удалось принять этот запрос. Повторить попытку?",
  "rooms_admin_could_not_ban_member":
      "Не удалось забанить {name}. Возможно, изменились ваши права или комната.",
  "rooms_admin_could_not_block_user":
      "Не удалось заблокировать этого пользователя.",
  "rooms_admin_could_not_cancel_request": "Не удалось отменить запрос.",
  "rooms_admin_could_not_change_directory":
      "Не удалось изменить показ в каталоге.",
  "rooms_admin_could_not_change_history":
      "Не удалось изменить, кто может читать историю.",
  "rooms_admin_could_not_change_join_rule":
      "Не удалось изменить, кто может вступать.",
  "rooms_admin_could_not_change_own_role": "Не удалось изменить вашу роль.",
  "rooms_admin_could_not_change_role": "Не удалось изменить роль.",
  "rooms_admin_could_not_check_directory": "Не удалось проверить каталог.",
  "rooms_admin_could_not_decline_and_ban_knock":
      "Не удалось отклонить запрос и забанить. Повторите попытку.",
  "rooms_admin_could_not_decline_knock":
      "Не удалось отклонить этот запрос. Повторите попытку.",
  "rooms_admin_could_not_enable_encryption": "Не удалось включить шифрование.",
  "rooms_admin_could_not_invite_people":
      "{count, plural, one{Не удалось пригласить {count} человека. Повторите попытку.} few{Не удалось пригласить {count} человек. Повторите попытку.} many{Не удалось пригласить {count} человек. Повторите попытку.} other{Не удалось пригласить {count} человека. Повторите попытку.}}",
  "rooms_admin_could_not_invite_user":
      "Не удалось пригласить {userId}. Проверьте ID и свои права, затем повторите попытку.",
  "rooms_admin_could_not_leave_room":
      "Не удалось покинуть эту комнату. Повторите попытку.",
  "rooms_admin_could_not_load_knocks":
      "Не удалось загрузить запросы на вступление. Проверьте подключение.",
  "rooms_admin_could_not_load_people":
      "Не удалось загрузить список людей. Проверьте подключение и повторите попытку.",
  "rooms_admin_could_not_load_roles":
      "Не удалось загрузить роли. Проверьте подключение и повторите попытку.",
  "rooms_admin_could_not_load_room_settings":
      "Не удалось загрузить настройки комнаты. Проверьте подключение.",
  "rooms_admin_could_not_open_sharing": "Не удалось открыть меню «Поделиться».",
  "rooms_admin_could_not_remove_address": "Не удалось удалить адрес.",
  "rooms_admin_could_not_remove_member":
      "Не удалось удалить {name}. Возможно, изменились ваши права или комната.",
  "rooms_admin_could_not_remove_message":
      "Не удалось удалить это сообщение. Возможно, изменились ваши права.",
  "rooms_admin_could_not_reset_permissions": "Не удалось сбросить права.",
  "rooms_admin_could_not_save_role_changes":
      "Не удалось сохранить изменения ролей.",
  "rooms_admin_could_not_search_directory":
      "Не удалось выполнить поиск в каталоге пользователей. Повторите попытку.",
  "rooms_admin_could_not_send_report":
      "Не удалось отправить жалобу. Проверьте подключение и повторите попытку.",
  "rooms_admin_could_not_send_request":
      "Не удалось отправить ваш запрос. Повторите попытку.",
  "rooms_admin_could_not_set_address":
      "Не удалось задать этот адрес. Возможно, он уже занят.",
  "rooms_admin_could_not_start_verification":
      "Не удалось начать подтверждение.",
  "rooms_admin_could_not_unban_member":
      "Не удалось разбанить {name}. Возможно, изменились ваши права или комната.",
  "rooms_admin_could_not_unblock_user":
      "Не удалось разблокировать этого пользователя.",
  "rooms_admin_could_not_update_permission": "Не удалось обновить это право.",
  "rooms_admin_could_not_use_image":
      "Не удалось использовать это изображение. Попробуйте другое.",
  "rooms_admin_create_room": "Создать комнату",
  "rooms_admin_creating": "Создание…",
  "rooms_admin_decline_access_message":
      "Отклонить запрос {name} на вступление в эту комнату?",
  "rooms_admin_decline_access_title": "Отклонить доступ",
  "rooms_admin_decline_and_ban": "Отклонить и забанить",
  "rooms_admin_decline_and_ban_message":
      "Отклонить запрос и забанить {name}? Этот пользователь больше не сможет запрашивать вступление в эту комнату.",
  "rooms_admin_decline_and_ban_title": "Отклонить доступ и забанить",
  "rooms_admin_decline_and_block": "Отклонить и заблокировать",
  "rooms_admin_decline_error": "Что-то пошло не так. Повторите попытку.",
  "rooms_admin_decline_error_blocked":
      "Что-то пошло не так. Пользователь заблокирован. Повторите попытку.",
  "rooms_admin_decline_error_reported":
      "Что-то пошло не так. Жалоба отправлена. Повторите попытку.",
  "rooms_admin_decline_error_reported_and_blocked":
      "Что-то пошло не так. Жалоба отправлена. Пользователь заблокирован. Повторите попытку.",
  "rooms_admin_demote": "Понизить",
  "rooms_admin_demote_yourself_message":
      "Вы понижаете себя, поэтому отменить это изменение не получится. Если вы последний пользователь с правами в этой комнате, вернуть их будет невозможно.",
  "rooms_admin_demote_yourself_title": "Понизить себя?",
  "rooms_admin_describe_report_reason": "Опишите причину жалобы…",
  "rooms_admin_edit_address": "Изменить адрес",
  "rooms_admin_edit_admins": "Изменить администраторов",
  "rooms_admin_edit_details": "Изменить сведения",
  "rooms_admin_edit_moderators": "Изменить модераторов",
  "rooms_admin_enable_e2ee": "Включить сквозное шифрование",
  "rooms_admin_enable_encryption_message":
      "Включённое шифрование комнаты нельзя отключить. Участники увидят историю сообщений только с момента своего приглашения или вступления. Никто, кроме участников комнаты, не сможет читать сообщения. Боты и мосты могут перестать работать правильно.",
  "rooms_admin_enable_encryption_title": "Включить шифрование?",
  "rooms_admin_encryption": "Шифрование",
  "rooms_admin_encryption_footer": "Включённое шифрование нельзя отключить.",
  "rooms_admin_enter_address_hint": "Введите адрес…",
  "rooms_admin_enter_full_matrix_id":
      "Введите полный Matrix ID, например @alex:example.org.",
  "rooms_admin_err_avatar_too_large":
      "Это изображение слишком большое для аватара комнаты. Выберите поменьше.",
  "rooms_admin_err_avatar_upload_failed":
      "Не удалось загрузить аватар комнаты. Повторите попытку или уберите его.",
  "rooms_admin_err_encryption_unavailable":
      "Шифрование недоступно. Настройте его перед созданием закрытой комнаты и повторите попытку.",
  "rooms_admin_err_name_length":
      "Название комнаты должно содержать от 1 до 255 символов. Повторите попытку.",
  "rooms_admin_err_public_address_invalid":
      "Открытой комнате нужен действительный адрес. Проверьте его и повторите попытку.",
  "rooms_admin_err_session_changed": "Ваш сеанс изменился. Повторите попытку.",
  "rooms_admin_err_sign_in_before_create":
      "Войдите и подключитесь, прежде чем создавать комнату, затем повторите попытку.",
  "rooms_admin_filter_count": "{label} ({count})",
  "rooms_admin_history_footer":
      "Изменения не затронут прошлые сообщения, только новые.",
  "rooms_admin_history_invited": "Участники с момента приглашения",
  "rooms_admin_history_joined": "Участники с момента вступления",
  "rooms_admin_history_shared": "Участники (вся история)",
  "rooms_admin_history_world_readable": "Кто угодно (история открыта)",
  "rooms_admin_in_this_room": "В этой комнате",
  "rooms_admin_invalid_address": "Недействительный адрес",
  "rooms_admin_invitations_sent":
      "{count, plural, one{{count} приглашение отправлено.} few{{count} приглашения отправлены.} many{{count} приглашений отправлено.} other{{count} приглашения отправлено.}}",
  "rooms_admin_invite": "Пригласить",
  "rooms_admin_invite_count": "Пригласить ({count})",
  "rooms_admin_invite_people": "Пригласить людей",
  "rooms_admin_invite_people_to_parallax": "Пригласить людей в Parallax",
  "rooms_admin_invite_required_to_join": "Чтобы вступить, нужно приглашение.",
  "rooms_admin_invite_share_subject": "Общайтесь со мной в Parallax",
  "rooms_admin_invite_share_text": "Привет! Пишите мне в Parallax: {link}",
  "rooms_admin_invited": "Приглашены",
  "rooms_admin_inviter_unknown": "Кто пригласил, неизвестно.",
  "rooms_admin_join_room_by_address": "Вступить в комнату по адресу",
  "rooms_admin_joining_failed":
      "Не удалось вступить. Возможно, нужно приглашение или доступ ограничен.",
  "rooms_admin_knock_instructions":
      "Нажмите кнопку ниже, и администратор комнаты получит уведомление. После одобрения вы сможете присоединиться к разговору.",
  "rooms_admin_leave_anyway": "Всё равно покинуть",
  "rooms_admin_leave_conversation": "Покинуть беседу",
  "rooms_admin_leave_room": "Покинуть комнату",
  "rooms_admin_leave_warning_conversation":
      "Покинуть эту беседу? Она закрытая, и вернуться без приглашения не получится.",
  "rooms_admin_leave_warning_empty":
      "Покинуть эту комнату? Кроме вас, здесь никого нет. Если вы уйдёте, никто больше не сможет вступить, включая вас.",
  "rooms_admin_leave_warning_last_admin":
      "Вы единственный администратор этой комнаты. Если вы уйдёте, никто не сможет менять её настройки и модерировать её. Сначала повысьте кого-нибудь или всё равно покиньте комнату.",
  "rooms_admin_leave_warning_plain":
      "Вы действительно хотите покинуть комнату?",
  "rooms_admin_leave_warning_private":
      "Вы действительно хотите покинуть эту комнату? Она не публичная, и вернуться без приглашения не получится.",
  "rooms_admin_leaving": "Выход…",
  "rooms_admin_looking_up_room": "Поиск комнаты…",
  "rooms_admin_manage_spaces": "Управление пространствами",
  "rooms_admin_matching_room_found": "Найдена подходящая комната",
  "rooms_admin_member_count":
      "{count, plural, one{{count} участник} few{{count} участника} many{{count} участников} other{{count} участника}}",
  "rooms_admin_member_id_pending": "{userId} · Ожидание",
  "rooms_admin_member_pending": "{name} (ожидание)",
  "rooms_admin_member_you": "{name} (вы)",
  "rooms_admin_members": "Участники",
  "rooms_admin_message_optional": "Сообщение (необязательно)",
  "rooms_admin_moderate_user_tooltip": "Модерировать {userId}",
  "rooms_admin_moderators": "Модераторы",
  "rooms_admin_needs_newer_room_version": "Нужна более новая версия комнаты.",
  "rooms_admin_new_room": "Новая комната",
  "rooms_admin_new_space": "Новое пространство",
  "rooms_admin_no_banned_users": "Забаненных пользователей нет.",
  "rooms_admin_no_members": "Участников нет.",
  "rooms_admin_no_pending_invitations": "Нет ожидающих приглашений.",
  "rooms_admin_no_pending_knocks": "Нет ожидающих запросов на присоединение",
  "rooms_admin_no_pending_knocks_desc":
      "Когда кто-нибудь попросит присоединиться к комнате, запрос появится здесь.",
  "rooms_admin_no_people_found": "Никого не найдено",
  "rooms_admin_no_results_for_query": "Нет результатов по запросу «{query}»",
  "rooms_admin_not_verified": "Не подтверждено",
  "rooms_admin_notif_all_messages": "Все сообщения",
  "rooms_admin_notif_allow_custom": "Разрешить свою настройку",
  "rooms_admin_notif_custom_footer":
      "Если включить, эта настройка заменит настройку по умолчанию.",
  "rooms_admin_notif_default_footer":
      "Настройку по умолчанию можно изменить в общих настройках уведомлений.",
  "rooms_admin_notif_default_setting": "Настройка по умолчанию",
  "rooms_admin_notif_load_error":
      "Произошла ошибка при загрузке настроек уведомлений.",
  "rooms_admin_notif_mentions_and_keywords":
      "Только упоминания и ключевые слова",
  "rooms_admin_notif_mute": "Без звука",
  "rooms_admin_notif_notify_me_for": "В этой комнате уведомлять меня о",
  "rooms_admin_notif_remove_custom": "Удалить свою настройку",
  "rooms_admin_notif_restore_default_error":
      "Не удалось восстановить режим по умолчанию. Попробуйте снова.",
  "rooms_admin_notif_set_mode_error":
      "Не удалось установить режим. Попробуйте снова.",
  "rooms_admin_notif_unavailable_desc": "Настройки уведомлений недоступны.",
  "rooms_admin_notif_unavailable_title": "Настройки уведомлений недоступны",
  "rooms_admin_open_room": "Открыть комнату",
  "rooms_admin_owners": "Владельцы",
  "rooms_admin_owners_auto_admin":
      "Владельцы автоматически получают права администратора.",
  "rooms_admin_people": "Люди",
  "rooms_admin_people_unavailable": "Список людей недоступен",
  "rooms_admin_people_want_to_join":
      "{count, plural, one{{count} человек хочет присоединиться к этой комнате} few{{count} человека хотят присоединиться к этой комнате} many{{count} человек хотят присоединиться к этой комнате} other{{count} человека хотят присоединиться к этой комнате}}",
  "rooms_admin_perm_ban_people": "Банить людей",
  "rooms_admin_perm_change_avatar": "Изменять аватар",
  "rooms_admin_perm_change_name": "Изменять название",
  "rooms_admin_perm_change_topic": "Изменять тему",
  "rooms_admin_perm_remove_messages": "Удалять сообщения",
  "rooms_admin_perm_remove_people": "Исключать людей",
  "rooms_admin_perm_section_members": "Управление участниками",
  "rooms_admin_perm_section_messages": "Сообщения и содержимое",
  "rooms_admin_perm_send_messages": "Отправлять сообщения",
  "rooms_admin_preparing_invitations":
      "Подготовка приглашений… Не закрывайте приложение до завершения.",
  "rooms_admin_preview_unavailable":
      "Предпросмотр недоступен. Возможно, присоединиться всё же получится.",
  "rooms_admin_profile": "Профиль",
  "rooms_admin_public_address_footer":
      "Чтобы комната отображалась в публичном каталоге, нужен адрес. Публичные комнаты не защищены сквозным шифрованием.",
  "rooms_admin_reason": "Причина",
  "rooms_admin_reason_optional": "Причина (необязательно)",
  "rooms_admin_recent": "Недавние",
  "rooms_admin_remove_address": "Удалить адрес",
  "rooms_admin_remove_address_message":
      "Найти эту комнату или присоединиться к ней по адресу больше не получится. Чтобы остаться в публичном каталоге, комнате тоже нужен адрес.",
  "rooms_admin_remove_address_title": "Удалить адрес?",
  "rooms_admin_remove_avatar": "Удалить аватар",
  "rooms_admin_remove_ellipsis": "Исключить…",
  "rooms_admin_remove_from_room": "Исключить из комнаты",
  "rooms_admin_remove_message_desc":
      "Сообщение будет удалено для всех в комнате. Можно указать причину, её увидят другие.",
  "rooms_admin_remove_message_title": "Удалить сообщение?",
  "rooms_admin_remove_user": "Исключить пользователя",
  "rooms_admin_remove_user_tooltip": "Исключить {userId}",
  "rooms_admin_removing_member": "Исключение {name}…",
  "rooms_admin_report": "Пожаловаться",
  "rooms_admin_report_room": "Пожаловаться на комнату",
  "rooms_admin_report_room_encryption_note":
      "Пожалуйтесь на этот чат провайдеру своего аккаунта. Если сообщения зашифрованы, провайдер не сможет их прочитать.",
  "rooms_admin_report_room_to_provider":
      "Пожалуйтесь на эту комнату провайдеру своего аккаунта.",
  "rooms_admin_report_room_unsupported":
      "Провайдер вашего аккаунта пока не поддерживает жалобы на комнаты. Вы всё равно можете покинуть комнату или заблокировать людей в ней.",
  "rooms_admin_report_sent": "Жалоба отправлена.",
  "rooms_admin_report_sent_and_left": "Жалоба отправлена. Вы покинули комнату.",
  "rooms_admin_report_sent_leave_failed":
      "Жалоба отправлена, но при выходе из комнаты возникла проблема. Попробуйте снова.",
  "rooms_admin_report_unsupported_decline_block":
      "Провайдер вашего аккаунта не поддерживает жалобы на комнаты. Выключите «Пожаловаться на комнату», чтобы отклонить и заблокировать.",
  "rooms_admin_request_to_join_sent": "Запрос на присоединение отправлен",
  "rooms_admin_request_to_join_sent_desc":
      "Если запрос примут, вы получите приглашение в комнату.",
  "rooms_admin_requests_to_join": "Запросы на присоединение",
  "rooms_admin_requests_unavailable": "Запросы недоступны",
  "rooms_admin_reset_permissions": "Сбросить права",
  "rooms_admin_reset_permissions_message":
      "После сброса прав текущие настройки будут потеряны.",
  "rooms_admin_reset_permissions_title": "Сбросить права?",
  "rooms_admin_role": "Роль",
  "rooms_admin_role_admin": "Администратор",
  "rooms_admin_role_admin_desc": "Полный контроль над комнатой.",
  "rooms_admin_role_custom": "Другая ({level})",
  "rooms_admin_role_for_user": "Роль для {name}",
  "rooms_admin_role_member": "Участник",
  "rooms_admin_role_member_desc": "Может общаться и участвовать.",
  "rooms_admin_role_moderator": "Модератор",
  "rooms_admin_role_moderator_desc":
      "Может исключать людей и удалять сообщения.",
  "rooms_admin_roles": "Роли",
  "rooms_admin_roles_and_permissions": "Роли и права",
  "rooms_admin_roles_unavailable": "Роли недоступны",
  "rooms_admin_room_address": "Адрес комнаты",
  "rooms_admin_room_created": "Комната создана",
  "rooms_admin_room_creation_not_confirmed": "Создание комнаты не подтверждено",
  "rooms_admin_room_creation_uncertain_desc":
      "Возможно, запрос уже дошёл до вашего сервера. Проверьте список комнат, прежде чем пробовать снова.",
  "rooms_admin_room_directory": "Каталог комнат",
  "rooms_admin_room_name": "Название комнаты",
  "rooms_admin_room_not_created": "Комната не создана",
  "rooms_admin_room_not_found": "Комната не найдена",
  "rooms_admin_room_still_creating": "Комната ещё создаётся",
  "rooms_admin_search_for_someone": "Найти кого-нибудь",
  "rooms_admin_search_people": "Поиск людей",
  "rooms_admin_search_people_to_invite": "Найдите, кого пригласить",
  "rooms_admin_search_user_hint": "Имя или @пользователь:сервер",
  "rooms_admin_searching": "Поиск…",
  "rooms_admin_security_and_privacy": "Безопасность и конфиденциальность",
  "rooms_admin_send_request_to_join": "Отправить запрос на присоединение",
  "rooms_admin_settings_unavailable": "Настройки недоступны",
  "rooms_admin_space_members_multi":
      "Присоединиться могут все участники разрешённых пространств.",
  "rooms_admin_space_members_multi_ask":
      "Участники разрешённых пространств могут присоединиться сразу, остальные должны запросить доступ.",
  "rooms_admin_space_members_single":
      "Присоединиться могут все участники {space}.",
  "rooms_admin_space_members_single_ask":
      "Участники {space} могут присоединиться сразу, остальные должны запросить доступ.",
  "rooms_admin_space_name": "Название пространства",
  "rooms_admin_start_chat": "Начать чат",
  "rooms_admin_start_chat_confirm": "Начать чат с {name}?",
  "rooms_admin_start_chat_error": "Произошла ошибка при попытке начать чат.",
  "rooms_admin_sync_not_ready":
      "Синхронизация ещё не готова. Проверьте чуть позже.",
  "rooms_admin_the_authorised_space": "разрешённое пространство",
  "rooms_admin_topic": "Тема",
  "rooms_admin_topic_optional": "Тема (необязательно)",
  "rooms_admin_try_full_matrix_id":
      "Попробуйте полный Matrix ID, например @alex:example.org.",
  "rooms_admin_unable_to_update_room":
      "Не удалось обновить комнату. Произошла неизвестная ошибка, и данные не изменены.",
  "rooms_admin_unban": "Разбанить",
  "rooms_admin_unban_user": "Разбанить пользователя",
  "rooms_admin_unbanning_member": "Снятие бана с {name}…",
  "rooms_admin_unblock": "Разблокировать",
  "rooms_admin_unblock_user": "Разблокировать пользователя",
  "rooms_admin_unblock_user_message":
      "Вы снова будете видеть все сообщения этого пользователя.",
  "rooms_admin_user_wants_to_join":
      "{name} хочет присоединиться к этой комнате",
  "rooms_admin_verification_request_sent":
      "Запрос на подтверждение отправлен. Следуйте подсказкам, чтобы сравнить эмодзи.",
  "rooms_admin_verified": "Подтверждено",
  "rooms_admin_verify_user": "Подтвердить {name}",
  "rooms_admin_verify_user_subtitle":
      "Сравните эмодзи, чтобы убедиться, что это действительно ваш собеседник.",
  "rooms_admin_view": "Посмотреть",
  "rooms_admin_view_all": "Показать все",
  "rooms_admin_view_profile": "Открыть профиль",
  "rooms_admin_visibility": "Видимость",
  "rooms_admin_visibility_footer":
      "Адреса помогают находить комнаты и заходить в них. Чтобы комната отображалась в публичном каталоге, нужен адрес.",
  "rooms_admin_visible_in_public_directory": "Показывать в публичном каталоге",
  "rooms_admin_visible_in_public_directory_desc":
      "Комнату можно будет найти через поиск в публичном каталоге.",
  "rooms_admin_voice_room": "Голосовая комната",
  "rooms_admin_voice_room_subtitle":
      "Голосовое общение, к которому может присоединиться любой",
  "rooms_admin_wait_previous_request":
      "Дождитесь завершения предыдущего запроса.",
  "rooms_admin_who_can_read_history": "Кто может читать историю",
  "rooms_admin_who_has_access": "У кого есть доступ",
  "rooms_admin_yes_accept_all": "Да, принять все",
  "rooms_admin_yes_cancel": "Да, отменить",
  "rooms_admin_yes_decline": "Да, отклонить",
  "rooms_admin_yes_decline_and_ban": "Да, отклонить и забанить",
  "rooms_admin_yes_enable_encryption": "Да, включить шифрование",
  "rooms_admin_your_server": "ваш сервер",
  "packs_add_image": "Добавить изображение",
  "packs_added_image": "Добавлено :{shortcode}:",
  "packs_cannot_edit_pack":
      "Изменять этот набор могут только те, кому разрешено менять настройки комнаты.",
  "packs_change_avatar": "Изменить аватар набора",
  "packs_create_pack": "Создать набор",
  "packs_custom_emoji": "свой эмодзи",
  "packs_default_title": "Набор",
  "packs_delete_image_message":
      "Изображение больше не будет доступно в этом наборе.",
  "packs_delete_image_title": "Удалить :{shortcode}:?",
  "packs_delete_pack": "Удалить набор",
  "packs_delete_pack_message":
      "Эмодзи и стикеры из этого набора больше не будут доступны никому в комнате. В сообщениях, где они уже есть, они останутся.",
  "packs_delete_pack_title": "Удалить этот набор?",
  "packs_description_label": "Описание (необязательно)",
  "packs_edit_image": "Изменить :{shortcode}:",
  "packs_error_image_empty": "Изображение пустое.",
  "packs_error_image_too_large": "Размер изображения не должен превышать 2 МБ.",
  "packs_error_image_type": "Используйте изображение PNG, GIF, WebP или JPEG.",
  "packs_error_image_unreadable": "Не удалось прочитать это изображение.",
  "packs_error_save_pack":
      "Не удалось сохранить набор. Проверьте подключение и права, затем попробуйте снова.",
  "packs_error_send_sticker": "Не удалось отправить этот стикер.",
  "packs_error_shortcode_used": "Этот короткий код уже используется в наборе.",
  "packs_global_pack_count":
      "{count, plural, one{{count} набор комнаты везде} few{{count} набора комнат везде} many{{count} наборов комнат везде} other{{count} набора комнат везде}}",
  "packs_global_section_footer":
      "Включите «Использовать во всех комнатах» в наборе комнаты, чтобы добавить его сюда.",
  "packs_global_section_title": "Наборы комнат во всех комнатах",
  "packs_image_count":
      "{count, plural, one{{count} изображение} few{{count} изображения} many{{count} изображений} other{{count} изображения}}",
  "packs_images_footer":
      "Введите :shortcode: в сообщении, чтобы вставить эмодзи. Стикеры отправляются из меню вложений.",
  "packs_images_section": "Изображения",
  "packs_in_all_your_rooms": "Во всех ваших комнатах",
  "packs_name_label": "Название",
  "packs_no_images_subtitle":
      "Добавьте изображения PNG, GIF, WebP или JPEG размером до 2 МБ.",
  "packs_no_images_yet": "Изображений пока нет",
  "packs_no_packs_can_edit":
      "Создайте набор, чтобы добавить свои эмодзи и стикеры.",
  "packs_no_packs_cannot_edit":
      "Добавлять наборы могут только те, кому разрешено менять настройки комнаты.",
  "packs_no_packs_yet": "Наборов пока нет",
  "packs_no_sticker_packs":
      "Наборов стикеров пока нет. Добавьте стикеры в свой набор в Настройках или в наборы этой комнаты: Сведения о комнате › Эмодзи и стикеры.",
  "packs_none_yet": "Пока нет",
  "packs_none_yet_subtitle":
      "Здесь появятся наборы комнат, которые вы используете везде.",
  "packs_pack_count":
      "{count, plural, one{{count} набор} few{{count} набора} many{{count} наборов} other{{count} набора}}",
  "packs_pack_name": "Название набора",
  "packs_personal_image_count":
      "{count, plural, one{{count} изображение в вашем наборе} few{{count} изображения в вашем наборе} many{{count} изображений в вашем наборе} other{{count} изображения в вашем наборе}}",
  "packs_room_details_empty": "Наборы своих эмодзи и стикеров",
  "packs_room_section_footer":
      "Эти эмодзи и стикеры могут использовать все в комнате. Изображения загружаются без шифрования, чтобы приложение каждого участника могло их показать.",
  "packs_room_section_title": "Наборы этой комнаты",
  "packs_settings_tile_title": "Свои эмодзи и стикеры",
  "packs_shortcode_already_used": "Уже используется в этом наборе",
  "packs_shortcode_invalid": "Используйте буквы, цифры, _ - + или .",
  "packs_shortcode_label": "Короткий код",
  "packs_sticker_semantic": "Стикер: {description}",
  "packs_stickers_heading": "Стикеры",
  "packs_title": "Эмодзи и стикеры",
  "packs_usage_both": "Эмодзи и стикер",
  "packs_usage_both_short": "Оба варианта",
  "packs_usage_not_shown": "Не показывается",
  "packs_usage_sticker": "Стикер",
  "packs_use_as": "Использовать как",
  "packs_use_in_all_rooms": "Использовать во всех комнатах",
  "packs_use_in_all_rooms_subtitle":
      "Этот набор будет доступен вам в каждой комнате.",
  "packs_your_emoji": "Ваши эмодзи",
  "packs_your_pack_footer":
      "Ваши собственные эмодзи и стикеры, доступные в каждой комнате. Они сохраняются в аккаунте, поэтому их могут использовать и другие ваши приложения Matrix с поддержкой наборов.",
  "packs_your_pack_section": "Ваш набор",
  "polls_add_option": "Добавить вариант",
  "polls_cannot_display": "Не удалось показать этот опрос.",
  "polls_choose_up_to": "Максимум вариантов для выбора: {count}",
  "polls_create_poll": "Создать опрос",
  "polls_decrease_votes": "Уменьшить число голосов на человека",
  "polls_delete_confirm": "Вы действительно хотите удалить этот опрос?",
  "polls_delete_option": "Удалить вариант {number}",
  "polls_delete_poll": "Удалить опрос",
  "polls_discard_message":
      "Изменения не сохранены. Вы действительно хотите вернуться?",
  "polls_edit_poll": "Изменить опрос",
  "polls_edited_tag": "(изменено)",
  "polls_end_confirm": "Вы действительно хотите завершить этот опрос?",
  "polls_end_poll": "Завершить опрос",
  "polls_ended_poll": "Завершённый опрос",
  "polls_error_create":
      "Не удалось создать опрос. Проверьте подключение и попробуйте снова.",
  "polls_error_delete": "Не удалось удалить опрос. Попробуйте снова.",
  "polls_error_end": "Не удалось завершить опрос. Попробуйте снова.",
  "polls_error_load_older": "Не удалось загрузить более старые опросы.",
  "polls_error_load_votes": "Не удалось загрузить все голоса. Повторить",
  "polls_error_open_location":
      "Ни одно приложение не смогло открыть эту геопозицию.",
  "polls_error_save":
      "Не удалось сохранить опрос. Проверьте подключение и попробуйте снова.",
  "polls_error_share_location":
      "Не удалось поделиться этой геопозицией. Проверьте подключение и попробуйте снова.",
  "polls_error_vote": "Не удалось отправить ваш голос. Попробуйте снова.",
  "polls_filter_ongoing": "Текущие",
  "polls_filter_past": "Прошедшие",
  "polls_final_results":
      "Итоговые результаты на основе {count, plural, one{{count} голоса} few{{count} голосов} many{{count} голосов} other{{count} голоса}}",
  "polls_hide_votes": "Скрыть голоса",
  "polls_hide_votes_subtitle":
      "Показывать результаты только после завершения опроса",
  "polls_increase_votes": "Увеличить число голосов на человека",
  "polls_location_denied":
      "У Parallax нет доступа к вашей геопозиции. Вы всё равно можете поставить метку, перемещая карту.",
  "polls_location_denied_forever":
      "У Parallax нет доступа к вашей геопозиции. Доступ можно включить в Настройках.",
  "polls_location_gps_disabled":
      "Включите GPS, чтобы пользоваться функциями геопозиции.",
  "polls_location_sharing_title": "Отправка геопозиции",
  "polls_location_title": "Геопозиция",
  "polls_location_unavailable":
      "Parallax не удалось получить вашу геопозицию. Попробуйте позже.",
  "polls_marker_me": "Я",
  "polls_move_map_to_my_location": "Переместить карту к моей геопозиции",
  "polls_move_map_to_place_pin": "Переместите карту, чтобы поставить метку",
  "polls_no_ongoing": "Текущих опросов нет.",
  "polls_no_past": "Прошедших опросов нет.",
  "polls_on_the_map": "На карте",
  "polls_open_in_maps": "Открыть в картах",
  "polls_open_room_to_browse":
      "Откройте эту комнату, чтобы посмотреть её опросы.",
  "polls_open_settings": "Открыть настройки",
  "polls_option_label": "Вариант {number}",
  "polls_options_section": "Варианты",
  "polls_osm_attribution": "© Участники OpenStreetMap",
  "polls_percent_of_votes": "{percent} процентов от всех голосов",
  "polls_pinned_location": "Отмеченное место",
  "polls_poll": "Опрос",
  "polls_question_hint": "О чём опрос?",
  "polls_question_label": "Вопрос",
  "polls_question_section": "Вопрос или тема",
  "polls_results_after_end": "Результаты появятся после завершения опроса",
  "polls_room_details_subtitle": "Текущие и прошлые опросы в этой комнате",
  "polls_sender_location": "Местоположение отправителя",
  "polls_sender_location_caption": "Местоположение {sender}",
  "polls_share_location": "Поделиться местоположением",
  "polls_share_my_location": "Поделиться моим местоположением",
  "polls_share_selected_location": "Поделиться выбранным местом",
  "polls_shared_at_coords": "Отправлено {when} · {lat}, {lon}",
  "polls_shared_location": "Отправленное местоположение",
  "polls_show_location_on_map": "Показать место на карте",
  "polls_title": "Опросы",
  "polls_total_votes": "Всего голосов: {count}",
  "polls_vote_count":
      "{count, plural, one{{count} голос} few{{count} голоса} many{{count} голосов} other{{count} голоса}}",
  "polls_votes_per_person": "Голосов на человека",
  "polls_winning_answer": "Это победивший ответ",
  "polls_your_current_location": "Ваше текущее местоположение",
  "saved_add_chats": "Добавить чаты",
  "saved_add_icon": "Добавить значок",
  "saved_add_to_folder_title": "Добавить «{room}» в папку",
  "saved_all_rooms": "Все комнаты",
  "saved_change_icon": "Изменить значок",
  "saved_chat_count":
      "{count, plural, one{{count} чат} few{{count} чата} many{{count} чатов} other{{count} чата}}",
  "saved_chat_direct": "Личный чат",
  "saved_chat_folder_singular": "Папка чатов",
  "saved_chat_folders": "Папки чатов",
  "saved_chat_invitation": "Приглашение",
  "saved_chat_room": "Комната",
  "saved_chat_types": "Типы чатов",
  "saved_chat_types_footer":
      "Чаты этих типов появляются в папке автоматически.",
  "saved_create_folder": "Создать папку",
  "saved_delete_folder": "Удалить папку",
  "saved_delete_folder_message":
      "Папка удаляется на всех ваших устройствах. Чаты в ней не затрагиваются.",
  "saved_delete_folder_title": "Удалить «{name}»?",
  "saved_done_count": "Готово ({count})",
  "saved_edit_folder": "Изменить папку",
  "saved_exclude_chats": "Исключить чаты",
  "saved_excluded_chats": "Исключённые чаты",
  "saved_excluded_chats_footer":
      "Никогда не показываются в этой папке, даже если подходят по типу.",
  "saved_eyebrow": "Сохранённое",
  "saved_find_chat_hint": "Найти чат",
  "saved_folder_all": "Все",
  "saved_folder_count":
      "{count, plural, one{{count} папка} few{{count} папки} many{{count} папок} other{{count} папки}}",
  "saved_folder_delete_error":
      "Не удалось удалить эту папку. Повторите попытку.",
  "saved_folder_empty": "Пусто",
  "saved_folder_full": "В эту папку больше нельзя добавить чаты.",
  "saved_folder_name_hint": "Работа, Семья, Проекты…",
  "saved_folder_name_label": "Название папки",
  "saved_folder_save_error":
      "Не удалось сохранить эту папку. Повторите попытку.",
  "saved_folder_sync_footer":
      "Папки синхронизируются между вашими устройствами. На домашнем сервере хранятся только названия папок и ID чатов.",
  "saved_folder_tab_unread": "{label}, непрочитанных: {count}",
  "saved_folder_too_large":
      "Слишком много папок или чатов в папках. Удалите часть и повторите попытку.",
  "saved_folder_update_error":
      "Не удалось обновить эту папку. Повторите попытку.",
  "saved_folder_validation_hint":
      "Выберите хотя бы один тип чатов или добавьте чат.",
  "saved_folders_reorder_error":
      "Не удалось изменить порядок папок. Повторите попытку.",
  "saved_folders_screen_footer":
      "Папки отображаются как вкладки над чатами. Чтобы изменить вкладку, нажмите и удерживайте её. Папки синхронизируются между вашими устройствами; на домашнем сервере хранятся только названия папок и ID чатов.",
  "saved_folders_sync_short":
      "Папки синхронизируются между вашими устройствами.",
  "saved_folders_update_error": "Не удалось обновить папки. Повторите попытку.",
  "saved_go_to_message": "Перейти к сообщению",
  "saved_group_chats_into_tabs": "Группируйте чаты по вкладкам",
  "saved_icon_subtitle": "Необязательный эмодзи на вкладке папки",
  "saved_included_chats": "Включённые чаты",
  "saved_included_chats_footer": "Всегда показываются в этой папке.",
  "saved_jump_failed":
      "Не удалось перейти к этому сообщению. Открываем комнату.",
  "saved_load_failed_subtitle": "Нажмите, чтобы повторить.",
  "saved_load_failed_title": "Не удалось загрузить это сообщение",
  "saved_message_count":
      "{count, plural, one{{count} сообщение} few{{count} сообщения} many{{count} сообщений} other{{count} сообщения}}",
  "saved_message_saved": "Сообщение сохранено",
  "saved_message_unavailable_subtitle": "Возможно, это сообщение удалено.",
  "saved_message_unavailable_title": "Сообщение недоступно",
  "saved_messages_footer":
      "Сохранённые сообщения синхронизируются между вашими устройствами. На домашнем сервере хранятся только ссылки на них, но не текст. Чтобы убрать сообщение, смахните его.",
  "saved_messages_title": "Сохранённые сообщения",
  "saved_move_left": "Сдвинуть влево",
  "saved_move_right": "Сдвинуть вправо",
  "saved_new_folder": "Новая папка",
  "saved_new_folder_ellipsis": "Новая папка…",
  "saved_no_chats_found": "Чаты не найдены",
  "saved_no_folders_subtitle":
      "Группируйте чаты по вкладкам, например «Работа» или «Семья».",
  "saved_no_folders_yet": "Папок пока нет",
  "saved_no_longer_in_room": "Вы больше не в этой комнате.",
  "saved_no_saved_messages": "Сохранённых сообщений пока нет",
  "saved_no_saved_messages_body":
      "Нажмите и удерживайте любое сообщение и выберите «Сохранить», чтобы оно осталось здесь. Сохранённые сообщения синхронизируются между вашими устройствами; хранятся только ссылки на них, но не текст.",
  "saved_note_to_self": "Личные заметки",
  "saved_note_to_self_empty_preview": "Заметки, ссылки и файлы только для вас",
  "saved_note_to_self_encryption_unavailable":
      "Шифрование пока недоступно на этом устройстве, поэтому чат для личных заметок не создан. Настройте шифрование и повторите попытку.",
  "saved_note_to_self_not_synced":
      "Чат для личных заметок готов, но ещё не синхронизирован. Повторите попытку чуть позже.",
  "saved_note_to_self_open_error":
      "Не удалось открыть личные заметки. Повторите попытку.",
  "saved_note_to_self_subtitle_exists": "Ваши личные зашифрованные заметки",
  "saved_note_to_self_subtitle_new":
      "Начните личный зашифрованный чат с самим собой",
  "saved_nothing_saved_yet": "Пока ничего не сохранено",
  "saved_pinned": "Закреплённые",
  "saved_remove_error": "Не удалось убрать это сохранённое сообщение.",
  "saved_remove_from_saved": "Убрать из сохранённых",
  "saved_remove_icon": "Убрать значок",
  "saved_removed_from_saved": "Убрано из сохранённых сообщений",
  "saved_reorder_folders": "Изменить порядок папок",
  "saved_restore_error": "Не удалось восстановить это сохранённое сообщение.",
  "saved_room_unavailable_subtitle":
      "Вы больше не в этой комнате. Вступите в неё снова, чтобы увидеть это сообщение, или уберите его из сохранённых.",
  "saved_room_unavailable_title": "Комната недоступна",
  "saved_save_changes": "Сохранить изменения",
  "saved_settings_footer":
      "Сохранённые сообщения и папки синхронизируются между вашими устройствами через учётную запись. Хранятся только ID чатов и сообщений и названия папок, но не текст сообщений.",
  "saved_start_note_to_self": "Начните личные заметки",
  "saved_start_note_to_self_subtitle":
      "Личный зашифрованный чат только для вас, синхронизируемый между вашими устройствами.",
  "saved_type_favourites": "Избранное",
  "saved_type_favourites_subtitle": "Чаты, добавленные в избранное",
  "saved_type_invites": "Приглашения",
  "saved_type_invites_subtitle": "Ожидающие приглашения",
  "saved_type_people": "Люди",
  "saved_type_people_subtitle": "Личные чаты",
  "saved_type_rooms_subtitle": "Групповые чаты",
  "saved_type_unread": "Непрочитанные",
  "saved_type_unread_subtitle": "Чаты с непрочитанными сообщениями",
  "saved_undo": "Отменить",
  "saved_unknown_room": "Неизвестная комната",
  "saved_update_error": "Не удалось обновить сохранённые сообщения.",
  "saved_view": "Посмотреть",
  "sec_account_password": "Пароль учётной записи",
  "sec_account_password_helper":
      "Оставьте поле пустым, если входите через браузер; там вас попросят одобрить сброс.",
  "sec_action_failed":
      "Не получилось. Проверьте подключение и повторите попытку.",
  "sec_allow_key_storage": "Разрешить хранилище ключей",
  "sec_approve_reset_body":
      "Ваш поставщик учётной записи просит подтвердить этот сброс в браузере ({host}). Одобрите его там, затем вернитесь и продолжите.",
  "sec_approve_reset_title": "Одобрите сброс",
  "sec_cancel_reset": "Отменить сброс",
  "sec_cant_confirm": "Не можете подтвердить?",
  "sec_change": "Изменить",
  "sec_change_recovery_key": "Изменить ключ восстановления",
  "sec_change_recovery_key_failed":
      "Ключ восстановления не изменён. Проверьте текущий ключ или парольную фразу и подключение; старый ключ по-прежнему действует.",
  "sec_change_recovery_key_intro":
      "После смены ключа восстановления старый перестанет действовать. Перед переключением все секреты копируются в новый ключ и проверяются, поэтому при прерывании текущий ключ останется рабочим. Не меняйте восстановление одновременно в других клиентах Matrix.",
  "sec_change_recovery_key_question": "Изменить ключ восстановления?",
  "sec_changing": "Изменение…",
  "sec_checking_security": "Проверка безопасности…",
  "sec_choose_file": "Выбрать файл",
  "sec_choose_how_to_verify":
      "Выберите способ подтверждения, чтобы настроить защищённый обмен сообщениями.",
  "sec_choose_room_key_file": "Выберите файл с ключами комнат",
  "sec_confirm_digital_identity": "Подтвердите свою цифровую личность",
  "sec_confirm_later_body":
      "Element X требует этот шаг; Parallax позволяет пока продолжить без него. Пока вы не подтвердите личность, это устройство не сможет читать зашифрованную историю с других ваших устройств и из хранилища ключей, а собеседники могут видеть его как неподтверждённое. Мы спросим снова при следующем запуске Parallax; подтвердить можно и в любое время в разделе «Настройки → Безопасность».",
  "sec_confirm_later_title": "Подтвердить позже?",
  "sec_confirm_passphrase": "Повторите парольную фразу",
  "sec_continue_without_confirming": "Продолжить без подтверждения",
  "sec_could_not_check_identity":
      "Не удалось проверить вашу личность. Повторите попытку.",
  "sec_could_not_open_file": "Не удалось открыть этот файл.",
  "sec_could_not_start_verification":
      "Не удалось начать подтверждение. Повторите попытку.",
  "sec_could_not_update_identity":
      "Не удалось обновить эту личность. Проверьте её ещё раз.",
  "sec_current_recovery_key_label":
      "Текущий ключ восстановления или парольная фраза",
  "sec_delete_key_storage": "Удалить хранилище ключей",
  "sec_delete_key_storage_dialog_body":
      "Вы потеряете зашифрованную историю чатов, если удалите все свои устройства.",
  "sec_delete_key_storage_dialog_title": "Удалить хранилище ключей?",
  "sec_delete_key_storage_failed":
      "Хранилище ключей удалено не полностью. Проверьте подключение и повторите попытку.",
  "sec_deleting": "Удаление…",
  "sec_device_is_verified": "Это устройство подтверждено",
  "sec_device_not_verified": "Это устройство не подтверждено",
  "sec_device_unverified_subtitle":
      "Подтвердите его, чтобы читать зашифрованную историю и чтобы собеседники могли ему доверять.",
  "sec_device_verified": "Устройство подтверждено",
  "sec_device_verified_body":
      "Теперь вы можете безопасно читать и отправлять сообщения, а ваши собеседники тоже могут доверять этому устройству.",
  "sec_device_verified_subtitle": "Подписано вашей цифровой личностью.",
  "sec_digital_identity": "Цифровая личность",
  "sec_disable_key_storage_bullet_history":
      "На новых устройствах не будет истории зашифрованных сообщений",
  "sec_disable_key_storage_bullet_recovery":
      "Ключ восстановления по-прежнему подтвердит вашу цифровую личность на новых устройствах",
  "sec_disable_key_storage_bullet_signed_out":
      "Вы потеряете доступ к зашифрованным сообщениям, если выйдете из Parallax на всех устройствах",
  "sec_disable_key_storage_intro":
      "При удалении хранилища ключей ваши ключи сообщений удаляются с сервера и отключаются следующие функции безопасности:",
  "sec_disable_key_storage_title": "Отключить хранилище ключей и удалить его?",
  "sec_encrypted_keys_count":
      "{count, plural, one{{count} ваш ключ зашифрован} few{{count} ваших ключа зашифрованы} many{{count} ваших ключей зашифрованы} other{{count} вашего ключа зашифровано}}",
  "sec_encryption": "Шифрование",
  "sec_enter_passphrase": "Введите парольную фразу",
  "sec_enter_recovery_key_desc":
      "Убедитесь, что никто не видит этот экран. Подойдёт также ключ безопасности или секретная фраза.",
  "sec_enter_recovery_key_title": "Введите ключ восстановления",
  "sec_export": "Экспортировать",
  "sec_export_room_keys": "Экспортировать ключи комнат",
  "sec_export_room_keys_subtitle": "Сохранить их в зашифрованный файл",
  "sec_exported_keys_count":
      "{count, plural, one{Экспортирован {count} ключ} few{Экспортировано {count} ключа} many{Экспортировано {count} ключей} other{Экспортировано {count} ключа}}",
  "sec_exporting": "Экспорт…",
  "sec_finish_turning_off_key_storage": "Завершить отключение хранилища ключей",
  "sec_go_back": "Назад",
  "sec_identity_reset": "Цифровая личность {name} ({userId}) была сброшена. ",
  "sec_identity_verified_reset":
      "Подтверждённая цифровая личность {name} ({userId}) была сброшена. ",
  "sec_import": "Импортировать",
  "sec_import_room_keys": "Импортировать ключи комнат",
  "sec_import_room_keys_subtitle":
      "Восстановить ключи из экспортированного файла",
  "sec_imported_keys_count":
      "{total, plural, one{Импортировано {imported} из {total} ключа} few{Импортировано {imported} из {total} ключей} many{Импортировано {imported} из {total} ключей} other{Импортировано {imported} из {total} ключа}}",
  "sec_importing": "Импорт…",
  "sec_incorrect_recovery_key":
      "Неверный ключ восстановления, или не удалось подтвердить личность. Повторите попытку.",
  "sec_ive_approved_it": "Сброс одобрен",
  "sec_key_error_bad_passphrase":
      "Не удалось расшифровать этот файл. Проверьте парольную фразу и повторите попытку. Если она верна, возможно, файл был изменён.",
  "sec_key_error_damaged": "Этот файл ключей неполный или повреждён.",
  "sec_key_error_export_generic":
      "Не удалось экспортировать ключи. Ничего не сохранено.",
  "sec_key_error_import_generic":
      "Не удалось импортировать ключи из этого файла.",
  "sec_key_error_interrupted":
      "Импорт остановился до завершения. {kept} Повторите попытку, чтобы импортировать остальные.",
  "sec_key_error_invalid_content":
      "Файл расшифрован, но не содержит ключей комнат.",
  "sec_key_error_no_keys":
      "На этом устройстве пока нет ключей комнат для экспорта.",
  "sec_key_error_not_key_file":
      "Это не файл с ключами комнат. Выберите файл, экспортированный из Parallax, Element или другого приложения Matrix.",
  "sec_key_error_session_changed_export":
      "Вы вышли или сменили учётную запись, поэтому ничего не экспортировано.",
  "sec_key_error_session_changed_import":
      "Вы вышли или сменили учётную запись, поэтому импорт остановлен. {kept}",
  "sec_key_error_too_large": "Этот файл слишком велик для файла ключей.",
  "sec_key_error_unavailable":
      "Шифрование занято или недоступно. Завершите подтверждение или изменение хранилища ключей и повторите попытку.",
  "sec_key_error_unreadable": "Не удалось прочитать этот файл ключей.",
  "sec_key_error_unsupported":
      "Parallax не поддерживает формат этого файла ключей.",
  "sec_key_export_intro":
      "Здесь можно экспортировать в локальный файл ключи сообщений, полученных в зашифрованных комнатах. Позже вы сможете импортировать этот файл в другой клиент Matrix, чтобы он тоже мог расшифровать эти сообщения.",
  "sec_key_export_not_saved":
      "Файл не сохранён. Чтобы завершить, выберите, куда его сохранить.",
  "sec_key_export_save_failed":
      "Не удалось сохранить файл. Попробуйте другое место.",
  "sec_key_export_save_prompt": "Сохраните файл, чтобы завершить экспорт.",
  "sec_key_export_saved_body":
      "Сохранено как {fileName}. Храните файл и парольную фразу в надёжном месте и удалите файл после импорта.",
  "sec_key_export_warning":
      "Любой, кто сможет прочитать экспортированный файл, сможет расшифровать все доступные вам зашифрованные сообщения, поэтому храните его надёжно. Введите ниже уникальную парольную фразу; она используется только для шифрования этого файла и понадобится для его импорта.",
  "sec_key_import_intro":
      "Здесь можно импортировать ключи шифрования, ранее экспортированные из другого клиента Matrix. После этого вы сможете расшифровать все сообщения, которые мог расшифровать тот клиент.",
  "sec_key_import_passphrase_hint":
      "Экспортированный файл защищён парольной фразой. Введите её здесь, чтобы расшифровать файл.",
  "sec_key_import_skipped":
      "Ключи, которые у вас уже были или которые не удалось использовать, пропущены.",
  "sec_key_import_unlocked_note":
      "Сообщения, которые открывают эти ключи, расшифровываются по мере загрузки. Импортированные ключи считаются полученными от другого устройства, а не подтверждёнными.",
  "sec_key_storage": "Хранилище ключей",
  "sec_key_storage_and_recovery": "Хранилище ключей и восстановление",
  "sec_key_storage_deleted": "Хранилище ключей удалено.",
  "sec_key_storage_incomplete_desc":
      "Хранилище ключей настроено лишь частично, например после прерванного изменения.",
  "sec_key_storage_off_desc":
      "Хранилище ключей отключено. Новые устройства не смогут читать вашу зашифрованную историю.",
  "sec_key_storage_on": "Хранилище ключей включено.",
  "sec_key_storage_on_desc":
      "Резервная копия ключей сообщений защищена сквозным шифрованием, поэтому новые устройства могут читать вашу историю чатов.",
  "sec_keys_kept":
      "{count, plural, =0{Ключи не импортированы.} one{{count} уже импортированный ключ сохранён.} few{{count} уже импортированных ключа сохранены.} many{{count} уже импортированных ключей сохранены.} other{{count} уже импортированного ключа сохранены.}}",
  "sec_later": "Позже",
  "sec_learn_more": "Подробнее",
  "sec_new_recovery_key_active": "Ваш новый ключ восстановления активен",
  "sec_new_recovery_phrase_warning":
      "Ваша новая фраза восстановления. Никому её не сообщайте!",
  "sec_no_file_chosen": "Файл не выбран",
  "sec_no_other_device_or_key":
      "У вас нет доступа к другим подтверждённым устройствам или ключу восстановления, поэтому для защищённой переписки на этом устройстве придётся сбросить цифровую личность.",
  "sec_old_recovery_key_partial":
      "Новый ключ активен, но некоторые секреты всё ещё можно прочитать и старым ключом. Позже смените ключ ещё раз, чтобы окончательно отключить старый.",
  "sec_old_recovery_key_retired":
      "Ваш старый ключ восстановления больше не работает.",
  "sec_open_browser": "Открыть браузер",
  "sec_other_identities_changed":
      "{count, plural, one{Также изменилась личность ещё {count} человека.} few{Также изменились личности ещё {count} человек.} many{Также изменились личности ещё {count} человек.} other{Также изменились личности ещё {count} человека.}}",
  "sec_passphrase_fair":
      "Средняя: чем длиннее парольная фраза, тем она надёжнее",
  "sec_passphrase_strong": "Надёжная парольная фраза",
  "sec_passphrase_weak":
      "Слишком слабая: используйте более длинную и разнообразную парольную фразу",
  "sec_passphrases_must_match": "Парольные фразы должны совпадать",
  "sec_progress_collecting": "Сбор ключей…",
  "sec_progress_collecting_count": "Сбор ключей… {done} из {total}",
  "sec_progress_decrypting": "Проверка парольной фразы и расшифровка…",
  "sec_progress_encrypting": "Шифрование файла…",
  "sec_progress_importing": "Импорт ключей…",
  "sec_progress_importing_count": "Импорт ключей… {done} из {total}",
  "sec_progress_starting": "Запуск…",
  "sec_recovery": "Восстановление",
  "sec_recovery_cannot_be_changed":
      "Изменить восстановление нельзя, пока настройка вашей личности в этом аккаунте не завершена.",
  "sec_recovery_key_confirmed_syncing":
      "Ключ восстановления подтверждён. Ожидание синхронизации новой подписи этого устройства…",
  "sec_recovery_key_instead_of_phrase":
      "Ключ восстановления (подходит вместо сохранённой фразы):",
  "sec_recovery_key_or_passphrase_label":
      "Ключ восстановления или парольная фраза",
  "sec_recovery_not_setup_desc":
      "Настройте восстановление, чтобы сохранить цифровую личность и историю чатов, если вы потеряете все устройства.",
  "sec_recovery_setup_desc":
      "Ключ восстановления вернёт вашу цифровую личность и хранилище ключей, если вы потеряете доступ ко всем устройствам.",
  "sec_reenter_phrase_label": "Введите фразу ещё раз для подтверждения",
  "sec_reset_bullet_devices":
      "Все устройства, на которых выполнен вход, придётся подтвердить заново",
  "sec_reset_bullet_history":
      "Вы потеряете историю сообщений, которая хранится только на сервере",
  "sec_reset_bullet_kept":
      "Данные аккаунта, контакты, настройки и список чатов сохранятся",
  "sec_reset_bullet_others":
      "Другие пользователи увидят, что ваша цифровая личность сброшена",
  "sec_reset_confirm_dialog_body": "Это действие необратимо.",
  "sec_reset_confirm_dialog_title":
      "Вы действительно хотите сбросить цифровую личность?",
  "sec_reset_digital_identity": "Сбросить цифровую личность",
  "sec_reset_digital_identity_subtitle":
      "Только если вы потеряли ключ восстановления и все подтверждённые устройства.",
  "sec_reset_done_body":
      "Новые ключи перекрёстной подписи, хранилище секретов и хранилище ключей настроены. Подтвердите другие свои устройства заново. Ваши собеседники увидят, что ваша личность была сброшена.",
  "sec_reset_done_title": "Ваша цифровая личность сброшена",
  "sec_reset_explain_note":
      "Сбрасывайте цифровую личность, только если у вас нет доступа к другому подтверждённому устройству и нет ключа восстановления.",
  "sec_reset_explain_title":
      "Не можете подтвердить? Придётся сбросить цифровую личность.",
  "sec_reset_failed":
      "Сброс не завершён. Проверьте пароль аккаунта и подключение, затем попробуйте снова. Не удаляйте сохранённую новую фразу: она понадобится, если сервер принял часть изменений.",
  "sec_reset_form_title": "Сброс цифровой личности",
  "sec_reset_in_progress_note":
      "Создаются новые ключи перекрёстной подписи, хранилище секретов и хранилище ключей. Не закрывайте Parallax.",
  "sec_reset_step_1":
      "1. Сохраните новую фразу восстановления. Она заменяет старый ключ восстановления и показывается до внесения изменений.",
  "sec_reset_step_2":
      "2. Введите {word}, чтобы подтвердить: вы понимаете, что отменить это нельзя.",
  "sec_reset_step_3": "3. Введите пароль аккаунта, чтобы продолжить.",
  "sec_resetting": "Сброс…",
  "sec_room_keys": "Ключи комнат",
  "sec_room_keys_desc":
      "Храните копию ключей сообщений под защитой парольной фразы или импортируйте ключи из Element либо другого приложения Matrix.",
  "sec_save_file": "Сохранить файл",
  "sec_saved_phrase_outside_parallax": "Я сохранил(а) эту фразу вне Parallax",
  "sec_saved_recovery_credentials": "Я сохранил(а) данные для восстановления",
  "sec_screen_protection_step_blocked":
      "Защита экрана недоступна, поэтому этот шаг не начат.",
  "sec_screen_protection_unavailable": "Защита экрана недоступна.",
  "sec_secure_messaging": "Защищённая переписка",
  "sec_setup_desc_blocked":
      "Безопасно завершить настройку имеющихся ключей здесь нельзя. Сохраните все фразы восстановления, которые у вас есть. Если восстановить устройства или ключи не получится, можно сбросить цифровую личность.",
  "sec_setup_desc_create":
      "У вашего аккаунта ещё нет цифровой личности. Создайте её, чтобы подтвердить устройства и сделать резервную копию ключей сообщений. Сначала нужно будет сохранить фразу восстановления.",
  "sec_setup_desc_repair":
      "Часть вашей личности уже существует. Введите ключ восстановления или парольную фразу, чтобы завершить настройку без замены.",
  "sec_setup_desc_single_device":
      "В ваш аккаунт выполнен вход на других устройствах. Создать новую личность можно, только если это устройство единственное. Выйдите на остальных и проверьте снова.",
  "sec_setup_encryption": "Настроить шифрование",
  "sec_setup_recovery": "Настроить восстановление",
  "sec_setup_secure_messaging": "Настроить защищённую переписку",
  "sec_status_unavailable": "Состояние безопасности недоступно",
  "sec_turn_on": "Включить",
  "sec_turn_on_key_storage_desc":
      "Введите ключ восстановления или парольную фразу. Будет создана новая резервная копия, защищённая вашим текущим ключом восстановления.",
  "sec_turn_on_key_storage_failed":
      "Не удалось включить хранилище ключей. Проверьте ключ восстановления. Ничего не сброшено.",
  "sec_turn_on_key_storage_title": "Включить хранилище ключей",
  "sec_type_word_label": "Введите {word}",
  "sec_use_another_device": "Использовать другое устройство",
  "sec_use_recovery_key": "Использовать ключ восстановления",
  "sec_verify": "Подтвердить",
  "sec_verify_again": "Подтвердить снова",
  "sec_verify_this_device": "Подтвердить это устройство",
  "sec_waiting_for_other_device":
      "Откройте приложение на другом подтверждённом устройстве и примите запрос. Не закрывайте приложение на обоих устройствах, пока сравниваете эмодзи.",
  "sec_withdraw_verification": "Отозвать подтверждение",
  "sec_yes_reset_now": "Да, сбросить сейчас",
  "spaces_admin_add_rooms_title": "Добавить комнаты",
  "spaces_admin_add_rooms_failed":
      "{count, plural, one{Не удалось добавить {count} комнату. Проверьте права и попробуйте снова.} few{Не удалось добавить {count} комнаты. Проверьте права и попробуйте снова.} many{Не удалось добавить {count} комнат. Проверьте права и попробуйте снова.} other{Не удалось добавить {count} комнаты. Проверьте права и попробуйте снова.}}",
  "spaces_admin_search_rooms_hint": "Поиск комнат",
  "spaces_admin_no_rooms_to_add": "Нет комнат для добавления",
  "spaces_admin_no_rooms_found": "Комнаты не найдены",
  "spaces_admin_no_rooms_to_add_message":
      "Здесь показаны комнаты, к которым вы присоединились и которых ещё нет в этом пространстве. Личные чаты и пространства добавить нельзя.",
  "spaces_admin_add_room_access_footer":
      "Добавление комнаты не влияет на доступ к ней. Изменить доступ можно в разделе «Сведения о комнате» › «Безопасность и конфиденциальность».",
  "spaces_admin_member_count":
      "{count, plural, one{{count} участник} few{{count} участника} many{{count} участников} other{{count} участника}}",
  "spaces_admin_suggest_to_members": "Рекомендовать участникам пространства",
  "spaces_admin_add_rooms_button":
      "{count, plural, one{Добавить {count} комнату} few{Добавить {count} комнаты} many{Добавить {count} комнат} other{Добавить {count} комнаты}}",
  "spaces_admin_avatar_pick_failed":
      "Не удалось использовать это изображение. Попробуйте другое.",
  "spaces_admin_the_space_fallback": "пространство",
  "spaces_admin_access_space_members": "Участники пространства",
  "spaces_admin_access_space_members_desc":
      "Присоединиться могут все участники {space}.",
  "spaces_admin_access_ask_to_join": "По запросу",
  "spaces_admin_access_ask_to_join_space_desc":
      "Участники {space} могут присоединиться сразу, остальные должны запросить доступ.",
  "spaces_admin_access_private": "Частный доступ",
  "spaces_admin_access_private_room_desc":
      "Присоединиться могут только приглашённые. Сообщения защищены сквозным шифрованием.",
  "spaces_admin_access_public": "Публичный доступ",
  "spaces_admin_access_public_desc":
      "Присоединиться может кто угодно, в том числе люди не из вашей организации.",
  "spaces_admin_access_private_space_desc":
      "Присоединиться могут только приглашённые.",
  "spaces_admin_access_ask_to_join_space_root_desc":
      "Запросить доступ может кто угодно, но запрос должен принять администратор или модератор.",
  "spaces_admin_your_server_fallback": "ваш сервер",
  "spaces_admin_new_room_title": "Новая комната",
  "spaces_admin_new_space_title": "Новое пространство",
  "spaces_admin_spaces_unavailable":
      "Пространства недоступны для этого аккаунта.",
  "spaces_admin_choose_room_avatar": "Выбрать аватар комнаты",
  "spaces_admin_choose_space_avatar": "Выбрать аватар пространства",
  "spaces_admin_room_name_label": "Название комнаты",
  "spaces_admin_space_name_label": "Название пространства",
  "spaces_admin_add_name_hint": "Добавьте название…",
  "spaces_admin_topic_label": "Тема (необязательно)",
  "spaces_admin_add_description_hint": "Добавьте описание…",
  "spaces_admin_who_has_access": "У кого есть доступ",
  "spaces_admin_address_section": "Адрес",
  "spaces_admin_address_footer":
      "Для отображения в публичном каталоге нужен адрес.",
  "spaces_admin_room_address_label": "Адрес комнаты",
  "spaces_admin_space_address_label": "Адрес пространства",
  "spaces_admin_invalid_address": "Недопустимый адрес",
  "spaces_admin_room_not_created": "Комната не создана",
  "spaces_admin_space_not_created": "Пространство не создано",
  "spaces_admin_creation_not_confirmed": "Создание не подтверждено",
  "spaces_admin_creation_not_confirmed_message":
      "Возможно, запрос уже дошёл до вашего сервера. Проверьте список комнат, прежде чем пробовать снова.",
  "spaces_admin_room_created": "Комната создана",
  "spaces_admin_space_created": "Пространство создано",
  "spaces_admin_sync_not_ready":
      "Синхронизация ещё не готова. Проверьте чуть позже.",
  "spaces_admin_room_link_failed": "Пока не удалось добавить в пространство.",
  "spaces_admin_creation_in_progress": "Комната ещё создаётся",
  "spaces_admin_creation_in_progress_message":
      "Дождитесь завершения предыдущего запроса.",
  "spaces_admin_creating": "Создание…",
  "spaces_admin_create_room": "Создать комнату",
  "spaces_admin_create_space": "Создать пространство",
  "spaces_admin_leave_load_error":
      "Не удалось загрузить комнаты этого пространства. Проверьте подключение.",
  "spaces_admin_leave_anyway_title": "Всё равно выйти?",
  "spaces_admin_leave_anyway_message":
      "Вы единственный администратор {spaceName}. Если вы выйдете, никто не сможет менять настройки и управлять комнатами.",
  "spaces_admin_leave_anyway": "Всё равно выйти",
  "spaces_admin_leave_room_failed":
      "Не удалось выйти из {name}. Попробуйте снова.",
  "spaces_admin_leave_space_failed":
      "Не удалось покинуть пространство. Попробуйте снова.",
  "spaces_admin_leave_space_title": "Покинуть пространство",
  "spaces_admin_leave_prepare_failed": "Не удалось подготовить выход",
  "spaces_admin_leave_only_admin_heading":
      "Вы единственный администратор {spaceName}",
  "spaces_admin_leave_space_heading": "Выйти из {spaceName}?",
  "spaces_admin_leave_assign_admin_warning":
      "Прежде чем выйти, нужно назначить другого администратора этого пространства.",
  "spaces_admin_leave_assign_admin_subtitle":
      "Иначе никто не сможет им управлять.",
  "spaces_admin_choose_admins": "Выбрать администраторов",
  "spaces_admin_leave_select_rooms_footer":
      "Выберите комнаты, которые хотите покинуть. Доступны те, где есть и другие администраторы.",
  "spaces_admin_rooms_selected_count":
      "{count, plural, one{Выбрана {count} комната} few{Выбраны {count} комнаты} many{Выбрано {count} комнат} other{Выбрано {count} комнаты}}",
  "spaces_admin_deselect_all": "Снять выделение",
  "spaces_admin_select_all": "Выбрать все",
  "spaces_admin_space_label": "Пространство",
  "spaces_admin_rooms_stay_in_title": "Комнаты, в которых вы останетесь",
  "spaces_admin_rooms_stay_in_footer":
      "Вы останетесь в этих комнатах, потому что вы их единственный администратор.",
  "spaces_admin_room_admin_suffix": "{name} (администратор)",
  "spaces_admin_leave_rooms_and_space":
      "{count, plural, one{Покинуть {count} комнату и пространство} few{Покинуть {count} комнаты и пространство} many{Покинуть {count} комнат и пространство} other{Покинуть {count} комнаты и пространство}}",
  "spaces_admin_manage_spaces_title": "Управление пространствами",
  "spaces_admin_authorised_spaces_intro":
      "Пространства, участники которых могут присоединиться к комнате без приглашения.",
  "spaces_admin_your_spaces": "Ваши пространства",
  "spaces_admin_other_spaces_not_member":
      "Другие пространства, в которых вы не состоите",
  "spaces_admin_unknown_space": "(Неизвестное пространство)",
  "spaces_admin_no_spaces_to_choose": "Нет пространств для выбора",
  "spaces_admin_no_spaces_to_choose_message":
      "Добавьте эту комнату в пространство, в котором вы состоите, и попробуйте снова.",
  "spaces_admin_load_space_error":
      "Не удалось загрузить это пространство. Проверьте подключение.",
  "spaces_admin_update_suggestion_failed":
      "Не удалось обновить рекомендацию. Попробуйте снова.",
  "spaces_admin_move_room_failed":
      "Не удалось переместить комнату. Попробуйте снова.",
  "spaces_admin_remove_room_confirm_title":
      "Удалить {roomName} из {spaceName}?",
  "spaces_admin_remove_room_confirm_message":
      "Удаление комнаты из пространства не влияет на доступ к ней. Изменить доступ можно в разделе «Сведения о комнате» › «Безопасность и конфиденциальность».",
  "spaces_admin_remove_room_failed":
      "Не удалось удалить комнату. Попробуйте снова.",
  "spaces_admin_space_settings": "Настройки пространства",
  "spaces_admin_space_unavailable": "Пространство недоступно",
  "spaces_admin_add_existing_rooms": "Добавить существующие комнаты",
  "spaces_admin_create_new_room": "Создать новую комнату",
  "spaces_admin_add_first_room": "Добавьте первую комнату",
  "spaces_admin_no_rooms_in_space": "В этом пространстве пока нет комнат",
  "spaces_admin_manage_rooms_admin_footer":
      "Рекомендуемые комнаты выделяются для участников пространства. Изменить порядок или удалить комнаты можно в меню.",
  "spaces_admin_manage_rooms_readonly_footer":
      "Добавлять, удалять и переставлять комнаты могут только администраторы пространства.",
  "spaces_admin_room_count":
      "{count, plural, one{{count} комната} few{{count} комнаты} many{{count} комнат} other{{count} комнаты}}",
  "spaces_admin_suggested_badge": "Рекомендуется",
  "spaces_admin_not_joined_badge": "Вы не состоите",
  "spaces_admin_options_for_room": "Параметры для {name}",
  "spaces_admin_remove_suggestion": "Убрать из рекомендуемых",
  "spaces_admin_mark_as_suggested": "Отметить как рекомендуемую",
  "spaces_admin_move_up": "Вверх",
  "spaces_admin_move_down": "Вниз",
  "spaces_admin_remove_from_space": "Удалить из пространства",
  "spaces_admin_error_name_length":
      "Название должно содержать от 1 до 255 символов. Попробуйте снова.",
  "spaces_admin_error_address_required":
      "Для публичного доступа и доступа по запросу нужен действительный адрес. Проверьте его и попробуйте снова.",
  "spaces_admin_error_offline":
      "Войдите в аккаунт, подключитесь к сети и попробуйте снова.",
  "spaces_admin_error_encryption_unavailable":
      "Шифрование недоступно. Настройте его, прежде чем создавать частную комнату, и попробуйте снова.",
  "spaces_admin_error_avatar_too_large":
      "Это изображение слишком большое для аватара. Выберите поменьше.",
  "spaces_admin_error_avatar_upload":
      "Не удалось загрузить аватар. Попробуйте снова или удалите его.",
  "spaces_admin_error_session_changed":
      "Ваш сеанс изменился. Попробуйте снова.",
  "spaces_admin_error_choose_access":
      "Выберите, кто может присоединиться к пространству, и попробуйте снова.",
  "spaces_admin_error_join_space_first":
      "Присоединитесь к пространству, прежде чем создавать в нём комнаты.",
  "spaces_admin_error_no_add_permission":
      "У вас нет прав добавлять комнаты в это пространство.",
  "spaces_admin_error_access_not_supported":
      "Ваш сервер не поддерживает такой тип доступа. Выберите другой.",
  "spaces_admin_explore_rooms": "Обзор комнат",
  "spaces_admin_manage_rooms": "Управление комнатами",
  "spaces_admin_manage_rooms_subtitle":
      "Добавляйте, удаляйте, рекомендуйте и переставляйте комнаты этого пространства",
  "spaces_admin_add_to_space": "Добавить в пространство",
  "spaces_admin_add_room_access_note":
      "Добавление комнаты не влияет на доступ к ней.",
  "spaces_admin_added_to_space": "Добавлено в {spaceName}.",
  "spaces_admin_add_to_space_failed":
      "Не удалось добавить комнату в {spaceName}. Попробуйте снова.",
  "qr_login_link_recovery_description":
      "Parallax передаёт ключи шифрования новому устройству, чтобы оно сразу стало подтверждённым. Убедитесь, что никто не видит этот экран.",
  "qr_login_enter_2_digit_code": "Введите код из 2 цифр",
  "qr_login_link_new_device": "Привязать новое устройство",
  "qr_login_link_new_device_subtitle": "Вход на другом телефоне по QR-коду",
  "qr_login_new_device_linked": "Новое устройство привязано.",
  "qr_login_link_intro_subtitle":
      "Чтобы войти на другом телефоне, отсканируйте им показанный здесь QR-код. Новое устройство станет подтверждённым и сможет читать историю сообщений.",
  "qr_login_link_step_1":
      "Откройте Parallax или Element X на другом устройстве",
  "qr_login_link_step_2": "Выберите «Войти по QR-коду»",
  "qr_login_link_step_3":
      "Отсканируйте показанный здесь QR-код другим устройством",
  "qr_login_show_qr_code": "Показать QR-код",
  "qr_login_loading_qr_code": "Загрузка QR-кода…",
  "qr_login_qr_semantics_label": "QR-код для входа",
  "qr_login_enter_number_title":
      "Введите число, показанное на другом устройстве",
  "qr_login_enter_number_subtitle":
      "Это подтвердит, что соединение с другим устройством безопасно.",
  "qr_login_finish_in_browser_title": "Завершите в браузере",
  "qr_login_finish_in_browser_subtitle":
      "Подтвердите новый вход у поставщика учётной записи. Если появится код, проверьте, что он совпадает с кодом на другом устройстве.",
  "qr_login_open_browser_again": "Открыть браузер снова",
  "qr_login_sharing_encryption_keys": "Передаём ваши ключи шифрования",
  "qr_login_secrets_error_title": "Не удалось прочитать ключи шифрования",
  "qr_login_secrets_error_subtitle":
      "Проверьте ключ восстановления и повторите попытку. Чтобы привязать устройство, нужно настроить восстановление в разделе «Настройки → Безопасность».",
  "qr_login_error_cancelled_title": "Запрос на вход отменён",
  "qr_login_error_cancelled_subtitle": "Вход отменён на другом устройстве.",
  "qr_login_error_declined_title": "Вход отклонён",
  "qr_login_error_declined_subtitle": "Вход отклонён на другом устройстве.",
  "qr_login_error_expired_title": "Вход не был завершён вовремя",
  "qr_login_error_expired_subtitle": "Время входа истекло. Повторите попытку.",
  "qr_login_error_unsupported_title": "QR-код не поддерживается",
  "qr_login_error_provider_unsupported_subtitle":
      "Ваш поставщик учётной записи не поддерживает вход на новом устройстве по QR-коду.",
  "qr_login_error_linking_unsupported_subtitle":
      "Другое устройство не поддерживает вход в Parallax по QR-коду.",
  "qr_login_error_insecure_title": "Соединение не защищено",
  "qr_login_error_insecure_subtitle":
      "Не удалось установить безопасное соединение с новым устройством. Ваши текущие устройства по-прежнему в безопасности, беспокоиться о них не нужно.",
  "qr_login_error_check_code_title": "Числа не совпадают",
  "qr_login_error_check_code_subtitle":
      "Повторите попытку и убедитесь, что правильно ввели двузначный код. Если числа всё равно не совпадают, обратитесь к поставщику учётной записи.",
  "qr_login_error_something_went_wrong": "Что-то пошло не так",
  "qr_login_error_connection_lost_subtitle":
      "Возможны проблемы с сетью или сервером. Проверьте подключение к интернету.",
  "qr_login_error_unexpected_subtitle":
      "Произошла непредвиденная ошибка. Повторите попытку.",
  "qr_login_error_other_not_signed_in_title":
      "На другом устройстве не выполнен вход",
  "qr_login_error_other_not_signed_in_subtitle":
      "Войдите на другом устройстве и повторите попытку или используйте устройство, на котором вход уже выполнен.",
  "qr_login_windows_scanner_unavailable":
      "Сканирование QR-кодов камерой пока недоступно в Windows. Войдите с помощью пароля или ключа восстановления либо отсканируйте этот код телефоном.",
  "qr_login_intro_title":
      "Откройте Element или Parallax на другом устройстве, чтобы получить QR-код",
  "qr_login_intro_subtitle":
      "Доступно, только если это поддерживает ваш поставщик учётной записи.",
  "qr_login_intro_step_1":
      "Откройте Element на компьютере или Parallax на другом телефоне",
  "qr_login_intro_step_2":
      "Нажмите на свой аватар (в Parallax откройте «Настройки»)",
  "qr_login_intro_step_3": "Выберите «Привязать новое устройство»",
  "qr_login_intro_step_4": "Отсканируйте QR-код этим устройством",
  "qr_login_ready_to_scan": "Сканировать",
  "qr_login_camera_permission_title":
      "Разрешите доступ к камере, чтобы отсканировать QR-код",
  "qr_login_camera_permission_subtitle":
      "Чтобы продолжить, разрешите Parallax использовать камеру устройства.",
  "qr_login_check_code_title": "Введите число ниже на другом устройстве",
  "qr_login_check_code_subtitle":
      "Вас попросят ввести две цифры, показанные на этом устройстве.",
  "qr_login_verification_code_title": "Ваш код подтверждения",
  "qr_login_verification_code_subtitle":
      "Поставщик учётной записи может запросить этот код для подтверждения входа.",
  "qr_login_scan_title": "Отсканируйте QR-код",
  "qr_login_establishing_connection": "Установка безопасного соединения",
  "qr_login_wrong_qr_code_title": "Неверный QR-код",
  "qr_login_wrong_qr_code_subtitle":
      "Используйте QR-код, показанный на другом устройстве.",
  "qr_login_what_now": "Что теперь?",
  "qr_login_insecure_step_1":
      "Попробуйте снова войти по QR-коду: возможно, это была проблема с сетью",
  "qr_login_insecure_step_2":
      "Если проблема повторится, попробуйте другую сеть Wi-Fi или мобильный интернет вместо Wi-Fi",
  "qr_login_insecure_step_3": "Если это не поможет, войдите вручную",
  "qr_login_waiting_other_device": "Ожидание другого устройства",
  "backend_error_init_storage":
      "Не удалось инициализировать локальное хранилище Matrix или шифрование.",
  "backend_error_outbox_open_failed":
      "Не удалось открыть зашифрованную папку исходящих. Сохранённые сообщения не заменены.",
  "backend_error_reauthenticate":
      "Войдите снова, чтобы восстановить существующий сеанс Matrix.",
  "backend_failure_account_reconnecting": "учётная запись переподключалась",
  "backend_failure_cannot_edit": "это сообщение больше нельзя изменить",
  "backend_failure_devices_unapproved": "новые устройства не одобрены",
  "backend_failure_encryption_recipients":
      "не удалось проверить, кто сможет это прочитать (шифрование)",
  "backend_failure_no_connection": "нет соединения с сервером",
  "backend_failure_not_acknowledged": "сервер не подтвердил отправку",
  "backend_failure_not_in_room": "вы больше не в этой комнате",
  "backend_failure_rate_limited": "сервер попросил замедлиться",
  "backend_failure_reconnecting":
      "переподключение к вашей учётной записи ещё идёт",
  "backend_failure_reply_unavailable":
      "сообщение, на которое вы ответили, недоступно",
  "backend_failure_server_refused": "сервер отказал",
  "backend_failure_sign_in_again": "нужно войти снова",
  "backend_failure_still_sending": "ещё отправлялось другое сообщение",
  "backend_failure_timeout": "сервер слишком долго не отвечал",
  "backend_failure_too_large": "слишком большой размер для сервера",
  "backend_failure_undo_save_failed": "не удалось сохранить отмену",
  "backend_failure_unknown": "неизвестная ошибка",
  "backend_preview_chat_theme_changed": "Тема чата изменена",
  "backend_preview_deleted_message": "Сообщение удалено",
  "backend_preview_encrypted_message": "Зашифрованное сообщение",
  "backend_preview_file": "Файл",
  "backend_preview_photo": "Фото",
  "backend_preview_sender_you": "Вы",
  "backend_preview_sent_file": "{sender}: отправлен файл",
  "backend_preview_sent_photo": "{sender}: отправлено фото",
  "backend_preview_sent_video": "{sender}: отправлено видео",
  "backend_preview_video": "Видео",
  "backend_push_action_mark_as_read": "Отметить как прочитанное",
  "backend_push_active_firebase":
      "Устройство зарегистрировано. Реальная доставка push-уведомлений не проверена.",
  "backend_push_active_in_app_android_foreground":
      "Уведомления включены, но Android не разрешил фоновое соединение, поэтому они приходят, только пока Parallax работает.",
  "backend_push_active_in_app_apple_foreground":
      "Уведомления включены. Они приходят, пока Parallax работает; iPhone, iPad и Mac не разрешают постоянное фоновое соединение, как в Android.",
  "backend_push_active_in_app_background":
      "Уведомления включены. Parallax остаётся на связи с вашим домашним сервером в фоновом режиме.",
  "backend_push_active_unified_push":
      "Уведомления включены через UnifiedPush ({host}).",
  "backend_push_channel_description": "Общие оповещения о сообщениях Parallax",
  "backend_push_cleanup_failed":
      "Push отключён локально, но очистка не удалась. Повторите её перед выходом; при необходимости удалите push-клиент этого устройства в настройках домашнего сервера.",
  "backend_push_error_firebase_start":
      "Не удалось запустить push. Проверьте приложение Firebase для Android, соответствие шлюза и проекта, разрешение и связь с домашним сервером. Доставка не подтверждена.",
  "backend_push_error_in_app_start":
      "Не удалось запустить уведомления. Разрешите уведомления для Parallax ({settings}) и повторите попытку.",
  "backend_push_error_no_gateway":
      "Для этой конечной точки не найден подходящий push-шлюз Matrix.",
  "backend_push_error_setup_unconfirmed": "{message} Доставка не подтверждена.",
  "backend_push_error_stopped":
      "Push остановлен из-за сбоя регистрации или уведомления. Повторите очистку, проверьте конфигурацию и включите его снова.",
  "backend_push_error_unified_push_start":
      "Не удалось запустить UnifiedPush. Проверьте приложение-дистрибьютор (например, ntfy), его шлюз Matrix, разрешение на уведомления и связь с домашним сервером. Доставка не подтверждена.",
  "backend_push_issue_app_id":
      "Укажите ID приложения push-клиента Matrix в формате обратного DNS, соответствующий вашему шлюзу (не более 64 символов).",
  "backend_push_issue_choose_distributor":
      "Выберите установленный дистрибьютор UnifiedPush.",
  "backend_push_issue_firebase_app_id":
      "ID приложения Firebase для Android должен относиться к указанному ID отправителя сообщений. Используйте тот же проект Firebase, что и у шлюза.",
  "backend_push_issue_firebase_options":
      "Укажите собственные FirebaseOptions: ключ API, ID приложения Android, ID отправителя сообщений и ID проекта.",
  "backend_push_issue_gateway_path":
      "URL шлюза должен заканчиваться на /_matrix/push/v1/notify.",
  "backend_push_issue_gateway_url":
      "Укажите HTTPS URL собственного push-шлюза Matrix (без учётных данных, параметров запроса и фрагмента).",
  "backend_push_notification_body":
      "Откройте Parallax, чтобы прочитать сообщения.",
  "backend_push_notification_title": "Новое сообщение",
  "backend_push_provider_built_in": "Встроенный",
  "backend_push_status_blocked_android":
      "Уведомления заблокированы. Разрешите их в настройках приложения Android и снова включите push.",
  "backend_push_status_blocked_in_app":
      "Уведомления заблокированы. Разрешите их для Parallax ({settings}) и включите снова.",
  "backend_push_status_configured_off":
      "Настроено, но отключено. Чтобы включить push, просмотрите условия согласия.",
  "backend_push_status_disabled":
      "Push отключён. Новая регистрация и переходы не разрешены.",
  "backend_push_status_off":
      "Push отключён. Используйте только собственный шлюз и проект Firebase.",
  "backend_push_status_registering_device":
      "Запрашиваем разрешение на уведомления и регистрируем устройство…",
  "backend_push_status_registering_unified_push":
      "Запрашиваем разрешение на уведомления и регистрируемся у дистрибьютора UnifiedPush…",
  "backend_push_status_signed_out":
      "Войдите в учётную запись Matrix, прежде чем включать push.",
  "backend_push_status_turning_on": "Включаем уведомления…",
  "backend_push_status_updating": "Обновляем регистрацию push…",
  "backend_room_address_in_use":
      "Этот адрес комнаты уже занят. Выберите другой.",
  "backend_room_creation_encryption_unavailable":
      "Шифрование недоступно. Настройте его или явно отключите параметр «Зашифрованная комната» и повторите попытку.",
  "backend_room_creation_invalid_name":
      "Название комнаты должно содержать от 1 до 255 символов. Повторите попытку.",
  "backend_room_creation_rejected":
      "Сервер отклонил запрос на создание комнаты. Проверьте настройки или права и повторите попытку.",
  "backend_room_creation_sign_in_first":
      "Войдите и подключитесь, прежде чем создавать комнату, затем повторите попытку.",
  "backend_room_details_unavailable": "Сведения о комнате недоступны",
  "backend_system_settings_android": "настройки Android",
  "backend_system_settings_browser": "настройки браузера",
  "backend_system_settings_ios": "приложение «Настройки»",
  "backend_system_settings_macos": "Системные настройки",
  "backend_system_settings_windows": "Параметры Windows",
  "backend_unable_to_decrypt": "🔒 Не удаётся расшифровать это сообщение",
  "backend_verification_step_failed":
      "Не удалось выполнить этот шаг. Повторите попытку или отмените.",
  "room_media_could_not_load_room_details":
      "Не удалось загрузить сведения о комнате. Проверьте подключение и повторите попытку.",
  "room_media_invitations_sent":
      "{count, plural, one{{count} приглашение отправлено.} few{{count} приглашения отправлены.} many{{count} приглашений отправлено.} other{{count} приглашения отправлено.}}",
  "room_media_could_not_open_sharing": "Не удалось открыть меню «Поделиться».",
  "room_media_could_not_update_favourites":
      "Не удалось обновить избранное. Повторите попытку.",
  "room_media_failed_unmuting_room":
      "Не удалось включить уведомления этой комнаты. Повторите попытку.",
  "room_media_failed_muting_room":
      "Не удалось отключить уведомления этой комнаты. Повторите попытку.",
  "room_media_space_settings": "Настройки пространства",
  "room_media_room_info": "О комнате",
  "room_media_back_to_room": "Назад в комнату",
  "room_media_edit_details": "Изменить сведения",
  "room_media_refresh_room_details": "Обновить сведения о комнате",
  "room_media_room_details_unavailable": "Сведения о комнате недоступны",
  "room_media_people_count":
      "{count, plural, one{{count} человек} few{{count} человека} many{{count} человек} other{{count} человека}}",
  "room_media_badge_space": "Пространство",
  "room_media_encrypted": "Зашифровано",
  "room_media_not_encrypted": "Не зашифровано",
  "room_media_public_space": "Открытое пространство",
  "room_media_public_room": "Открытая комната",
  "room_media_unfavourite": "Убрать из избранного",
  "room_media_favourite": "В избранное",
  "room_media_unmute": "Включить звук",
  "room_media_mute": "Без звука",
  "room_media_call": "Позвонить",
  "room_media_invite": "Пригласить",
  "room_media_topic": "Тема",
  "room_media_add_topic": "Добавить тему",
  "room_media_people": "Люди",
  "room_media_requests_to_join": "Запросы на вступление",
  "room_media_roles_permissions": "Роли и права",
  "room_media_notifications_default": "По умолчанию · {mode}",
  "room_media_notifications_custom": "Свои · {mode}",
  "room_media_security_privacy": "Безопасность и конфиденциальность",
  "room_media_message_encryption_enabled": "Шифрование сообщений включено",
  "room_media_message_encryption_subtitle":
      "Сообщения защищены замками. Уникальные ключи к ним есть только у вас и получателей.",
  "room_media_report_room": "Пожаловаться на комнату",
  "room_media_leave_space": "Покинуть пространство",
  "room_media_leave_conversation": "Покинуть беседу",
  "room_media_leave_room": "Покинуть комнату",
  "room_media_account_changed": "Учётная запись изменилась",
  "room_media_joining_room": "Вступление в комнату…",
  "room_media_join_not_confirmed": "Вступление не подтверждено",
  "room_media_join_account_changed_body":
      "Закройте это окно и снова откройте комнату с текущей учётной записью.",
  "room_media_join_waiting_body":
      "Ожидаем доставку и синхронизацию комнаты до 30 секунд. Ожидание можно прекратить.",
  "room_media_join_unconfirmed_body":
      "Возможно, запрос уже дошёл до вашего сервера. Проверьте ещё раз, чтобы восстановить начатое вступление. Если сервер отказал, может понадобиться приглашение.",
  "room_media_stop_waiting": "Прекратить ожидание",
  "room_media_chat_picture_subtitle":
      "Картинка чата · видна только на этом телефоне",
  "room_media_change_picture": "Изменить картинку",
  "room_media_choose_picture": "Выбрать картинку",
  "room_media_remove_picture": "Убрать картинку",
  "room_media_app_logo_ellipsis": "Логотип приложения…",
  "room_media_app_logo_menu_subtitle":
      "Логотип какого приложения показывать, если у чата нет картинки",
  "room_media_invalid_picture_file":
      "Приложение не может прочитать этот файл как картинку.",
  "room_media_could_not_update_picture":
      "Не удалось обновить картинку этого чата.",
  "room_media_logo_automatic": "Автоматически",
  "room_media_logo_none": "Без логотипа — показывать букву",
  "room_media_app_logo": "Логотип приложения",
  "room_media_app_logo_picker_subtitle":
      "Используется, если у этого чата нет картинки и включён параметр «Логотипы приложений» в разделе «Настройки → Оформление».",
  "room_media_logo_nothing_detected": "Для этого чата ничего не обнаружено",
  "room_media_logo_detected": "Обнаружено: {network}",
  "room_media_sync_issue_network":
      "Нет связи с домашним сервером. Проверьте подключение и повторите попытку.",
  "room_media_sync_issue_homeserver":
      "Домашний сервер отклонил синхронизацию комнат. Повторите попытку.",
  "room_media_sync_issue_processing":
      "Не удалось обработать обновления комнат. Повторите попытку.",
  "room_media_sync_large_accounts":
      "Большие учётные записи могут загружаться немного дольше.",
  "room_media_sync_failed": "Не удалось синхронизировать комнаты",
  "room_media_syncing_rooms": "Синхронизация комнат…",
  "room_media_retry_sync": "Повторить синхронизацию",
  "room_media_pause": "Пауза",
  "room_media_play": "Воспроизвести",
  "room_media_session_ended": "Этот медиасеанс завершён.",
  "room_media_could_not_open": "Не удалось открыть медиафайл.",
  "room_media_open_failed_detail":
      "Возможно, файл недоступен, слишком велик или не поддерживается на этом устройстве.",
  "room_media_attachment_fallback": "Вложение",
  "room_media_image_semantic_label":
      "Изображение: {name}. Сведите или разведите пальцы, чтобы изменить масштаб.",
  "room_media_close_media": "Закрыть медиафайл",
  "room_media_reaction_to_photo_suffix": " на фото {number}",
  "room_media_could_not_load_receipts":
      "Не удалось загрузить отметки о прочтении.",
  "room_media_read_receipts": "Отметки о прочтении",
  "room_media_read_receipts_description":
      "Последние доступные отметки о прочтении для этого сообщения. Отсутствие отметки не означает, что сообщение не прочитано.",
  "room_media_receipts_account_changed":
      "Учётная запись изменилась. Откройте отметки о прочтении заново.",
  "room_media_receipts_unavailable":
      "Отметки о прочтении недоступны для этой учётной записи.",
  "room_media_no_read_receipts":
      "Для этого сообщения нет доступных отметок о прочтении.",
  "room_media_file_too_large": "Выберите файл меньше 100 МБ.",
  "room_media_send_file_title": "Отправить файл?",
  "room_media_send_file_action": "Отправить файл",
  "room_media_file_upload_failed":
      "Не удалось загрузить файл. Возможно, он всё же отправлен.",
  "room_media_file_saved": "Файл сохранён.",
  "room_media_could_not_save_attachment": "Не удалось сохранить это вложение.",
  "room_media_max_photos": "Выберите не более 10 фото.",
  "room_media_photo_count":
      "{count, plural, one{{count} фото} few{{count} фото} many{{count} фото} other{{count} фото}}",
  "room_media_photos_order_hint":
      "Фото отправляются по порядку. Нажмите значок правки, чтобы обрезать, повернуть фото или сделать на нём пометки. При сбое загрузки предыдущие фото могут остаться в комнате.",
  "room_media_edit_photo_number": "Редактировать фото {number}",
  "room_media_send_photos": "Отправить фото",
  "room_media_photo_upload_failed":
      "Не удалось загрузить фото. Возможно, некоторые из них отправлены.",
  "room_media_attachments_max_size":
      "Размер вложения не должен превышать 100 МБ.",
  "room_media_attachment_empty": "Выбранное вложение пустое.",
  "room_media_no_recording_produced": "Микрофон ничего не записал.",
  "room_media_voice_preview_size":
      "Размер голосового фрагмента должен быть от 1 байта до 100 МБ.",
  "room_media_tap_to_open_image": "Нажмите, чтобы открыть изображение",
  "room_media_image_unavailable": "Изображение недоступно",
  "room_media_loading_image": "Загрузка изображения…",
};
