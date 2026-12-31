#!/usr/bin/env python3
"""Validate content/registry/registry.json and its copy bundled with the app.  Exit 1 on any failure.

Checks (GLB-01, GLB-03, SAF-01):
  * schema version, counts, unique ISO codes, UN M49 numeric present except user-assigned codes
  * every country has a layer status from the allowed set, and a reviewed/verified record carries a date
  * every country has at least one IANA time zone unless the overrides say it has none
  * emergency numbers: status is one of the allowed values; sourced numbers are digit strings
  * languages: unique BCP 47 tags, direction and script present, every country language exists
  * the app asset is byte-identical to the content copy
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
REG = ROOT / "content" / "registry" / "registry.json"
APP = ROOT / "app" / "assets" / "registry" / "registry.json"

LAYERS = {"available", "reviewed", "verified"}
EMERGENCY_STATUS = {"sourced-unreviewed", "reviewed", "unknown"}
NUMBER = re.compile(r"^[0-9#*+()\- ]+(?:/[0-9#*+()\- ]+)*$")


def main() -> int:
    errors: list[str] = []
    reg_text = REG.read_text(encoding="utf-8")
    reg = json.loads(reg_text)
    if not APP.exists() or APP.read_text(encoding="utf-8") != reg_text:
        errors.append("app/assets/registry/registry.json differs from content/registry/registry.json (run build_registry.py)")

    if reg.get("schema_version") != 1:
        errors.append("schema_version must be 1")
    countries = reg["countries"]
    if len(countries) < 249:
        errors.append(f"expected at least 249 countries and territories, found {len(countries)}")
    iso2s = [c["iso2"] for c in countries]
    if len(set(iso2s)) != len(iso2s):
        errors.append("duplicate iso2 codes")
    tags = {lang["tag"] for lang in reg["languages"]}
    if len(tags) != len(reg["languages"]):
        errors.append("duplicate language tags")

    for c in countries:
        p = f"{c['iso2']} {c['name']}"
        if not re.fullmatch(r"[A-Z]{2}", c["iso2"]) or not re.fullmatch(r"[A-Z]{3}", c["iso3"]):
            errors.append(f"{p}: bad ISO codes")
        if c["m49"] is None and c["iso2"] not in {"XK"}:
            errors.append(f"{p}: missing UN M49 numeric code")
        if c["layer"]["status"] not in LAYERS:
            errors.append(f"{p}: bad layer status {c['layer']['status']}")
        for key in ("reviewed", "verified"):
            rec = c["layer"].get(key)
            if rec is not None and not (isinstance(rec, dict) and re.fullmatch(r"\d{4}-\d{2}-\d{2}", rec.get("on", ""))):
                errors.append(f"{p}: layer.{key} must be null or carry an ISO date in 'on'")
        if c["layer"]["status"] == "reviewed" and not c["layer"].get("reviewed"):
            errors.append(f"{p}: reviewed layer without a reviewed record")
        if c["layer"]["status"] == "verified" and not c["layer"].get("verified"):
            errors.append(f"{p}: verified layer without a verified record")
        if not c["timezones"] and c["iso2"] not in {"BV", "HM"}:  # uninhabited
            errors.append(f"{p}: no time zone")
        em = c["emergency"]
        if em["status"] not in EMERGENCY_STATUS:
            errors.append(f"{p}: bad emergency status {em['status']}")
        if em["status"] != "unknown":
            if not (em["police"] or em["ambulance"] or em["fire"] or em["general"]):
                errors.append(f"{p}: sourced emergency record without any number")
            for k in ("police", "ambulance", "fire", "general"):
                v = em.get(k)
                if v and not NUMBER.match(v):
                    errors.append(f"{p}: emergency {k} is not a number string: {v!r}")
            if not em.get("source") or not em.get("retrieved"):
                errors.append(f"{p}: sourced emergency record without source or retrieval date")
            # The source extraction cut notes at 160 characters; a cut note must end visibly (SAF-01), never
            # in the middle of a number.
            note = em.get("notes") or ""
            if re.search(r"[{}\[\]|]", note):
                errors.append(f"{p}: emergency note carries wiki markup: {note[:40]!r} (build_registry.clean)")
            if len(note) >= 158 and not note.endswith("…"):
                errors.append(f"{p}: emergency note may be cut off without an ellipsis (build_registry.whole_items)")
        for t in c["languages"]:
            if t not in tags:
                errors.append(f"{p}: language {t} missing from languages table")
        if not c["currencies"] and c["iso2"] not in {"AQ", "BV", "HM", "GS", "TF", "UM", "IO"}:
            errors.append(f"{p}: no currency")

    for lang in reg["languages"]:
        if lang["direction"] not in {"ltr", "rtl"} or not re.fullmatch(r"[A-Z][a-z]{3}", lang["script"]):
            errors.append(f"language {lang['tag']}: bad direction or script")
        if not re.fullmatch(r"[a-z]{2,3}(-[A-Za-z0-9]{2,8})*", lang["tag"]):
            errors.append(f"language {lang['tag']}: not a BCP 47 tag")

    counts = reg["counts"]
    if counts["countries"] != len(countries) or counts["languages"] != len(reg["languages"]):
        errors.append("counts do not match tables")

    if errors:
        print("Registry validation FAILED:")
        for e in errors:
            print("  " + e)
        return 1
    print(
        f"Registry OK: {counts['countries']} countries, {counts['with_emergency_numbers']} with emergency numbers, "
        f"{counts['apple_app_store']} App Store, {counts['google_play_developer_registration']} Play registration, "
        f"{counts['languages']} languages."
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
