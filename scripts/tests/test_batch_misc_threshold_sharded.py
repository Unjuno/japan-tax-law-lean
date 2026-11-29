"""Tests for the content-bearing misc-threshold shard pipeline."""
from __future__ import annotations

import unittest

from scripts.ci.batch_misc_threshold_pipeline import impl_src, spec_src, LE, LT, kanji_number
from scripts.ci.batch_misc_threshold_sharded_pipeline import with_constants


class TestMiscThresholdSharded(unittest.TestCase):
    def test_threshold_extraction(self):
        self.assertEqual(LE.findall("五十万円を超えない"), ["五十万"])
        self.assertEqual(LT.findall("百万円に満たない"), ["百万"])
        self.assertEqual(kanji_number("百五十万"), 1500000)

    def test_templates_for_both_operators(self):
        impl = with_constants(impl_src("TestMod", 100, "le"), "TestMod", [100])
        self.assertIn("def limit : Nat := 100", impl)
        self.assertIn("x ≤ limit", impl)
        impl2 = with_constants(impl_src("TestMod2", 100, "lt"), "TestMod2", [100])
        self.assertIn("x < limit", impl2)
        for op in ("le", "lt"):
            spec = spec_src("TestMod", op)
            self.assertIn("agree_spec_impl (x : Nat)", spec)
            self.assertNotIn("sorry", spec)


if __name__ == "__main__":
    unittest.main()
