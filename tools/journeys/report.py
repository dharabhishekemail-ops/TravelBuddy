#!/usr/bin/env python3
"""Cross-border journey report: app/build/journeys/results.json plus the requirement catalogue -> Markdown.

The journeys are produced by `cd app && flutter test test_journeys` (simulated travellers, real app, open data).
This script adds what the journeys cannot see: for every one of the 119 requirements, either the journey steps that
exercised it (with their results across all travellers) or why it was not exercised, from the work-package plan
(docs/WORK_PACKAGES.md, which requirement belongs to which package) and its status (docs/PROGRESS.md).  It also
measures the whole registry, not only the 14 destinations: how many of the 250 countries a traveller can be helped
in, by what.

Run:  cd app && flutter test test_journeys && cd .. && python3 -I tools/journeys/report.py [YYYYMMDD]
      --check: write nothing; exit 1 if any traveller's step FAILED (CI).  Gaps do not fail the build.
"""
from __future__ import annotations

import collections
import json
import re
import sys
from datetime import date
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools"))
from check_traceability import ALL, mapped_ids  # noqa: E402

RESULTS = ROOT / "app" / "build" / "journeys" / "results.json"
REGISTRY = ROOT / "content" / "registry" / "registry.json"
WP_FILE = ROOT / "docs" / "WORK_PACKAGES.md"
PROGRESS = ROOT / "docs" / "PROGRESS.md"
INTERPRETER = ROOT / "app" / "lib" / "guide" / "interpreter_languages.dart"
UI_LOCALES = ["ar", "bn", "de", "en", "es", "fr", "hi", "id", "it", "ja", "ko", "pt", "ru", "th", "tr", "vi", "zh"]

ICON = {"pass": "PASS", "gap": "GAP", "fail": "FAIL", "phone": "PHONE"}


def wp_status() -> tuple[dict[str, str], dict[str, str]]:
    """requirement -> work package, work package -> status words from PROGRESS.md."""
    req_wp: dict[str, str] = {}
    for line in WP_FILE.read_text(encoding="utf-8").splitlines():
        m = re.match(r"\| (WP-[A-Z0-9]+) \|[^|]*\| ([^|]*)\|", line)
        if m:
            for rid in mapped_ids(m.group(2)):
                req_wp.setdefault(rid, m.group(1))
    status: dict[str, str] = {}
    for line in PROGRESS.read_text(encoding="utf-8").splitlines():
        m = re.match(r"\| (WP-[A-Z0-9]+) \| ([^|]*)\| ([^|]*)\|", line)
        if m:
            status[m.group(1)] = f"{m.group(2).strip()}: {m.group(3).strip()[:60]}"
    return req_wp, status


def main() -> int:
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    stamp = args[0] if args else date.today().strftime("%Y%m%d")
    data = json.loads(RESULTS.read_text(encoding="utf-8"))
    journeys = data["journeys"]
    if "--check" in sys.argv:
        failed = [(jid, s["step"], s["detail"]) for jid, j in journeys.items() for s in j["steps"]
                  if s["status"] == "fail"]
        for jid, step, detail in failed:
            print(f"FAIL {jid} {step}: {detail}")
        counts = collections.Counter(s["status"] for j in journeys.values() for s in j["steps"])
        print(f"Journeys: {len(journeys)} travellers, {dict(counts)}")
        return 1 if failed or len(journeys) == 0 else 0
    reg = json.loads(REGISTRY.read_text(encoding="utf-8"))
    interp = set(re.findall(r"^  '([a-z]{2,3})':", INTERPRETER.read_text(encoding="utf-8"), re.M))
    req_wp, wp_stat = wp_status()

    # ---- per requirement: every step that exercised it, across travellers ----
    by_req: dict[str, collections.Counter] = collections.defaultdict(collections.Counter)
    notes_by_req: dict[str, set[str]] = collections.defaultdict(set)
    totals: collections.Counter = collections.Counter()
    for j in journeys.values():
        for s in j["steps"]:
            totals[s["status"]] += 1
            for rid in s["useCases"]:
                by_req[rid][s["status"]] += 1
                notes_by_req[rid].add(s["step"])

    out: list[str] = []
    w = out.append
    w(f"# Cross-border journey simulation, {stamp[:4]}-{stamp[4:6]}-{stamp[6:]}")
    w("")
    w("Abhishek, 29-Dec-2026: *\"Unless our app works effectively and efficiently we are only having a polished UI and")
    w("nothing else\"*; *\"all use cases need to be tested for cross-border travellers\"*.")
    w("")
    w("**How:** `app/test_journeys/journey_test.dart` plays each traveller below through the real app (its actions,")
    w("screens and stored data) on a simulated phone set to their language and region, with the bundled open data:")
    w("country records (mledoze/countries, ODbL), emergency numbers (Wikipedia, CC BY-SA), time zones (IANA), and")
    w("country and city names (Unicode CLDR 49).  Every step is checked against an independent answer (own arithmetic")
    w("for money, fixed UTC offsets for medicine times, the registry for numbers).  Only the people are simulated.")
    w("Re-run: `cd app && flutter test test_journeys && cd .. && python3 -I tools/journeys/report.py`.")
    w("")
    w("**Statuses:** PASS works for this traveller; GAP works but falls short for them; FAIL wrong or broken;")
    w("PHONE needs a real phone or Lina's live service, so it is not claimed here.")
    w("")
    w(f"**Result:** {totals['pass']} PASS, {totals['gap']} GAP, {totals['fail']} FAIL, {totals['phone']} PHONE over "
      f"{len(journeys)} travellers.")
    w("")
    w("## The travellers")
    w("")
    w("| Journey | Who | Phone | To | PASS | GAP | FAIL | PHONE |")
    w("|---|---|---|---|---|---|---|---|")
    for jid, j in journeys.items():
        c = collections.Counter(s["status"] for s in j["steps"])
        w(f"| {jid} | {j['who']} | {j['from']} | {j['to']} | {c['pass']} | {c['gap']} | {c['fail']} | {c['phone']} |")
    w("")
    w("## Every step, every traveller")
    w("")
    for jid, j in journeys.items():
        w(f"<details><summary><b>{jid}</b>: {j['who']} → {j['to']}</summary>")
        w("")
        w("| Step | Use cases | Result | What happened |")
        w("|---|---|---|---|")
        for s in j["steps"]:
            detail = s["detail"].replace("|", "/")
            w(f"| {s['step']} | {', '.join(s['useCases'])} | {ICON[s['status']]} | {detail} |")
        w("")
        w("</details>")
        w("")

    # ---- the whole registry, not just 14 destinations ----
    cs = reg["countries"]
    n = len(cs)
    emerg = sum(1 for c in cs if c["emergency"]["status"] != "unknown")
    reviewed = sum(1 for c in cs if c["emergency"]["status"] == "reviewed")
    apple = sum(1 for c in cs if c["stores"]["apple_app_store"]["available"])
    lang_ok = sum(1 for c in cs if c["languages"] and c["languages"][0].split("-")[0] in interp)
    any_ok = sum(1 for c in cs if any(lg.split("-")[0] in interp for lg in c["languages"]))
    ui_ok = sum(1 for c in cs if c["languages"] and c["languages"][0].split("-")[0] in UI_LOCALES)
    with_cities = sum(1 for c in cs if c.get("cities"))
    w("## Across all 250 countries and territories (registry)")
    w("")
    w("| Measure | Countries | Share |")
    w("|---|---|---|")
    for label, k in [
        ("Emergency numbers known (Help works offline)", emerg),
        ("Emergency numbers checked against the official source", reviewed),
        ("App Store available to people living there (Apple's page)", apple),
        ("First local language offered by the interpreter", lang_ok),
        ("Any official language offered by the interpreter", any_ok),
        ("First local language is one of the 18 interface languages", ui_ok),
        ("Findable by a city name (CLDR time-zone cities, capitals)", with_cities),
    ]:
        w(f"| {label} | {k} / {n} | {100 * k / n:.0f} % |")
    w("")
    missing_interp = collections.Counter(
        c["languages"][0].split("-")[0] for c in cs
        if c["languages"] and c["languages"][0].split("-")[0] not in interp)
    w("Most common first languages the interpreter does not offer (number of countries): "
      + ", ".join(f"{lg} {k}" for lg, k in missing_interp.most_common(15)) + ".")
    w("")

    # ---- the requirement catalogue ----
    w("## All 119 requirements")
    w("")
    w("Exercised = at least one journey step checks it; the counts are over all travellers.  Not exercised = the")
    w("journeys cannot reach it yet, with its work package and that package's status.")
    w("")
    w("| Requirement | Exercised by | PASS | GAP | FAIL | PHONE | If not exercised: package and status |")
    w("|---|---|---|---|---|---|---|")
    exercised = 0
    for rid in sorted(ALL):
        c = by_req.get(rid)
        wp = req_wp.get(rid, "-")
        if c:
            exercised += 1
            w(f"| {rid} | {', '.join(sorted(notes_by_req[rid]))} | {c['pass']} | {c['gap']} | {c['fail']} | "
              f"{c['phone']} | |")
        else:
            st = wp_stat.get(wp, "not in PROGRESS").replace("|", "/")
            w(f"| {rid} | - | | | | | {wp}: {st} |")
    w("")
    w(f"{exercised} of 119 requirements are exercised by the journeys; the rest wait on features not built yet "
      "(their package says which) or on a real phone.")
    w("")
    target = ROOT / "docs" / "testing" / f"JOURNEYS_{stamp}.md"
    findings = ROOT / "docs" / "testing" / f"JOURNEYS_{stamp}_FINDINGS.md"
    if findings.exists():
        out[2:2] = ["", findings.read_text(encoding="utf-8").rstrip(), ""]
    target.write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"wrote {target.relative_to(ROOT)}: {totals}, {exercised}/119 requirements exercised")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
