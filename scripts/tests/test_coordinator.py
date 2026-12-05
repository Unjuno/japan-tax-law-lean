"""Coordinator loop tests (Sponsor Directive §3)."""
import importlib.util
import hashlib
import pathlib
import re
import unittest

REPO = pathlib.Path(__file__).resolve().parents[2]


def load(name: str, rel: str):
    spec = importlib.util.spec_from_file_location(name, REPO / rel)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def task(uid: str, law: str = "340AC0000000034", status: str = "NOT_STARTED", **kw):
    if not re.fullmatch(r"NORM\|[0-9a-f]{64}", uid):
        uid = "NORM|" + hashlib.sha256(uid.encode("utf-8")).hexdigest()
    t = {
        "id": uid, "normative_id": uid, "unit_id": uid,
        "law_id": law, "article": "12",
        "revision": law + "_20260101", "enforcement_date": "2026-01-01",
        "status": status, "text": "税率百分の十の規定", "kind": "CONDITION",
        "source_path": "MainProvision/Article#12/Paragraph#1/Sentence#1",
        "source_file": "data/raw/" + law + ".law.json",
        "source_sha256": "a" * 64,
        "dependencies": [], "unhandled_conditions": [], "blockers": [],
        "owner": "", "scope": "COMPUTABLE_SLICE_ONLY", "legal_review": "LEGAL_REVIEW_PENDING",
    }
    t.update(kw)
    return t


class CoordinatorTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.mod = load("coordinator_test", "scripts/ci/coordinator.py")

    def test_loop_order(self):
        self.assertEqual(list(self.mod.LOOP), [
            "INSPECT", "SELECT", "CLAIM", "FORMALIZE", "PROVE", "CHALLENGE",
            "VERIFY", "INTEGRATE", "REPEAT"])

    def test_roles_are_distinct_stages(self):
        self.assertEqual(self.mod.ROLES, ("FORMALIZE", "PROVE", "CHALLENGE", "VERIFY"))

    def test_role_for_missing_axes(self):
        self.assertEqual(self.mod.role_for({}, {}), "FORMALIZE")
        ev = {"source_location": "raw#LawBody/Article:12",
              "independent_spec": "FooSpec.lean", "implementation": "Foo.lean"}
        self.assertEqual(self.mod.role_for({}, ev), "PROVE")
        ev.update({"kernel_proof": "CI success", "proof_scope": "constants",
                   "tests": "kernel-decided"})
        self.assertEqual(self.mod.role_for({}, ev), "CHALLENGE")
        ev.update({"source_correspondence_audit": "scoped", "adversarial_review": "H/T/D/C/U",
                   "boundary_proof": "boundary", "cross_law_proof": "deps=0",
                   "decomposition_audit": "exact"})
        self.assertEqual(self.mod.role_for({}, ev), "VERIFY")

    def test_claims_are_not_assigned_and_blocked_units_do_not_stop_others(self):
        tasks = [task("b"), task("c"), task("d")]
        tasks[0]["status"] = "BLOCKED"
        data = self.mod.run_once(tasks, 2, {tasks[1]["id"]: "agent-2"})
        ids = [a["normative_id"] for a in data["assignments"]]
        self.assertNotIn(tasks[0]["id"], ids)
        self.assertNotIn(tasks[1]["id"], ids)
        self.assertEqual(ids, [tasks[2]["id"]])
        self.assertTrue(data["legal_review_is_not_a_filter"])
        self.assertTrue(data["one_blocked_unit_does_not_stop_others"])

    def test_each_assignment_has_one_role_and_pending_review(self):
        tasks = [task("NORM|1"), task("NORM|2")]
        data = self.mod.run_once(tasks, 2)
        for assignment in data["assignments"]:
            self.assertIn(assignment["role"], self.mod.ROLES)
            self.assertEqual(assignment["legal_review"], "LEGAL_REVIEW_PENDING")
            self.assertTrue(assignment["checklist"])
            source = next(t for t in tasks if t["id"] == assignment["normative_id"])
            self.assertEqual(assignment["source_path"], source["source_path"])
            self.assertEqual(assignment["source_file"], source["source_file"])
            self.assertEqual(assignment["source_sha256"], source["source_sha256"])
            self.assertEqual(assignment["text"], source["text"])
            self.assertEqual(assignment["norm_type"], source["kind"])

    def test_reject_article_representative_id_without_source_unit(self):
        representative_id = "NORM|" + hashlib.sha256(b"article-representative").hexdigest()
        representative = {
            "id": representative_id,
            "normative_id": representative_id,
            "law_id": "502AC0000000025", "article": "6_2",
            "status": "NOT_STARTED", "unit_count": 28,
            "coverage": "COVERED",
        }
        data = self.mod.run_once([representative], 1)
        self.assertEqual(data["assignments"], [])
        self.assertEqual(data["rejected_assignments"][0]["reason"],
                         "SOURCE_UNIT_ID_MISMATCH")

    def test_unhandled_unit_is_reported_but_not_formalized(self):
        item = task("NORM|unhandled", unhandled_conditions=["委任条件"])
        data = self.mod.run_once([item], 1)
        self.assertEqual(data["assignments"], [])
        self.assertEqual(data["rejected_assignments"][0]["reason"],
                         "UNHANDLED_CONDITIONS")

    def test_assignment_id_must_match_source_unit_id(self):
        item = task("source-id", normative_id="NORM|" + hashlib.sha256(b"different-id").hexdigest())
        data = self.mod.run_once([item], 1)
        self.assertEqual(data["assignments"], [])
        self.assertEqual(data["rejected_assignments"][0]["reason"],
                         "SOURCE_UNIT_ID_MISMATCH")

    def test_deterministic(self):
        tasks = [task("NORM|1"), task("NORM|2"), task("NORM|3")]
        a = self.mod.run_once(tasks, 3)
        b = self.mod.run_once(tasks, 3)
        self.assertEqual(a["assignments"], b["assignments"])


if __name__ == "__main__":
    unittest.main()
