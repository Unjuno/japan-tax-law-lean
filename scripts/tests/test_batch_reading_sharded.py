"""Tests for the reading/substitution shard guard."""
from __future__ import annotations

import unittest

from scripts.ci.batch_reading_sharded_pipeline import select, modules


class TestReadingSharded(unittest.TestCase):
    def test_reading_accepted(self):
        self.assertTrue(select("第九項の規定を読み替えて適用する。" + "あ" * 20))
        self.assertTrue(select("同条の規定を準用する。" + "あ" * 10))

    def test_non_reading_rejected(self):
        self.assertFalse(select("課税標準は、価格とする。" + "あ" * 20))
        self.assertFalse(select("（読み替える" + "あ" * 20 + "）"))

    def test_kernel_obligations(self):
        impl, spec, tests = modules("BatchX", [("xabc", "uid")])
        self.assertIn("def readingApply", impl)
        self.assertIn("theorem base_required", impl)
        self.assertIn("theorem substitution_required", impl)
        self.assertIn("theorem substitution_alone_insufficient", impl)
        self.assertIn("cases b <;> rfl", impl)
        self.assertIn("def specReading", spec)
        self.assertIn("theorem agree", spec)
        self.assertNotIn("readingApply a l", impl)


if __name__ == "__main__":
    unittest.main()
