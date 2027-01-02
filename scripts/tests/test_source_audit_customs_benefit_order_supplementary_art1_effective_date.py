import unittest

from scripts.ci.source_audit_customs_benefit_order_supplementary_art1_effective_date import audit


class CustomsBenefitOrderSupplementaryArt1EffectiveDateAuditTests(unittest.TestCase):
    def test_exact_clause_and_bounded_scope_are_pinned(self):
        self.assertTrue(all(ok for _, ok in audit()), audit())


if __name__ == "__main__":
    unittest.main()
