"""Tests for the content-bearing rounding shard pipeline."""
from __future__ import annotations

import unittest

from scripts.ci.batch_rounding_pipeline import impl_src, spec_src
from scripts.ci.batch_rounding_sharded_pipeline import select_unit, with_constants


class TestRoundingSharded(unittest.TestCase):
    def test_select_truncation_with_cooccurring_numeral(self):
        verb = "千円未満の端数を切り捨て、百分の五を適用する。"
        self.assertEqual(select_unit(verb), 1000)

    def test_reject_competing_modes(self):
        self.assertIsNone(select_unit("千円未満の端数を切り上げる。"))
        self.assertIsNone(select_unit("千円未満の端数を四捨五入する。"))
        self.assertIsNone(select_unit("千円未満の端数を切り捨てる。" + "あ" * 400))

    def test_kernel_templates(self):
        impl = with_constants(impl_src("TestMod", 1000), "TestMod", [5, 100, 1000])
        self.assertIn("def unit : Nat := 1000", impl)
        self.assertIn("def truncateAmount", impl)
        self.assertIn("Nat.div_eq_of_lt", impl)
        self.assertIn("def statutoryConstants : List Nat := [5, 100, 1000]", impl)
        spec = spec_src("TestMod")
        self.assertIn("specTruncate (x : Nat)", spec)
        self.assertNotIn("sorry", spec)


if __name__ == "__main__":
    unittest.main()
