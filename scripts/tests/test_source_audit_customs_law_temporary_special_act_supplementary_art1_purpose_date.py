import unittest

from scripts.ci.source_audit_customs_law_temporary_special_act_supplementary_art1_purpose_date import audit


class CustomsLawTemporarySpecialActSupplementaryArt1PurposeDateAuditTests(unittest.TestCase):
    def test_exact_clause_and_bounded_scope_are_pinned(self):
        self.assertTrue(all(ok for _, ok in audit()), audit())


if __name__ == "__main__":
    unittest.main()
