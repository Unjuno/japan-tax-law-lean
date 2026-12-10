import unittest

from scripts.ci.source_audit_national_tax_appeals_branch_directory import audit


class NationalTaxAppealsBranchDirectorySourceAuditTests(unittest.TestCase):
    def test_all_pinned_article_and_table_checks_pass(self):
        checks = audit()
        self.assertTrue(checks)
        self.assertTrue(all(ok for _, ok in checks), checks)


if __name__ == "__main__":
    unittest.main()
