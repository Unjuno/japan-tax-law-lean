import importlib.util
import unittest
from pathlib import Path

SCRIPT = Path(__file__).resolve().parents[1] / "ci" / "source_audit_fy1995_bond_repayment_plan_caption.py"
spec = importlib.util.spec_from_file_location("fy1995_caption_audit", SCRIPT)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)


class FY1995BondRepaymentPlanCaptionAuditTests(unittest.TestCase):
    def test_exact_caption_unit_and_review_boundary(self):
        checks = module.audit()
        self.assertTrue(all(ok for _, ok in checks), "; ".join(label for label, ok in checks if not ok))


if __name__ == "__main__":
    unittest.main(verbosity=2)
