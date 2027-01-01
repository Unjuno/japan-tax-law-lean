import unittest
from scripts.ci.source_audit_earthquake_special_grant_fy5_row49_net import audit
class FY5Row49SourceAuditTest(unittest.TestCase):
 def test_exact_unit(self): self.assertTrue(all(ok for _,ok in audit()))
if __name__=='__main__': unittest.main()
