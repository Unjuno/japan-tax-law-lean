import unittest

from scripts.ci.source_audit_gasoline_return_net_quantity import audit


class GasolineReturnNetQuantityAuditTests(unittest.TestCase):
    def test_exact_item_three_is_pinned_and_bounded(self):
        checks = audit()
        self.assertEqual(len(checks), 10)
        self.assertTrue(all(passed for _, passed in checks),
                        [label for label, passed in checks if not passed])


if __name__ == "__main__":
    unittest.main()
