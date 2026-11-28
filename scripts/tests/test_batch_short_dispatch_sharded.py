"""Tests for the four-family short-form dispatch guard."""
from __future__ import annotations

import unittest

from scripts.ci.batch_short_dispatch_sharded_pipeline import select, modules, SCOPE


class TestShortDispatchSharded(unittest.TestCase):
    def test_all_families_accepted(self):
        for kind in ("CONDITION", "EFFECT", "DEEMING", "REFERENCE"):
            self.assertTrue(select(kind, "前項の規定により課税標準を計算する場合がある。"))
            self.assertIn(kind, SCOPE)

    def test_rejects_other_kind_and_shapes(self):
        self.assertFalse(select("UNRESOLVED", "前項の規定による。"))
        self.assertFalse(select("CONDITION", "（趣旨）"))
        self.assertFalse(select("CONDITION", "あ" * 130))
        self.assertFalse(select("CONDITION", ""))

    def test_family_specific_kernel_obligations(self):
        impl, spec, tests = modules("BatchX", [
            ("xc", "CONDITION", "u1"), ("xe", "EFFECT", "u2"),
            ("xd", "DEEMING", "u3"), ("xr", "REFERENCE", "u4"),
        ])
        for defname in ("def outcome", "def effectApplies", "def deemedApply", "def appliesVia"):
            self.assertIn(defname, impl)
        for name in ("requires_both", "false_antecedent_blocks", "base_required",
                     "trigger_required", "trigger_alone_insufficient"):
            self.assertIn("theorem " + name, impl)
        self.assertIn("cases t <;> rfl", impl)
        self.assertEqual(spec.count("theorem agree"), 4)
        for ns in ("xc", "xe", "xd", "xr"):
            self.assertIn(f"namespace JapanTaxLaw.BatchX.{ns}", impl)


if __name__ == "__main__":
    unittest.main()
