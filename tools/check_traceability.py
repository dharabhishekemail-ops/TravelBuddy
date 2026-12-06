#!/usr/bin/env python3
"""Check that every requirement of Requirements v1.2 is named by at least one work package.

The 92 requirement IDs are listed below exactly as the document numbers them.  The check reads
docs/WORK_PACKAGES.md and expands ranges such as ACC-01..05 and lists such as WAL-01, WAL-02.
Exit 1 if any requirement is unmapped or any mapped ID is not a v1.2 requirement.
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
WP = ROOT / "docs" / "WORK_PACKAGES.md"

GROUPS = {
    "ACC": 5, "CON": 6, "INT": 5, "DAT": 7, "TRP": 7, "UX": 6, "WAL": 7, "LOC": 5,
    "SAF": 5, "MED": 5, "REV": 5, "ADV": 7, "GLB": 6, "PRV": 5, "NFR": 5, "ART": 6,
}
ALL = {f"{g}-{i:02d}" for g, n in GROUPS.items() for i in range(1, n + 1)}
assert len(ALL) == 92


def mapped_ids(text: str) -> set[str]:
    found: set[str] = set()
    # Ranges: ACC-01..05, TRP-01..04
    for g, a, b in re.findall(r"\b([A-Z]{2,3})-(\d{2})\.\.(\d{2})\b", text):
        for i in range(int(a), int(b) + 1):
            found.add(f"{g}-{i:02d}")
    # Lists sharing a group: WAL-01, WAL-02, 06, 07 is written out in full in the plan, so only full IDs count.
    for g, n in re.findall(r"\b([A-Z]{2,3})-(\d{2})\b(?!\.\.)", text):
        found.add(f"{g}-{n}")
    return found


def main() -> int:
    text = WP.read_text(encoding="utf-8")
    # Only the work-package tables count, not the traceability summary paragraph.
    tables = "\n".join(line for line in text.splitlines() if line.startswith("| WP-"))
    found = mapped_ids(tables)
    missing = sorted(ALL - found)
    bogus = sorted(i for i in found - ALL if i.split("-")[0] in GROUPS)
    if missing or bogus:
        if missing:
            print(f"Requirements with no work package ({len(missing)}): {', '.join(missing)}")
        if bogus:
            print(f"IDs that are not v1.2 requirements: {', '.join(bogus)}")
        return 1
    print(f"Traceability OK: all 92 requirements of v1.2 are mapped to work packages.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
