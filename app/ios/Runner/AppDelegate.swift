import AVFoundation
import Flutter
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Medicine reminders (MED-03): let flutter_local_notifications present them.
    UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    // Lina's live voice (WP-11): lower other audio while she speaks and give it back afterwards.  The raw-audio
    // player (flutter_pcm_sound) sets a plain playback session and never releases it, which would leave the
    // traveler's music paused.
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "TravelBuddyAudioFocus") {
      let channel = FlutterMethodChannel(
        name: "travelbuddy/audio_focus", binaryMessenger: registrar.messenger())
      channel.setMethodCallHandler { call, result in
        let session = AVAudioSession.sharedInstance()
        do {
          switch call.method {
          case "begin":
            try session.setCategory(.playback, mode: .spokenAudio, options: [.duckOthers])
            try session.setActive(true)
            result(nil)
          case "end":
            try session.setActive(false, options: [.notifyOthersOnDeactivation])
            result(nil)
          default:
            result(FlutterMethodNotImplemented)
          }
        } catch {
          result(FlutterError(code: "audio", message: error.localizedDescription, details: nil))
        }
      }
    }
  }
}
