"""Tests for the decimal-multiplier shard pipeline."""
from __future__ import annotations

import unittest

from scripts.ci.batch_decimal_multiplier_sharded_pipeline import parse_decimal, module_texts


class TestDecimalMultiplierSharded(unittest.TestCase):
    def test_parse_kanji_decimals(self):
        self.assertEqual(parse_decimal("〇・五を乗じて得た額"), (5, 10))
        self.assertEqual(parse_decimal("〇・三七五を乗じて得た額"), (375, 1000))
        self.assertEqual(parse_decimal("一・二を乗じて得た率"), (12, 10))
        self.assertIsNone(parse_decimal("税率は別表による。"))

    def test_kernel_and_dimension(self):
        impl, spec, tests = module_texts("TestMod", 5, 10, [5, 10])
        self.assertIn("DIMENSION: base in the caller's unit", impl)
        self.assertIn("def applyMultiplier (base : Nat) : Nat := base * multiplierNum / multiplierDen", impl)
        self.assertIn("theorem positive_denominator", impl)
        self.assertIn("theorem agree", spec)
        self.assertNotIn("sorry", spec)
        self.assertIn("applyMultiplier 10 = 5", tests)


if __name__ == "__main__":
    unittest.main()
