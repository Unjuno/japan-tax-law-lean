"""Tests for the forward-application shard pipeline."""
from __future__ import annotations

import unittest
from pathlib import Path

from scripts.ci.batch_apply_sharded_pipeline import impl_src, spec_src, test_src, PHRASE


class TestApplySharded(unittest.TestCase):
    def test_kernel_structure(self):
        impl = impl_src("TestMod", [])
        self.assertIn("def appliesAfterComm (reached covered : Bool)", impl)
        self.assertIn("theorem no_retroactive_application", impl)
        self.assertIn("reached = true ∧ covered = true", impl)
        spec = spec_src("TestMod")
        self.assertIn("if reached then covered else false", spec)
        self.assertNotIn("sorry", spec)

    def test_tests_present(self):
        self.assertIn("appliesAfterComm false true = false", test_src("TestMod"))

    def test_phrase(self):
        self.assertEqual(PHRASE, "適用する")

    def test_review_doc_after_run(self):
        p = Path(__file__).resolve().parents[2] / "docs" / "BATCH_APPLY_SHARDED_REVIEW.md"
        self.assertTrue(p.exists())


if __name__ == "__main__":
    unittest.main()
