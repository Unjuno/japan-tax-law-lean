"""Tests for the content-bearing lower-bound shard pipeline."""
from __future__ import annotations

import unittest

from scripts.ci.batch_lower_bound_pipeline import impl_src, spec_src, GE_RE, kanji_number
from scripts.ci.batch_lower_bound_sharded_pipeline import with_constants


class TestLowerBoundSharded(unittest.TestCase):
    def test_bound_extraction(self):
        m = GE_RE.findall("五十万円以上五十五万円未満")
        self.assertEqual(m, ["五十万"])
        self.assertEqual(kanji_number(m[0]), 500000)

    def test_templates(self):
        impl = with_constants(impl_src("TestMod", 500000), "TestMod", [5, 55, 500000])
        self.assertIn("def lowerYen : Nat := 500000", impl)
        self.assertIn("lowerYen <= x", impl)
        self.assertIn("theorem below_lower : meets 499999 = false", impl)
        spec = spec_src("TestMod")
        self.assertIn("specMeets (x : Nat)", spec)
        self.assertIn("Nat.not_lt.mpr", spec)
        self.assertNotIn("sorry", spec)


if __name__ == "__main__":
    unittest.main()
