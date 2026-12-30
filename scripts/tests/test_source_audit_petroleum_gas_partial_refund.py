import unittest

from scripts.ci.source_audit_petroleum_gas_partial_refund import audit


class PetroleumGasPartialRefundAuditTests(unittest.TestCase):
    def test_exact_item_two_is_pinned_and_fractional(self):
        checks = audit()
        self.assertEqual(len(checks), 10)
        self.assertTrue(all(passed for _, passed in checks),
                        [label for label, passed in checks if not passed])


if __name__ == "__main__":
    unittest.main()
