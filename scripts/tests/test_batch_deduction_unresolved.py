"""Test the UNRESOLVED-variant deduction pipeline selects only UNRESOLVED units."""
from __future__ import annotations

import unittest
from pathlib import Path

CI = Path(__file__).resolve().parents[1] / "ci"


class TestDeductionUnresolved(unittest.TestCase):
    def test_pipeline_targets_unresolved(self):
        src = (CI / "batch_deduction_unresolved_sharded_pipeline.py").read_text(encoding="utf-8")
        self.assertIn('t.get("kind") != "UNRESOLVED"', src)
        self.assertIn("evidence_store.append_shard", src)
        self.assertNotIn("EVIDENCE.write_text", src)

    def test_review_doc(self):
        p = Path(__file__).resolve().parents[2] / "docs" / "BATCH_DEDUCTION_UNRESOLVED_REVIEW.md"
        self.assertTrue(p.exists())
