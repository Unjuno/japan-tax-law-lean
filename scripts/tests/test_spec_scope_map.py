#!/usr/bin/env python3
"""Explicit spec-scope mapping must gate verification (Directive §1.5)."""
from __future__ import annotations

import importlib.util
import json
import unittest
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
CI = REPO / "scripts" / "ci"
spec = importlib.util.spec_from_file_location("ssm", CI / "spec_scope_map.py")
ssm = importlib.util.module_from_spec(spec)
spec.loader.exec_module(ssm)


class ScopeMapTests(unittest.TestCase):
    def test_article_declarations_parsed(self):
        scope = ssm.declared_scope(
            "/-!\nSource: 340AC0000000033\n"
            "Independent restatement of art. 21-7 and 第89条 plus Art. 4-5.\n-/"
        )
        self.assertIn("21_7", scope["articles"])
        self.assertIn("89", scope["articles"])
        self.assertIn("4_5", scope["articles"])
        self.assertEqual(scope["law_ids"], ["340AC0000000033"])

    def test_normative_unit_declaration_parsed(self):
        unit_id = "NORM|" + "a" * 64
        scope = ssm.declared_scope(
            "/-!\nLaw id: 340AC0000000033\n"
            f"Normative unit ID: {unit_id}\nArt. 21-7\n-/"
        )
        self.assertEqual(scope["normative_ids"], [unit_id])
        self.assertEqual(scope["law_ids"], ["340AC0000000033"])

    def test_ministerial_ordinance_law_id_and_revision_parsed(self):
        law_id = "345M50000040017"
        revision = "345M50000040017_20260710_508M60000040048"
        scope = ssm.declared_scope(
            f"/-!\nLaw id: `{law_id}`\nRevision: `{revision}`\n-/")
        self.assertEqual(scope["law_ids"], [law_id])
        self.assertEqual(scope["revisions"], [revision])

    def test_normative_id_match_scopes_exact_unit(self):
        unit_id = "NORM|" + "a" * 64
        scope = {"normative_ids": [unit_id], "law_ids": ["325AC0000000073"]}
        ok, reason = ssm.in_scope(
            {"law_id": "325AC0000000073", "article": "21_7",
             "normative_id": unit_id, "unhandled_conditions": []}, scope)
        self.assertTrue(ok)
        self.assertEqual(reason, "EXPLICIT_NORMATIVE_ID_MATCH")

    def test_normative_id_declaration_rejects_sibling_from_same_article(self):
        declared = "NORM|" + "a" * 64
        sibling = "NORM|" + "b" * 64
        scope = {"normative_ids": [declared], "articles": ["21_7"],
                 "law_ids": ["325AC0000000073"]}
        ok, reason = ssm.in_scope(
            {"law_id": "325AC0000000073", "article": "21_7",
             "normative_id": sibling, "unhandled_conditions": []}, scope)
        self.assertFalse(ok)
        self.assertEqual(reason, "NORMATIVE_ID_NOT_DECLARED")

    def test_normative_id_match_requires_declared_law(self):
        unit_id = "NORM|" + "a" * 64
        ok, reason = ssm.in_scope(
            {"law_id": "325AC0000000073", "article": "21_7",
             "normative_id": unit_id, "unhandled_conditions": []},
            {"normative_ids": [unit_id]})
        self.assertFalse(ok)
        self.assertEqual(reason, "NO_LAW_ID_DECLARATION_IN_SPEC_HEADER")

    def test_malformed_normative_id_does_not_fall_back_to_article_scope(self):
        scope = ssm.declared_scope(
            "/-!\nLaw id: 325AC0000000073\n"
            "Normative unit: not-a-normative-id\nArt. 21-7\n-/"
        )
        ok, reason = ssm.in_scope(
            {"law_id": "325AC0000000073", "article": "21_7",
             "normative_id": "NORM|" + "a" * 64,
             "unhandled_conditions": []}, scope)
        self.assertFalse(ok)
        self.assertEqual(reason, "INVALID_NORMATIVE_ID_DECLARATION")

    def test_task_index_preserves_per_module_match_and_order(self):
        modules = {
            "First": {"law_id": "law-a", "article": "1"},
            "Second": {"law_id": "law-a", "article": "2"},
            "Empty": {"law_id": "law-missing", "article": "1"},
        }
        tasks = [
            {"law_id": "law-a", "article": "1", "normative_id": "unit-1"},
            {"law_id": "law-a", "article": "2", "normative_id": "unit-2"},
            {"law_id": "law-a", "article": "1", "normative_id": "unit-3"},
        ]
        self.assertEqual(
            ssm.group_tasks_by_module(modules, tasks),
            {
                "First": [tasks[0], tasks[2]],
                "Second": [tasks[1]],
                "Empty": [],
            },
        )

    def test_unit_outside_declared_articles_rejected(self):
        scope = {"articles": ["21_7"], "law_ids": ["325AC0000000073"]}
        ok, reason = ssm.in_scope(
            {"law_id": "325AC0000000073", "article": "21_5",
             "unhandled_conditions": []}, scope)
        self.assertFalse(ok)
        self.assertIn("ARTICLE_NOT_DECLARED", reason)

    def test_unit_with_unresolved_conditions_rejected(self):
        scope = {"articles": ["21_7"], "law_ids": ["325AC0000000073"]}
        ok, reason = ssm.in_scope(
            {"law_id": "325AC0000000073", "article": "21_7",
             "unhandled_conditions": ["delegated_fact_unresolved"]}, scope)
        self.assertFalse(ok)
        self.assertEqual(reason, "UNIT_HAS_UNRESOLVED_CONDITIONS")

    def test_explicit_match_accepted(self):
        scope = {"articles": ["21_7"], "law_ids": ["325AC0000000073"]}
        ok, reason = ssm.in_scope(
            {"law_id": "325AC0000000073", "article": "21_7",
             "unhandled_conditions": []}, scope)
        self.assertTrue(ok)
        self.assertEqual(reason, "EXPLICIT_SCOPE_MATCH")

    def test_committed_map_exists_and_has_decisions(self):
        data = json.loads((REPO / "data" / "SPEC_SCOPE_MAP.json").read_text(encoding="utf-8"))
        self.assertGreater(len(data["modules"]), 0)
        self.assertGreater(sum(len(v) for v in data["decisions"].values()), 0)


if __name__ == "__main__":
    unittest.main(verbosity=2)
