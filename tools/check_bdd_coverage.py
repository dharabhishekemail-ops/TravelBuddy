#!/usr/bin/env python3
"""Which of the 119 requirements have a BDD scenario (app/test/bdd/features).

A requirement is covered when a scenario carries its tag (for example @SAF-01).  A scenario tagged @pending
is skipped by the test run and counted here as PENDING, never as passing.  Prints the three lists:
running (a real scenario checks it), pending only, and not covered at all.

Exit 1 if fewer requirements are covered (running + pending) than tools/bdd_coverage_baseline.txt records,
so coverage can only go up.  Raise the baseline when you add scenarios.
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from check_traceability import ALL  # noqa: E402  the 119 requirement IDs

ROOT = Path(__file__).resolve().parents[1]
FEATURES = ROOT / "app" / "test" / "bdd" / "features"
BASELINE = ROOT / "tools" / "bdd_coverage_baseline.txt"
TAG = re.compile(r"@([A-Z]{2,3}-\d{2})\b")


def coverage() -> tuple[set[str], set[str]]:
    running: set[str] = set()
    pending: set[str] = set()
    for path in sorted(FEATURES.glob("*.feature")):
        tags: list[str] = []
        for line in path.read_text(encoding="utf-8").splitlines():
            s = line.strip()
            if s.startswith("@"):
                tags += s.split()
            elif s.startswith("Scenario"):
                ids = {m.group(1) for t in tags for m in [TAG.fullmatch(t)] if m}
                unknown = ids - ALL
                if unknown:
                    raise SystemExit(f"{path.name}: unknown requirement tags {sorted(unknown)}")
                (pending if "@pending" in tags else running).update(ids)
                tags = []
    return running, pending - running


def main() -> int:
    running, pending = coverage()
    missing = ALL - running - pending
    print(f"BDD coverage of {len(ALL)} requirements: {len(running)} running, {len(pending)} pending only, "
          f"{len(missing)} not covered.")
    print("  running: " + " ".join(sorted(running)))
    if missing:
        print("  not covered: " + " ".join(sorted(missing)))
    floor = int(BASELINE.read_text().split()[0])
    covered = len(running) + len(pending)
    if covered < floor:
        print(f"FAILED: {covered} covered, below the baseline of {floor}")
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
