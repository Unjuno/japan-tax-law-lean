"""Tests for the content-bearing statutory-fraction shard pipeline."""
from __future__ import annotations

import unittest

from scripts.ci.batch_fraction_pipeline import impl_src, spec_src, FRAC, kanji_number
from scripts.ci.batch_fraction_sharded_pipeline import choose_op, with_constants


class TestFractionSharded(unittest.TestCase):
    def test_fraction_and_operator(self):
        f = FRAC.findall("二分の一を超える。")
        self.assertEqual(f, [("二", "一")])
        self.assertEqual(kanji_number(f[0][0]), 2)
        self.assertEqual(kanji_number(f[0][1]), 1)
        self.assertEqual(choose_op("二分の一を超える。"), "gt")
        self.assertEqual(choose_op("三分の二以上。"), "ge")

    def test_cross_multiplication_template(self):
        impl = with_constants(impl_src("TestMod", 1, 2, "gt"), "TestMod", [1, 2])
        self.assertIn("def num : Nat := 1", impl)
        self.assertIn("def den : Nat := 2", impl)
        self.assertIn("cross-multiplication", impl)
        spec = spec_src("TestMod", "gt")
        self.assertIn("agree_spec_impl (n d : Nat)", spec)
        self.assertNotIn("sorry", spec)


if __name__ == "__main__":
    unittest.main()
