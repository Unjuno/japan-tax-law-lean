"""Tests for the content-bearing statutory-threshold shard pipeline."""
from __future__ import annotations

import unittest

from scripts.ci.batch_threshold_sharded_pipeline import sha, run
from scripts.ci.batch_threshold_pipeline import kanji_number, LE_RE, GT_RE, impl_src, spec_src


class TestThresholdSharded(unittest.TestCase):
    def test_numeral_extraction(self):
        self.assertEqual(kanji_number("五百万円"[:-1]), 5000000)
        self.assertEqual(LE_RE.findall("百万円以下"), ["百万"])
        self.assertEqual(GT_RE.findall("千万円を超える"), ["千万"])

    def test_content_template_contains_actual_numeral(self):
        impl = impl_src("TestMod", 5000000, "le")
        self.assertIn("def limit : Nat := 5000000", impl)
        self.assertIn("theorem at_limit : meets 5000000 = true", impl)
        spec = spec_src("TestMod", "le")
        self.assertIn("agree_spec_impl (x : Nat)", spec)
        self.assertNotIn("sorry", spec)

    def test_strict_template_boundary(self):
        impl = impl_src("TestMod", 3000000, "gt")
        self.assertIn("def limit : Nat := 3000000", impl)
        self.assertIn("theorem at_limit : meets 3000000 = false", impl)


if __name__ == "__main__":
    unittest.main()
