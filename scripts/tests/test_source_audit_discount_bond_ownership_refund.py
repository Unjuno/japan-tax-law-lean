import unittest

from scripts.ci.source_audit_discount_bond_ownership_refund import audit


class DiscountBondOwnershipRefundSourceAuditTests(unittest.TestCase):
    def test_all_pinned_source_and_model_checks_pass(self):
        checks = audit()
        self.assertTrue(checks)
        self.assertTrue(all(ok for _, ok in checks), checks)


if __name__ == "__main__":
    unittest.main()
