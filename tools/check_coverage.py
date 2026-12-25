#!/usr/bin/env python3
"""Fail when test coverage of hand-written app code drops below the floor.

Run after `flutter test --coverage` (writes app/coverage/lcov.info):
    python3 -I tools/check_coverage.py
Generated localization code and *.g.dart files are excluded.
"""
from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LCOV = ROOT / "app" / "coverage" / "lcov.info"

TOTAL_FLOOR = 90.0   # percent of hand-written lines, all files together
FILE_FLOOR = 75.0    # percent for any single hand-written file
# Files that cannot be exercised off a device; each needs a reason here.
FILE_EXCEPTIONS: dict[str, str] = {
    "lib/conversation/livekit_face_room.dart":
        "WebRTC and LiveKit's native code run only on a phone; FaceSession, which makes every decision, is tested "
        "with a fake room (test/conversation/face_session_test.dart).",
    "lib/conversation/voice_output.dart":
        "PhonePcmOutput drives the phone's speaker and the app's native audio-focus channel; LiveGuideVoice, which "
        "decides what plays and when, is tested with a fake output (test/guide/live_guide_voice_test.dart).",
    "lib/conversation/mic_input.dart":
        "PhoneMicInput drives the phone's microphone (record package); ConversationScreen, which decides what is "
        "sent and when, is tested with a fake microphone (test/guide/conversation_screen_test.dart).",
}


def main() -> int:
    if not LCOV.exists():
        print("coverage/lcov.info missing: run `flutter test --coverage` in app/ first")
        return 1
    files: dict[str, list[int]] = {}
    cur = None
    for line in LCOV.read_text().splitlines():
        if line.startswith("SF:"):
            cur = line[3:].strip()
            files[cur] = [0, 0]
        elif line.startswith("DA:") and cur is not None:
            hits = int(line.split(",")[1])
            files[cur][0] += 1
            files[cur][1] += hits > 0
    own = {
        f: v for f, v in files.items()
        if "/l10n/app_localizations" not in f and not f.endswith(".g.dart")
    }
    total = sum(v[0] for v in own.values())
    hit = sum(v[1] for v in own.values())
    pct = 100.0 * hit / max(total, 1)
    errors = []
    if pct < TOTAL_FLOOR:
        errors.append(f"hand-written coverage {pct:.1f}% is below {TOTAL_FLOOR}%")
    for f, (t, h) in sorted(own.items()):
        fp = 100.0 * h / max(t, 1)
        if fp < FILE_FLOOR and f not in FILE_EXCEPTIONS:
            errors.append(f"{f}: {fp:.1f}% is below {FILE_FLOOR}% ({h}/{t} lines)")
    if errors:
        print("Coverage check FAILED:")
        for e in errors:
            print("  " + e)
        return 1
    print(f"Coverage OK: {hit}/{total} hand-written lines = {pct:.1f}% (floor {TOTAL_FLOOR}%, per file {FILE_FLOOR}%).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
