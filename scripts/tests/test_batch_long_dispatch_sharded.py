"""Tests for the long-form generalized dispatch guard."""
from __future__ import annotations

import unittest

from scripts.ci.batch_long_dispatch_sharded_pipeline import select, modules, SCOPE


class TestLongDispatchSharded(unittest.TestCase):
    def test_families_and_range(self):
        for kind in ("CONDITION", "EFFECT", "DEEMING", "REFERENCE"):
            self.assertTrue(select(kind, "あ" * 200))
            self.assertIn(kind, SCOPE)
        self.assertFalse(select("CONDITION", "あ" * 120))
        self.assertFalse(select("CONDITION", "あ" * 1300))

    def test_family_specific_gates(self):
        impl, spec, tests = modules("BatchX", [
            ("xc", "CONDITION", "u1"), ("xe", "EFFECT", "u2"),
            ("xd", "DEEMING", "u3"), ("xr", "REFERENCE", "u4")])
        for d in ("def outcome", "def effectApplies", "def deemedApply", "def appliesVia"):
            self.assertIn(d, impl)
        self.assertEqual(spec.count("theorem agree"), 4)
        for ns in ("xc", "xe", "xd", "xr"):
            self.assertIn(f"namespace JapanTaxLaw.BatchX.{ns}", impl)


if __name__ == "__main__":
    unittest.main()
