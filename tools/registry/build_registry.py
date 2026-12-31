#!/usr/bin/env python3
"""Build the TravelBuddy coverage registry (GLB-01, GLB-03, GLB-04, SAF-01 data).

Inputs (all under content/registry/):
  raw/countries_slim.json     every country and territory (ISO 3166-1, UN M49 numeric), names, currencies,
                              official languages, calling code, region; derived from mledoze/countries (ODbL)
  raw/zone1970.tab            IANA time zones per country (tzdata)
  raw/zone.tab                IANA zones with exactly one country each (tzdata), for city names
  raw/cldr_names.json         country and city names in the interface languages (Unicode CLDR,
                              tools/registry/fetch_cldr_names.py)
  name_aliases.json           hand-kept names CLDR lacks (everyday short names, major destinations)
  raw/emergency_numbers.csv   police / ambulance / fire / general numbers per country (Wikipedia, see SOURCES.md)
  raw/apple_app_store.json    countries where Apple's App Store is available (Apple support page)
  raw/google_play.json        Google Play developer and merchant registration table (Google support page)
  capabilities.json           hand-maintained language capability tables (scripts, RTL, on-device speech, OCR, model)
  overrides.json              hand-maintained aliases, layer status and corrections

Outputs:
  registry.json                        the registry
  ../../app/assets/registry/registry.json   identical copy bundled with the app

Run from anywhere:  python3 -I tools/registry/build_registry.py
Then validate:      python3 -I tools/registry/validate_registry.py
"""
from __future__ import annotations

import csv
import json
import re
import sys
import unicodedata
from datetime import date
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
REG = ROOT / "content" / "registry"
RAW = REG / "raw"
APP_ASSET = ROOT / "app" / "assets" / "registry" / "registry.json"

SCHEMA_VERSION = 1
NUMBER = re.compile(r"^[0-9#*+()\- ]+(?:/[0-9#*+()\- ]+)*$")


def norm(name: str) -> str:
    s = unicodedata.normalize("NFKD", name)
    s = "".join(ch for ch in s if not unicodedata.combining(ch))
    s = s.lower().replace("&", "and")
    s = re.sub(r"^(the|republic of|state of)\s+", "", s)
    s = re.sub(r"[^a-z0-9]+", " ", s).strip()
    return s


def load_json(p: Path):
    with open(p, encoding="utf-8") as fh:
        return json.load(fh)


def main() -> int:
    countries_raw = load_json(RAW / "countries_slim.json")
    caps = load_json(REG / "capabilities.json")
    ovr = load_json(REG / "overrides.json")
    apple = load_json(RAW / "apple_app_store.json")
    google = load_json(RAW / "google_play.json")

    # ---- name index for matching external tables to ISO countries -------------------------------------
    index: dict[str, str] = {}
    for c in countries_raw:
        for n in [c["name"], c["official"], *c["altSpellings"], *c["native"].values()]:
            index.setdefault(norm(n), c["cca2"])
    for alias, iso2 in ovr["aliases"].items():
        index[norm(alias)] = iso2

    def match(name: str) -> str | None:
        return index.get(norm(name))

    # ---- names in the interface languages and city names (Unicode CLDR) -------------------------------
    cldr = load_json(RAW / "cldr_names.json")
    aliases = {k: v for k, v in load_json(REG / "name_aliases.json").items() if not k.startswith("_")}
    city_cc: dict[str, str] = {}
    with open(RAW / "zone.tab", encoding="utf-8") as fh:
        for line in fh:
            if not line.startswith("#"):
                parts = line.rstrip("\n").split("\t")
                city_cc[parts[2]] = parts[0]
    cities_by_cc: dict[str, set[str]] = {}
    for zone, cc in city_cc.items():
        names = cities_by_cc.setdefault(cc, set())
        names.add(zone.rsplit("/", 1)[-1].replace("_", " "))
        for loc_cities in cldr["cities"].values():
            if zone in loc_cities:
                names.add(loc_cities[zone])

    # ---- time zones -----------------------------------------------------------------------------------
    tz_by_cc: dict[str, list[str]] = {}
    with open(RAW / "zone1970.tab", encoding="utf-8") as fh:
        for line in fh:
            if line.startswith("#"):
                continue
            parts = line.rstrip("\n").split("\t")
            for cc in parts[0].split(","):
                tz_by_cc.setdefault(cc, []).append(parts[2])
    for cc, zones in ovr.get("timezones", {}).items():
        tz_by_cc[cc] = zones

    # The extraction of emergency_numbers.csv (6-Dec-2026) kept the first 160 characters of each note.
    NOTE_CAP = 160
    # ---- emergency numbers ----------------------------------------------------------------------------
    emergency: dict[str, dict] = {}
    unmatched_emergency: list[str] = []
    territories_without_iso: list[dict] = []
    def num(v: str) -> str | None:
        """Normalise a number cell: '112 or 911', '911 and 171', '911]]' -> '112/911', '911/171', '911'."""
        v = re.sub(r"[\[\]']", "", v or "").strip()
        v = re.sub(r"\s*(?: or | and |,)\s*", "/", v)
        v = re.sub(r"\s+", " ", v).strip(" /")
        return v or None

    def whole_items(note: str) -> str:
        """The raw extraction cut notes at NOTE_CAP characters, sometimes inside a number ('Human rights - 1').
        A cut note is shortened to its last complete item and ends with an ellipsis, so no partial number is
        ever shown as if it were whole (SAF-01)."""
        if len(note or "") < NOTE_CAP:  # measured before trimming: a cut note can end in a space
            return (note or "").strip()
        note = note.strip()
        cut = max(note.rfind("; "), note.rfind(". "), note.rfind(", "))
        return (note[:cut].rstrip(" ;,.") if cut > 0 else "") + " …"

    def clean(note: str) -> str:
        """Wiki table debris ('}', '{{', '[[', '|') never reaches a traveller's Help screen (SAF-01)."""
        note = re.sub(r"[{}\[\]|]", "", note or "")
        note = re.sub(r"\s+", " ", note)
        return note.strip(" ;,")

    with open(RAW / "emergency_numbers.csv", encoding="utf-8", newline="") as fh:
        for row in csv.DictReader(fh):
            iso2 = match(row["country"])
            rec = {
                "police": num(row["police"]),
                "ambulance": num(row["ambulance"]),
                "fire": num(row["fire"]),
                "general": num(row["general"]),
                "notes": clean(whole_items(row["notes"])) or None,
                "source": ovr["sources"]["emergency"],
                "retrieved": ovr["retrieved"]["emergency"],
                "status": "sourced-unreviewed",
            }
            # A cell that is prose rather than a number moves into notes so the number fields stay machine-usable.
            bad = [k for k in ("police", "ambulance", "fire", "general") if rec[k] and not NUMBER.match(rec[k])]
            if bad:
                extra = "; ".join(f"{k}: {rec[k]}" for k in bad)
                rec["notes"] = clean((rec["notes"] + "; " + extra) if rec["notes"] else extra)
                for k in bad:
                    rec[k] = None
            if not any(rec[k] for k in ("police", "ambulance", "fire", "general")):
                rec["status"] = "unknown"  # prose only: nothing dialable, so say unknown (SAF-01)
            if iso2 is None:
                if row["country"] in ovr.get("non_iso_territories", []):
                    territories_without_iso.append({"name": row["country"], "emergency": rec})
                else:
                    unmatched_emergency.append(row["country"])
                continue
            if iso2 in emergency:
                # Second row for the same country (e.g. a dependency listed separately): keep the first.
                continue
            emergency[iso2] = rec
    for iso2, fix in ovr.get("emergency_fixes", {}).items():
        emergency.setdefault(iso2, {"status": "sourced-unreviewed"}).update(fix)

    # ---- stores ---------------------------------------------------------------------------------------
    apple_set: set[str] = set()
    unmatched_apple: list[str] = []
    for n in apple["app_store"]:
        if n in ovr.get("ignore_names", []):
            continue
        iso2 = match(n)
        (apple_set.add(iso2) if iso2 else unmatched_apple.append(n))
    google_reg: dict[str, dict] = {}
    unmatched_google: list[str] = []
    for n, rec in google["registration"].items():
        iso2 = match(n)
        (google_reg.__setitem__(iso2, rec) if iso2 else unmatched_google.append(n))

    # ---- languages ------------------------------------------------------------------------------------
    try:
        import pycountry  # type: ignore
    except ImportError:  # pragma: no cover
        print("pycountry is required: pip install pycountry", file=sys.stderr)
        return 2

    def to_bcp47(iso639_3: str) -> str:
        if iso639_3 in ovr.get("language_tag_overrides", {}):
            return ovr["language_tag_overrides"][iso639_3]
        lang = pycountry.languages.get(alpha_3=iso639_3)
        if lang is not None and getattr(lang, "alpha_2", None):
            return lang.alpha_2
        return iso639_3

    def lang_name(tag: str) -> str:
        if tag in caps["extra_languages"]:
            return caps["extra_languages"][tag]
        lang = pycountry.languages.get(alpha_2=tag) if len(tag) == 2 else pycountry.languages.get(alpha_3=tag)
        if lang is None:
            return ovr.get("language_names", {}).get(tag, tag)
        return ovr.get("language_names", {}).get(tag, lang.name)

    lang_countries: dict[str, list[str]] = {}
    for c in countries_raw:
        for code3 in c["languages"]:
            lang_countries.setdefault(to_bcp47(code3), []).append(c["cca2"])
    all_tags = set(lang_countries)
    for key in ("stt_ios", "stt_android", "tts_ios", "tts_android", "model_documented", "rtl"):
        all_tags.update(caps[key])
    all_tags.update(caps["script_by_language"])
    all_tags.discard("_about")

    rtl = set(caps["rtl"])
    ocr_scripts = set(caps["ml_kit_ocr_scripts"])
    languages = []
    for tag in sorted(all_tags):
        script = caps["script_by_language"].get(tag, "Latn")
        languages.append(
            {
                "tag": tag,
                "name": lang_name(tag),
                "direction": "rtl" if tag in rtl else "ltr",
                "script": script,
                "ocr_on_device": script in ocr_scripts,
                "stt": {"ios": tag in caps["stt_ios"], "android": tag in caps["stt_android"]},
                "tts": {"ios": tag in caps["tts_ios"], "android": tag in caps["tts_android"]},
                "model": "documented" if tag in caps["model_documented"] else "untested",
                "countries": sorted(lang_countries.get(tag, [])),
                "capability_status": "compiled-unverified",
                "reviewed": ovr.get("language_reviews", {}).get(tag),
            }
        )

    # ---- countries ------------------------------------------------------------------------------------
    countries = []
    for c in sorted(countries_raw, key=lambda x: x["cca2"]):
        iso2 = c["cca2"]
        layer = {"status": "available", "reviewed": None, "verified": None}
        layer.update(ovr.get("layers", {}).get(iso2, {}))
        em = emergency.get(iso2) or {
            "police": None, "ambulance": None, "fire": None, "general": None, "notes": None,
            "source": None, "retrieved": None, "status": "unknown",
        }
        greg = google_reg.get(iso2)
        countries.append(
            {
                "iso2": iso2,
                "iso3": c["cca3"],
                "m49": int(c["ccn3"]) if c["ccn3"] else None,
                "name": c["name"],
                "official_name": c["official"],
                "native_names": c["native"],
                "region": c["region"],
                "subregion": c["subregion"],
                "independent": c["independent"],
                "un_member": c["unMember"],
                "capital": c["capital"],
                # How the country is called in each interface language, where it differs from "name".
                "names": {
                    loc: t[iso2]
                    for loc, t in sorted(cldr["territories"].items())
                    if iso2 in t and t[iso2] != c["name"]
                },
                # Cities a traveller may type, in any interface language: CLDR's time-zone cities and capitals,
                # and CLDR's short and variant country names ("UK").
                "cities": sorted(
                    cities_by_cc.get(iso2, set())
                    | set(c["capital"])
                    | {n for loc in cldr.get("aliases", {}).values() for n in loc.get(iso2, [])}
                    | set(aliases.get(iso2, []))
                ),
                "calling_code": c["idd"] or None,
                "currencies": ovr.get("currency_fixes", {}).get(iso2)
                or [{"code": k, "name": v} for k, v in sorted(c["currencies"].items())],
                "languages": sorted({to_bcp47(k) for k in c["languages"]}),
                "timezones": sorted(tz_by_cc.get(iso2, [])),
                "emergency": em,
                "stores": {
                    "apple_app_store": {
                        "available": (iso2 in apple_set) if apple_set else None,
                        "source": apple["source"],
                        "retrieved": apple["retrieved"],
                    },
                    "google_play": {
                        "developer_registration": greg["developer_registration"] if greg else None,
                        "merchant_registration": greg["merchant_registration"] if greg else None,
                        "payout_currency": greg["currency"] if greg else None,
                        "paid_apps_for_users": ovr.get("google_paid_apps_users", {}).get(iso2),
                        "source": google["source"],
                        "retrieved": google["retrieved"],
                    },
                },
                "transit": ovr.get("transit", {}).get(iso2, {"google_routes": "unknown", "note": None}),
                "layer": layer,
                "notes": ovr.get("country_notes", {}).get(iso2),
            }
        )

    registry = {
        "schema_version": SCHEMA_VERSION,
        "generated_on": date.today().isoformat(),
        "about": (
            "TravelBuddy coverage registry. Every country and territory is in scope; each record says what is "
            "known, from where and when, and which layer (available / reviewed / verified) it is in. "
            "Nothing here is a claim of verified quality until 'layer.reviewed' or 'layer.verified' is set."
        ),
        "layer_definitions": ovr["layer_definitions"],
        "sources": ovr["sources"],
        "counts": {
            "countries": len(countries),
            "with_emergency_numbers": sum(1 for c in countries if c["emergency"]["status"] != "unknown"),
            "apple_app_store": sum(1 for c in countries if c["stores"]["apple_app_store"]["available"]),
            "google_play_developer_registration": sum(
                1 for c in countries if c["stores"]["google_play"]["developer_registration"]
            ),
            "languages": len(languages),
        },
        "countries": countries,
        "languages": languages,
        "territories_without_iso_code": territories_without_iso,
    }

    text = json.dumps(registry, ensure_ascii=False, indent=1, sort_keys=False) + "\n"
    (REG / "registry.json").write_text(text, encoding="utf-8")
    APP_ASSET.parent.mkdir(parents=True, exist_ok=True)
    APP_ASSET.write_text(text, encoding="utf-8")

    print(json.dumps(registry["counts"]))
    if unmatched_emergency:
        print("UNMATCHED emergency rows:", unmatched_emergency)
    if unmatched_apple:
        print("UNMATCHED apple rows:", unmatched_apple)
    if unmatched_google:
        print("UNMATCHED google rows:", unmatched_google)
    missing = [c["iso2"] for c in countries if c["emergency"]["status"] == "unknown"]
    print(f"countries without emergency numbers ({len(missing)}):", missing)
    return 0


if __name__ == "__main__":
    sys.exit(main())
