"""Tests for the bare-fraction-value shard pipeline."""
from __future__ import annotations

import unittest

from scripts.ci.batch_fraction_value_unresolved_sharded_pipeline import parse_fraction, module_texts


class TestFractionValueSharded(unittest.TestCase):
    def test_parse(self):
        self.assertEqual(parse_fraction("当該所得税の額の十分の五"), (5, 10))
        self.assertEqual(parse_fraction("百分の二十"), (20, 100))
        self.assertIsNone(parse_fraction("十分の二・五"))  # decimal excluded

    def test_kernel(self):
        impl, spec, tests = module_texts("TestMod", 5, 10, [5, 10])
        self.assertIn("DIMENSION: base in the caller's unit", impl)
        self.assertIn("def applyFraction (base : Nat) : Nat := base * fractionNum / fractionDen", impl)
        self.assertIn("theorem positive_denominator", impl)
        self.assertIn("theorem agree", spec)
        self.assertNotIn("sorry", spec)


if __name__ == "__main__":
    unittest.main()
