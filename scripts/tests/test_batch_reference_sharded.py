"""Tests for the REFERENCE shard-writing pipeline."""
from __future__ import annotations

import unittest
from pathlib import Path

from scripts.ci.batch_reference_sharded_pipeline import modules, select

CI = Path(__file__).resolve().parents[1] / "ci"


class TestReferenceSharded(unittest.TestCase):
    def test_select(self):
        self.assertTrue(select("前項の規定によるものとする。"))
        self.assertFalse(select("（同条）"))
        self.assertFalse(select("短い"))

    def test_modules_kernel_agreement(self):
        impl, spec, tests = modules("TestBatch", [("x1", "id1"), ("x2", "id2")])
        self.assertIn("def appliesVia (target referenced : Bool) : Bool := target && referenced", impl)
        self.assertIn("theorem requires_both", impl)
        self.assertIn("theorem agree", spec)
        self.assertNotIn("sorry", impl + spec + tests)
        self.assertIn("JapanTaxLaw.TestBatchSpec", tests)

    def test_shard_writing_not_frozen_main(self):
        src = (CI / "batch_reference_sharded_pipeline.py").read_text(encoding="utf-8")
        self.assertIn("evidence_store.append_shard", src)
        self.assertNotIn("EVIDENCE.write_text", src)
        self.assertIn('"kind") != "REFERENCE"', src)


if __name__ == "__main__":
    unittest.main()
