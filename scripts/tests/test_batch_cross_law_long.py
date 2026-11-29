"""Tests for the long-form cross-law guard's range and kernel obligations."""
from __future__ import annotations

import unittest

from scripts.ci.batch_cross_law_long_sharded_pipeline import select, modules


def base(text: str) -> dict:
    return {"status": "NOT_STARTED", "kind": "EXCEPTION", "unhandled_conditions": [],
            "text": text,
            "dependencies": [{"type": "law_article", "law_name": "関税法",
                              "law_id": "329AC0000000061", "article": "第二条",
                              "resolution": "resolved_by_name", "sufficient": True}]}


class TestCrossLawLong(unittest.TestCase):
    def test_long_range_accepted(self):
        self.assertTrue(select(base("關" * 401)))
        self.assertTrue(select(base("關" * 1200)))

    def test_short_and_too_long_rejected(self):
        self.assertFalse(select(base("關" * 400)))
        self.assertFalse(select(base("關" * 1201)))

    def test_insufficient_dependency_rejected(self):
        t = base("關" * 410)
        t["dependencies"] = [{"type": "law_article",
                              "resolution": "unresolved_underdetermined", "sufficient": False}]
        self.assertFalse(select(t))

    def test_kernel_obligations(self):
        impl, spec, tests = modules("BatchX", [("xabc", "uid")])
        self.assertIn("def crossLawApply", impl)
        self.assertIn("theorem requires_both", impl)
        self.assertIn("theorem dependency_required", impl)
        self.assertIn("def specCrossLaw", spec)
        self.assertIn("theorem agree", spec)


if __name__ == "__main__":
    unittest.main()
