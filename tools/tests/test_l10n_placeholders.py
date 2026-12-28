"""Tests for the placeholder rule of tools/l10n/l10n.py: run with `python3 -m unittest discover -s tools/tests`."""
from __future__ import annotations

import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "l10n"))
import l10n  # noqa: E402


def names(text: str) -> set[str]:
    return l10n.placeholders(text)


class PlaceholderTest(unittest.TestCase):
    def test_plain_placeholders(self) -> None:
        self.assertEqual(names("Budget: {amount}"), {"amount"})
        self.assertEqual(names("{start} to {end}"), {"start", "end"})
        self.assertEqual(names("{count}人"), {"count"})
        self.assertEqual(names("給{name}"), {"name"})
        self.assertEqual(names("至{date}"), {"date"})
        self.assertEqual(names("Versione {version}"), {"version"}, "a word ending in a plural keyword")

    def test_plural_branches_are_not_placeholders(self) -> None:
        en = "{count, plural, =1{1 person} other{{count} people}}"
        ar = "{count, plural, =1{شخص واحد} =2{شخصان} few{{count} أشخاص} many{{count} شخصًا} other{{count} شخص}}"
        de = "{count, plural, one{Person} other{{count} Personen}}"
        self.assertEqual(names(en), {"count"})
        self.assertEqual(names(ar), {"count"})
        self.assertEqual(names(de), {"count"})

    def test_a_missing_or_renamed_placeholder_is_seen(self) -> None:
        self.assertNotEqual(names("Budget"), names("Budget: {amount}"))
        self.assertNotEqual(names("Budget: {betrag}"), names("Budget: {amount}"))

    def test_literal_braces_without_an_identifier_are_ignored(self) -> None:
        self.assertEqual(names("{ } {1} {}"), set())


if __name__ == "__main__":
    unittest.main()
