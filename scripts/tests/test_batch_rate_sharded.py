"""Tests for the content-bearing statutory-rate shard pipeline."""
from __future__ import annotations

import unittest

from scripts.ci.batch_rate_pipeline import impl_src, spec_src, PCT_RE, kanji_number
from scripts.ci.batch_rate_sharded_pipeline import statutory_constants, with_constants


class TestRateSharded(unittest.TestCase):
    def test_rate_numeral(self):
        self.assertEqual(kanji_number(PCT_RE.findall("百分の二十")[0]), 20)
        self.assertEqual(kanji_number(PCT_RE.findall("百分の五")[0]), 5)

    def test_rate_template_has_actual_numeral(self):
        impl = impl_src("TestMod", 20)
        self.assertIn("⟨20, 100, by decide⟩", impl)
        self.assertIn("theorem at_100 : amount 100 = 20", impl)
        spec = spec_src("TestMod", 20)
        self.assertIn("specAmount (base : Nat)", spec)
        self.assertNotIn("sorry", spec)

    def test_constants_recorded_only_in_impl(self):
        impl = with_constants(impl_src("TestMod", 20), "TestMod", [5, 20, 100])
        self.assertIn("def statutoryConstants : List Nat := [5, 20, 100]", impl)
        self.assertIn("end JapanTaxLaw.TestMod", impl)
        self.assertEqual(impl.count("def statutoryConstants"), 1)


if __name__ == "__main__":
    unittest.main()
