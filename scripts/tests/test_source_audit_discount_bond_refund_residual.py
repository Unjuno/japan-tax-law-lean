import unittest

from scripts.ci.source_audit_discount_bond_refund_residual import audit


class DiscountBondRefundResidualAuditTests(unittest.TestCase):
    def test_exact_clause_and_rounding_boundary_are_pinned(self):
        checks = audit()
        self.assertEqual(len(checks), 9)
        self.assertTrue(all(ok for _, ok in checks),
                        [label for label, ok in checks if not ok])


if __name__ == "__main__":
    unittest.main()
