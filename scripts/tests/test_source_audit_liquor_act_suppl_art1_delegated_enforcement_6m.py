import unittest

from scripts.ci.source_audit_liquor_act_suppl_art1_delegated_enforcement_6m import audit


class LiquorActSupplArt1DelegatedEnforcement6MAuditTests(unittest.TestCase):
    def test_exact_source_and_bounded_model(self):
        self.assertTrue(all(ok for _, ok in audit()))


if __name__ == "__main__":
    unittest.main()
