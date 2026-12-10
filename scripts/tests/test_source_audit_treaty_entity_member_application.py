import unittest

from scripts.ci.source_audit_treaty_entity_member_application import audit


class TreatyEntityMemberApplicationSourceAuditTests(unittest.TestCase):
    def test_both_article_2_paragraph_4_sentences_are_pinned(self):
        checks = audit()
        self.assertTrue(checks)
        self.assertTrue(all(ok for _, ok in checks), checks)


if __name__ == "__main__":
    unittest.main()
