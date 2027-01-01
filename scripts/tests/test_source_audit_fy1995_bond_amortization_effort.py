import importlib.util
import unittest
from pathlib import Path

SCRIPT = Path(__file__).resolve().parents[1] / "ci" / "source_audit_fy1995_bond_amortization_effort.py"
spec = importlib.util.spec_from_file_location("source_audit_fy1995_bond_amortization_effort", SCRIPT)
audit_module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(audit_module)


class BondAmortizationEffortSourceAudit(unittest.TestCase):
    def test_all_exact_source_and_model_checks_pass(self):
        self.assertTrue(all(ok for _, ok in audit_module.audit()))


if __name__ == "__main__":
    unittest.main()
