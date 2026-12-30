import unittest

from scripts.ci.source_audit_hot_dip_galvanized_steel_scope_exception import audit


class HotDipGalvanizedSteelScopeAuditTests(unittest.TestCase):
    def test_exact_source_unit_is_pinned_and_bounded(self):
        self.assertTrue(all(ok for _, ok in audit()))


if __name__ == "__main__":
    unittest.main()
