"""Tests for the non-application exclusion shard pipeline."""
from __future__ import annotations

import unittest

from scripts.ci.batch_notapply_sharded_pipeline import impl_src, spec_src, test_src, PHRASE


class TestNotApplySharded(unittest.TestCase):
    def test_kernel_structure(self):
        impl = impl_src("TestMod", [])
        self.assertIn("def normApplies (base excluded : Bool) : Bool := base && !excluded", impl)
        self.assertIn("theorem exclusion_absorbs", impl)
        self.assertIn("base = true ∧ excluded = false", impl)
        spec = spec_src("TestMod")
        self.assertIn("if excluded then false else base", spec)
        self.assertIn("theorem agree", spec)
        self.assertNotIn("sorry", spec)

    def test_tests_consistent(self):
        t = test_src("TestMod")
        self.assertIn("normApplies true false = true", t)
        self.assertIn("normApplies true true = false", t)

    def test_phrase(self):
        self.assertEqual(PHRASE, "適用しない")


if __name__ == "__main__":
    unittest.main()
