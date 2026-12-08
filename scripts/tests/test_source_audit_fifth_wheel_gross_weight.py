import unittest

from scripts.ci.source_audit_fifth_wheel_gross_weight import audit


class FifthWheelGrossWeightSourceAuditTests(unittest.TestCase):
    def test_all_pinned_source_and_scope_checks_pass(self):
        checks = audit()
        self.assertTrue(checks)
        self.assertTrue(all(ok for _, ok in checks), checks)


if __name__ == "__main__":
    unittest.main()
