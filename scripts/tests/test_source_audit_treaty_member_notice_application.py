import unittest

from scripts.ci.source_audit_treaty_member_notice_application import audit


class TreatyMemberNoticeApplicationAuditTest(unittest.TestCase):
    def test_exact_unit_source_audit(self):
        self.assertTrue(all(passed for _, passed in audit()))
