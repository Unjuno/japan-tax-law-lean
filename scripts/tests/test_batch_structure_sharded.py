"""Tests for the STRUCTURE shard-writing pipeline."""
from __future__ import annotations

import unittest

from scripts.ci.batch_structure_sharded_pipeline import impl_src, spec_src, test_src, lean_string


class TestStructureSharded(unittest.TestCase):
    def test_lean_string_escaping(self):
        self.assertEqual(lean_string("（x）"), '"（x）"')
        self.assertIn("\\n", lean_string("a\nb"))

    def test_structure_only_kernel(self):
        impl = impl_src("TestMod", "二から五の二まで")
        spec = spec_src("TestMod")
        tests = test_src("TestMod")
        self.assertIn("def label : String :=", impl)
        self.assertIn("theorem label_present", impl)
        self.assertIn("STRUCTURE ONLY" if "STRUCTURE ONLY" in impl else "NOT a norm", impl)
        self.assertIn("theorem agree", spec)
        self.assertNotIn("sorry", impl + spec + tests)
        self.assertIn("JapanTaxLaw.TestModSpec", tests)


if __name__ == "__main__":
    unittest.main()
