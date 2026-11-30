"""Tests for the content-bearing formula shard pipeline."""
from __future__ import annotations

import unittest
from pathlib import Path

CI = Path(__file__).resolve().parents[1] / "ci"


class TestFormulaSharded(unittest.TestCase):
    def test_pipeline_uses_rate_templates_and_dimension(self):
        src = (CI / "batch_formula_sharded_pipeline.py").read_text(encoding="utf-8")
        self.assertIn("DIMENSION: base in yen", src)
        self.assertIn("rate_impl", src)
        self.assertIn("evidence_store.append_shard", src)
        self.assertNotIn("EVIDENCE.write_text", src)

    def test_review_doc_present(self):
        p = Path(__file__).resolve().parents[2] / "docs" / "BATCH_FORMULA_SHARDED_REVIEW.md"
        self.assertTrue(p.exists())


if __name__ == "__main__":
    unittest.main()
