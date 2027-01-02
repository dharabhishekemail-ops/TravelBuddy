# Library register (App Store and Google Play readiness), 27-Dec-2026

Abhishek, 27-Dec-2026: every library must get the app into both stores without hurdles and be future proof.
`tools/check_app_store.py` fails the build when a direct dependency is not listed in its `APPROVED_PACKAGES`, and
when a library that collects data is used without the matching declaration in the iOS privacy manifest.

## How a library is reviewed before it ships

1. Licence allows a paid, closed store app (MIT, BSD, Apache-2.0, public domain; no GPL / AGPL / "community
   licence" with user caps).
2. iOS and Android both supported; maintained (a release in the last year, or a plan to replace it).
3. No tracking, advertising identifiers or device fingerprinting; no closed binaries we cannot inspect.
4. Apple: if it is on Apple's list of commonly used SDKs it ships a privacy manifest; any "required reason" API it
   calls is declared in ours (`app/ios/Runner/PrivacyInfo.xcprivacy`); permission purpose texts in all 18 languages.
5. Google Play: permissions it adds are justified and declared in the data-safety form.
6. Added to `APPROVED_PACKAGES` and to the table below.

## The libraries in the app

| Library | Licence | Why | Store notes | Watch |
|---|---|---|---|---|
| material_ui, cupertino_icons, intl | BSD-3 / MIT | Flutter's own UI and formatting | - | - |
| shared_preferences | BSD-3 | settings and small data on the phone | privacy manifest; UserDefaults declared (CA92.1) | - |
| path_provider | BSD-3 | app files | - | - |
| url_launcher | BSD-3 | phone dialer, links | privacy manifest | - |
| timezone, flutter_timezone | BSD-2 / Apache-2.0 | medicine reminders in the right zone | privacy manifest | - |
| flutter_local_notifications | BSD-3 | medicine reminders | privacy manifest; Android exact alarms declared | - |
| image_picker | Apache-2.0 / BSD-3 | child card photo, wallet photos | privacy manifest; camera and photo purpose texts | - |
| share_plus | BSD-3 | sharing a child card | privacy manifest | - |
| flutter_tts | MIT | Lina's voice when offline (phone voice) | no privacy manifest (not on Apple's list) | last release 2026-01; uses the old Kotlin Gradle plugin that a future Flutter will refuse: replace or update before that Flutter |
| quick_actions | BSD-3 | the app icon's Quick help shortcut (discreet SOS, WSF-01): press and hold the icon | Flutter team; no data collected, no permission, no required-reason API; iOS through UIScene (quick_actions_ios 1.2.4+) and Swift Package Manager; Android dynamic shortcuts | - |
| livekit_client (+ flutter_webrtc, livekit_ffi) | Apache-2.0 | Lina's video face (Simli's media room) | no privacy manifest (not on Apple's list); camera and microphone purpose texts (WebRTC contains that code) | flutter_webrtc uses the old Kotlin Gradle plugin: same as above |
| flutter_pcm_sound | Unlicense | plays Lina's live voice | no privacy manifest (not on Apple's list); builds against Android 33 (raised by the app's Gradle file) | last release 2025-10: replace with a maintained player if it is not updated |
| record | BSD-3 | microphone for Talk with Lina | privacy manifest; microphone purpose text; RECORD_AUDIO on Android; audio declared in our manifest | - |
| geolocator | MIT (Baseflow) | where the traveler is, only when they or Lina ask (30-Dec-2026) | privacy manifest; when-in-use location purpose text in 18 languages; ACCESS_COARSE/FINE_LOCATION on Android; precise location declared in our manifest; never in the background | - |
| geocoding | MIT (Baseflow) | the phone's own geocoder turns a position into a place name (no key, no cost) | privacy manifest | - |
| google_maps_flutter (+ Google Maps SDK for Android and iOS 9) | BSD-3 (plugin); Google Maps Platform Terms (SDKs) | the route drawn on a live map inside the app, 31-Dec-2026 | privacy manifests in the plugin and in Google's SDK (Swift Package Manager, iOS 15); Google's terms require its logo and credits on the map (the SDK draws them) and the photographer credits beside place photos (place_card.dart); the map loads without a map ID, which keeps the Maps SDK itself free (Dynamic Maps is billed only with a map ID); the map is drawn only when the build has a key (otherwise Google's SDK stops the app), so builds without the secret are safe | Android minSdk 24, the same as the app's; the iOS SDK major version (9) is pinned by the plugin |

## Evidence

* Build 6 (25-Dec-2026), containing every library above, passed Apple's automated checks: Apple's only notice was
  ITMS-90725 (future Xcode 27 requirement, handled in the workflows), no ITMS-91053 (undeclared API use).
* Rejected on purpose: Duix (14-Dec-2026, closed binaries, device identifiers, discretionary licence),
  unofficial Airbnb / Booking.com data APIs (Apple 5.2.2), GPL audio libraries (sound_stream, taudio).
