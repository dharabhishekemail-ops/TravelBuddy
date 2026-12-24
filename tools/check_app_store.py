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
