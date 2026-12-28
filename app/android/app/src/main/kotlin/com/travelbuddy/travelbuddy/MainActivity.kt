package com.travelbuddy.travelbuddy

import android.content.Intent
import android.media.AudioAttributes
import android.media.AudioFocusRequest
import android.media.AudioManager
import android.net.Uri
import android.os.Build
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var focus: AudioFocusRequest? = null

    // Lina's live voice (WP-11): other audio is lowered while she speaks and restored afterwards.
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Your data and privacy (WP-23): "Open phone settings" shows this app's page in Settings.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "travelbuddy/settings")
            .setMethodCallHandler { call, result ->
                if (call.method != "open") {
                    result.notImplemented()
                } else {
                    try {
                        startActivity(
                            Intent(
                                Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                                Uri.fromParts("package", packageName, null),
                            ),
                        )
                        result.success(true)
                    } catch (e: Exception) {
                        result.success(false)
                    }
                }
            }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "travelbuddy/audio_focus")
            .setMethodCallHandler { call, result ->
                val audio = getSystemService(AUDIO_SERVICE) as AudioManager
                when (call.method) {
                    "begin" -> {
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                            val request = AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK)
                                .setAudioAttributes(
                                    AudioAttributes.Builder()
                                        .setUsage(AudioAttributes.USAGE_ASSISTANT)
                                        .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH)
                                        .build(),
                                )
                                .build()
                            focus = request
                            audio.requestAudioFocus(request)
                        } else {
                            @Suppress("DEPRECATION")
                            audio.requestAudioFocus(null, AudioManager.STREAM_MUSIC,
                                AudioManager.AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK)
                        }
                        result.success(null)
                    }
                    "end" -> {
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                            focus?.let { audio.abandonAudioFocusRequest(it) }
                        } else {
                            @Suppress("DEPRECATION")
                            audio.abandonAudioFocus(null)
                        }
                        focus = null
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }
}
