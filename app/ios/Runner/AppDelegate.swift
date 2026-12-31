import AVFoundation
import Flutter
import UIKit
import UserNotifications
#if canImport(GoogleMaps)
  import GoogleMaps
#endif

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  static var mapsReady = false

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // The in-app map (google_maps_flutter): its key from the MAPS_API_KEY build setting (Info.plist GMSApiKey).
    // Google's map stops the app without one, so the app draws it only when this says ready (route_map.dart).
    #if canImport(GoogleMaps)
      if let key = Bundle.main.object(forInfoDictionaryKey: "GMSApiKey") as? String,
        !key.isEmpty, !key.hasPrefix("$(")
      {
        AppDelegate.mapsReady = GMSServices.provideAPIKey(key)
      }
    #endif
    // Medicine reminders (MED-03): let flutter_local_notifications present them.
    UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    // Lina's live voice (WP-11): lower other audio while she speaks and give it back afterwards.  The raw-audio
    // player (flutter_pcm_sound) sets a plain playback session and never releases it, which would leave the
    // traveler's music paused.
    // Your data and privacy (WP-23): "Open phone settings" shows this app's page in Settings.
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "TravelBuddySettings") {
      let channel = FlutterMethodChannel(
        name: "travelbuddy/settings", binaryMessenger: registrar.messenger())
      channel.setMethodCallHandler { call, result in
        guard call.method == "open", let url = URL(string: UIApplication.openSettingsURLString) else {
          result(FlutterMethodNotImplemented)
          return
        }
        UIApplication.shared.open(url, options: [:]) { opened in result(opened) }
      }
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "TravelBuddyMaps") {
      let channel = FlutterMethodChannel(name: "travelbuddy/maps", binaryMessenger: registrar.messenger())
      channel.setMethodCallHandler { call, result in
        guard call.method == "ready" else {
          result(FlutterMethodNotImplemented)
          return
        }
        result(AppDelegate.mapsReady)
      }
    }
    // Tickets opened into TravelBuddy from Mail, Files or a browser (WAL-01).
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "TravelBuddyIncoming") {
      let channel = FlutterMethodChannel(
        name: "travelbuddy/incoming", binaryMessenger: registrar.messenger())
      IncomingTickets.shared.channel = channel
      channel.setMethodCallHandler { call, result in
        guard call.method == "take" else {
          result(FlutterMethodNotImplemented)
          return
        }
        result(IncomingTickets.shared.take())
      }
      registrar.addSceneDelegate(IncomingTickets.shared)
    }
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

/// Tickets opened into TravelBuddy ("Open in" / "Copy to" from Mail, Files or a browser; WAL-01): each is moved
/// into the app's temporary folder, a PDF's first page drawn as a picture by iOS itself, and handed to the app
/// (incoming_tickets.dart), which opens the Wallet's add screen.
final class IncomingTickets: NSObject, FlutterSceneLifeCycleDelegate {
  static let shared = IncomingTickets()
  var channel: FlutterMethodChannel?
  private var waiting: [String] = []

  func take() -> [String] {
    let out = waiting
    waiting.removeAll()
    return out
  }

  @objc(scene:willConnectToSession:options:)
  func scene(
    _ scene: UIScene, willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions?
  ) -> Bool {
    guard let contexts = connectionOptions?.urlContexts else { return false }
    return receive(contexts)
  }

  @objc(scene:openURLContexts:)
  func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) -> Bool {
    let got = receive(URLContexts)
    if got { channel?.invokeMethod("arrived", arguments: nil) }
    return got
  }

  private func receive(_ contexts: Set<UIOpenURLContext>) -> Bool {
    var got = false
    for context in contexts where context.url.isFileURL {
      if let path = keep(context.url) {
        waiting.append(path)
        got = true
      }
    }
    return got
  }

  private func keep(_ url: URL) -> String? {
    let scoped = url.startAccessingSecurityScopedResource()
    defer { if scoped { url.stopAccessingSecurityScopedResource() } }
    let dir = FileManager.default.temporaryDirectory.appendingPathComponent("incoming", isDirectory: true)
    try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
    let stamp = Int(Date().timeIntervalSince1970 * 1000)
    let out = dir.appendingPathComponent("ticket-\(stamp).jpg")
    defer {
      // iOS put a copy in the app's Inbox: nothing is left there.
      if url.path.contains("/Inbox/") { try? FileManager.default.removeItem(at: url) }
    }
    if url.pathExtension.lowercased() == "pdf" {
      return firstPage(url, to: out) ? out.path : nil
    }
    guard let image = UIImage(contentsOfFile: url.path), let jpeg = image.jpegData(compressionQuality: 0.9)
    else { return nil }
    return (try? jpeg.write(to: out)) != nil ? out.path : nil
  }

  /// The first page of a PDF as a JPEG on white, 1600 points wide at scale 1.
  private func firstPage(_ url: URL, to out: URL) -> Bool {
    guard let document = CGPDFDocument(url as CFURL), let page = document.page(at: 1) else { return false }
    let box = page.getBoxRect(.mediaBox)
    guard box.width > 0, box.height > 0 else { return false }
    let scale = 1600 / box.width
    let size = CGSize(width: 1600, height: min(box.height * scale, 4000))
    let format = UIGraphicsImageRendererFormat()
    format.scale = 1
    let image = UIGraphicsImageRenderer(size: size, format: format).image { context in
      UIColor.white.setFill()
      context.fill(CGRect(origin: .zero, size: size))
      let cg = context.cgContext
      cg.translateBy(x: 0, y: size.height)
      cg.scaleBy(x: scale, y: -scale)
      cg.translateBy(x: -box.origin.x, y: -box.origin.y)
      cg.drawPDFPage(page)
    }
    guard let jpeg = image.jpegData(compressionQuality: 0.9) else { return false }
    return (try? jpeg.write(to: out)) != nil
  }
}
