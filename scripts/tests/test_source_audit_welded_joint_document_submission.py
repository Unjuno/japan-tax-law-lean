import unittest

from scripts.ci.source_audit_welded_joint_document_submission import audit


class WeldedJointDocumentSubmissionAuditTests(unittest.TestCase):
    def test_exact_effect_unit_and_document_scope_are_pinned(self):
        checks = audit()
        self.assertEqual(len(checks), 8)
        self.assertTrue(all(ok for _, ok in checks),
                        [label for label, ok in checks if not ok])


if __name__ == "__main__":
    unittest.main()
