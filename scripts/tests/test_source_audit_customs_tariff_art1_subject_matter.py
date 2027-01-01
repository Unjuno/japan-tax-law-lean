import unittest

from scripts.ci.source_audit_customs_tariff_art1_subject_matter import audit


class CustomsTariffArt1SubjectMatterAuditTests(unittest.TestCase):
    def test_exact_source_and_bounded_anchor_vocabulary(self):
        self.assertTrue(all(ok for _, ok in audit()))


if __name__ == "__main__":
    unittest.main()
