import unittest

from scripts.ci.source_audit_earthquake_special_grant_fy8_net_amount import audit


class EarthquakeSpecialGrantFY8NetAmountAuditTests(unittest.TestCase):
    def test_exact_clause_and_floor_model_are_pinned(self):
        checks = audit()
        self.assertEqual(len(checks), 8)
        self.assertTrue(all(passed for _, passed in checks),
                        [label for label, passed in checks if not passed])


if __name__ == "__main__":
    unittest.main()
