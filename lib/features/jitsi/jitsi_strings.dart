import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';

/// User-facing strings for the Jitsi calls module across all supported locales.
const Map<String, Map<String, String>> jitsiStrings = {
  'en': {
    'bannerTitle': 'Join Jitsi call',
    'bannerTitleJwt': 'Jitsi call',
    'bannerSubtitleVideo': 'Video call on {domain}',
    'bannerSubtitleAudio': 'Voice call on {domain}',
    'bannerSubtitleJwt':
        'This call needs sign-in that Parallax does not support yet',
    'joinButton': 'Join',
    'openInBrowser': 'Open in browser',
    'confirmDomainTitle': 'Join call on {domain}?',
    'confirmDomainBody':
        'This room uses {domain} for its Jitsi call. Your display name and media will connect to that server if you join.',
    'confirmJoin': 'Join',
    'cancel': 'Cancel',
    'jwtTitle': 'Sign-in needed',
    'jwtBody':
        'This Jitsi call on {domain} needs sign-in that Parallax does not support yet. You can open it in your browser instead.',
    'connectingTitle': 'Joining Jitsi call...',
    'connectingSubtitle': 'Connecting to {domain}',
    'callUnavailable': 'Call unavailable',
    'micPermissionNeeded':
        'Parallax needs microphone access for calls. Allow it in system settings, then try again.',
    'cameraOffNotice': 'Camera access is off, so others will not see you.',
    'alreadyInCall': 'You are already in another call. Leave it first.',
    'alreadyThisCall': 'This call is already open.',
    'loadFailed':
        'This Jitsi page could not run inside Parallax ({domain}). Open it in your browser instead.',
    'loadTimeout':
        'The Jitsi call took too long to load. Check your connection or open it in your browser.',
    'browserOpenFailed': 'Could not open your browser.',
    'leaveCallTitle': 'Leave the call?',
    'leaveCallBody': 'You can rejoin while the call widget stays in this room.',
    'stay': 'Stay',
    'leave': 'Leave',
    'close': 'Close',
    'hangUpTooltip': 'Leave call',
    'openInBrowserTooltip': 'Open in browser',
    'widgetSubtitleVideo': 'Jitsi video call on {domain}',
    'widgetSubtitleAudio': 'Jitsi voice call on {domain}',
    'widgetSubtitleJwt': 'Jitsi call on {domain} (open in browser)',
  },
  'es': {
    'bannerTitle': 'Unirse a llamada de Jitsi',
    'bannerTitleJwt': 'Llamada de Jitsi',
    'bannerSubtitleVideo': 'Videollamada en {domain}',
    'bannerSubtitleAudio': 'Llamada de voz en {domain}',
    'bannerSubtitleJwt':
        'Esta llamada requiere un inicio de sesión que Parallax aún no admite',
    'joinButton': 'Unirse',
    'openInBrowser': 'Abrir en el navegador',
    'confirmDomainTitle': '¿Unirse a la llamada en {domain}?',
    'confirmDomainBody':
        'Esta sala usa {domain} para su llamada de Jitsi. Tu nombre visible y tu audio o vídeo se conectarán a ese servidor si te unes.',
    'confirmJoin': 'Unirse',
    'cancel': 'Cancelar',
    'jwtTitle': 'Inicio de sesión necesario',
    'jwtBody':
        'Esta llamada de Jitsi en {domain} necesita un inicio de sesión que Parallax aún no admite. Puedes abrirla en tu navegador.',
    'connectingTitle': 'Uniéndose a la llamada de Jitsi...',
    'connectingSubtitle': 'Conectando con {domain}',
    'callUnavailable': 'Llamada no disponible',
    'micPermissionNeeded':
        'Parallax necesita acceso al micrófono para las llamadas. Permítelo en los ajustes del sistema e inténtalo de nuevo.',
    'cameraOffNotice':
        'La cámara está desactivada, así que los demás no te verán.',
    'alreadyInCall': 'Ya estás en otra llamada. Sal primero.',
    'alreadyThisCall': 'Esta llamada ya está abierta.',
    'loadFailed':
        'Esta página de Jitsi no pudo ejecutarse dentro de Parallax ({domain}). Ábrela en tu navegador.',
    'loadTimeout':
        'La llamada de Jitsi tardó demasiado en cargar. Comprueba tu conexión o ábrela en tu navegador.',
    'browserOpenFailed': 'No se pudo abrir tu navegador.',
    'leaveCallTitle': '¿Salir de la llamada?',
    'leaveCallBody':
        'Puedes volver a unirte mientras el widget de llamada siga en esta sala.',
    'stay': 'Quedarse',
    'leave': 'Salir',
    'close': 'Cerrar',
    'hangUpTooltip': 'Salir de la llamada',
    'openInBrowserTooltip': 'Abrir en el navegador',
    'widgetSubtitleVideo': 'Videollamada de Jitsi en {domain}',
    'widgetSubtitleAudio': 'Llamada de voz de Jitsi en {domain}',
    'widgetSubtitleJwt': 'Llamada de Jitsi en {domain} (abrir en navegador)',
  },
  'fr': {
    'bannerTitle': 'Rejoindre l’appel Jitsi',
    'bannerTitleJwt': 'Appel Jitsi',
    'bannerSubtitleVideo': 'Appel vidéo sur {domain}',
    'bannerSubtitleAudio': 'Appel vocal sur {domain}',
    'bannerSubtitleJwt':
        'Cet appel nécessite une connexion que Parallax ne prend pas encore en charge',
    'joinButton': 'Rejoindre',
    'openInBrowser': 'Ouvrir dans le navigateur',
    'confirmDomainTitle': 'Rejoindre l’appel sur {domain} ?',
    'confirmDomainBody':
        'Ce salon utilise {domain} pour son appel Jitsi. Votre nom et vos médias seront envoyés à ce serveur si vous rejoignez l’appel.',
    'confirmJoin': 'Rejoindre',
    'cancel': 'Annuler',
    'jwtTitle': 'Connexion requise',
    'jwtBody':
        'Cet appel Jitsi sur {domain} nécessite une connexion que Parallax ne prend pas encore en charge. Vous pouvez l’ouvrir dans votre navigateur.',
    'connectingTitle': 'Connexion à l’appel Jitsi...',
    'connectingSubtitle': 'Connexion à {domain}',
    'callUnavailable': 'Appel indisponible',
    'micPermissionNeeded':
        'Parallax a besoin de l’accès au microphone pour les appels. Autorisez-le dans les réglages du système puis réessayez.',
    'cameraOffNotice':
        'La caméra est désactivée, les autres participants ne vous verront pas.',
    'alreadyInCall': 'Vous êtes déjà dans un autre appel. Quittez-le d’abord.',
    'alreadyThisCall': 'Cet appel est déjà ouvert.',
    'loadFailed':
        'Cette page Jitsi n’a pas pu s’exécuter dans Parallax ({domain}). Ouvrez-la dans votre navigateur.',
    'loadTimeout':
        'L’appel Jitsi a mis trop de temps à charger. Vérifiez votre connexion ou ouvrez-le dans votre navigateur.',
    'browserOpenFailed': 'Impossible d’ouvrir votre navigateur.',
    'leaveCallTitle': 'Quitter l’appel ?',
    'leaveCallBody':
        'Vous pourrez le rejoindre tant que le widget d’appel reste dans ce salon.',
    'stay': 'Rester',
    'leave': 'Quitter',
    'close': 'Fermer',
    'hangUpTooltip': 'Quitter l’appel',
    'openInBrowserTooltip': 'Ouvrir dans le navigateur',
    'widgetSubtitleVideo': 'Appel vidéo Jitsi sur {domain}',
    'widgetSubtitleAudio': 'Appel vocal Jitsi sur {domain}',
    'widgetSubtitleJwt': 'Appel Jitsi sur {domain} (ouvrir dans le navigateur)',
  },
  'de': {
    'bannerTitle': 'Jitsi-Anruf beitreten',
    'bannerTitleJwt': 'Jitsi-Anruf',
    'bannerSubtitleVideo': 'Videoanruf auf {domain}',
    'bannerSubtitleAudio': 'Sprachanruf auf {domain}',
    'bannerSubtitleJwt':
        'Dieser Anruf erfordert eine Anmeldung, die Parallax noch nicht unterstützt',
    'joinButton': 'Beitreten',
    'openInBrowser': 'Im Browser öffnen',
    'confirmDomainTitle': 'Anruf auf {domain} beitreten?',
    'confirmDomainBody':
        'Dieser Raum nutzt {domain} für seinen Jitsi-Anruf. Dein Anzeigename sowie Mikrofon oder Kamera verbinden sich mit diesem Server, wenn du beitrittst.',
    'confirmJoin': 'Beitreten',
    'cancel': 'Abbrechen',
    'jwtTitle': 'Anmeldung erforderlich',
    'jwtBody':
        'Dieser Jitsi-Anruf auf {domain} erfordert eine Anmeldung, die Parallax noch nicht unterstützt. Du kannst ihn stattdessen im Browser öffnen.',
    'connectingTitle': 'Jitsi-Anruf wird verbunden...',
    'connectingSubtitle': 'Verbinde mit {domain}',
    'callUnavailable': 'Anruf nicht verfügbar',
    'micPermissionNeeded':
        'Parallax benötigt Mikrofonzugriff für Anrufe. Erlaube ihn in den Systemeinstellungen und versuche es erneut.',
    'cameraOffNotice':
        'Die Kamera ist aus, andere können dich also nicht sehen.',
    'alreadyInCall':
        'Du bist bereits in einem anderen Anruf. Verlasse ihn zuerst.',
    'alreadyThisCall': 'Dieser Anruf ist bereits geöffnet.',
    'loadFailed':
        'Diese Jitsi-Seite konnte in Parallax nicht ausgeführt werden ({domain}). Öffne sie stattdessen im Browser.',
    'loadTimeout':
        'Der Jitsi-Anruf hat zu lange zum Laden gebraucht. Prüfe deine Verbindung oder öffne ihn im Browser.',
    'browserOpenFailed': 'Der Browser konnte nicht geöffnet werden.',
    'leaveCallTitle': 'Anruf verlassen?',
    'leaveCallBody':
        'Du kannst wieder beitreten, solange das Anruf-Widget in diesem Raum ist.',
    'stay': 'Bleiben',
    'leave': 'Verlassen',
    'close': 'Schließen',
    'hangUpTooltip': 'Anruf verlassen',
    'openInBrowserTooltip': 'Im Browser öffnen',
    'widgetSubtitleVideo': 'Jitsi-Videoanruf auf {domain}',
    'widgetSubtitleAudio': 'Jitsi-Sprachanruf auf {domain}',
    'widgetSubtitleJwt': 'Jitsi-Anruf auf {domain} (im Browser öffnen)',
  },
  'pt': {
    'bannerTitle': 'Entrar na chamada Jitsi',
    'bannerTitleJwt': 'Chamada Jitsi',
    'bannerSubtitleVideo': 'Chamada de vídeo em {domain}',
    'bannerSubtitleAudio': 'Chamada de voz em {domain}',
    'bannerSubtitleJwt':
        'Esta chamada precisa de início de sessão que o Parallax ainda não suporta',
    'joinButton': 'Entrar',
    'openInBrowser': 'Abrir no navegador',
    'confirmDomainTitle': 'Entrar na chamada em {domain}?',
    'confirmDomainBody':
        'Esta sala usa {domain} para a chamada Jitsi. O seu nome e multimédia vão ligar-se a esse servidor se entrar.',
    'confirmJoin': 'Entrar',
    'cancel': 'Cancelar',
    'jwtTitle': 'Início de sessão necessário',
    'jwtBody':
        'Esta chamada Jitsi em {domain} precisa de início de sessão que o Parallax ainda não suporta. Pode abri-la no navegador.',
    'connectingTitle': 'A entrar na chamada Jitsi...',
    'connectingSubtitle': 'A ligar a {domain}',
    'callUnavailable': 'Chamada indisponível',
    'micPermissionNeeded':
        'O Parallax precisa de acesso ao microfone para chamadas. Permita-o nas definições do sistema e tente novamente.',
    'cameraOffNotice':
        'A câmara está desligada, por isso os outros não o vão ver.',
    'alreadyInCall': 'Já está noutra chamada. Saia primeiro.',
    'alreadyThisCall': 'Esta chamada já está aberta.',
    'loadFailed':
        'Esta página Jitsi não pôde ser executada no Parallax ({domain}). Abra-a no navegador.',
    'loadTimeout':
        'A chamada Jitsi demorou demasiado a carregar. Verifique a ligação ou abra no navegador.',
    'browserOpenFailed': 'Não foi possível abrir o navegador.',
    'leaveCallTitle': 'Sair da chamada?',
    'leaveCallBody':
        'Pode voltar a entrar enquanto o widget da chamada permanecer nesta sala.',
    'stay': 'Ficar',
    'leave': 'Sair',
    'close': 'Fechar',
    'hangUpTooltip': 'Sair da chamada',
    'openInBrowserTooltip': 'Abrir no navegador',
    'widgetSubtitleVideo': 'Chamada de vídeo Jitsi em {domain}',
    'widgetSubtitleAudio': 'Chamada de voz Jitsi em {domain}',
    'widgetSubtitleJwt': 'Chamada Jitsi em {domain} (abrir no navegador)',
  },
  'it': {
    'bannerTitle': 'Partecipa alla chiamata Jitsi',
    'bannerTitleJwt': 'Chiamata Jitsi',
    'bannerSubtitleVideo': 'Videochiamata su {domain}',
    'bannerSubtitleAudio': 'Chiamata vocale su {domain}',
    'bannerSubtitleJwt':
        'Questa chiamata richiede un accesso che Parallax non supporta ancora',
    'joinButton': 'Partecipa',
    'openInBrowser': 'Apri nel browser',
    'confirmDomainTitle': 'Partecipare alla chiamata su {domain}?',
    'confirmDomainBody':
        'Questa stanza usa {domain} per la chiamata Jitsi. Il tuo nome visualizzato e i dispositivi si collegheranno a quel server se partecipi.',
    'confirmJoin': 'Partecipa',
    'cancel': 'Annulla',
    'jwtTitle': 'Accesso richiesto',
    'jwtBody':
        'Questa chiamata Jitsi su {domain} richiede un accesso che Parallax non supporta ancora. Puoi aprirla nel tuo browser.',
    'connectingTitle': 'Accesso alla chiamata Jitsi...',
    'connectingSubtitle': 'Connessione a {domain}',
    'callUnavailable': 'Chiamata non disponibile',
    'micPermissionNeeded':
        'Parallax ha bisogno dell’accesso al microfono per le chiamate. Consentilo nelle impostazioni di sistema e riprova.',
    'cameraOffNotice':
        'La fotocamera è spenta, quindi gli altri non ti vedranno.',
    'alreadyInCall': 'Sei già in un’altra chiamata. Esci prima.',
    'alreadyThisCall': 'Questa chiamata è già aperta.',
    'loadFailed':
        'Questa pagina Jitsi non può funzionare dentro Parallax ({domain}). Aprila nel tuo browser.',
    'loadTimeout':
        'La chiamata Jitsi ha impiegato troppo tempo a caricarsi. Controlla la connessione o aprila nel browser.',
    'browserOpenFailed': 'Impossibile aprire il browser.',
    'leaveCallTitle': 'Lasciare la chiamata?',
    'leaveCallBody':
        'Puoi rientrare finché il widget della chiamata resta in questa stanza.',
    'stay': 'Resta',
    'leave': 'Esci',
    'close': 'Chiudi',
    'hangUpTooltip': 'Esci dalla chiamata',
    'openInBrowserTooltip': 'Apri nel browser',
    'widgetSubtitleVideo': 'Videochiamata Jitsi su {domain}',
    'widgetSubtitleAudio': 'Chiamata vocale Jitsi su {domain}',
    'widgetSubtitleJwt': 'Chiamata Jitsi su {domain} (apri nel browser)',
  },
  'nl': {
    'bannerTitle': 'Deelnemen aan Jitsi-gesprek',
    'bannerTitleJwt': 'Jitsi-gesprek',
    'bannerSubtitleVideo': 'Videogesprek op {domain}',
    'bannerSubtitleAudio': 'Spraakgesprek op {domain}',
    'bannerSubtitleJwt':
        'Dit gesprek vereist aanmelding die Parallax nog niet ondersteunt',
    'joinButton': 'Deelnemen',
    'openInBrowser': 'Openen in browser',
    'confirmDomainTitle': 'Deelnemen aan gesprek op {domain}?',
    'confirmDomainBody':
        'Deze kamer gebruikt {domain} voor het Jitsi-gesprek. Je weergavenaam en media maken verbinding met die server als je deelneemt.',
    'confirmJoin': 'Deelnemen',
    'cancel': 'Annuleren',
    'jwtTitle': 'Aanmelding vereist',
    'jwtBody':
        'Dit Jitsi-gesprek op {domain} vereist aanmelding die Parallax nog niet ondersteunt. Je kunt het in je browser openen.',
    'connectingTitle': 'Deelnemen aan Jitsi-gesprek...',
    'connectingSubtitle': 'Verbinden met {domain}',
    'callUnavailable': 'Gesprek niet beschikbaar',
    'micPermissionNeeded':
        'Parallax heeft microfoontoegang nodig voor gesprekken. Sta dit toe in de systeeminstellingen en probeer opnieuw.',
    'cameraOffNotice': 'Camera staat uit, dus anderen kunnen je niet zien.',
    'alreadyInCall': 'Je zit al in een ander gesprek. Verlaat dat eerst.',
    'alreadyThisCall': 'Dit gesprek is al geopend.',
    'loadFailed':
        'Deze Jitsi-pagina kon niet in Parallax draaien ({domain}). Open het in je browser.',
    'loadTimeout':
        'Het Jitsi-gesprek duurde te lang om te laden. Controleer je verbinding of open in je browser.',
    'browserOpenFailed': 'Kon je browser niet openen.',
    'leaveCallTitle': 'Gesprek verlaten?',
    'leaveCallBody':
        'Je kunt opnieuw deelnemen zolang de gesprek-widget in deze kamer staat.',
    'stay': 'Blijven',
    'leave': 'Verlaten',
    'close': 'Sluiten',
    'hangUpTooltip': 'Gesprek verlaten',
    'openInBrowserTooltip': 'Openen in browser',
    'widgetSubtitleVideo': 'Jitsi-videogesprek op {domain}',
    'widgetSubtitleAudio': 'Jitsi-spraakgesprek op {domain}',
    'widgetSubtitleJwt': 'Jitsi-gesprek op {domain} (openen in browser)',
  },
  'ja': {
    'bannerTitle': 'Jitsi通話に参加',
    'bannerTitleJwt': 'Jitsi通話',
    'bannerSubtitleVideo': '{domain} のビデオ通話',
    'bannerSubtitleAudio': '{domain} の音声通話',
    'bannerSubtitleJwt': 'この通話にはParallaxがまだ対応していないサインインが必要です',
    'joinButton': '参加',
    'openInBrowser': 'ブラウザで開く',
    'confirmDomainTitle': '{domain} の通話に参加しますか？',
    'confirmDomainBody':
        'このルームのJitsi通話には {domain} が使われます。参加すると表示名とマイク・カメラがそのサーバーに接続されます。',
    'confirmJoin': '参加',
    'cancel': 'キャンセル',
    'jwtTitle': 'サインインが必要です',
    'jwtBody':
        '{domain} のJitsi通話にはParallaxがまだ対応していないサインインが必要です。ブラウザで開くことができます。',
    'connectingTitle': 'Jitsi通話に接続中...',
    'connectingSubtitle': '{domain} に接続中',
    'callUnavailable': '通話を利用できません',
    'micPermissionNeeded': '通話にはマイクへのアクセスが必要です。システム設定で許可してからもう一度お試しください。',
    'cameraOffNotice': 'カメラがオフのため、他の参加者には見えません。',
    'alreadyInCall': 'すでに別の通話に参加しています。先に終了してください。',
    'alreadyThisCall': 'この通話はすでに開いています。',
    'loadFailed': 'このJitsiページはParallax内で動作できませんでした（{domain}）。ブラウザで開いてください。',
    'loadTimeout': 'Jitsi通話の読み込みに時間がかかりすぎています。接続を確認するかブラウザで開いてください。',
    'browserOpenFailed': 'ブラウザを開けませんでした。',
    'leaveCallTitle': '通話を終了しますか？',
    'leaveCallBody': '通話ウィジェットがこのルームにある間は再参加できます。',
    'stay': '残る',
    'leave': '終了',
    'close': '閉じる',
    'hangUpTooltip': '通話を終了',
    'openInBrowserTooltip': 'ブラウザで開く',
    'widgetSubtitleVideo': '{domain} のJitsiビデオ通話',
    'widgetSubtitleAudio': '{domain} のJitsi音声通話',
    'widgetSubtitleJwt': '{domain} のJitsi通話（ブラウザで開く）',
  },
  'zh': {
    'bannerTitle': '加入 Jitsi 通话',
    'bannerTitleJwt': 'Jitsi 通话',
    'bannerSubtitleVideo': '{domain} 上的视频通话',
    'bannerSubtitleAudio': '{domain} 上的语音通话',
    'bannerSubtitleJwt': '此通话需要 Parallax 尚不支持的登录方式',
    'joinButton': '加入',
    'openInBrowser': '在浏览器中打开',
    'confirmDomainTitle': '加入 {domain} 上的通话？',
    'confirmDomainBody': '此房间使用 {domain} 进行 Jitsi 通话。加入后，你的显示名称和音视频将连接到该服务器。',
    'confirmJoin': '加入',
    'cancel': '取消',
    'jwtTitle': '需要登录',
    'jwtBody': '{domain} 上的此 Jitsi 通话需要 Parallax 尚不支持的登录方式。你可以在浏览器中打开它。',
    'connectingTitle': '正在加入 Jitsi 通话...',
    'connectingSubtitle': '正在连接 {domain}',
    'callUnavailable': '通话不可用',
    'micPermissionNeeded': 'Parallax 需要麦克风权限才能通话。请在系统设置中允许后重试。',
    'cameraOffNotice': '摄像头已关闭，其他人将看不到你。',
    'alreadyInCall': '你已在另一个通话中。请先离开。',
    'alreadyThisCall': '此通话已打开。',
    'loadFailed': '此 Jitsi 页面无法在 Parallax 中运行（{domain}）。请在浏览器中打开。',
    'loadTimeout': 'Jitsi 通话加载时间过长。请检查网络连接或在浏览器中打开。',
    'browserOpenFailed': '无法打开浏览器。',
    'leaveCallTitle': '离开通话？',
    'leaveCallBody': '只要通话微件仍在此房间中，你就可以重新加入。',
    'stay': '留下',
    'leave': '离开',
    'close': '关闭',
    'hangUpTooltip': '离开通话',
    'openInBrowserTooltip': '在浏览器中打开',
    'widgetSubtitleVideo': '{domain} 上的 Jitsi 视频通话',
    'widgetSubtitleAudio': '{domain} 上的 Jitsi 语音通话',
    'widgetSubtitleJwt': '{domain} 上的 Jitsi 通话（在浏览器中打开）',
  },
  'ru': {
    'bannerTitle': 'Присоединиться к звонку Jitsi',
    'bannerTitleJwt': 'Звонок Jitsi',
    'bannerSubtitleVideo': 'Видеозвонок на {domain}',
    'bannerSubtitleAudio': 'Голосовой звонок на {domain}',
    'bannerSubtitleJwt':
        'Для этого звонка нужен вход, который Parallax пока не поддерживает',
    'joinButton': 'Присоединиться',
    'openInBrowser': 'Открыть в браузере',
    'confirmDomainTitle': 'Присоединиться к звонку на {domain}?',
    'confirmDomainBody':
        'Эта комната использует {domain} для звонка Jitsi. Ваше имя и микрофон или камера подключатся к этому серверу, если вы войдёте.',
    'confirmJoin': 'Войти',
    'cancel': 'Отмена',
    'jwtTitle': 'Требуется вход',
    'jwtBody':
        'Для этого звонка Jitsi на {domain} нужен вход, который Parallax пока не поддерживает. Вы можете открыть его в браузере.',
    'connectingTitle': 'Подключение к звонку Jitsi...',
    'connectingSubtitle': 'Подключение к {domain}',
    'callUnavailable': 'Звонок недоступен',
    'micPermissionNeeded':
        'Parallax нужен доступ к микрофону для звонков. Разрешите его в настройках системы и повторите попытку.',
    'cameraOffNotice': 'Камера выключена, поэтому другие вас не увидят.',
    'alreadyInCall': 'Вы уже в другом звонке. Сначала выйдите из него.',
    'alreadyThisCall': 'Этот звонок уже открыт.',
    'loadFailed':
        'Страница Jitsi не смогла запуститься в Parallax ({domain}). Откройте её в браузере.',
    'loadTimeout':
        'Звонок Jitsi загружается слишком долго. Проверьте соединение или откройте в браузере.',
    'browserOpenFailed': 'Не удалось открыть браузер.',
    'leaveCallTitle': 'Выйти из звонка?',
    'leaveCallBody':
        'Вы сможете вернуться, пока виджет звонка остаётся в этой комнате.',
    'stay': 'Остаться',
    'leave': 'Выйти',
    'close': 'Закрыть',
    'hangUpTooltip': 'Выйти из звонка',
    'openInBrowserTooltip': 'Открыть в браузере',
    'widgetSubtitleVideo': 'Видеозвонок Jitsi на {domain}',
    'widgetSubtitleAudio': 'Голосовой звонок Jitsi на {domain}',
    'widgetSubtitleJwt': 'Звонок Jitsi на {domain} (открыть в браузере)',
  },
};

/// Looks up a Jitsi UI string for the current [ParallaxLocalizations] locale.
String jitsiText(
  BuildContext context,
  String key, [
  Map<String, String> params = const {},
]) {
  final code = ParallaxLocalizations.of(context).locale.languageCode;
  final table = jitsiStrings[code] ?? jitsiStrings['en']!;
  var value = table[key] ?? jitsiStrings['en']![key] ?? key;
  for (final entry in params.entries) {
    value = value.replaceAll('{${entry.key}}', entry.value);
  }
  return value;
}
