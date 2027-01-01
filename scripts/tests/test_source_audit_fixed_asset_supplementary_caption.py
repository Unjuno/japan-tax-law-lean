import importlib.util
import unittest
from pathlib import Path

SCRIPT = Path(__file__).resolve().parents[1] / "ci" / "source_audit_fixed_asset_supplementary_caption.py"
SPEC = importlib.util.spec_from_file_location("fixed_asset_supplementary_caption_audit", SCRIPT)
MODULE = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(MODULE)


class SourceAuditTests(unittest.TestCase):
    def test_all_exact_source_and_scope_checks_pass(self):
        self.assertTrue(all(ok for _, ok in MODULE.audit()))


if __name__ == "__main__":
    unittest.main()
