from __future__ import annotations

import importlib.util
import json
import sys
import tempfile
import unittest
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
CI = REPO / "scripts" / "ci"
if str(CI) not in sys.path:
    sys.path.insert(0, str(CI))

spec = importlib.util.spec_from_file_location("sel_owner", CI / "task_selector.py")
sel = importlib.util.module_from_spec(spec)
spec.loader.exec_module(sel)
core_spec = importlib.util.spec_from_file_location("core_owner", CI / "normative_core.py")
core = importlib.util.module_from_spec(core_spec)
core_spec.loader.exec_module(core)


class TestOwnerPersistence(unittest.TestCase):
    def test_agent_claim_is_written_to_durable_state(self):
        with tempfile.TemporaryDirectory() as td:
            tmp = Path(td)
            queue = tmp / "task_queue.json"
            unit = {
                "id": "NORM|" + "a" * 64,
                "normative_id": "NORM|" + "a" * 64,
                "law_id": "143AC0000000054",
                "article": "7",
                "kind": "EXCEPTION",
                "unit_id": "NORM|" + "a" * 64,
                "status": core.STATUS_NOT_STARTED,
                "text": "六月以内に限り延長することができる",
                "source_file": "data/raw/test.json",
                "source_sha256": "b" * 64,
                "source_path": "MainProvision/Article#7/Paragraph#1/Sentence#1",
                "dependencies": [],
                "unhandled_conditions": [],
                "obligations": [],
                "owner": "",
                "coverage": {"exact": True, "unique_ids": True},
            }
            queue.write_text(json.dumps({"tasks": [unit]}), encoding="utf-8")
            selector_core = sys.modules["normative_core"]
            old_q, old_argv = sel.QUEUE, sys.argv
            old_ledger = sel.claim_store.LEDGER
            sel.claim_store.LEDGER = tmp / "CLAIMS.json"
            try:
                sel.QUEUE = queue
                sys.argv = ["task_selector.py", "1", "--agent=VERIFY_UNIT"]
                sel.main()
            finally:
                sel.QUEUE, sys.argv = old_q, old_argv
                sel.claim_store.LEDGER = old_ledger
            claims = json.loads((tmp / "CLAIMS.json").read_text(encoding="utf-8"))
            self.assertIn(unit["normative_id"], claims["claims"])
            self.assertEqual(claims["claims"][unit["normative_id"]]["owner"], "VERIFY_UNIT")


if __name__ == "__main__":
    unittest.main()
