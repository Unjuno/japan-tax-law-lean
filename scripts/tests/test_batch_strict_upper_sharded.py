"""Tests for the content-bearing strict-upper shard pipeline."""
from __future__ import annotations

import unittest

from scripts.ci.batch_strict_upper_pipeline import impl_src, spec_src, LT_RE, kanji_number
from scripts.ci.batch_strict_upper_sharded_pipeline import with_constants


class TestStrictUpperSharded(unittest.TestCase):
    def test_bound_extraction(self):
        m = LT_RE.findall("千円未満の端数があるとき")
        self.assertEqual(m, ["千"])
        self.assertEqual(kanji_number(m[0]), 1000)

    def test_templates(self):
        impl = with_constants(impl_src("TestMod", 1000), "TestMod", [1, 1000])
        self.assertIn("def upperYen : Nat := 1000", impl)
        self.assertIn("x < upperYen", impl)
        self.assertIn("theorem at_bound : meets 1000 = false", impl)
        spec = spec_src("TestMod")
        self.assertIn("specMeets (x : Nat)", spec)
        self.assertIn("Nat.not_le.mpr", spec)
        self.assertNotIn("sorry", spec)


if __name__ == "__main__":
    unittest.main()
