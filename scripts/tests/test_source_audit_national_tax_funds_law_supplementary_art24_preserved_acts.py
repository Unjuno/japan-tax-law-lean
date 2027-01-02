import unittest

from scripts.ci.source_audit_national_tax_funds_law_supplementary_art24_preserved_acts import audit


class NationalTaxFundsLawSupplementaryArt24AuditTests(unittest.TestCase):
    def test_exact_transitional_clause_and_scope_are_pinned(self):
        self.assertTrue(all(ok for _, ok in audit()))


if __name__ == "__main__":
    unittest.main()
