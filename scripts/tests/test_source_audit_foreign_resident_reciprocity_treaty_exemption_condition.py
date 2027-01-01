import unittest

from scripts.ci.source_audit_foreign_resident_reciprocity_treaty_exemption_condition import audit


class ForeignResidentReciprocityTreatyConditionAuditTest(unittest.TestCase):
    def test_exact_unit_source_audit(self):
        self.assertTrue(all(passed for _, passed in audit()))


if __name__ == "__main__":
    unittest.main()
