package net.samrussell.parallax

import android.app.Notification
import android.app.NotificationManager
import android.content.Context
import android.content.Intent
import android.media.AudioManager
import android.os.Bundle
import android.os.Looper
import android.telecom.Connection
import android.telecom.ConnectionRequest
import android.telecom.DisconnectCause
import androidx.core.app.NotificationCompat
import androidx.test.core.app.ApplicationProvider
import io.flutter.plugin.common.BinaryMessenger
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config
import java.util.concurrent.TimeUnit

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [35])
class CallIntegrationTest {
    private lateinit var context: Context

    @Before
    fun setUp() {
        context = ApplicationProvider.getApplicationContext()
        CallIntegration.resetForTest()
        context.getSharedPreferences("parallax_call_actions", Context.MODE_PRIVATE)
            .edit()
            .clear()
            .commit()
    }

    @After
    fun tearDown() {
        CallIntegration.resetForTest()
    }

    @Test
    fun ringPolicyRespectsDndAndRingerMode() {
        assertEquals(
            CallRingPolicy.Mode.SILENT,
            CallRingPolicy.evaluate(
                interruptionFilter = NotificationManager.INTERRUPTION_FILTER_NONE,
                priorityCategories = NotificationManager.Policy.PRIORITY_CATEGORY_CALLS,
                priorityCallSenders = NotificationManager.Policy.PRIORITY_SENDERS_ANY,
                ringerMode = AudioManager.RINGER_MODE_NORMAL,
            ),
        )
        assertEquals(
            CallRingPolicy.Mode.SILENT,
            CallRingPolicy.evaluate(
                interruptionFilter = NotificationManager.INTERRUPTION_FILTER_ALARMS,
                priorityCategories = NotificationManager.Policy.PRIORITY_CATEGORY_CALLS,
                priorityCallSenders = NotificationManager.Policy.PRIORITY_SENDERS_ANY,
                ringerMode = AudioManager.RINGER_MODE_NORMAL,
            ),
        )
        assertEquals(
            CallRingPolicy.Mode.SILENT,
            CallRingPolicy.evaluate(
                interruptionFilter = NotificationManager.INTERRUPTION_FILTER_PRIORITY,
                priorityCategories = NotificationManager.Policy.PRIORITY_CATEGORY_CALLS,
                priorityCallSenders = NotificationManager.Policy.PRIORITY_SENDERS_CONTACTS,
                ringerMode = AudioManager.RINGER_MODE_NORMAL,
            ),
        )
        assertEquals(
            CallRingPolicy.Mode.RING,
            CallRingPolicy.evaluate(
                interruptionFilter = NotificationManager.INTERRUPTION_FILTER_PRIORITY,
                priorityCategories = NotificationManager.Policy.PRIORITY_CATEGORY_CALLS,
                priorityCallSenders = NotificationManager.Policy.PRIORITY_SENDERS_ANY,
                ringerMode = AudioManager.RINGER_MODE_NORMAL,
            ),
        )
        assertEquals(
            CallRingPolicy.Mode.VIBRATE,
            CallRingPolicy.evaluate(
                interruptionFilter = NotificationManager.INTERRUPTION_FILTER_ALL,
                priorityCategories = 0,
                priorityCallSenders = 0,
                ringerMode = AudioManager.RINGER_MODE_VIBRATE,
            ),
        )
        assertEquals(
            CallRingPolicy.Mode.SILENT,
            CallRingPolicy.evaluate(
                interruptionFilter = NotificationManager.INTERRUPTION_FILTER_ALL,
                priorityCategories = 0,
                priorityCallSenders = 0,
                ringerMode = AudioManager.RINGER_MODE_SILENT,
            ),
        )
    }

    @Test
    fun incomingCallPostsCallStyleNotificationWithFullScreenIntentAndTimeout() {
        val nm = context.getSystemService(NotificationManager::class.java)
        val shadowNm = shadowOf(nm)

        CallIntegration.showIncomingCall(
            context = context,
            roomId = "!dm:example.org",
            eventId = "\$ring1",
            name = "Alice",
            audioOnly = true,
            timeoutMs = 25_000L,
            playRingtone = false,
            showNotification = true,
            labels = mapOf(
                "incomingVoiceCall" to "Incoming voice call",
                "answer" to "Answer",
                "decline" to "Decline",
            ),
        )

        val notification = shadowNm.getNotification(CallIntegration.INCOMING_ID)
        assertNotNull(notification)
        assertEquals(NotificationCompat.CATEGORY_CALL, notification.category)
        assertEquals(25_000L, notification.timeoutAfter)
        assertNotNull(notification.fullScreenIntent)
        val fsIntent = shadowOf(notification.fullScreenIntent).savedIntent
        assertEquals(IncomingCallActivity::class.java.name, fsIntent.component?.className)
        assertEquals("!dm:example.org", fsIntent.getStringExtra(CallIntegration.EXTRA_ROOM_ID))
        assertEquals("\$ring1", fsIntent.getStringExtra(CallIntegration.EXTRA_EVENT_ID))
        assertEquals("Alice", fsIntent.getStringExtra(CallIntegration.EXTRA_CALLER_NAME))
        assertTrue(fsIntent.getBooleanExtra(CallIntegration.EXTRA_AUDIO_ONLY, false))

        // Timeout dismisses the incoming call automatically.
        shadowOf(Looper.getMainLooper()).idleFor(26, TimeUnit.SECONDS)
        assertNull(shadowNm.getNotification(CallIntegration.INCOMING_ID))
    }

    @Test
    fun lockedChatIncomingCallRedactsCallerNameAndSetsSecretVisibility() {
        val nm = context.getSystemService(NotificationManager::class.java)
        val shadowNm = shadowOf(nm)

        CallIntegration.showIncomingCall(
            context = context,
            roomId = "!secret:example.org",
            eventId = "\$secretRing",
            name = "Alice Secret",
            audioOnly = false,
            timeoutMs = 30_000L,
            isLocked = true,
            playRingtone = false,
            showNotification = true,
            labels = mapOf("lockedChatCaller" to "Locked chat"),
        )

        val notification = shadowNm.getNotification(CallIntegration.INCOMING_ID)
        assertNotNull(notification)
        assertEquals(Notification.VISIBILITY_SECRET, notification.visibility)
        assertEquals(
            "Locked chat",
            notification.extras.getCharSequence(Notification.EXTRA_TITLE)?.toString(),
        )
        val fsIntent = shadowOf(notification.fullScreenIntent).savedIntent
        assertEquals("Locked chat", fsIntent.getStringExtra(CallIntegration.EXTRA_CALLER_NAME))
        assertTrue(fsIntent.getBooleanExtra(CallIntegration.EXTRA_IS_LOCKED, false))
    }

    @Test
    fun declineReceiverCancelsNotificationAndQueuesPendingDecline() {
        val nm = context.getSystemService(NotificationManager::class.java)
        val shadowNm = shadowOf(nm)

        CallIntegration.showIncomingCall(
            context = context,
            roomId = "!dm:example.org",
            eventId = "\$ringDecline",
            name = "Bob",
            audioOnly = false,
            playRingtone = false,
            showNotification = true,
        )
        assertNotNull(shadowNm.getNotification(CallIntegration.INCOMING_ID))

        val receiver = CallDeclineReceiver()
        receiver.onReceive(
            context,
            Intent(CallIntegration.ACTION_DECLINE_CALL).apply {
                putExtra(CallIntegration.EXTRA_ROOM_ID, "!dm:example.org")
                putExtra(CallIntegration.EXTRA_EVENT_ID, "\$ringDecline")
            },
        )

        assertNull(shadowNm.getNotification(CallIntegration.INCOMING_ID))
        val pending = CallIntegration.takePendingActions(context)
        assertEquals(1, pending.size)
        assertEquals("decline", pending[0]["action"])
        assertEquals("!dm:example.org", pending[0]["roomId"])
        assertEquals("\$ringDecline", pending[0]["eventId"])
        // Taking clears the queue.
        assertTrue(CallIntegration.takePendingActions(context).isEmpty())
    }

    @Test
    fun mainActivityAnswerIntentCancelsNotificationAndQueuesAnswer() {
        val nm = context.getSystemService(NotificationManager::class.java)
        val shadowNm = shadowOf(nm)

        CallIntegration.showIncomingCall(
            context = context,
            roomId = "!dm:example.org",
            eventId = "\$ringAnswer",
            name = "Bob",
            audioOnly = true,
            playRingtone = false,
            showNotification = true,
        )
        val handled = CallIntegration.handleMainActivityIntent(
            context,
            Intent(CallIntegration.ACTION_ANSWER_CALL).apply {
                putExtra(CallIntegration.EXTRA_ROOM_ID, "!dm:example.org")
                putExtra(CallIntegration.EXTRA_EVENT_ID, "\$ringAnswer")
                putExtra(CallIntegration.EXTRA_AUDIO_ONLY, true)
                putExtra(CallIntegration.EXTRA_IS_LOCKED, false)
            },
        )
        assertTrue(handled)
        assertNull(shadowNm.getNotification(CallIntegration.INCOMING_ID))
        val pending = CallIntegration.takePendingActions(context)
        assertEquals(1, pending.size)
        assertEquals("answer", pending[0]["action"])
        assertEquals("!dm:example.org", pending[0]["roomId"])
        assertEquals(true, pending[0]["audioOnly"])
    }

    @Test
    fun coldStartAnswerPersistsBeforeDartIsReady() {
        val sent = mutableListOf<String>()
        val fakeMessenger = object : BinaryMessenger {
            override fun send(channel: String, message: java.nio.ByteBuffer?) {
                sent.add(channel)
            }

            override fun send(
                channel: String,
                message: java.nio.ByteBuffer?,
                callback: BinaryMessenger.BinaryReply?,
            ) {
                sent.add(channel)
            }

            override fun setMessageHandler(
                channel: String,
                handler: BinaryMessenger.BinaryMessageHandler?,
            ) {}
        }
        // MainActivity cold start attaches the main engine before Dart calls takePendingActions.
        CallIntegration.attachEngine(context, fakeMessenger, isMainEngine = true)

        val handled = CallIntegration.handleMainActivityIntent(
            context,
            Intent(CallIntegration.ACTION_ANSWER_CALL).apply {
                putExtra(CallIntegration.EXTRA_ROOM_ID, "!cold:example.org")
                putExtra(CallIntegration.EXTRA_EVENT_ID, "\$coldRing")
                putExtra(CallIntegration.EXTRA_AUDIO_ONLY, false)
            },
        )
        assertTrue(handled)
        shadowOf(Looper.getMainLooper()).idle()
        // Action was queued instead of dropped into an unready channel.
        assertTrue(sent.isEmpty())
        val pending = CallIntegration.takePendingActions(context)
        assertEquals(1, pending.size)
        assertEquals("!cold:example.org", pending[0]["roomId"])
    }

    @Test
    fun expiredPendingActionsAreDropped() {
        CallIntegration.persistPendingAction(
            context,
            mapOf(
                "action" to "answer",
                "roomId" to "!old:example.org",
                "eventId" to "\$old",
                "ts" to 1_000L,
            ),
        )
        val pending = CallIntegration.takePendingActions(context, nowMs = 1_000L + 10 * 60_000L)
        assertTrue(pending.isEmpty())
    }

    @Test
    fun telecomConnectionServiceTracksIncomingAndOutgoingCalls() {
        val service = Robolectric.setupService(ParallaxConnectionService::class.java)
        val handle = CallIntegration.phoneAccountHandle(context)

        val incomingExtras = Bundle().apply {
            putString(CallIntegration.EXTRA_ROOM_ID, "!in:example.org")
            putString(CallIntegration.EXTRA_EVENT_ID, "\$in1")
            putString(CallIntegration.EXTRA_CALLER_NAME, "Alice")
            putBoolean(CallIntegration.EXTRA_AUDIO_ONLY, true)
        }
        val incomingReq = ConnectionRequest(handle, null, incomingExtras)
        val incoming = service.onCreateIncomingConnection(handle, incomingReq) as ParallaxCallConnection
        assertEquals(Connection.PROPERTY_SELF_MANAGED, incoming.connectionProperties)
        assertEquals(Connection.STATE_RINGING, incoming.state)
        assertEquals("Alice", incoming.callerDisplayName)
        assertEquals(incoming, ParallaxConnectionRegistry.get("!in:example.org"))

        incoming.onAnswer()
        assertEquals(Connection.STATE_ACTIVE, incoming.state)
        val answered = CallIntegration.takePendingActions(context)
        assertEquals("answer", answered.single()["action"])

        incoming.onDisconnect()
        assertEquals(DisconnectCause.LOCAL, incoming.disconnectCause.code)
        assertNull(ParallaxConnectionRegistry.get("!in:example.org"))

        val outgoingExtras = Bundle().apply {
            putString(CallIntegration.EXTRA_ROOM_ID, "!out:example.org")
            putString(CallIntegration.EXTRA_CALLER_NAME, "Team room")
            putBoolean(CallIntegration.EXTRA_AUDIO_ONLY, false)
        }
        val outgoingReq = ConnectionRequest(handle, null, outgoingExtras)
        val outgoing = service.onCreateOutgoingConnection(handle, outgoingReq) as ParallaxCallConnection
        assertEquals(Connection.PROPERTY_SELF_MANAGED, outgoing.connectionProperties)
        assertEquals(Connection.STATE_DIALING, outgoing.state)
        outgoing.markActive()
        assertEquals(Connection.STATE_ACTIVE, outgoing.state)
        ParallaxConnectionRegistry.disconnect("!out:example.org", DisconnectCause.LOCAL)
        assertNull(ParallaxConnectionRegistry.get("!out:example.org"))
    }

    @Test
    fun pipParamsIncludeMuteAndHangUpActions() {
        val params = CallIntegration.buildPipParams(context, autoEnter = true)
        assertNotNull(params)
        val actions = params!!.actions
        assertEquals(2, actions.size)
        assertEquals("Mute", actions[0].title.toString())
        assertEquals("Hang up", actions[1].title.toString())

        // Toggling mute flips the action label to Unmute.
        CallIntegration.handleToggleMute(context)
        val mutedParams = CallIntegration.buildPipParams(context, autoEnter = true)!!
        assertEquals("Unmute", mutedParams.actions[0].title.toString())
    }

    @Test
    fun ongoingCallServiceStartsForegroundWithChronometerAndHangUp() {
        val controller = Robolectric.buildService(
            OngoingCallService::class.java,
            Intent(context, OngoingCallService::class.java).apply {
                putExtra(CallIntegration.EXTRA_CALLER_NAME, "Alice")
                putExtra(CallIntegration.EXTRA_LABEL_SUBTITLE, "Voice call in progress")
                putExtra(CallIntegration.EXTRA_LABEL_HANG_UP, "Hang up")
            },
        )
        val service = controller.create().startCommand(0, 1).get()
        assertTrue(OngoingCallService.running)
        val notification = shadowOf(service).lastForegroundNotification
        assertNotNull(notification)
        assertEquals(NotificationCompat.CATEGORY_CALL, notification.category)
        assertTrue((notification.flags and Notification.FLAG_ONGOING_EVENT) != 0)
        assertTrue(notification.extras.getBoolean(Notification.EXTRA_SHOW_CHRONOMETER))
        controller.destroy()
        assertFalse(OngoingCallService.running)
    }
}
