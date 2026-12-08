import unittest

from scripts.ci.source_audit_discount_bond_shareholder_refund_art17_para2_item1 import audit


class DiscountBondShareholderRefundArt17Para2Item1SourceAuditTests(unittest.TestCase):
    def test_all_pinned_source_and_model_checks_pass(self):
        checks = audit()
        self.assertTrue(checks)
        self.assertTrue(all(ok for _, ok in checks), checks)


if __name__ == "__main__":
    unittest.main()
