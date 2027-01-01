import unittest

from scripts.ci.source_audit_alcohol_association_residual_assets_disclosure import audit


class AlcoholAssociationResidualAssetsDisclosureAuditTests(unittest.TestCase):
    def test_exact_source_unit_and_disclosure_scope(self):
        self.assertTrue(all(ok for _, ok in audit()))


if __name__ == "__main__":
    unittest.main()
