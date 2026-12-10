import unittest

from scripts.ci.source_audit_petroleum_gas_partial_refund import audit


class PetroleumGasPartialRefundSourceAuditTests(unittest.TestCase):
    def test_all_pinned_source_and_model_checks_pass(self):
        checks = audit()
        self.assertTrue(checks)
        self.assertTrue(all(ok for _, ok in checks), checks)


if __name__ == "__main__":
    unittest.main()
