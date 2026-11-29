"""Tests for the temporal-ordering shard guard."""
from __future__ import annotations

import unittest

from scripts.ci.batch_temporal_sharded_pipeline import select, modules


class TestTemporalSharded(unittest.TestCase):
    def test_temporal_accepted(self):
        self.assertTrue(select("この法律は、公布の日から起算して一月を経過した日から施行する。" + "あ" * 20))
        self.assertTrue(select("経過措置については、なお従前の例による。" + "あ" * 20))

    def test_non_temporal_rejected(self):
        self.assertFalse(select("課税標準は、価格とする。" + "あ" * 20))
        self.assertFalse(select("（施行期日" + "あ" * 20 + "）"))

    def test_ordering_obligations_present(self):
        impl, spec, tests = modules("BatchX", [("xabc", "uid")])
        self.assertIn("def appliesAt", impl)
        self.assertIn("if newRule then !beforeComm else true", impl)
        self.assertIn("theorem no_retroactivity", impl)
        self.assertIn("theorem old_rule_continues", impl)
        self.assertIn("def specTemporal", spec)
        self.assertIn("theorem agree", spec)
        self.assertNotIn("appliesAt a b", impl)


if __name__ == "__main__":
    unittest.main()
