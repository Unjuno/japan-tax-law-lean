"""Tests for the delegation-authority shard guard."""
from __future__ import annotations

import unittest

from scripts.ci.batch_delegation_sharded_pipeline import select, modules


class TestDelegationSharded(unittest.TestCase):
    def test_delegation_accepted(self):
        self.assertTrue(select("政令で定めるところにより、税率を適用する。" + "あ" * 20))
        self.assertTrue(select("省令で定める。" + "あ" * 10))

    def test_non_delegation_rejected(self):
        self.assertFalse(select("課税標準は、価格とする。" + "あ" * 20))
        self.assertFalse(select("（政令で定める" + "あ" * 20 + "）"))

    def test_kernel_obligations(self):
        impl, spec, tests = modules("BatchX", [("xabc", "uid")])
        self.assertIn("def delegatedApply", impl)
        self.assertIn("theorem authority_required", impl)
        self.assertIn("theorem lower_instrument_required", impl)
        self.assertIn("theorem authority_alone_insufficient", impl)
        self.assertIn("cases a <;> rfl", impl)
        self.assertIn("def specDelegated", spec)
        self.assertIn("theorem agree", spec)


if __name__ == "__main__":
    unittest.main()
