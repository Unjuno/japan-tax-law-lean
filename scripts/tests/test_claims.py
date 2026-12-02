#!/usr/bin/env python3
"""Durable atomic claim tests (Sponsor Directive §3)."""
from __future__ import annotations

import datetime as dt
import importlib.util
import json
import tempfile
import unittest
from pathlib import Path

CI = Path(__file__).resolve().parents[1] / "ci"
spec = importlib.util.spec_from_file_location("claims_mod", CI / "claims.py")
claims = importlib.util.module_from_spec(spec)
spec.loader.exec_module(claims)


def future(hours=1):
    return (dt.datetime.now(dt.timezone.utc) + dt.timedelta(hours=hours)).isoformat()


def past(hours=1):
    return (dt.datetime.now(dt.timezone.utc) - dt.timedelta(hours=hours)).isoformat()


class ClaimTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.root = Path(self.tmp.name)
        self.old = (claims.REPO, claims.LEDGER, claims.LOCK)
        claims.REPO = self.root
        claims.LEDGER = self.root / "data" / "CLAIMS.json"
        claims.LOCK = self.root / "data" / ".CLAIMS.lock"
        claims.LEDGER.parent.mkdir(parents=True)

    def tearDown(self):
        claims.REPO, claims.LEDGER, claims.LOCK = self.old
        self.tmp.cleanup()

    def test_atomic_acquire_and_owner_release(self):
        out = claims.acquire("NORM|x", "agent-a", "FORMALIZE", "sha1", future(),
                             ["JapanTaxLaw/X.lean"])
        self.assertTrue(out["ok"])
        self.assertEqual(out["claim"]["generation"], 0)
        blocked = claims.acquire("NORM|x", "agent-b", "PROVE", "sha2", future(), [])
        self.assertFalse(blocked["ok"])
        self.assertEqual(blocked["reason"], "ACTIVE_OTHER_OWNER")
        denied = claims.release("NORM|x", "agent-b")
        self.assertFalse(denied["ok"])
        self.assertEqual(denied["reason"], "NOT_OWNER")
        released = claims.release("NORM|x", "agent-a")
        self.assertTrue(released["ok"])
        self.assertEqual(released["claim"]["generation"], 1)

    def test_expired_without_artifacts_can_be_reassigned(self):
        self.assertTrue(claims.acquire("NORM|y", "old", "FORMALIZE", "s", past(), [])["ok"])
        out = claims.acquire("NORM|y", "new", "PROVE", "s2", future(), [])
        self.assertTrue(out["ok"])
        self.assertEqual(out["claim"]["previous_owner"], "old")
        self.assertEqual(out["claim"]["generation"], 1)

    def test_expired_with_artifacts_is_not_silently_reassigned(self):
        art = self.root / "JapanTaxLaw" / "Y.lean"
        art.parent.mkdir(parents=True)
        art.write_text("def y := 1\n", encoding="utf-8")
        claims.acquire("NORM|z", "old", "FORMALIZE", "s", past(),
                       ["JapanTaxLaw/Y.lean"])
        out = claims.acquire("NORM|z", "new", "PROVE", "s2", future(), [])
        self.assertFalse(out["ok"])
        self.assertEqual(out["reason"], "STALE_ARTIFACT_PRESENT")
        self.assertEqual(out["artifacts"], ["JapanTaxLaw/Y.lean"])
        data = json.loads(claims.LEDGER.read_text(encoding="utf-8"))
        self.assertEqual(data["claims"]["NORM|z"]["status"], "STALE_ARTIFACT_PRESENT")

    def test_active_claims_exclude_expired(self):
        claims.acquire("NORM|a", "a", "FORMALIZE", "s", future(), [])
        claims.acquire("NORM|b", "b", "FORMALIZE", "s", past(), [])
        active = claims.active_claims()
        self.assertEqual(set(active), {"NORM|a"})


if __name__ == "__main__":
    unittest.main()
