"""Tests for the short-EXCEPTION shard-writing pipeline."""
from __future__ import annotations

import unittest
from pathlib import Path

from scripts.ci.batch_exception_sharded_pipeline import modules, select

CI = Path(__file__).resolve().parents[1] / "ci"


class TestExceptionSharded(unittest.TestCase):
    def test_select(self):
        self.assertTrue(select("次の各号を除く。"))
        self.assertTrue(select("ただし、第二号を除く。"))
        self.assertTrue(select("政府は、当該場合を除き、処置をとる。"))
        self.assertFalse(select("（例外規定）"))  # pure parenthetical title
        self.assertFalse(select("短い"))

    def test_modules_kernel_agreement(self):
        impl, spec, tests = modules("TestBatch", [("x1", "id1"), ("x2", "id2")])
        self.assertIn("def outcome (included excluded : Bool) : Bool := included && !excluded", impl)
        self.assertIn("theorem exclusion_absorbs", impl)
        self.assertIn("theorem agree", spec)
        self.assertNotIn("sorry", impl + spec + tests)
        self.assertIn("JapanTaxLaw.TestBatchSpec", tests)

    def test_shard_writing_not_frozen_main(self):
        src = (CI / "batch_exception_sharded_pipeline.py").read_text(encoding="utf-8")
        self.assertIn("evidence_store.append_shard", src)
        self.assertNotIn("EVIDENCE.write_text", src)
        self.assertIn('"kind") != "EXCEPTION"', src)


if __name__ == "__main__":
    unittest.main()
