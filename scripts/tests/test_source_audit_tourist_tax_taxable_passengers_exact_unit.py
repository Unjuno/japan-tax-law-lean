import unittest

from scripts.ci.source_audit_tourist_tax_taxable_passengers_exact_unit import audit


class TouristTaxTaxablePassengersExactUnitAuditTests(unittest.TestCase):
    def test_exact_unit_is_bound_to_existing_model(self):
        checks = audit()
        self.assertEqual(len(checks), 8)
        self.assertTrue(all(ok for _, ok in checks),
                        [label for label, ok in checks if not ok])


if __name__ == "__main__":
    unittest.main()
