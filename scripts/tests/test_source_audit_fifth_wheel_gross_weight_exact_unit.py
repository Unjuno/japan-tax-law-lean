import unittest

from scripts.ci.source_audit_fifth_wheel_gross_weight_exact_unit import audit


class FifthWheelGrossWeightExactUnitAuditTest(unittest.TestCase):
    def test_source_audit(self):
        self.assertTrue(all(passed for _, passed in audit()))
