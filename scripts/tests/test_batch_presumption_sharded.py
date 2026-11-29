"""Tests for the rebuttable-presumption shard guard."""
from __future__ import annotations

import unittest

from scripts.ci.batch_presumption_sharded_pipeline import select, modules


class TestPresumptionSharded(unittest.TestCase):
    def test_presumption_accepted(self):
        self.assertTrue(select("十分な証拠により損害の事実を推定することができ、政令で定める。"))
        self.assertTrue(select("適正と推定される卸売価格との差額を課する。" + "あ" * 20))

    def test_non_presumption_rejected(self):
        self.assertFalse(select("課税標準は、価格とする。" + "あ" * 20))
        self.assertFalse(select("（推定する" + "あ" * 20 + "）"))

    def test_rebuttal_semantics_present(self):
        impl, spec, tests = modules("BatchX", [("xabc", "uid")])
        self.assertIn("def presumedFrom", impl)
        self.assertIn("evidence && !rebutted", impl)
        self.assertIn("theorem evidence_required", impl)
        self.assertIn("theorem rebuttal_absorbs", impl)
        self.assertIn("theorem rebuttal_blocks", impl)
        self.assertIn("cases e <;> rfl", impl)
        self.assertIn("def specPresumed", spec)
        self.assertIn("theorem agree", spec)


if __name__ == "__main__":
    unittest.main()
