import unittest

from scripts.ci.source_audit_inheritance_treaty_purpose_anchors import audit


class InheritanceTreatyPurposeAnchorsAuditTests(unittest.TestCase):
    def test_exact_source_and_bounded_purpose_vocabulary(self):
        self.assertTrue(all(ok for _, ok in audit()))


if __name__ == "__main__":
    unittest.main()
