"""Tests for the content-bearing decimal-rate shard pipeline."""
from __future__ import annotations

import unittest

from scripts.ci.batch_decimal_rate_pipeline import impl_src, spec_src, kanji_number
from scripts.ci.batch_decimal_rate_sharded_pipeline import parse_rate, with_constants


class TestDecimalRateSharded(unittest.TestCase):
    def test_no_truncation(self):
        # 百分の六十七・五 => 675/1000, NOT 67/100 or 6/1000
        self.assertEqual(kanji_number("六十七"), 67)
        self.assertEqual(kanji_number("五"), 5)
        self.assertEqual(parse_rate("百分の六十七・五を超え、百分の七十五以下"), 675)

    def test_templates_use_full_numerator(self):
        impl = with_constants(impl_src("TestMod", 675), "TestMod", [67, 5, 675])
        self.assertIn("TaxRate := ⟨675, 1000", impl)
        self.assertIn("def statutoryConstants : List Nat := [67, 5, 675]", impl)
        spec = spec_src("TestMod", 675)
        self.assertIn("specFraction : Nat × Nat := (675, 1000)", spec)
        self.assertNotIn("sorry", spec)


if __name__ == "__main__":
    unittest.main()
