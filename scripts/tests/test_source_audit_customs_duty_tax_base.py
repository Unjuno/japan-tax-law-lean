import unittest

from scripts.ci.source_audit_customs_duty_tax_base import audit


class CustomsDutyTaxBaseSourceAuditTests(unittest.TestCase):
    def test_all_pinned_source_and_model_checks_pass(self):
        checks = audit()
        self.assertTrue(checks)
        self.assertTrue(all(ok for _, ok in checks), checks)


if __name__ == "__main__":
    unittest.main()
