"""Tests for dependency-sufficiency selection and the cross-law shard guard."""
from __future__ import annotations

import unittest

from scripts.ci.dependency_gate import is_sufficient, dependencies_satisfied, cross_law_links
from scripts.ci.batch_cross_law_sharded_pipeline import select, modules


class TestDependencyGate(unittest.TestCase):
    def test_insufficient_pointer_rejected(self):
        dep = {"type": "law_article", "resolution": "unresolved_underdetermined",
               "sufficient": False}
        self.assertFalse(is_sufficient(dep))
        self.assertFalse(dependencies_satisfied({"dependencies": [dep]}))

    def test_bare_id_is_not_resolution(self):
        dep = {"type": "law_id_hint", "law_id": "329AC0000000061", "sufficient": True}
        self.assertTrue(is_sufficient(dep))  # generator marked it sufficient
        dep2 = {"type": "law_id_hint", "law_id": "329AC0000000061",
                "resolution": "unresolved_no_name_match", "sufficient": True}
        self.assertFalse(is_sufficient(dep2))

    def test_resolved_links_recorded(self):
        task = {"dependencies": [
            {"type": "law_article", "law_name": "関税法", "law_id": "329AC0000000061",
             "article": "第二条", "enforcement_version": "2026-01-01",
             "resolution": "resolved_by_name", "sufficient": True}]}
        self.assertTrue(dependencies_satisfied(task))
        links = cross_law_links(task)
        self.assertEqual(links[0]["law_id"], "329AC0000000061")
        self.assertEqual(links[0]["article"], "第二条")
        self.assertEqual(links[0]["enforcement_version"], "2026-01-01")


class TestCrossLawGuard(unittest.TestCase):
    def base(self, **kw):
        t = {"status": "NOT_STARTED", "kind": "REFERENCE", "unhandled_conditions": [],
             "text": "この法律は関税法第二条の定義に従うものとする。",
             "dependencies": [{"type": "law_article", "law_name": "関税法",
                               "law_id": "329AC0000000061", "article": "第二条",
                               "resolution": "resolved_by_name", "sufficient": True}]}
        t.update(kw)
        return t

    def test_resolved_dependency_accepted(self):
        self.assertTrue(select(self.base()))

    def test_insufficient_dependency_rejected(self):
        t = self.base(dependencies=[{"type": "law_article",
                                     "resolution": "unresolved_underdetermined",
                                     "sufficient": False}])
        self.assertFalse(select(t))

    def test_unhandled_condition_rejected(self):
        self.assertFalse(select(self.base(unhandled_conditions=["x"])))

    def test_kernel_obligations(self):
        impl, spec, tests = modules("BatchX", [("xabc", "uid")])
        self.assertIn("def crossLawApply", impl)
        self.assertIn("theorem requires_both", impl)
        self.assertIn("theorem dependency_required", impl)
        self.assertIn("cases l <;> rfl", impl)
        self.assertIn("def specCrossLaw", spec)
        self.assertIn("theorem agree", spec)


if __name__ == "__main__":
    unittest.main()
