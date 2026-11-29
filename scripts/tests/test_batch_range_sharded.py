"""Tests for the content-bearing statutory-range shard pipeline."""
from __future__ import annotations

import unittest

from scripts.ci.batch_range_pipeline import impl_src, spec_src, RANGE_RE, kanji_number
from scripts.ci.batch_range_sharded_pipeline import with_constants


class TestRangeSharded(unittest.TestCase):
    def test_range_extraction(self):
        m = RANGE_RE.findall("千万円を超え二千万円以下である場合")
        self.assertEqual(m, [("千万", "二千万")])
        self.assertEqual(kanji_number(m[0][0]), 10000000)
        self.assertEqual(kanji_number(m[0][1]), 20000000)

    def test_range_templates(self):
        impl = with_constants(impl_src("TestMod", 10, 20), "TestMod", [10, 20])
        self.assertIn("def lowerYen : Nat := 10", impl)
        self.assertIn("def upperYen : Nat := 20", impl)
        self.assertIn("lowerYen < x && x <= upperYen", impl)
        spec = spec_src("TestMod")
        self.assertIn("specInRange (x : Nat)", spec)
        self.assertIn("Nat.lt_of_not_ge", spec)
        self.assertNotIn("sorry", spec)


if __name__ == "__main__":
    unittest.main()
