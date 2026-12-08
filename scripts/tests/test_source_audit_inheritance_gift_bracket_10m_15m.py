"""Regression tests for the exact gift-tax bracket source audit."""
import unittest

from scripts.ci.source_audit_inheritance_gift_bracket_10m_15m import audit


class InheritanceGiftBracketAuditTests(unittest.TestCase):
    def test_all_pinned_source_and_model_checks_pass(self):
        checks = audit()
        self.assertEqual(10, len(checks))
        failed = [name for name, ok in checks if not ok]
        self.assertEqual([], failed, f"failed exact-source checks: {failed}")


if __name__ == "__main__":
    unittest.main()
