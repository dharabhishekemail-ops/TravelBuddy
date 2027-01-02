#!/usr/bin/env python3
"""App Store and Play review readiness checks that can run without a Mac (docs/APP_STORE_READINESS.md).

Fails (exit 1) when a known review blocker appears:
  * iOS: the app privacy manifest is missing, invalid, or not in the Xcode project's resources;
    ITSAppUsesNonExemptEncryption is not declared; a plugin that needs a permission prompt is used
    without its usage-description text in Info.plist and in every shipped language's InfoPlist.strings.
  * Android: cleartext traffic is allowed, or the release manifest lacks INTERNET.
  * Dependencies: a package whose licence or behaviour is known to block review or monetisation.
"""
from __future__ import annotations

import plistlib
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
APP = ROOT / "app"
IOS = APP / "ios" / "Runner"
PBX = APP / "ios" / "Runner.xcodeproj" / "project.pbxproj"

# Plugin (as named in pubspec.lock) -> Info.plist usage keys it needs on iOS.
USAGE_KEYS = {
    "image_picker": ["NSCameraUsageDescription", "NSPhotoLibraryUsageDescription"],
    "camera": ["NSCameraUsageDescription"],
    "geolocator": ["NSLocationWhenInUseUsageDescription"],
    "speech_to_text": ["NSSpeechRecognitionUsageDescription", "NSMicrophoneUsageDescription"],
    "record": ["NSMicrophoneUsageDescription"],
    "contacts_service": ["NSContactsUsageDescription"],
    # WebRTC (Lina's video face, live voice) contains camera and microphone code; App Store Connect refuses an
    # upload whose binary uses them without the purpose strings (ITMS-90683), even if they are never called.
    "flutter_webrtc": ["NSCameraUsageDescription", "NSMicrophoneUsageDescription"],
}

# Packages that must not ship: licence terms incompatible with a monetised App Store app, or
# device-fingerprinting behaviour.  Reasons are in docs/research/AVATAR_ON_DEVICE.md.
BLOCKED_PACKAGES = {
    "duix": "discretionary licence above 1,000 monthly users; closed iOS binaries; OpenUDID",
}

# Every direct dependency must be reviewed and listed here before it ships (Abhishek, 27-Dec-2026: libraries must
# get the app into both stores without hurdles and be future proof).  Review: licence allows a paid store app, both
# iOS and Android supported, maintained, no tracking or fingerprinting, privacy manifest or the code it calls declared
# in ours, App Store and Play rules met.  The register with notes is docs/DEPENDENCIES.md.
APPROVED_PACKAGES = {
    "material_ui": "BSD-3-Clause, Flutter team",
    "cupertino_icons": "MIT, Flutter team",
    "intl": "BSD-3-Clause, Dart team",
    "shared_preferences": "BSD-3-Clause, Flutter team; privacy manifest",
    "url_launcher": "BSD-3-Clause, Flutter team; privacy manifest",
    "timezone": "BSD-2-Clause, pure Dart",
    "flutter_timezone": "Apache-2.0; privacy manifest",
    "flutter_local_notifications": "BSD-3-Clause; privacy manifest",
    "image_picker": "Apache-2.0 / BSD-3-Clause, Flutter team; privacy manifest",
    "path_provider": "BSD-3-Clause, Flutter team",
    "share_plus": "BSD-3-Clause, Flutter Community; privacy manifest",
    "flutter_tts": "MIT; phone voice fallback; watch: no privacy manifest, old Kotlin setup",
    "livekit_client": "Apache-2.0, LiveKit; Lina's video face; watch: no privacy manifest",
    "flutter_pcm_sound": "Unlicense (public domain); Lina's voice player; watch: last release 2025-10, Android 33",
    "record": "BSD-3-Clause; microphone for Talk with Lina; privacy manifest",
    "geolocator": "MIT, Baseflow; where the traveler is, only when they or Lina ask (when in use); privacy manifest",
    "geocoding": "MIT, Baseflow; the phone's own geocoder (no key, no cost) turns a position into a place name; "
    "privacy manifest",
    "google_maps_flutter": "BSD-3-Clause, Flutter team, over Google's own Maps SDKs (Swift Package Manager on iOS, "
    "privacy manifests in both); the in-app route map, drawn only when the build has a key and the server has routes "
    "on (RELEASE_SETUP G)",
    "quick_actions": "BSD-3-Clause, Flutter team (150/150 pub points, release 2026-09); the app icon's Quick help "
    "shortcut for the discreet SOS (WSF-01); Swift Package Manager and UIScene on iOS, no data collected",
}

# Data the privacy manifest must declare while a package that collects it is used (NSPrivacyCollectedDataTypes).
COLLECTED_BY = {
    "record": ["NSPrivacyCollectedDataTypeAudioData", "NSPrivacyCollectedDataTypeOtherUserContent"],
    # The place is sent to Lina's model when the traveler's question needs it (never in the background).
    "geolocator": ["NSPrivacyCollectedDataTypePreciseLocation"],
}

# iOS language folders for the shipped interface languages (content/l10n/locales.json).
IOS_FOLDERS = {"zh": "zh-Hans", "zh_Hant": "zh-Hant"}


def shipped_locales() -> list[str]:
    import json

    data = json.loads((ROOT / "content" / "l10n" / "locales.json").read_text(encoding="utf-8"))
    entries = data["locales"] if isinstance(data, dict) else data
    tags = []
    for e in entries:
        tags.append(e["tag"] if isinstance(e, dict) else str(e))
    return tags


def main() -> int:
    errors: list[str] = []
    info = plistlib.loads((IOS / "Info.plist").read_bytes())
    pbx = PBX.read_text(encoding="utf-8")

    manifest = IOS / "PrivacyInfo.xcprivacy"
    if not manifest.exists():
        errors.append("ios/Runner/PrivacyInfo.xcprivacy is missing (App Store privacy manifest)")
    else:
        try:
            m = plistlib.loads(manifest.read_bytes())
            for key in ("NSPrivacyTracking", "NSPrivacyCollectedDataTypes", "NSPrivacyAccessedAPITypes"):
                if key not in m:
                    errors.append(f"PrivacyInfo.xcprivacy lacks {key}")
        except Exception as exc:  # noqa: BLE001
            errors.append(f"PrivacyInfo.xcprivacy is not a valid plist: {exc}")
        if "PrivacyInfo.xcprivacy in Resources" not in pbx:
            errors.append("PrivacyInfo.xcprivacy is not in the Runner target's resources")

    pubspec = (APP / "pubspec.yaml").read_text(encoding="utf-8")
    deps_block = pubspec.split("\ndependencies:\n", 1)[1].split("\ndev_dependencies:", 1)[0]
    direct = [d for d in re.findall(r"^  ([a-z0-9_]+):", deps_block, flags=re.M)
              if d not in ("flutter", "flutter_localizations")]
    for d in direct:
        if d not in APPROVED_PACKAGES:
            errors.append(f"dependency {d} is not reviewed: add it to APPROVED_PACKAGES and docs/DEPENDENCIES.md")

    try:
        declared = {e.get("NSPrivacyCollectedDataType") for e in
                    plistlib.loads(manifest.read_bytes()).get("NSPrivacyCollectedDataTypes", [])}
    except Exception:  # noqa: BLE001  (reported above)
        declared = set()
    for d in direct:
        for kind in COLLECTED_BY.get(d, []):
            if kind not in declared:
                errors.append(f"{d} collects data: PrivacyInfo.xcprivacy must declare {kind}")

    if info.get("ITSAppUsesNonExemptEncryption") is not False:
        errors.append("Info.plist must declare ITSAppUsesNonExemptEncryption = false (HTTPS only)")

    lock = (APP / "pubspec.lock").read_text(encoding="utf-8")
    packages = set(re.findall(r"^  ([a-z0-9_]+):\n", lock, flags=re.M))
    locales = shipped_locales()
    for pkg, keys in USAGE_KEYS.items():
        if pkg not in packages:
            continue
        for key in keys:
            if not str(info.get(key, "")).strip():
                errors.append(f"{pkg} needs {key} in Info.plist")
            for tag in locales:
                folder = IOS_FOLDERS.get(tag, tag)
                strings = IOS / f"{folder}.lproj" / "InfoPlist.strings"
                if not strings.exists() or f'"{key}"' not in strings.read_text(encoding="utf-8"):
                    errors.append(f"{key} missing from {folder}.lproj/InfoPlist.strings")
                elif f"path = {folder}.lproj/InfoPlist.strings;" not in pbx:
                    errors.append(f"{folder}.lproj/InfoPlist.strings is not in the Xcode project")

    for pkg, why in BLOCKED_PACKAGES.items():
        if any(p == pkg or p.startswith(pkg + "_") for p in packages):
            errors.append(f"blocked package {pkg}: {why}")

    manifest_xml = (APP / "android" / "app" / "src" / "main" / "AndroidManifest.xml").read_text(encoding="utf-8")
    if 'usesCleartextTraffic="true"' in manifest_xml:
        errors.append("Android manifest allows cleartext traffic")
    # Flutter declares INTERNET only in the debug and profile manifests; a release build without it cannot reach
    # the TravelBuddy server, Gemini or Simli (found 24-Dec-2026, before the first network feature shipped).
    if 'android.permission.INTERNET"' not in manifest_xml:
        errors.append("Android release manifest does not declare android.permission.INTERNET")

    if errors:
        print("App Store readiness problems:")
        for e in errors:
            print(f"  - {e}")
        return 1
    print(f"App Store readiness OK: privacy manifest, encryption declaration, permission texts in {len(locales)} languages, no blocked packages.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
