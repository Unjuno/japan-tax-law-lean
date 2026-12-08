"""Regression tests for the exact GiftLand3000sqm source audit."""
import unittest

from scripts.ci.source_audit_gift_land_3000_sqm import audit


class GiftLand3000SqmAuditTests(unittest.TestCase):
    def test_all_source_and_model_checks_pass(self):
        checks = audit()
        self.assertEqual(9, len(checks))
        failed = [name for name, ok in checks if not ok]
        self.assertEqual([], failed, f"failed exact-source checks: {failed}")


if __name__ == "__main__":
    unittest.main()
