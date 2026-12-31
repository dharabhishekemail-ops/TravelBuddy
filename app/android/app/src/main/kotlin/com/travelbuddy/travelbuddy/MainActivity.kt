package com.travelbuddy.travelbuddy

import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.graphics.Color
import android.graphics.pdf.PdfRenderer
import android.os.Bundle
import android.os.ParcelFileDescriptor
import java.io.File
import java.io.FileOutputStream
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

    // Tickets shared or opened into TravelBuddy (WAL-01): copied into the app's cache, a PDF's first page drawn as
    // a picture, then handed to the app (incoming_tickets.dart), which opens the Wallet's add screen.
    private val incoming = mutableListOf<String>()
    private var incomingChannel: MethodChannel? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // A ticket that started the app; not again when the activity is recreated.
        if (savedInstanceState == null) receive(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        if (receive(intent)) incomingChannel?.invokeMethod("arrived", null)
    }

    private fun receive(intent: Intent?): Boolean {
        if (intent == null) return false
        val uri: Uri = when (intent.action) {
            Intent.ACTION_SEND ->
                if (Build.VERSION.SDK_INT >= 33) {
                    intent.getParcelableExtra(Intent.EXTRA_STREAM, Uri::class.java)
                } else {
                    @Suppress("DEPRECATION")
                    intent.getParcelableExtra(Intent.EXTRA_STREAM)
                }
            Intent.ACTION_VIEW -> intent.data
            else -> null
        } ?: return false
        return try {
            val type = contentResolver.getType(uri) ?: intent.type ?: ""
            val dir = File(cacheDir, "incoming").apply { mkdirs() }
            val stamp = System.currentTimeMillis()
            val copy = File(dir, if (type == "application/pdf") "ticket-$stamp.pdf" else "ticket-$stamp.img")
            contentResolver.openInputStream(uri)?.use { input ->
                FileOutputStream(copy).use { input.copyTo(it) }
            } ?: return false
            val picture = if (type == "application/pdf") firstPage(copy, File(dir, "ticket-$stamp.jpg")) else copy
            if (picture == null) false else {
                incoming.add(picture.path)
                true
            }
        } catch (e: Exception) {
            false
        }
    }

    /** The first page of a PDF as a JPEG, on white, about 1600 pixels wide; the PDF copy is removed. */
    private fun firstPage(pdf: File, out: File): File? = try {
        ParcelFileDescriptor.open(pdf, ParcelFileDescriptor.MODE_READ_ONLY).use { fd ->
            PdfRenderer(fd).use { renderer ->
                if (renderer.pageCount < 1) return null
                renderer.openPage(0).use { page ->
                    val scale = 1600f / page.width.coerceAtLeast(1)
                    val bitmap = Bitmap.createBitmap(
                        1600, (page.height * scale).toInt().coerceIn(1, 4000), Bitmap.Config.ARGB_8888)
                    bitmap.eraseColor(Color.WHITE)
                    page.render(bitmap, null, null, PdfRenderer.Page.RENDER_MODE_FOR_DISPLAY)
                    FileOutputStream(out).use { bitmap.compress(Bitmap.CompressFormat.JPEG, 90, it) }
                    bitmap.recycle()
                }
            }
        }
        out
    } catch (e: Exception) {
        null
    } finally {
        pdf.delete()
    }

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
        incomingChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "travelbuddy/incoming").apply {
            setMethodCallHandler { call, result ->
                if (call.method == "take") {
                    result.success(incoming.toList())
                    incoming.clear()
                } else {
                    result.notImplemented()
                }
            }
        }
        // The in-app map: Google's map stops the app without a key, so the app asks first (route_map.dart).
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "travelbuddy/maps")
            .setMethodCallHandler { call, result ->
                if (call.method != "ready") {
                    result.notImplemented()
                } else {
                    val key = try {
                        @Suppress("DEPRECATION")
                        packageManager.getApplicationInfo(packageName, PackageManager.GET_META_DATA)
                            .metaData?.getString("com.google.android.geo.API_KEY")
                    } catch (e: Exception) {
                        null
                    }
                    result.success(!key.isNullOrBlank())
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
