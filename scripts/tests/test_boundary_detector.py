#!/usr/bin/env python3
"""Tests for genuine boundary-evidence detection (Objective §3)."""
from __future__ import annotations

import importlib.util
import unittest
from pathlib import Path

CI = Path(__file__).resolve().parents[1] / "ci"
spec = importlib.util.spec_from_file_location("ve_bound", CI / "generate_verification_evidence.py")
ve = importlib.util.module_from_spec(spec)
spec.loader.exec_module(ve)


class BoundaryDetectorTests(unittest.TestCase):
    def test_zero_small_and_saturation_are_distinct_categories(self):
        text = """
        example : f 0 5 = 5 := by decide
        example : f 12 5 = 12 := by decide
        example : g 9 9 = 0 := by decide
        """
        cats = ve.boundary_evidence_categories(text)
        self.assertEqual(cats, {"zero", "small_input", "saturation"})

    def test_incidental_large_digits_do_not_count(self):
        text = """
        example : f 1_000_000 850_000 = 150_000 := by decide
        example : f 800_000 900_000 = 0 := by decide
        """
        cats = ve.boundary_evidence_categories(text)
        self.assertNotIn("small_input", cats)
        self.assertIn("saturation", cats)

    def test_rfl_proofs_are_recognised(self):
        text = "example : lowRateNum 0 = 0 := by rfl\n"
        cats = ve.boundary_evidence_categories(text)
        self.assertEqual(cats, {"zero", "saturation"})

    def test_finite_boolean_domain_requires_both_values(self):
        false_only = "example : dutyApplies false = false := rfl\n"
        both = false_only + "example : dutyApplies true = true := by rfl\n"
        self.assertEqual(ve.boundary_evidence_categories(false_only), {"bool_false"})
        self.assertEqual(ve.boundary_evidence_categories(both), {"bool_false", "bool_true"})

    def test_finite_enum_domain_requires_every_constructor(self):
        impl = """
        inductive Subject : Type
          | first
          | second
          | third
        deriving DecidableEq
        def selected (subject : Subject) : Bool := true
        """
        partial = """
        example : selected .first = true := rfl
        example : selected .second = true := by decide
        """
        complete = partial + "example : selected .third = true := rfl\n"
        self.assertIsNone(ve.finite_enum_domain_coverage(impl, partial))
        self.assertEqual(
            ve.finite_enum_domain_coverage(impl, complete),
            "Subject: 3 constructors all kernel-decided",
        )

    def test_article_one_anchor_enum_is_exhaustively_checked(self):
        repo = Path(__file__).resolve().parents[2]
        impl = (repo / "JapanTaxLaw/CustomsTariffArt1SubjectMatter.lean").read_text()
        tests = (repo / "JapanTaxLaw/CustomsTariffArt1SubjectMatterTests.lean").read_text()
        self.assertEqual(
            ve.finite_enum_domain_coverage(impl, tests),
            "SubjectAnchor: 4 constructors all kernel-decided",
        )

    def test_parameterised_constructor_is_not_treated_as_finite(self):
        impl = """
        inductive OpenDomain : Type
          | fixed
          | dynamic (value : Nat)
        deriving DecidableEq
        def selected (subject : OpenDomain) : Bool := true
        """
        tests = "example : selected .fixed = true := rfl\n"
        self.assertIsNone(ve.finite_enum_domain_coverage(impl, tests))

    def test_examples_without_kernel_proof_are_ignored(self):
        text = "example : f 0 = 0 := by\n  omega\n"
        self.assertEqual(ve.boundary_evidence_categories(text), set())

    def test_statutory_threshold_boundary_is_recognised(self):
        # A Bool-valued 60-hour threshold (法人税法施行規則 art. 7): the kernel
        # decides 59 (below), 60 (at) and 61 (above) the statutory literal.
        text = """
        example : meetsAnnualHours 0 = false := by decide
        example : meetsAnnualHours 59 = false := by decide
        example : meetsAnnualHours 60 = true := by decide
        example : meetsAnnualHours 61 = true := by decide
        """
        cats = ve.boundary_evidence_categories(text, [60])
        self.assertEqual(
            cats,
            {"zero", "threshold_below", "threshold_at", "threshold_above"},
        )

    def test_threshold_categories_require_adjacent_to_a_spec_literal(self):
        text = """
        example : f 9 = false := by decide
        example : f 10 = true := by decide
        example : f 11 = true := by decide
        """
        # Without a matching literal, 9/10/11 are not statutory boundaries.
        self.assertNotIn("threshold_at", ve.boundary_evidence_categories(text, [60]))
        # With literal 10 they are genuine boundaries.
        self.assertEqual(
            ve.boundary_evidence_categories(text, [10]),
            {"small_input", "threshold_below", "threshold_at", "threshold_above"},
        )


if __name__ == "__main__":
    unittest.main(verbosity=2)
