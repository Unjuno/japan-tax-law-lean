import unittest

from scripts.ci.source_audit_household_correction_floor07_exact_unit import audit


class HouseholdCorrectionFloor07ExactUnitAuditTest(unittest.TestCase):
    def test_source_audit(self):
        self.assertTrue(all(passed for _, passed in audit()))
