"""Tests for the content-bearing statutory-deduction shard pipeline."""
from __future__ import annotations

import unittest

from scripts.ci.batch_deduction_pipeline import impl_src, spec_src
from scripts.ci.batch_deduction_sharded_pipeline import deduction_of, with_constants


class TestDeductionSharded(unittest.TestCase):
    def test_deduction_extraction(self):
        self.assertEqual(deduction_of("収入金額から五十万円を控除した残額"), 500000)
        self.assertIsNone(deduction_of("課税標準は価格とする。"))

    def test_saturating_arithmetic_template(self):
        impl = with_constants(impl_src("TestMod", 500000), "TestMod", [5, 100, 500000])
        self.assertIn("def deduction : Nat := 500000", impl)
        self.assertIn("Nat.min base deduction", impl)
        self.assertIn("def statutoryConstants : List Nat := [5, 100, 500000]", impl)
        spec = spec_src("TestMod")
        self.assertIn("specDeduction (eligible : Bool)", spec)
        self.assertIn("Nat.min_eq_left", spec)
        self.assertNotIn("sorry", spec)


if __name__ == "__main__":
    unittest.main()
