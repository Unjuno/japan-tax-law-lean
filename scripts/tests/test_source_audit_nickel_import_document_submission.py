import unittest
from scripts.ci.source_audit_nickel_import_document_submission import audit

class NickelImportDocumentSubmissionAuditTest(unittest.TestCase):
    def test_exact_unit(self):
        self.assertTrue(all(ok for _,ok in audit()))

if __name__=='__main__': unittest.main()
