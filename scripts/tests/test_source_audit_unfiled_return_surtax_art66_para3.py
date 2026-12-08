"""Regression tests for the exact Article 66(3) source audit."""
import unittest

from scripts.ci.source_audit_unfiled_return_surtax_art66_para3 import audit


class UnfiledReturnSurtaxArt66Para3AuditTests(unittest.TestCase):
    def test_all_source_and_model_checks_pass(self):
        checks = audit()
        self.assertEqual(9, len(checks))
        failed = [name for name, ok in checks if not ok]
        self.assertEqual([], failed, f"failed exact-source checks: {failed}")


if __name__ == "__main__":
    unittest.main()
