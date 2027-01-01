import unittest

from scripts.ci.source_audit_consumption_tax_reform_fair_transfer import audit


class ConsumptionTaxReformFairTransferAuditTest(unittest.TestCase):
    def test_exact_unit_source_audit(self):
        self.assertTrue(all(passed for _, passed in audit()))
