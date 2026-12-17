package net.samrussell.parallax

import android.app.Activity
import androidx.core.view.WindowCompat
import androidx.core.view.WindowInsetsCompat
import androidx.core.view.WindowInsetsControllerCompat
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

/**
 * Hides the status and navigation bars while a video plays full screen on a
 * phone held sideways, and puts them back afterwards.
 *
 * Flutter's SystemChrome immersive modes use the deprecated
 * View.SYSTEM_UI_FLAG_* visibility flags. On current Android, switching from
 * immersiveSticky back to edgeToEdge did not reliably show the bars again,
 * so after a full-screen video the whole app behaved as if it were still
 * full screen: the first swipe from the bottom only revealed the bars. The
 * insets controller hides and shows them symmetrically.
 *
 * [hidden] is what Dart last asked for. It is re-applied every time the
 * activity resumes or regains focus, so the bars can never stay hidden
 * outside a full-screen video, even if a request was lost or the activity
 * was recreated.
 */
internal object SystemBars {
    @Volatile
    private var hidden = false

    fun register(activity: Activity, messenger: BinaryMessenger): MethodChannel {
        val channel = MethodChannel(messenger, "parallax/system_bars")
        channel.setMethodCallHandler { call, result ->
            if (call.method != "setHidden") {
                result.notImplemented()
                return@setMethodCallHandler
            }
            val value = call.argument<Boolean>("hidden")
            if (value == null) {
                result.error("INVALID_ARGUMENT", "Missing hidden flag", null)
                return@setMethodCallHandler
            }
            hidden = value
            activity.runOnUiThread {
                apply(activity)
                result.success(null)
            }
        }
        return channel
    }

    fun apply(activity: Activity) {
        val window = activity.window ?: return
        val controller = WindowCompat.getInsetsController(window, window.decorView)
        if (hidden) {
            controller.systemBarsBehavior =
                WindowInsetsControllerCompat.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE
            controller.hide(WindowInsetsCompat.Type.systemBars())
        } else {
            controller.show(WindowInsetsCompat.Type.systemBars())
            controller.systemBarsBehavior = WindowInsetsControllerCompat.BEHAVIOR_DEFAULT
        }
    }
}
