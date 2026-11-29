"""Tests for the content-bearing statutory-period shard pipeline."""
from __future__ import annotations

import unittest

from scripts.ci.batch_period_pipeline import impl_src, spec_src, PERIOD, kanji_number
from scripts.ci.batch_period_sharded_pipeline import OPS, statutory_constants, with_constants


class TestPeriodSharded(unittest.TestCase):
    def test_period_extraction_and_operator(self):
        m = PERIOD.findall("三月以内に申請する。")
        self.assertEqual(m, [("三", "月", "以内")])
        self.assertEqual(kanji_number(m[0][0]), 3)
        self.assertEqual(OPS[m[0][2]], "le")
        self.assertEqual(OPS["未満"], "lt")
        self.assertEqual(OPS["を超える"], "gt")

    def test_period_template_has_actual_numeral(self):
        impl = impl_src("TestMod", 3, "月", "le")
        self.assertIn("def limit : Nat := 3", impl)
        self.assertIn("Statutory period count (月)", impl)
        spec = spec_src("TestMod", "le")
        self.assertIn("agree_spec_impl (x : Nat)", spec)
        self.assertNotIn("sorry", spec)

    def test_constants_recorded_once(self):
        values = statutory_constants("三月以内に一万円を超える額")
        self.assertIn(3, values)
        impl = with_constants(impl_src("TestMod", 3, "月", "le"), "TestMod", values)
        self.assertEqual(impl.count("def statutoryConstants"), 1)


if __name__ == "__main__":
    unittest.main()
