package net.samrussell.parallax

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.PictureInPictureParams
import android.app.RemoteAction
import android.app.Service
import android.content.BroadcastReceiver
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.graphics.drawable.Icon
import android.media.AudioAttributes
import android.media.AudioDeviceCallback
import android.media.AudioDeviceInfo
import android.media.AudioManager
import android.media.Ringtone
import android.media.RingtoneManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager
import android.telecom.CallAudioState
import android.telecom.Connection
import android.telecom.ConnectionRequest
import android.telecom.ConnectionService
import android.telecom.DisconnectCause
import android.telecom.PhoneAccount
import android.telecom.PhoneAccountHandle
import android.telecom.TelecomManager
import android.telecom.VideoProfile
import android.util.Rational
import androidx.core.app.NotificationCompat
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import org.json.JSONArray
import org.json.JSONObject
import java.lang.ref.WeakReference

/**
 * Pure policy for whether an incoming call may play audio, vibrate, or stay
 * silent under Android Do Not Disturb and ringer mode.
 */
object CallRingPolicy {
    enum class Mode(val wire: String) {
        RING("ring"),
        VIBRATE("vibrate"),
        SILENT("silent"),
    }

    fun evaluate(
        interruptionFilter: Int,
        priorityCategories: Int,
        priorityCallSenders: Int,
        ringerMode: Int,
    ): Mode {
        when (interruptionFilter) {
            NotificationManager.INTERRUPTION_FILTER_NONE,
            NotificationManager.INTERRUPTION_FILTER_ALARMS,
            -> return Mode.SILENT

            NotificationManager.INTERRUPTION_FILTER_PRIORITY -> {
                val callsAllowed =
                    (priorityCategories and NotificationManager.Policy.PRIORITY_CATEGORY_CALLS) != 0
                val anySender =
                    priorityCallSenders == NotificationManager.Policy.PRIORITY_SENDERS_ANY
                if (!callsAllowed || !anySender) return Mode.SILENT
            }
        }
        return when (ringerMode) {
            AudioManager.RINGER_MODE_SILENT -> Mode.SILENT
            AudioManager.RINGER_MODE_VIBRATE -> Mode.VIBRATE
            else -> Mode.RING
        }
    }

    fun current(context: Context): Mode {
        val notificationManager =
            context.getSystemService(Context.NOTIFICATION_SERVICE) as? NotificationManager
        val audioManager =
            context.getSystemService(Context.AUDIO_SERVICE) as? AudioManager
        val filter = notificationManager?.currentInterruptionFilter
            ?: NotificationManager.INTERRUPTION_FILTER_ALL
        val policy = try {
            notificationManager?.notificationPolicy
        } catch (_: SecurityException) {
            null
        }
        val categories = policy?.priorityCategories ?: 0
        val senders = policy?.priorityCallSenders ?: -1
        val ringerMode = audioManager?.ringerMode ?: AudioManager.RINGER_MODE_NORMAL
        return evaluate(filter, categories, senders, ringerMode)
    }
}

/**
 * Native call integration for Dart (lib/features/call/call_integration.dart):
 * - Incoming call CallStyle notification, full-screen lock-screen UI, ringtone
 *   and vibration respecting DND, and lifetime timeout.
 * - Self-managed Telecom ConnectionService (incoming and outgoing).
 * - Ongoing-call foreground service with chronometer and hang-up action.
 * - Picture-in-picture with auto-enter and Mute / Hang-up remote actions.
 * - In-call audio routing (earpiece, speaker, Bluetooth, wired/USB).
 */
object CallIntegration {
    const val CHANNEL = "parallax/call_integration"
    const val CALL_CHANNEL_ID = "parallax_calls_v2"
    const val ONGOING_CHANNEL_ID = "parallax_ongoing_v1"
    const val INCOMING_ID = 7401
    const val ONGOING_ID = 7402
    const val ACCOUNT_ID = "parallax_call_account"

    const val ACTION_ANSWER_CALL = "net.samrussell.parallax.call.ACTION_ANSWER"
    const val ACTION_DECLINE_CALL = "net.samrussell.parallax.call.ACTION_DECLINE"
    const val ACTION_HANG_UP = "net.samrussell.parallax.call.ACTION_HANG_UP"
    const val ACTION_TOGGLE_MUTE = "net.samrussell.parallax.call.ACTION_TOGGLE_MUTE"
    const val ACTION_SHOW_INCOMING = "net.samrussell.parallax.call.ACTION_SHOW_INCOMING"

    const val EXTRA_ROOM_ID = "room_id"
    const val EXTRA_EVENT_ID = "event_id"
    const val EXTRA_CALLER_NAME = "caller_name"
    const val EXTRA_AUDIO_ONLY = "audio_only"
    const val EXTRA_IS_LOCKED = "is_locked"
    const val EXTRA_HIDE_DETAILS = "hide_details"
    const val EXTRA_TIMEOUT_MS = "timeout_ms"
    const val EXTRA_LABEL_ANSWER = "label_answer"
    const val EXTRA_LABEL_DECLINE = "label_decline"
    const val EXTRA_LABEL_SUBTITLE = "label_subtitle"
    const val EXTRA_LABEL_HANG_UP = "label_hang_up"

    private const val DEFAULT_TIMEOUT_MS = 30_000L
    private const val MIN_TIMEOUT_MS = 5_000L
    private const val MAX_TIMEOUT_MS = 120_000L
    private const val PREFS = "parallax_call_actions"
    private const val KEY_PENDING_ACTIONS = "pending_actions"
    private const val ANSWER_TTL_MS = 2L * 60L * 1000L
    private const val DECLINE_TTL_MS = 5L * 60L * 1000L

    private val mainHandler = Handler(Looper.getMainLooper())
    private var mainChannel: MethodChannel? = null
    private var dartReady = false
    private var activityRef: WeakReference<FlutterFragmentActivity>? = null
    internal var incomingActivityRef: WeakReference<IncomingCallActivity>? = null

    private var telecomRegistered = false
    private var autoPipEnabled = false
    private var pipMuted = false
    private var pipLabels: Map<String, String> = emptyMap()
    private var activeCallRoomId: String? = null
    private var ringingRoomId: String? = null
    private var ringingEventId: String? = null
    private var ringingAudioOnly: Boolean = false
    private var ringingLocked: Boolean = false

    private var activeRingtone: Ringtone? = null
    private var activeVibrator: Vibrator? = null
    private var ringTimeoutRunnable: Runnable? = null
    private var ringLoopRunnable: Runnable? = null
    private var audioDeviceCallback: AudioDeviceCallback? = null
    private var audioCallbackManager: AudioManager? = null

    /** Override in Robolectric tests to avoid platform audio hardware calls. */
    internal var ringSoundFactory: ((Context) -> Ringtone?)? = null

    /** Attaches the call MethodChannel to a FlutterEngine (main or headless). */
    fun attachEngine(
        appContext: Context,
        messenger: BinaryMessenger,
        isMainEngine: Boolean,
    ): MethodChannel {
        val app = appContext.applicationContext
        val channel = MethodChannel(messenger, CHANNEL)
        if (isMainEngine) {
            mainChannel = channel
            dartReady = false
        }
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "enterPip" -> {
                    val muted = call.argument<Boolean>("muted") ?: pipMuted
                    val labels = stringMap(call.argument<Map<*, *>>("labels"))
                    if (labels.isNotEmpty()) pipLabels = labels
                    pipMuted = muted
                    val act = activityRef?.get()
                    result.success(if (act != null) enterPip(act) else false)
                }

                "setAutoPip" -> {
                    val enabled = call.argument<Boolean>("enabled") ?: false
                    val muted = call.argument<Boolean>("muted") ?: pipMuted
                    val labels = stringMap(call.argument<Map<*, *>>("labels"))
                    if (labels.isNotEmpty()) pipLabels = labels
                    autoPipEnabled = enabled
                    pipMuted = muted
                    val act = activityRef?.get()
                    result.success(if (act != null) updatePipParams(act, enabled) else false)
                }

                "setMicrophoneMute" -> {
                    val muted = call.argument<Boolean>("muted") ?: false
                    pipMuted = muted
                    setMicrophoneMute(app, muted)
                    activityRef?.get()?.let { updatePipParams(it, autoPipEnabled) }
                    result.success(true)
                }

                "audioOutputs" -> result.success(audioOutputs(app))

                "setAudioOutput" -> {
                    val id = call.argument<Int>("id")
                    result.success(setAudioOutput(app, id))
                }

                "hasActivity" -> result.success(activityRef?.get() != null)

                "ringMode" -> result.success(CallRingPolicy.current(app).wire)

                "showIncomingCall" -> {
                    val roomId = call.argument<String>("roomId") ?: ""
                    val eventId = call.argument<String>("eventId") ?: ""
                    val name = call.argument<String>("name") ?: "Incoming call"
                    val audioOnly = call.argument<Boolean>("audioOnly") ?: false
                    val timeoutMs =
                        (call.argument<Number>("timeoutMs")?.toLong() ?: DEFAULT_TIMEOUT_MS)
                            .coerceIn(MIN_TIMEOUT_MS, MAX_TIMEOUT_MS)
                    val isLocked = call.argument<Boolean>("isLocked") ?: false
                    val hideDetails = call.argument<Boolean>("hideDetails") ?: false
                    val playRingtone = call.argument<Boolean>("playRingtone") ?: true
                    val showNotification = call.argument<Boolean>("showNotification") ?: true
                    val labels = stringMap(call.argument<Map<*, *>>("labels"))
                    showIncomingCall(
                        context = app,
                        roomId = roomId,
                        eventId = eventId,
                        name = name,
                        audioOnly = audioOnly,
                        timeoutMs = timeoutMs,
                        isLocked = isLocked,
                        hideDetails = hideDetails,
                        playRingtone = playRingtone,
                        showNotification = showNotification,
                        labels = labels,
                    )
                    result.success(true)
                }

                "dismissIncomingCall" -> {
                    val roomId = call.argument<String>("roomId")
                    dismissIncomingCall(app, roomId)
                    result.success(null)
                }

                "startOngoingCall" -> {
                    val roomId = call.argument<String>("roomId") ?: ""
                    val displayName = call.argument<String>("displayName") ?: "Parallax"
                    val audioOnly = call.argument<Boolean>("audioOnly") ?: false
                    val outgoing = call.argument<Boolean>("outgoing") ?: true
                    val labels = stringMap(call.argument<Map<*, *>>("labels"))
                    startOngoingCall(app, roomId, displayName, audioOnly, outgoing, labels)
                    result.success(true)
                }

                "setCallActive" -> {
                    val roomId = call.argument<String>("roomId") ?: ""
                    ParallaxConnectionRegistry.get(roomId)?.markActive()
                    result.success(null)
                }

                "endCall" -> {
                    val roomId = call.argument<String>("roomId")
                    endCall(app, roomId)
                    result.success(null)
                }

                "takePendingActions" -> {
                    if (isMainEngine) dartReady = true
                    result.success(takePendingActions(app))
                }

                else -> result.notImplemented()
            }
        }
        return channel
    }

    fun attachActivity(activity: FlutterFragmentActivity) {
        activityRef = WeakReference(activity)
        if (autoPipEnabled) {
            updatePipParams(activity, true)
        }
        mainHandler.post {
            mainChannel?.invokeMethod("activityChanged", mapOf("attached" to true))
        }
    }

    fun detachActivity(activity: FlutterFragmentActivity) {
        if (activityRef?.get() === activity) {
            activityRef = null
            mainHandler.post {
                mainChannel?.invokeMethod("activityChanged", mapOf("attached" to false))
            }
        }
    }

    /** Backwards-compatible registration helper. */
    fun register(activity: FlutterFragmentActivity, messenger: BinaryMessenger): MethodChannel {
        attachActivity(activity)
        return attachEngine(activity.applicationContext, messenger, isMainEngine = true)
    }

    fun unregister() {
        activityRef = null
    }

    /** Auto-enter PiP on Android 8-11 where setAutoEnterEnabled is unavailable. */
    fun onUserLeaveHint(activity: FlutterFragmentActivity) {
        if (autoPipEnabled && Build.VERSION.SDK_INT in Build.VERSION_CODES.O until Build.VERSION_CODES.S) {
            enterPip(activity)
        }
    }

    fun onPipModeChanged(isInPictureInPictureMode: Boolean) {
        mainHandler.post {
            mainChannel?.invokeMethod(
                "pipModeChanged",
                mapOf("inPip" to isInPictureInPictureMode),
            )
        }
    }

    /** Handles Answer / Show intents routed into MainActivity. */
    fun handleMainActivityIntent(context: Context, intent: Intent?): Boolean {
        val action = intent?.action ?: return false
        return when (action) {
            ACTION_ANSWER_CALL -> {
                val roomId = intent.getStringExtra(EXTRA_ROOM_ID) ?: ringingRoomId ?: ""
                val eventId = intent.getStringExtra(EXTRA_EVENT_ID) ?: ringingEventId ?: ""
                val audioOnly = intent.getBooleanExtra(EXTRA_AUDIO_ONLY, ringingAudioOnly)
                val isLocked = intent.getBooleanExtra(EXTRA_IS_LOCKED, ringingLocked)
                if (roomId.isNotEmpty()) {
                    handleAnswer(context, roomId, eventId, audioOnly, isLocked, launchActivity = false)
                }
                true
            }

            ACTION_SHOW_INCOMING -> true
            else -> false
        }
    }

    // --- Picture-in-Picture --------------------------------------------------

    internal fun buildPipParams(context: Context, autoEnter: Boolean): PictureInPictureParams? {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return null
        val muteTitle = if (pipMuted) {
            pipLabels["unmute"] ?: "Unmute"
        } else {
            pipLabels["mute"] ?: "Mute"
        }
        val muteIcon = Icon.createWithResource(
            context,
            if (pipMuted) R.drawable.ic_pip_mic_off else R.drawable.ic_pip_mic,
        )
        val muteIntent = PendingIntent.getBroadcast(
            context,
            7411,
            Intent(context, CallActionReceiver::class.java).setAction(ACTION_TOGGLE_MUTE),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        val muteAction = RemoteAction(muteIcon, muteTitle, muteTitle, muteIntent)

        val hangUpTitle = pipLabels["hangUp"] ?: "Hang up"
        val hangUpIcon = Icon.createWithResource(context, R.drawable.ic_pip_call_end)
        val hangUpIntent = PendingIntent.getBroadcast(
            context,
            7412,
            Intent(context, CallActionReceiver::class.java).setAction(ACTION_HANG_UP),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        val hangUpAction = RemoteAction(hangUpIcon, hangUpTitle, hangUpTitle, hangUpIntent)

        val builder = PictureInPictureParams.Builder()
            .setAspectRatio(Rational(16, 9))
            .setActions(listOf(muteAction, hangUpAction))
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            builder.setAutoEnterEnabled(autoEnter)
            builder.setSeamlessResizeEnabled(true)
        }
        return builder.build()
    }

    private fun enterPip(activity: FlutterFragmentActivity): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return false
        return try {
            val params = buildPipParams(activity, autoPipEnabled) ?: return false
            activity.enterPictureInPictureMode(params)
        } catch (_: Exception) {
            false
        }
    }

    private fun updatePipParams(activity: FlutterFragmentActivity, enabled: Boolean): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return false
        return try {
            val params = buildPipParams(activity, enabled) ?: return false
            activity.setPictureInPictureParams(params)
            true
        } catch (_: Exception) {
            false
        }
    }

    // --- Audio Routing -------------------------------------------------------

    internal fun audioOutputs(context: Context): List<Map<String, Any>> {
        val manager = context.getSystemService(Context.AUDIO_SERVICE) as? AudioManager
            ?: return emptyList()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            val available = try {
                manager.availableCommunicationDevices
            } catch (_: Exception) {
                emptyList()
            }
            val activeId = try {
                manager.communicationDevice?.id
            } catch (_: Exception) {
                null
            }
            if (available.isNotEmpty()) {
                val seenKinds = mutableSetOf<String>()
                return available.mapNotNull { device ->
                    val kind = deviceKind(device.type)
                    if (kind == "other" && device.type == AudioDeviceInfo.TYPE_TELEPHONY) {
                        return@mapNotNull null
                    }
                    // Keep multiple Bluetooth devices distinct by id, collapse duplicate speaker/earpiece entries.
                    if (kind != "bluetooth" && !seenKinds.add(kind)) return@mapNotNull null
                    mapOf(
                        "id" to device.id,
                        "name" to deviceDisplayName(device),
                        "kind" to kind,
                        "type" to typeName(device.type),
                        "selected" to (device.id == activeId),
                    )
                }
            }
        }
        @Suppress("DEPRECATION")
        val scoOn = manager.isBluetoothScoOn
        @Suppress("DEPRECATION")
        val speakerOn = manager.isSpeakerphoneOn
        val devices = manager.getDevices(AudioManager.GET_DEVICES_OUTPUTS)
        val filtered = devices.filter { isCallOutputType(it.type) }
        val hasWired = filtered.any {
            it.type == AudioDeviceInfo.TYPE_WIRED_HEADSET ||
                it.type == AudioDeviceInfo.TYPE_WIRED_HEADPHONES ||
                it.type == AudioDeviceInfo.TYPE_USB_HEADSET
        }
        val seenKinds = mutableSetOf<String>()
        return filtered.mapNotNull { device ->
            val kind = deviceKind(device.type)
            if (kind != "bluetooth" && !seenKinds.add(kind)) return@mapNotNull null
            val selected = when (kind) {
                "bluetooth" -> scoOn
                "speaker" -> !scoOn && speakerOn
                "wired", "usb" -> !scoOn && !speakerOn
                "earpiece" -> !scoOn && !speakerOn && !hasWired
                else -> false
            }
            mapOf(
                "id" to device.id,
                "name" to deviceDisplayName(device),
                "kind" to kind,
                "type" to typeName(device.type),
                "selected" to selected,
            )
        }
    }

    private fun isCallOutputType(type: Int): Boolean = when (type) {
        AudioDeviceInfo.TYPE_BUILTIN_EARPIECE,
        AudioDeviceInfo.TYPE_BUILTIN_SPEAKER,
        AudioDeviceInfo.TYPE_BLUETOOTH_SCO,
        AudioDeviceInfo.TYPE_WIRED_HEADSET,
        AudioDeviceInfo.TYPE_WIRED_HEADPHONES,
        AudioDeviceInfo.TYPE_USB_HEADSET,
        -> true

        else -> Build.VERSION.SDK_INT >= Build.VERSION_CODES.S &&
            (type == AudioDeviceInfo.TYPE_BLE_HEADSET || type == AudioDeviceInfo.TYPE_BLE_SPEAKER)
    }

    private fun deviceKind(type: Int): String = when (type) {
        AudioDeviceInfo.TYPE_BUILTIN_SPEAKER -> "speaker"
        AudioDeviceInfo.TYPE_BUILTIN_EARPIECE -> "earpiece"
        AudioDeviceInfo.TYPE_BLUETOOTH_SCO, AudioDeviceInfo.TYPE_BLUETOOTH_A2DP -> "bluetooth"
        AudioDeviceInfo.TYPE_WIRED_HEADSET, AudioDeviceInfo.TYPE_WIRED_HEADPHONES -> "wired"
        AudioDeviceInfo.TYPE_USB_HEADSET -> "usb"
        else -> if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S &&
            (type == AudioDeviceInfo.TYPE_BLE_HEADSET || type == AudioDeviceInfo.TYPE_BLE_SPEAKER)
        ) {
            "bluetooth"
        } else {
            "other"
        }
    }

    private fun deviceDisplayName(device: AudioDeviceInfo): String {
        val kind = deviceKind(device.type)
        if (kind == "bluetooth") {
            val product = device.productName?.toString()?.trim()
            if (!product.isNullOrEmpty()) return product
        }
        return typeName(device.type)
    }

    private fun typeName(type: Int): String = when (type) {
        AudioDeviceInfo.TYPE_BUILTIN_SPEAKER -> "Speaker"
        AudioDeviceInfo.TYPE_BUILTIN_EARPIECE -> "Earpiece"
        AudioDeviceInfo.TYPE_BLUETOOTH_SCO, AudioDeviceInfo.TYPE_BLUETOOTH_A2DP -> "Bluetooth"
        AudioDeviceInfo.TYPE_WIRED_HEADSET, AudioDeviceInfo.TYPE_WIRED_HEADPHONES -> "Wired headset"
        AudioDeviceInfo.TYPE_USB_HEADSET -> "USB headset"
        else -> if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S &&
            (type == AudioDeviceInfo.TYPE_BLE_HEADSET || type == AudioDeviceInfo.TYPE_BLE_SPEAKER)
        ) {
            "Bluetooth"
        } else {
            "Audio device"
        }
    }

    internal fun setAudioOutput(context: Context, id: Int?): Boolean {
        val manager = context.getSystemService(Context.AUDIO_SERVICE) as? AudioManager
            ?: return false
        if (id == null) return false
        manager.mode = AudioManager.MODE_IN_COMMUNICATION
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            val device = manager.availableCommunicationDevices.firstOrNull { it.id == id }
                ?: manager.getDevices(AudioManager.GET_DEVICES_OUTPUTS).firstOrNull { it.id == id }
                ?: return false
            syncTelecomAudioRoute(device.type)
            val ok = try {
                manager.setCommunicationDevice(device)
            } catch (_: Exception) {
                false
            }
            if (ok) notifyAudioOutputsChanged()
            return ok
        }
        val device = manager.getDevices(AudioManager.GET_DEVICES_OUTPUTS)
            .firstOrNull { it.id == id } ?: return false
        syncTelecomAudioRoute(device.type)
        @Suppress("DEPRECATION")
        val ok = when (device.type) {
            AudioDeviceInfo.TYPE_BUILTIN_SPEAKER -> {
                if (manager.isBluetoothScoOn) {
                    manager.isBluetoothScoOn = false
                    manager.stopBluetoothSco()
                }
                manager.isSpeakerphoneOn = true
                true
            }

            AudioDeviceInfo.TYPE_BLUETOOTH_SCO -> {
                manager.isSpeakerphoneOn = false
                manager.startBluetoothSco()
                manager.isBluetoothScoOn = true
                true
            }

            else -> {
                if (manager.isBluetoothScoOn) {
                    manager.isBluetoothScoOn = false
                    manager.stopBluetoothSco()
                }
                manager.isSpeakerphoneOn = false
                true
            }
        }
        if (ok) notifyAudioOutputsChanged()
        return ok
    }

    private fun syncTelecomAudioRoute(deviceType: Int) {
        val roomId = activeCallRoomId ?: return
        val connection = ParallaxConnectionRegistry.get(roomId) ?: return
        val route = when (deviceType) {
            AudioDeviceInfo.TYPE_BUILTIN_SPEAKER -> CallAudioState.ROUTE_SPEAKER
            AudioDeviceInfo.TYPE_BUILTIN_EARPIECE -> CallAudioState.ROUTE_EARPIECE
            AudioDeviceInfo.TYPE_BLUETOOTH_SCO, AudioDeviceInfo.TYPE_BLUETOOTH_A2DP ->
                CallAudioState.ROUTE_BLUETOOTH
            AudioDeviceInfo.TYPE_WIRED_HEADSET,
            AudioDeviceInfo.TYPE_WIRED_HEADPHONES,
            AudioDeviceInfo.TYPE_USB_HEADSET,
            -> CallAudioState.ROUTE_WIRED_HEADSET
            else -> if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S &&
                (deviceType == AudioDeviceInfo.TYPE_BLE_HEADSET ||
                    deviceType == AudioDeviceInfo.TYPE_BLE_SPEAKER)
            ) {
                CallAudioState.ROUTE_BLUETOOTH
            } else {
                return
            }
        }
        try {
            @Suppress("DEPRECATION")
            connection.setAudioRoute(route)
        } catch (_: Exception) {
            // AudioManager route already applies.
        }
    }

    private fun setMicrophoneMute(context: Context, muted: Boolean) {
        val manager = context.getSystemService(Context.AUDIO_SERVICE) as? AudioManager ?: return
        try {
            manager.isMicrophoneMute = muted
        } catch (_: Exception) {
            // Best effort.
        }
    }

    private fun configureCallAudio(context: Context, active: Boolean) {
        val manager = context.getSystemService(Context.AUDIO_SERVICE) as? AudioManager ?: return
        if (active) {
            try {
                manager.mode = AudioManager.MODE_IN_COMMUNICATION
            } catch (_: Exception) {}
            registerAudioDeviceCallback(manager)
        } else {
            unregisterAudioDeviceCallback()
            try {
                manager.isMicrophoneMute = false
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                    manager.clearCommunicationDevice()
                } else {
                    @Suppress("DEPRECATION")
                    if (manager.isBluetoothScoOn) {
                        manager.isBluetoothScoOn = false
                        manager.stopBluetoothSco()
                    }
                    @Suppress("DEPRECATION")
                    manager.isSpeakerphoneOn = false
                }
                manager.mode = AudioManager.MODE_NORMAL
            } catch (_: Exception) {}
        }
    }

    private fun registerAudioDeviceCallback(manager: AudioManager) {
        if (audioDeviceCallback != null) return
        val callback = object : AudioDeviceCallback() {
            override fun onAudioDevicesAdded(addedDevices: Array<out AudioDeviceInfo>?) {
                notifyAudioOutputsChanged()
            }

            override fun onAudioDevicesRemoved(removedDevices: Array<out AudioDeviceInfo>?) {
                notifyAudioOutputsChanged()
            }
        }
        audioDeviceCallback = callback
        audioCallbackManager = manager
        try {
            manager.registerAudioDeviceCallback(callback, mainHandler)
        } catch (_: Exception) {
            audioDeviceCallback = null
            audioCallbackManager = null
        }
    }

    private fun unregisterAudioDeviceCallback() {
        val cb = audioDeviceCallback ?: return
        try {
            audioCallbackManager?.unregisterAudioDeviceCallback(cb)
        } catch (_: Exception) {}
        audioDeviceCallback = null
        audioCallbackManager = null
    }

    internal fun notifyAudioOutputsChanged() {
        mainHandler.post {
            mainChannel?.invokeMethod("audioOutputsChanged", null)
        }
    }

    // --- Incoming Call Notification, Ringing & Lock-Screen UI ----------------

    private fun ensureIncomingChannel(context: Context) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val manager = context.getSystemService(NotificationManager::class.java)
            if (manager.getNotificationChannel(CALL_CHANNEL_ID) == null) {
                val channel = NotificationChannel(
                    CALL_CHANNEL_ID,
                    "Calls",
                    NotificationManager.IMPORTANCE_HIGH,
                )
                channel.description = "Incoming Parallax calls"
                // Ringtone and vibration are managed by CallIntegration so they
                // respect DND, loop continuously, and stop immediately on answer.
                channel.setSound(null, null)
                channel.enableVibration(false)
                channel.lockscreenVisibility = Notification.VISIBILITY_PUBLIC
                manager.createNotificationChannel(channel)
            }
        }
    }

    internal fun showIncomingCall(
        context: Context,
        roomId: String,
        eventId: String,
        name: String,
        audioOnly: Boolean,
        timeoutMs: Long = DEFAULT_TIMEOUT_MS,
        isLocked: Boolean = false,
        hideDetails: Boolean = false,
        playRingtone: Boolean = true,
        showNotification: Boolean = true,
        labels: Map<String, String> = emptyMap(),
    ) {
        val displayTitle = when {
            isLocked -> labels["lockedChatCaller"] ?: "Locked chat"
            hideDetails -> "Parallax"
            name.isNotBlank() -> name
            else -> labels["incomingCall"] ?: "Incoming call"
        }
        val subtitle = when {
            hideDetails && !isLocked -> labels["incomingCall"] ?: "Incoming call"
            audioOnly -> labels["incomingVoiceCall"] ?: "Incoming voice call"
            else -> labels["incomingVideoCall"] ?: "Incoming video call"
        }
        val answerLabel = labels["answer"] ?: "Answer"
        val declineLabel = labels["decline"] ?: "Decline"

        ringingRoomId = roomId
        ringingEventId = eventId
        ringingAudioOnly = audioOnly
        ringingLocked = isLocked

        registerTelecom(context)
        if (roomId.isNotEmpty()) {
            reportIncomingTelecomCall(context, roomId, eventId, displayTitle, audioOnly, isLocked)
        }

        if (showNotification) {
            ensureIncomingChannel(context)
            val fullScreenIntent = Intent(context, IncomingCallActivity::class.java).apply {
                action = ACTION_SHOW_INCOMING
                addFlags(
                    Intent.FLAG_ACTIVITY_NEW_TASK or
                        Intent.FLAG_ACTIVITY_SINGLE_TOP or
                        Intent.FLAG_ACTIVITY_NO_USER_ACTION,
                )
                putExtra(EXTRA_ROOM_ID, roomId)
                putExtra(EXTRA_EVENT_ID, eventId)
                putExtra(EXTRA_CALLER_NAME, displayTitle)
                putExtra(EXTRA_AUDIO_ONLY, audioOnly)
                putExtra(EXTRA_IS_LOCKED, isLocked)
                putExtra(EXTRA_HIDE_DETAILS, hideDetails)
                putExtra(EXTRA_LABEL_ANSWER, answerLabel)
                putExtra(EXTRA_LABEL_DECLINE, declineLabel)
                putExtra(EXTRA_LABEL_SUBTITLE, subtitle)
            }
            val fullScreenPending = PendingIntent.getActivity(
                context,
                7401,
                fullScreenIntent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )

            val answerIntent = Intent(context, MainActivity::class.java).apply {
                action = ACTION_ANSWER_CALL
                addFlags(
                    Intent.FLAG_ACTIVITY_NEW_TASK or
                        Intent.FLAG_ACTIVITY_SINGLE_TOP or
                        Intent.FLAG_ACTIVITY_CLEAR_TOP,
                )
                putExtra(EXTRA_ROOM_ID, roomId)
                putExtra(EXTRA_EVENT_ID, eventId)
                putExtra(EXTRA_AUDIO_ONLY, audioOnly)
                putExtra(EXTRA_IS_LOCKED, isLocked)
            }
            val answerPending = PendingIntent.getActivity(
                context,
                7402,
                answerIntent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )

            val declineIntent = Intent(context, CallDeclineReceiver::class.java).apply {
                action = ACTION_DECLINE_CALL
                putExtra(EXTRA_ROOM_ID, roomId)
                putExtra(EXTRA_EVENT_ID, eventId)
            }
            val declinePending = PendingIntent.getBroadcast(
                context,
                7403,
                declineIntent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )

            val visibility = if (isLocked || hideDetails) {
                Notification.VISIBILITY_SECRET
            } else {
                Notification.VISIBILITY_PUBLIC
            }
            val notification = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                val caller = android.app.Person.Builder().setName(displayTitle).build()
                Notification.Builder(context, CALL_CHANNEL_ID)
                    .setSmallIcon(R.drawable.ic_stat_parallax)
                    .setContentTitle(displayTitle)
                    .setContentText(subtitle)
                    .setCategory(Notification.CATEGORY_CALL)
                    .setVisibility(visibility)
                    .setOngoing(true)
                    .setAutoCancel(false)
                    .setTimeoutAfter(timeoutMs)
                    .setContentIntent(fullScreenPending)
                    .setFullScreenIntent(fullScreenPending, true)
                    .setStyle(
                        Notification.CallStyle.forIncomingCall(
                            caller,
                            declinePending,
                            answerPending,
                        ),
                    )
                    .build()
            } else {
                NotificationCompat.Builder(context, CALL_CHANNEL_ID)
                    .setSmallIcon(R.drawable.ic_stat_parallax)
                    .setContentTitle(displayTitle)
                    .setContentText(subtitle)
                    .setPriority(NotificationCompat.PRIORITY_MAX)
                    .setCategory(NotificationCompat.CATEGORY_CALL)
                    .setVisibility(visibility)
                    .setOngoing(true)
                    .setAutoCancel(false)
                    .setTimeoutAfter(timeoutMs)
                    .setContentIntent(fullScreenPending)
                    .setFullScreenIntent(fullScreenPending, true)
                    .setSilent(true)
                    .addAction(R.drawable.ic_pip_call_end, declineLabel, declinePending)
                    .addAction(R.drawable.ic_call_answer, answerLabel, answerPending)
                    .build()
            }
            val manager = context.getSystemService(NotificationManager::class.java)
            manager.notify(INCOMING_ID, notification)
        }

        if (playRingtone) {
            startRinging(context, timeoutMs)
        } else {
            scheduleRingTimeout(context, timeoutMs)
        }
    }

    internal fun startRinging(context: Context, timeoutMs: Long) {
        stopRinging()
        scheduleRingTimeout(context, timeoutMs)
        val mode = CallRingPolicy.current(context)
        if (mode == CallRingPolicy.Mode.SILENT) return

        // Vibrate in Australian ring cadence (0.4 s on, 0.2 s off, 0.4 s on, 2 s off).
        val pattern = longArrayOf(0, 400, 200, 400, 2000)
        try {
            val vibrator = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                (context.getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as? VibratorManager)
                    ?.defaultVibrator
            } else {
                @Suppress("DEPRECATION")
                context.getSystemService(Context.VIBRATOR_SERVICE) as? Vibrator
            }
            if (vibrator?.hasVibrator() == true) {
                activeVibrator = vibrator
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    vibrator.vibrate(VibrationEffect.createWaveform(pattern, 0))
                } else {
                    @Suppress("DEPRECATION")
                    vibrator.vibrate(pattern, 0)
                }
            }
        } catch (_: Exception) {
            // Vibration is best effort.
        }

        if (mode != CallRingPolicy.Mode.RING) return

        try {
            val ringtone = ringSoundFactory?.invoke(context) ?: run {
                val uri = RingtoneManager.getActualDefaultRingtoneUri(
                    context,
                    RingtoneManager.TYPE_RINGTONE,
                ) ?: RingtoneManager.getDefaultUri(RingtoneManager.TYPE_RINGTONE)
                if (uri != null) RingtoneManager.getRingtone(context, uri) else null
            }
            if (ringtone != null) {
                ringtone.audioAttributes = AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_NOTIFICATION_RINGTONE)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                    .build()
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                    ringtone.isLooping = true
                } else {
                    val loop = object : Runnable {
                        override fun run() {
                            val current = activeRingtone ?: return
                            if (!current.isPlaying) {
                                try {
                                    current.play()
                                } catch (_: Exception) {}
                            }
                            mainHandler.postDelayed(this, 3_000L)
                        }
                    }
                    ringLoopRunnable = loop
                    mainHandler.postDelayed(loop, 3_000L)
                }
                activeRingtone = ringtone
                ringtone.play()
            }
        } catch (_: Exception) {
            // Ringtone is best effort.
        }
    }

    private fun scheduleRingTimeout(context: Context, timeoutMs: Long) {
        ringTimeoutRunnable?.let { mainHandler.removeCallbacks(it) }
        val app = context.applicationContext
        val roomId = ringingRoomId
        val runnable = Runnable {
            if (roomId != null && ringingRoomId == roomId) {
                dismissIncomingCall(app, roomId, disconnectCause = DisconnectCause.MISSED)
            }
        }
        ringTimeoutRunnable = runnable
        mainHandler.postDelayed(runnable, timeoutMs)
    }

    internal fun stopRinging() {
        ringTimeoutRunnable?.let { mainHandler.removeCallbacks(it) }
        ringTimeoutRunnable = null
        ringLoopRunnable?.let { mainHandler.removeCallbacks(it) }
        ringLoopRunnable = null
        try {
            activeRingtone?.stop()
        } catch (_: Exception) {}
        activeRingtone = null
        try {
            activeVibrator?.cancel()
        } catch (_: Exception) {}
        activeVibrator = null
    }

    internal fun dismissIncomingCall(
        context: Context,
        roomId: String? = null,
        disconnectCause: Int = DisconnectCause.CANCELED,
    ) {
        if (roomId != null && ringingRoomId != null && roomId != ringingRoomId) return
        val targetRoom = roomId ?: ringingRoomId
        stopRinging()
        ringingRoomId = null
        ringingEventId = null
        ringingAudioOnly = false
        ringingLocked = false
        val manager = context.getSystemService(NotificationManager::class.java)
        manager?.cancel(INCOMING_ID)
        incomingActivityRef?.get()?.finishSafely()
        incomingActivityRef = null
        if (targetRoom != null && targetRoom != activeCallRoomId) {
            ParallaxConnectionRegistry.disconnect(targetRoom, disconnectCause)
        }
    }

    // --- User Actions (Answer / Decline / Hang Up / Mute) --------------------

    internal fun handleAnswer(
        context: Context,
        roomId: String,
        eventId: String,
        audioOnly: Boolean,
        isLocked: Boolean,
        launchActivity: Boolean,
    ) {
        val app = context.applicationContext
        stopRinging()
        ringingRoomId = null
        ringingEventId = null
        val manager = app.getSystemService(NotificationManager::class.java)
        manager?.cancel(INCOMING_ID)
        incomingActivityRef?.get()?.finishSafely()
        incomingActivityRef = null
        ParallaxConnectionRegistry.get(roomId)?.markActive()

        val payload = mapOf(
            "action" to "answer",
            "roomId" to roomId,
            "eventId" to eventId,
            "audioOnly" to audioOnly,
            "isLocked" to isLocked,
            "ts" to System.currentTimeMillis(),
        )
        dispatchOrQueueAction(app, payload)

        if (launchActivity) {
            val intent = Intent(app, MainActivity::class.java).apply {
                action = ACTION_SHOW_INCOMING
                addFlags(
                    Intent.FLAG_ACTIVITY_NEW_TASK or
                        Intent.FLAG_ACTIVITY_SINGLE_TOP or
                        Intent.FLAG_ACTIVITY_CLEAR_TOP,
                )
            }
            try {
                app.startActivity(intent)
            } catch (_: Exception) {}
        }
    }

    internal fun handleDecline(context: Context, roomId: String, eventId: String) {
        val app = context.applicationContext
        dismissIncomingCall(app, roomId.ifEmpty { null }, disconnectCause = DisconnectCause.REJECTED)
        if (roomId.isNotEmpty()) {
            val payload = mapOf(
                "action" to "decline",
                "roomId" to roomId,
                "eventId" to eventId,
                "ts" to System.currentTimeMillis(),
            )
            dispatchOrQueueAction(app, payload)
        }
    }

    internal fun handleHangUp(context: Context) {
        val app = context.applicationContext
        val roomId = activeCallRoomId
        val channel = mainChannel
        if (channel != null) {
            mainHandler.post {
                channel.invokeMethod(
                    "callAction",
                    mapOf("action" to "hangUp", "roomId" to (roomId ?: "")),
                )
            }
        } else {
            endCall(app, roomId)
        }
    }

    internal fun handleToggleMute(context: Context) {
        val app = context.applicationContext
        val nextMuted = !pipMuted
        pipMuted = nextMuted
        setMicrophoneMute(app, nextMuted)
        activityRef?.get()?.let { updatePipParams(it, autoPipEnabled) }
        val channel = mainChannel
        if (channel != null) {
            mainHandler.post {
                channel.invokeMethod(
                    "callAction",
                    mapOf("action" to "toggleMute", "muted" to nextMuted),
                )
            }
        }
    }

    private fun dispatchOrQueueAction(context: Context, payload: Map<String, Any>) {
        val channel = mainChannel
        if (channel != null && dartReady) {
            val app = context.applicationContext
            mainHandler.post {
                channel.invokeMethod(
                    "callAction",
                    payload,
                    object : MethodChannel.Result {
                        override fun success(result: Any?) {}
                        override fun error(code: String, msg: String?, details: Any?) {
                            persistPendingAction(app, payload)
                        }

                        override fun notImplemented() {
                            persistPendingAction(app, payload)
                        }
                    },
                )
            }
        } else {
            persistPendingAction(context, payload)
        }
    }

    internal fun persistPendingAction(context: Context, payload: Map<String, Any>) {
        val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        val existing = try {
            JSONArray(prefs.getString(KEY_PENDING_ACTIONS, "[]") ?: "[]")
        } catch (_: Exception) {
            JSONArray()
        }
        val entry = JSONObject()
        for ((k, v) in payload) entry.put(k, v)
        existing.put(entry)
        // Bound stored queue size.
        val trimmed = JSONArray()
        val start = maxOf(0, existing.length() - 10)
        for (i in start until existing.length()) {
            trimmed.put(existing.get(i))
        }
        prefs.edit().putString(KEY_PENDING_ACTIONS, trimmed.toString()).apply()
    }

    internal fun takePendingActions(
        context: Context,
        nowMs: Long = System.currentTimeMillis(),
    ): List<Map<String, Any>> {
        val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        val raw = prefs.getString(KEY_PENDING_ACTIONS, null) ?: return emptyList()
        prefs.edit().remove(KEY_PENDING_ACTIONS).apply()
        val array = try {
            JSONArray(raw)
        } catch (_: Exception) {
            return emptyList()
        }
        val result = mutableListOf<Map<String, Any>>()
        for (i in 0 until array.length()) {
            val obj = array.optJSONObject(i) ?: continue
            val action = obj.optString("action")
            val roomId = obj.optString("roomId")
            val ts = obj.optLong("ts", 0L)
            if (action.isEmpty() || roomId.isEmpty()) continue
            val ttl = if (action == "answer") ANSWER_TTL_MS else DECLINE_TTL_MS
            if (ts > 0L && nowMs - ts > ttl) continue
            val map = mutableMapOf<String, Any>(
                "action" to action,
                "roomId" to roomId,
                "eventId" to obj.optString("eventId"),
                "audioOnly" to obj.optBoolean("audioOnly", false),
                "isLocked" to obj.optBoolean("isLocked", false),
            )
            result.add(map)
        }
        return result
    }

    // --- Ongoing Call Foreground Service & Telecom ---------------------------

    internal fun startOngoingCall(
        context: Context,
        roomId: String,
        displayName: String,
        audioOnly: Boolean,
        outgoing: Boolean,
        labels: Map<String, String> = emptyMap(),
    ) {
        val app = context.applicationContext
        if (ringingRoomId == roomId) {
            stopRinging()
            ringingRoomId = null
            ringingEventId = null
            app.getSystemService(NotificationManager::class.java)?.cancel(INCOMING_ID)
            incomingActivityRef?.get()?.finishSafely()
            incomingActivityRef = null
        }
        activeCallRoomId = roomId
        pipMuted = false
        if (labels.isNotEmpty()) pipLabels = labels
        configureCallAudio(app, true)
        registerTelecom(app)

        val existingConnection = ParallaxConnectionRegistry.get(roomId)
        if (existingConnection != null) {
            existingConnection.markActive()
        } else if (outgoing && roomId.isNotEmpty()) {
            reportOutgoingTelecomCall(app, roomId, displayName, audioOnly)
        }

        val subtitle = if (audioOnly) {
            labels["ongoingVoiceCall"] ?: "Voice call in progress"
        } else {
            labels["ongoingVideoCall"] ?: "Video call in progress"
        }
        val hangUpLabel = labels["hangUp"] ?: "Hang up"
        val intent = Intent(app, OngoingCallService::class.java).apply {
            putExtra(EXTRA_ROOM_ID, roomId)
            putExtra(EXTRA_CALLER_NAME, displayName)
            putExtra(EXTRA_AUDIO_ONLY, audioOnly)
            putExtra(EXTRA_LABEL_SUBTITLE, subtitle)
            putExtra(EXTRA_LABEL_HANG_UP, hangUpLabel)
        }
        try {
            ContextCompat.startForegroundService(app, intent)
        } catch (_: Exception) {
            // Foreground service is best effort; the call still runs.
        }
    }

    internal fun endCall(context: Context, roomId: String? = null) {
        val app = context.applicationContext
        val target = roomId ?: activeCallRoomId
        if (target != null && target == activeCallRoomId) {
            activeCallRoomId = null
        } else if (roomId == null) {
            activeCallRoomId = null
        }
        autoPipEnabled = false
        pipMuted = false
        activityRef?.get()?.let { updatePipParams(it, false) }
        configureCallAudio(app, false)
        if (target != null) {
            ParallaxConnectionRegistry.disconnect(target, DisconnectCause.LOCAL)
        } else {
            ParallaxConnectionRegistry.disconnectAll(DisconnectCause.LOCAL)
        }
        try {
            app.stopService(Intent(app, OngoingCallService::class.java))
        } catch (_: Exception) {}
        app.getSystemService(NotificationManager::class.java)?.cancel(ONGOING_ID)
    }

    internal fun phoneAccountHandle(context: Context): PhoneAccountHandle =
        PhoneAccountHandle(
            ComponentName(context, ParallaxConnectionService::class.java),
            ACCOUNT_ID,
        )

    internal fun registerTelecom(context: Context) {
        if (telecomRegistered || Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        try {
            val telecom = context.getSystemService(Context.TELECOM_SERVICE) as? TelecomManager
                ?: return
            val handle = phoneAccountHandle(context)
            val account = PhoneAccount.builder(handle, "Parallax")
                .setCapabilities(
                    PhoneAccount.CAPABILITY_SELF_MANAGED or
                        PhoneAccount.CAPABILITY_SUPPORTS_VIDEO_CALLING,
                )
                .addSupportedUriScheme(PhoneAccount.SCHEME_SIP)
                .build()
            telecom.registerPhoneAccount(account)
            telecomRegistered = true
        } catch (_: Exception) {
            // Telecom registration is best effort.
        }
    }

    internal fun reportIncomingTelecomCall(
        context: Context,
        roomId: String,
        eventId: String,
        callerName: String,
        audioOnly: Boolean,
        isLocked: Boolean,
    ): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return false
        return try {
            val telecom = context.getSystemService(Context.TELECOM_SERVICE) as? TelecomManager
                ?: return false
            val handle = phoneAccountHandle(context)
            val extras = Bundle().apply {
                putString(EXTRA_ROOM_ID, roomId)
                putString(EXTRA_EVENT_ID, eventId)
                putString(EXTRA_CALLER_NAME, callerName)
                putBoolean(EXTRA_AUDIO_ONLY, audioOnly)
                putBoolean(EXTRA_IS_LOCKED, isLocked)
                putInt(
                    TelecomManager.EXTRA_START_CALL_WITH_VIDEO_STATE,
                    if (audioOnly) VideoProfile.STATE_AUDIO_ONLY else VideoProfile.STATE_BIDIRECTIONAL,
                )
            }
            telecom.addNewIncomingCall(handle, extras)
            true
        } catch (_: Exception) {
            false
        }
    }

    internal fun reportOutgoingTelecomCall(
        context: Context,
        roomId: String,
        displayName: String,
        audioOnly: Boolean,
    ): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return false
        return try {
            val telecom = context.getSystemService(Context.TELECOM_SERVICE) as? TelecomManager
                ?: return false
            val handle = phoneAccountHandle(context)
            if (!telecom.isOutgoingCallPermitted(handle)) return false
            val callExtras = Bundle().apply {
                putString(EXTRA_ROOM_ID, roomId)
                putString(EXTRA_CALLER_NAME, displayName)
                putBoolean(EXTRA_AUDIO_ONLY, audioOnly)
            }
            val extras = Bundle().apply {
                putParcelable(TelecomManager.EXTRA_PHONE_ACCOUNT_HANDLE, handle)
                putBundle(TelecomManager.EXTRA_OUTGOING_CALL_EXTRAS, callExtras)
                putInt(
                    TelecomManager.EXTRA_START_CALL_WITH_VIDEO_STATE,
                    if (audioOnly) VideoProfile.STATE_AUDIO_ONLY else VideoProfile.STATE_BIDIRECTIONAL,
                )
            }
            val uri = Uri.fromParts(PhoneAccount.SCHEME_SIP, Uri.encode(roomId), null)
            telecom.placeCall(uri, extras)
            true
        } catch (_: Exception) {
            false
        }
    }

    internal fun resetForTest() {
        stopRinging()
        unregisterAudioDeviceCallback()
        mainChannel = null
        dartReady = false
        activityRef = null
        incomingActivityRef = null
        telecomRegistered = false
        autoPipEnabled = false
        pipMuted = false
        pipLabels = emptyMap()
        activeCallRoomId = null
        ringingRoomId = null
        ringingEventId = null
        ringingAudioOnly = false
        ringingLocked = false
        ringSoundFactory = null
        ParallaxConnectionRegistry.clearForTest()
    }

    private fun stringMap(raw: Map<*, *>?): Map<String, String> {
        if (raw == null) return emptyMap()
        val out = mutableMapOf<String, String>()
        for ((k, v) in raw) {
            if (k is String && v is String) out[k] = v
        }
        return out
    }
}

/** Tracks active self-managed Telecom connections by Matrix room ID. */
object ParallaxConnectionRegistry {
    private val connections = mutableMapOf<String, ParallaxCallConnection>()

    @Synchronized
    fun put(roomId: String, connection: ParallaxCallConnection) {
        connections.put(roomId, connection)?.let { old ->
            if (old !== connection) old.closeWithCause(DisconnectCause.CANCELED)
        }
    }

    @Synchronized
    fun get(roomId: String): ParallaxCallConnection? = connections[roomId]

    @Synchronized
    fun remove(roomId: String, connection: ParallaxCallConnection) {
        if (connections[roomId] === connection) {
            connections.remove(roomId)
        }
    }

    @Synchronized
    fun disconnect(roomId: String, cause: Int) {
        connections.remove(roomId)?.closeWithCause(cause)
    }

    @Synchronized
    fun disconnectAll(cause: Int) {
        val all = connections.values.toList()
        connections.clear()
        all.forEach { it.closeWithCause(cause) }
    }

    @Synchronized
    fun clearForTest() {
        connections.clear()
    }
}

/** One self-managed Telecom connection bound to a Parallax room call. */
class ParallaxCallConnection(
    private val appContext: Context,
    val roomId: String,
    val eventId: String,
    val audioOnly: Boolean,
    val isLocked: Boolean,
) : Connection() {
    private var closed = false

    fun markActive() {
        if (!closed && state != STATE_ACTIVE) {
            setActive()
        }
    }

    fun closeWithCause(cause: Int) {
        if (closed) return
        closed = true
        ParallaxConnectionRegistry.remove(roomId, this)
        setDisconnected(DisconnectCause(cause))
        destroy()
    }

    override fun onAnswer() {
        onAnswer(if (audioOnly) VideoProfile.STATE_AUDIO_ONLY else VideoProfile.STATE_BIDIRECTIONAL)
    }

    override fun onAnswer(videoState: Int) {
        if (closed) return
        setActive()
        CallIntegration.handleAnswer(
            context = appContext,
            roomId = roomId,
            eventId = eventId,
            audioOnly = videoState == VideoProfile.STATE_AUDIO_ONLY,
            isLocked = isLocked,
            launchActivity = true,
        )
    }

    override fun onReject() {
        if (closed) return
        closed = true
        ParallaxConnectionRegistry.remove(roomId, this)
        setDisconnected(DisconnectCause(DisconnectCause.REJECTED))
        destroy()
        CallIntegration.handleDecline(appContext, roomId, eventId)
    }

    override fun onDisconnect() {
        if (closed) return
        closed = true
        ParallaxConnectionRegistry.remove(roomId, this)
        setDisconnected(DisconnectCause(DisconnectCause.LOCAL))
        destroy()
        CallIntegration.handleHangUp(appContext)
    }

    override fun onAbort() {
        onDisconnect()
    }

    @Suppress("DEPRECATION", "OVERRIDE_DEPRECATION")
    override fun onCallAudioStateChanged(state: CallAudioState?) {
        super.onCallAudioStateChanged(state)
        CallIntegration.notifyAudioOutputsChanged()
    }
}

/** Self-managed Telecom ConnectionService so Android & Bluetooth see Parallax calls. */
class ParallaxConnectionService : ConnectionService() {
    override fun onCreateIncomingConnection(
        connectionManagerPhoneAccount: PhoneAccountHandle?,
        request: ConnectionRequest?,
    ): Connection {
        val extras = request?.extras ?: Bundle.EMPTY
        val roomId = extras.getString(CallIntegration.EXTRA_ROOM_ID) ?: ""
        val eventId = extras.getString(CallIntegration.EXTRA_EVENT_ID) ?: ""
        val callerName = extras.getString(CallIntegration.EXTRA_CALLER_NAME) ?: "Incoming call"
        val audioOnly = extras.getBoolean(CallIntegration.EXTRA_AUDIO_ONLY, false)
        val isLocked = extras.getBoolean(CallIntegration.EXTRA_IS_LOCKED, false)

        val connection = ParallaxCallConnection(
            appContext = applicationContext,
            roomId = roomId,
            eventId = eventId,
            audioOnly = audioOnly,
            isLocked = isLocked,
        )
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            connection.connectionProperties = Connection.PROPERTY_SELF_MANAGED
        }
        connection.connectionCapabilities = Connection.CAPABILITY_MUTE
        connection.audioModeIsVoip = true
        connection.setCallerDisplayName(callerName, TelecomManager.PRESENTATION_ALLOWED)
        if (roomId.isNotEmpty()) {
            connection.setAddress(
                Uri.fromParts(PhoneAccount.SCHEME_SIP, Uri.encode(roomId), null),
                TelecomManager.PRESENTATION_ALLOWED,
            )
            ParallaxConnectionRegistry.put(roomId, connection)
        }
        connection.setRinging()
        return connection
    }

    override fun onCreateOutgoingConnection(
        connectionManagerPhoneAccount: PhoneAccountHandle?,
        request: ConnectionRequest?,
    ): Connection {
        val extras = request?.extras ?: Bundle.EMPTY
        val roomId = extras.getString(CallIntegration.EXTRA_ROOM_ID) ?: ""
        val displayName = extras.getString(CallIntegration.EXTRA_CALLER_NAME) ?: "Parallax"
        val audioOnly = extras.getBoolean(CallIntegration.EXTRA_AUDIO_ONLY, false)

        val connection = ParallaxCallConnection(
            appContext = applicationContext,
            roomId = roomId,
            eventId = "",
            audioOnly = audioOnly,
            isLocked = false,
        )
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            connection.connectionProperties = Connection.PROPERTY_SELF_MANAGED
        }
        connection.connectionCapabilities = Connection.CAPABILITY_MUTE
        connection.audioModeIsVoip = true
        connection.setCallerDisplayName(displayName, TelecomManager.PRESENTATION_ALLOWED)
        if (roomId.isNotEmpty()) {
            connection.setAddress(
                Uri.fromParts(PhoneAccount.SCHEME_SIP, Uri.encode(roomId), null),
                TelecomManager.PRESENTATION_ALLOWED,
            )
            ParallaxConnectionRegistry.put(roomId, connection)
        }
        connection.setDialing()
        return connection
    }
}

/** Handles notification Decline (kept as CallDeclineReceiver for manifest compatibility). */
class CallDeclineReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent?) {
        val roomId = intent?.getStringExtra(CallIntegration.EXTRA_ROOM_ID) ?: ""
        val eventId = intent?.getStringExtra(CallIntegration.EXTRA_EVENT_ID) ?: ""
        CallIntegration.handleDecline(context, roomId, eventId)
    }
}

/** Handles ongoing-call Hang up and PiP Mute / Hang up broadcast actions. */
class CallActionReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent?) {
        when (intent?.action) {
            CallIntegration.ACTION_HANG_UP -> CallIntegration.handleHangUp(context)
            CallIntegration.ACTION_TOGGLE_MUTE -> CallIntegration.handleToggleMute(context)
            CallIntegration.ACTION_DECLINE_CALL -> {
                val roomId = intent.getStringExtra(CallIntegration.EXTRA_ROOM_ID) ?: ""
                val eventId = intent.getStringExtra(CallIntegration.EXTRA_EVENT_ID) ?: ""
                CallIntegration.handleDecline(context, roomId, eventId)
            }
        }
    }
}

/**
 * Keeps an ongoing call alive in the background with a persistent CallStyle
 * notification showing elapsed time and a Hang up action.
 */
class OngoingCallService : Service() {
    companion object {
        @Volatile
        var running = false
            private set
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onCreate() {
        super.onCreate()
        running = true
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        val displayName = intent?.getStringExtra(CallIntegration.EXTRA_CALLER_NAME)
            ?.takeIf { it.isNotBlank() } ?: "Parallax"
        val subtitle = intent?.getStringExtra(CallIntegration.EXTRA_LABEL_SUBTITLE)
            ?.takeIf { it.isNotBlank() } ?: "Call in progress"
        val hangUpLabel = intent?.getStringExtra(CallIntegration.EXTRA_LABEL_HANG_UP)
            ?.takeIf { it.isNotBlank() } ?: "Hang up"
        val notification = buildOngoingNotification(displayName, subtitle, hangUpLabel)
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
                startForeground(
                    CallIntegration.ONGOING_ID,
                    notification,
                    ServiceInfo.FOREGROUND_SERVICE_TYPE_PHONE_CALL,
                )
            } else {
                startForeground(CallIntegration.ONGOING_ID, notification)
            }
        } catch (_: Exception) {
            stopSelf()
            return START_NOT_STICKY
        }
        return START_NOT_STICKY
    }

    override fun onDestroy() {
        running = false
        super.onDestroy()
    }

    private fun buildOngoingNotification(
        displayName: String,
        subtitle: String,
        hangUpLabel: String,
    ): Notification {
        val manager = getSystemService(NotificationManager::class.java)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O &&
            manager.getNotificationChannel(CallIntegration.ONGOING_CHANNEL_ID) == null
        ) {
            val channel = NotificationChannel(
                CallIntegration.ONGOING_CHANNEL_ID,
                "Ongoing calls",
                NotificationManager.IMPORTANCE_LOW,
            )
            channel.description = "Active Parallax voice and video calls"
            channel.setSound(null, null)
            channel.enableVibration(false)
            channel.setShowBadge(false)
            manager.createNotificationChannel(channel)
        }
        val launchIntent = Intent(this, MainActivity::class.java).apply {
            addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_REORDER_TO_FRONT)
        }
        val openPending = PendingIntent.getActivity(
            this,
            7421,
            launchIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        val hangUpPending = PendingIntent.getBroadcast(
            this,
            7422,
            Intent(this, CallActionReceiver::class.java)
                .setAction(CallIntegration.ACTION_HANG_UP),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            val person = android.app.Person.Builder().setName(displayName).build()
            return Notification.Builder(this, CallIntegration.ONGOING_CHANNEL_ID)
                .setSmallIcon(R.drawable.ic_stat_parallax)
                .setContentTitle(displayName)
                .setContentText(subtitle)
                .setContentIntent(openPending)
                .setOngoing(true)
                .setUsesChronometer(true)
                .setWhen(System.currentTimeMillis())
                .setCategory(Notification.CATEGORY_CALL)
                .setStyle(Notification.CallStyle.forOngoingCall(person, hangUpPending))
                .build()
        }
        return NotificationCompat.Builder(this, CallIntegration.ONGOING_CHANNEL_ID)
            .setSmallIcon(R.drawable.ic_stat_parallax)
            .setContentTitle(displayName)
            .setContentText(subtitle)
            .setContentIntent(openPending)
            .setOngoing(true)
            .setSilent(true)
            .setUsesChronometer(true)
            .setWhen(System.currentTimeMillis())
            .setCategory(NotificationCompat.CATEGORY_CALL)
            .setPriority(NotificationCompat.PRIORITY_LOW)
            .addAction(R.drawable.ic_pip_call_end, hangUpLabel, hangUpPending)
            .build()
    }
}
