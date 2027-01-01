import unittest

from scripts.ci.source_audit_customs_tariff_art9_para8_additional_duty_cap import audit


class CustomsTariffArt9Para8AdditionalDutyCapAuditTests(unittest.TestCase):
    def test_exact_source_and_bounded_model(self):
        self.assertTrue(all(ok for _, ok in audit()))


if __name__ == "__main__":
    unittest.main()
