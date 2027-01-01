import unittest

from scripts.ci.source_audit_fixed_asset_eval_enforcement_date import audit


class FixedAssetEvalEnforcementDateAuditTests(unittest.TestCase):
    def test_exact_source_and_bounded_model(self):
        failed = [label for label, ok in audit() if not ok]
        self.assertEqual(failed, [])


if __name__ == "__main__":
    unittest.main()
