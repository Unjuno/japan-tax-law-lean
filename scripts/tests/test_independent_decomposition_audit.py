"""Independent decomposition-coverage audit: helper semantics and committed report."""
from __future__ import annotations

import json
import importlib.util
import unittest
from pathlib import Path

CI = Path(__file__).resolve().parents[1] / "ci"
REPO = Path(__file__).resolve().parents[2]

spec = importlib.util.spec_from_file_location(
    "inda", CI / "independent_decomposition_audit.py")
inda = importlib.util.module_from_spec(spec)
spec.loader.exec_module(inda)


class TestIndependentAudit(unittest.TestCase):
    def test_normalization_is_independent_of_core(self):
        self.assertEqual(inda.norm_independent("  a\u3000b\nc\t"), "abc")

    def test_iterative_article_discovery_tracks_provision(self):
        doc = {"law_full_text": {"tag": "Law", "children": [
            {"tag": "MainProvision", "children": [
                {"tag": "Article", "attr": {"Num": "1"}, "children": [
                    {"tag": "ArticleTitle", "children": ["第一条"]}]}]},
            {"tag": "SupplProvision", "children": [
                {"tag": "Article", "attr": {"Num": "1"}, "children": [
                    {"tag": "ArticleTitle", "children": ["附則第一条"]}]}]},
        ]}}
        got = [(scope, num, inda.extract_text(node)) for scope, num, _path, node in inda.article_nodes(doc)]
        self.assertEqual(got, [("MAIN", "1", "第一条"), ("SUPPLEMENTARY", "1", "附則第一条")])

    def test_committed_report_has_no_mismatch(self):
        p = REPO / "data" / "INDEPENDENT_DECOMPOSITION_AUDIT.json"
        data = json.loads(p.read_text(encoding="utf-8"))
        s = data["summary"]
        self.assertEqual(s["mismatch"], 0)
        self.assertEqual(s["exact"], s["groups_compared"])
        self.assertGreater(s["groups_compared"], 0)
        self.assertEqual(data["claim"],
                         "MECHANICAL_EXACT_COVERAGE_ONLY_NOT_SEMANTIC_AUDIT")

    def test_skipped_groups_are_not_counted_as_exact(self):
        data = json.loads((REPO / "data" / "INDEPENDENT_DECOMPOSITION_AUDIT.json").read_text(encoding="utf-8"))
        s = data["summary"]
        self.assertEqual(s["groups_examined"],
                         s["groups_compared"] + s["skipped_ambiguous"]
                         + s["skipped_missing_source"])
        self.assertLessEqual(s["exact"], s["groups_compared"])


if __name__ == "__main__":
    unittest.main()
