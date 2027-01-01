import unittest
from scripts.ci.source_audit_nickel_non_cold_rolling_certificate_issuance import audit
class NickelCertificateAuditTest(unittest.TestCase):
 def test_exact_unit(self): self.assertTrue(all(ok for _,ok in audit()))
if __name__=='__main__': unittest.main()
