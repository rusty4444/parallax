package net.samrussell.parallax

import android.app.KeyguardManager
import android.content.Context
import android.content.Intent
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.os.Build
import android.os.Bundle
import android.text.TextUtils
import android.util.TypedValue
import android.view.Gravity
import android.view.View
import android.view.WindowManager
import android.widget.ImageButton
import android.widget.LinearLayout
import android.widget.Space
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity
import java.lang.ref.WeakReference

/**
 * Full-screen incoming call screen shown over the Android lock screen (and
 * when an incoming-call fullScreenIntent fires while Parallax is backgrounded
 * or closed). Never exposes messages or chats behind the lock screen.
 */
class IncomingCallActivity : AppCompatActivity() {
    private var roomId: String = ""
    private var eventId: String = ""
    private var audioOnly: Boolean = false
    private var isLocked: Boolean = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
            setShowWhenLocked(true)
            setTurnScreenOn(true)
        } else {
            @Suppress("DEPRECATION")
            window.addFlags(
                WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
                    WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON or
                    WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON,
            )
        }
        CallIntegration.incomingActivityRef = WeakReference(this)
        bindIntent(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        bindIntent(intent)
    }

    override fun onDestroy() {
        if (CallIntegration.incomingActivityRef?.get() === this) {
            CallIntegration.incomingActivityRef = null
        }
        super.onDestroy()
    }

    fun finishSafely() {
        runOnUiThread {
            if (!isFinishing && !isDestroyed) {
                finish()
            }
        }
    }

    private fun bindIntent(intent: Intent?) {
        roomId = intent?.getStringExtra(CallIntegration.EXTRA_ROOM_ID) ?: ""
        eventId = intent?.getStringExtra(CallIntegration.EXTRA_EVENT_ID) ?: ""
        audioOnly = intent?.getBooleanExtra(CallIntegration.EXTRA_AUDIO_ONLY, false) ?: false
        isLocked = intent?.getBooleanExtra(CallIntegration.EXTRA_IS_LOCKED, false) ?: false
        val callerName = intent?.getStringExtra(CallIntegration.EXTRA_CALLER_NAME)
            ?.takeIf { it.isNotBlank() } ?: "Incoming call"
        val subtitle = intent?.getStringExtra(CallIntegration.EXTRA_LABEL_SUBTITLE)
            ?.takeIf { it.isNotBlank() }
            ?: if (audioOnly) "Incoming voice call" else "Incoming video call"
        val answerLabel = intent?.getStringExtra(CallIntegration.EXTRA_LABEL_ANSWER)
            ?.takeIf { it.isNotBlank() } ?: "Answer"
        val declineLabel = intent?.getStringExtra(CallIntegration.EXTRA_LABEL_DECLINE)
            ?.takeIf { it.isNotBlank() } ?: "Decline"
        setContentView(buildContent(callerName, subtitle, answerLabel, declineLabel))
    }

    private fun dp(value: Int): Int = TypedValue.applyDimension(
        TypedValue.COMPLEX_UNIT_DIP,
        value.toFloat(),
        resources.displayMetrics,
    ).toInt()

    private fun buildContent(
        callerName: String,
        subtitle: String,
        answerLabel: String,
        declineLabel: String,
    ): View {
        val bg = Color.parseColor("#0B0C10")
        val surface = Color.parseColor("#1A1D28")
        val fg = Color.parseColor("#F4F5F8")
        val muted = Color.parseColor("#B8B1CC")
        val accent = Color.parseColor("#FF5A36")
        val declineColor = Color.parseColor("#DC2626")
        val answerColor = Color.parseColor("#16A34A")

        val root = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER_HORIZONTAL
            setBackgroundColor(bg)
            setPadding(dp(24), dp(80), dp(24), dp(56))
        }

        val eyebrow = TextView(this).apply {
            text = subtitle.uppercase()
            setTextColor(accent)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f)
            typeface = Typeface.DEFAULT_BOLD
            letterSpacing = 0.12f
            gravity = Gravity.CENTER
        }
        root.addView(eyebrow)

        val avatar = TextView(this).apply {
            text = callerName.trim().firstOrNull()?.uppercaseChar()?.toString() ?: "P"
            setTextColor(fg)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 40f)
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.CENTER
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(surface)
                setStroke(dp(2), accent)
            }
        }
        root.addView(
            avatar,
            LinearLayout.LayoutParams(dp(108), dp(108)).apply {
                topMargin = dp(28)
            },
        )

        val nameView = TextView(this).apply {
            text = callerName
            setTextColor(fg)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 26f)
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.CENTER
            maxLines = 2
            ellipsize = TextUtils.TruncateAt.END
        }
        root.addView(
            nameView,
            LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply { topMargin = dp(24) },
        )

        val subView = TextView(this).apply {
            text = subtitle
            setTextColor(muted)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 15f)
            gravity = Gravity.CENTER
            maxLines = 2
            ellipsize = TextUtils.TruncateAt.END
        }
        root.addView(
            subView,
            LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply { topMargin = dp(8) },
        )

        root.addView(
            Space(this),
            LinearLayout.LayoutParams(0, 0, 1f),
        )

        val actionsRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
        }
        actionsRow.addView(
            buildRoundAction(
                label = declineLabel,
                iconRes = R.drawable.ic_pip_call_end,
                circleColor = declineColor,
                labelColor = fg,
            ) { onDeclineClicked() },
            LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f),
        )
        actionsRow.addView(
            buildRoundAction(
                label = answerLabel,
                iconRes = R.drawable.ic_call_answer,
                circleColor = answerColor,
                labelColor = fg,
            ) { onAnswerClicked() },
            LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f),
        )
        root.addView(
            actionsRow,
            LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ),
        )
        return root
    }

    private fun buildRoundAction(
        label: String,
        iconRes: Int,
        circleColor: Int,
        labelColor: Int,
        onClick: () -> Unit,
    ): View {
        val column = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER_HORIZONTAL
        }
        val button = ImageButton(this).apply {
            setImageResource(iconRes)
            contentDescription = label
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(circleColor)
            }
            setOnClickListener { onClick() }
        }
        column.addView(button, LinearLayout.LayoutParams(dp(72), dp(72)))

        val text = TextView(this).apply {
            this.text = label
            setTextColor(labelColor)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 15f)
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.CENTER
            setOnClickListener { onClick() }
        }
        column.addView(
            text,
            LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply { topMargin = dp(12) },
        )
        return column
    }

    private fun onAnswerClicked() {
        val proceed = {
            CallIntegration.handleAnswer(
                context = applicationContext,
                roomId = roomId,
                eventId = eventId,
                audioOnly = audioOnly,
                isLocked = isLocked,
                launchActivity = true,
            )
            finishSafely()
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val km = getSystemService(Context.KEYGUARD_SERVICE) as? KeyguardManager
            if (km?.isKeyguardLocked == true) {
                km.requestDismissKeyguard(
                    this,
                    object : KeyguardManager.KeyguardDismissCallback() {
                        override fun onDismissSucceeded() {
                            proceed()
                        }

                        override fun onDismissCancelled() {
                            // User cancelled unlocking; keep ringing screen visible.
                        }

                        override fun onDismissError() {
                            proceed()
                        }
                    },
                )
                return
            }
        }
        proceed()
    }

    private fun onDeclineClicked() {
        CallIntegration.handleDecline(applicationContext, roomId, eventId)
        finishSafely()
    }
}
