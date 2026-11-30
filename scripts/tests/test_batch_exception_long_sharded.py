"""Test that the long-exception shard pipeline writes shards, not the main ledger."""
from __future__ import annotations

import unittest
from pathlib import Path

CI = Path(__file__).resolve().parents[1] / "ci"


class TestExceptionLongSharded(unittest.TestCase):
    def test_uses_evidence_store(self):
        src = (CI / "batch_exception_long_sharded_pipeline.py").read_text(encoding="utf-8")
        self.assertIn("import evidence_store", src)
        self.assertIn("evidence_store.load_units(REPO)", src)
        self.assertIn("evidence_store.append_shard", src)
        self.assertNotIn("EVIDENCE.write_text", src)

    def test_shard_present(self):
        d = Path(__file__).resolve().parents[2] / "data" / "evidence_shards"
        shards = list(d.glob("exception-long-*.json"))
        self.assertTrue(shards, "expected at least one exception-long shard")


if __name__ == "__main__":
    unittest.main()
