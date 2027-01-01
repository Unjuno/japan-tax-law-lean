import importlib.util
import unittest
from pathlib import Path

SCRIPT = Path(__file__).resolve().parents[1] / "ci" / "source_audit_national_tax_funds_year_end_residual.py"
spec = importlib.util.spec_from_file_location("national_tax_funds_residual_audit", SCRIPT)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)


class NationalTaxFundsYearEndResidualAuditTests(unittest.TestCase):
    def test_exact_unit_and_review_boundary(self):
        checks = module.audit()
        self.assertTrue(all(ok for _, ok in checks), "; ".join(label for label, ok in checks if not ok))


if __name__ == "__main__":
    unittest.main(verbosity=2)
