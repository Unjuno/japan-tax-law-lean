"""Tests for the content-bearing transitional-continuation shard pipeline."""
from __future__ import annotations

import unittest

from scripts.ci.batch_transitional_sharded_pipeline import impl_src, spec_src, test_src, PHRASE


class TestTransitionalSharded(unittest.TestCase):
    def test_kernel_structure(self):
        impl = impl_src("TestMod", [100])
        self.assertIn("def continuesUnderOldRule", impl)
        self.assertIn("preComm && oldRule", impl)
        self.assertIn("theorem old_rule_never_after", impl)
        self.assertIn("def statutoryConstants : List Nat := [100]", impl)
        spec = spec_src("TestMod")
        self.assertIn("specContinues", spec)
        self.assertIn("theorem agree", spec)
        self.assertNotIn("sorry", spec)

    def test_tests_present(self):
        t = test_src("TestMod")
        self.assertIn("continuesUnderOldRule false true = false", t)

    def test_phrase(self):
        self.assertEqual(PHRASE, "なお従前の例による")


if __name__ == "__main__":
    unittest.main()
