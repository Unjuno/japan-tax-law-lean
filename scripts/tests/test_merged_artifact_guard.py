from __future__ import annotations

import importlib.util
import json
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

REPO = Path(__file__).resolve().parents[2]
CI = REPO / "scripts" / "ci"


def load():
    spec = importlib.util.spec_from_file_location("merged_guard", CI / "verify_merged_artifacts.py")
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


g = load()


class TestMergedArtifactGuard(unittest.TestCase):
    def test_real_manifest_is_intact(self):
        self.assertEqual(g.main(), 0)

    @patch.object(g, "GOVERNANCE_PINS", {})
    def test_deleted_artifact_is_detected(self):
        with tempfile.TemporaryDirectory() as td:
            tmp = Path(td)
            p = tmp / "a.lean"
            p.write_text("example : True := by trivial\n", encoding="utf-8")
            old_repo, old_manifest = g.REPO, g.MANIFEST
            try:
                g.REPO = tmp
                g.MANIFEST = tmp / "manifest.json"
                g.MANIFEST.write_text(json.dumps({
                    "schema": 1,
                    "artifacts": {"a.lean": {"sha256": g.sha(p)}},
                }), encoding="utf-8")
                self.assertEqual(g.main(), 0)
                p.unlink()
                self.assertEqual(g.main(), 1)
            finally:
                g.REPO, g.MANIFEST = old_repo, old_manifest

    @patch.object(g, "GOVERNANCE_PINS", {})
    def test_altered_artifact_is_detected(self):
        with tempfile.TemporaryDirectory() as td:
            tmp = Path(td)
            p = tmp / "b.lean"
            p.write_text("def x := 1\n", encoding="utf-8")
            old_repo, old_manifest = g.REPO, g.MANIFEST
            try:
                g.REPO = tmp
                g.MANIFEST = tmp / "manifest.json"
                g.MANIFEST.write_text(json.dumps({
                    "schema": 1,
                    "artifacts": {"b.lean": {"sha256": g.sha(p)}},
                }), encoding="utf-8")
                self.assertEqual(g.main(), 0)
                p.write_text("def x := 2\n", encoding="utf-8")
                self.assertEqual(g.main(), 1)
            finally:
                g.REPO, g.MANIFEST = old_repo, old_manifest


class TestGovernanceGuard(unittest.TestCase):
    def test_required_governance_pins_are_present(self):
        self.assertEqual(set(g.GOVERNANCE_PINS), {
            "AGENTS.md", "docs/SPONSOR_DIRECTIVE_RESUME.md",
            ".github/workflows/lean.yml",
        })
        self.assertEqual(g.governance_problems(g.REPO, g.GOVERNANCE_PINS), [])

    def test_deletion_and_edit_fail_but_crlf_is_equivalent(self):
        with tempfile.TemporaryDirectory() as td:
            repo = Path(td)
            p = repo / "AGENTS.md"
            p.write_bytes(b"policy\n")
            pins = {"AGENTS.md": g.sha(p)}
            self.assertEqual(g.governance_problems(repo, pins), [])
            p.write_bytes(b"policy\r\n")
            self.assertEqual(g.governance_problems(repo, pins), [])
            p.write_bytes(b"changed\n")
            self.assertTrue(g.governance_problems(repo, pins)[0].startswith(
                "ALTERED GOVERNANCE AGENTS.md"))
            p.unlink()
            self.assertEqual(g.governance_problems(repo, pins),
                             ["MISSING GOVERNANCE AGENTS.md"])

    def test_manifest_refresh_cannot_bypass_policy_check(self):
        with tempfile.TemporaryDirectory() as td:
            repo = Path(td)
            p = repo / "AGENTS.md"
            p.write_bytes(b"policy\n")
            pins = {"AGENTS.md": g.sha(p)}
            manifest = repo / "manifest.json"
            original = b'{"schema":1,"artifacts":{}}\n'
            manifest.write_bytes(original)
            p.unlink()
            with patch.object(g, "REPO", repo), \
                 patch.object(g, "MANIFEST", manifest), \
                 patch.object(g, "GOVERNANCE_PINS", pins), \
                 patch.object(g.sys, "argv", ["guard", "--write"]):
                self.assertEqual(g.main(), 1)
            self.assertEqual(manifest.read_bytes(), original)


if __name__ == "__main__":
    unittest.main()
