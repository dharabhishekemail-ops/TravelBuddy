#!/usr/bin/env python3
"""Fetch country and city names in the app's interface languages from Unicode CLDR (cldr-json).

Writes content/registry/raw/cldr_names.json and content/registry/raw/CLDR_LICENSE.txt:
  territories: {locale: {ISO2: name}}       how each country is called in each interface language
  aliases:     {locale: {ISO2: [names]}}    CLDR's short and variant names ("UK", "Türkei"), for search
  cities:      {locale: {IANA zone: city}}  CLDR's exemplar city of every time zone ("Tóquio", "মস্কো")

The journey simulation of 29-Dec-2026 found that a traveller typing their destination in their own language
("রাশিয়া", "Japão") or typing the city ("Tokyo") found nothing, and that country names stayed in English inside
translated sentences.  CLDR is the open dataset phones themselves use for these names (Unicode License v3).

Run:  python3 -I tools/registry/fetch_cldr_names.py   then   python3 -I tools/registry/build_registry.py
"""
from __future__ import annotations

import json
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
RAW = ROOT / "content" / "registry" / "raw"
TAG = "49.0.0"
BASE = f"https://raw.githubusercontent.com/unicode-org/cldr-json/{TAG}/cldr-json"
# The app's interface languages (app/lib/l10n/ui_locales.g.dart), as CLDR names them.
LOCALES = ["en", "ar", "bn", "de", "es", "fr", "hi", "id", "it", "ja", "ko", "pt", "ru", "th", "tr", "vi",
           "zh", "zh-Hant"]


def get(url: str) -> bytes:
    with urllib.request.urlopen(url, timeout=60) as r:  # noqa: S310  fixed https URLs only
        return r.read()


def walk_zones(node: dict, prefix: str, out: dict[str, str]) -> None:
    for key, value in node.items():
        if not isinstance(value, dict):
            continue
        if "exemplarCity" in value:
            out[f"{prefix}{key}"] = value["exemplarCity"]
        else:
            walk_zones(value, f"{prefix}{key}/", out)


def main() -> int:
    territories: dict[str, dict[str, str]] = {}
    cities: dict[str, dict[str, str]] = {}
    aliases: dict[str, dict[str, list[str]]] = {}
    for loc in LOCALES:
        t = json.loads(get(f"{BASE}/cldr-localenames-full/main/{loc}/territories.json"))
        names = t["main"][loc]["localeDisplayNames"]["territories"]
        territories[loc] = {k: v for k, v in names.items() if len(k) == 2 and k.isalpha()}
        for k, v in names.items():
            if "-alt-" in k and len(k.split("-")[0]) == 2:
                aliases.setdefault(loc, {}).setdefault(k.split("-")[0], []).append(v)
        z = json.loads(get(f"{BASE}/cldr-dates-full/main/{loc}/timeZoneNames.json"))
        zones: dict[str, str] = {}
        walk_zones(z["main"][loc]["dates"]["timeZoneNames"].get("zone", {}), "", zones)
        cities[loc] = zones
        print(f"{loc}: {len(territories[loc])} territories, {len(zones)} cities")
    # English exemplar cities are mostly implicit in CLDR (the zone ID itself): fill them from the IDs.
    out = {
        "source": f"Unicode CLDR {TAG} via unicode-org/cldr-json (Unicode License v3)",
        "territories": territories,
        "aliases": aliases,
        "cities": cities,
    }
    (RAW / "cldr_names.json").write_text(json.dumps(out, ensure_ascii=False, sort_keys=True, indent=0) + "\n",
                                         encoding="utf-8")
    (RAW / "CLDR_LICENSE.txt").write_bytes(
        get(f"https://raw.githubusercontent.com/unicode-org/cldr-json/{TAG}/LICENSE"))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
