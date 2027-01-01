import unittest
from scripts.ci.source_audit_covid_renovation_net_cost_threshold1m import audit
class CovidRenovationThresholdAuditTest(unittest.TestCase):
 def test_exact_unit(self): self.assertTrue(all(ok for _,ok in audit()))
if __name__=='__main__': unittest.main()
