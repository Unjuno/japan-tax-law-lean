#!/usr/bin/env python3
"""Regression tests for attestation-backed verification evidence."""
from __future__ import annotations

import importlib.util
import unittest
from pathlib import Path

CI = Path(__file__).resolve().parents[1] / "ci"


def load():
    spec = importlib.util.spec_from_file_location("ve_mod", CI / "generate_verification_evidence.py")
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


ve = load()


class NumeralTests(unittest.TestCase):
    def test_discount_bond_fraction_domain_boundaries(self):
        tests = """
        example : refundAmount 20 100 40 1 2 proof proof proof = x := by decide
        example : refundAmount 20 100 40 1 1 proof proof proof = x := by decide
        example : refundAmount 20 100 40 0 3 proof proof proof = x := by decide
        """
        cats = ve.boundary_evidence_categories(tests)
        self.assertTrue({"fraction_zero", "fraction_interior", "fraction_upper_endpoint"} <= cats)
        self.assertGreaterEqual(len(cats), 3)

    def test_kanji_conversion(self):
        self.assertEqual(ve.int_to_kanji(12), "十二")
        self.assertEqual(ve.int_to_kanji(2_900_000), "二百九十万")
        self.assertEqual(ve.int_to_kanji(0), "零")
        self.assertEqual(ve.int_to_kanji(2026), "二千二十六")

    def test_oku_grouped_statute_amounts(self):
        # Japanese statutes group large amounts by 億 (10^8): 五十億円 = 5e9.
        self.assertEqual(ve.int_to_kanji(5_000_000_000), "五十億")
        self.assertEqual(ve.int_to_kanji(120_000_000), "一億二千万")
        self.assertEqual(ve._kanji_int("五十億"), 5_000_000_000)
        self.assertEqual(ve._kanji_int("一億二千万"), 120_000_000)
        self.assertIn("五十億", ve.kanji_variants(5_000_000_000))

    def test_decimal_statute_spellings_and_rate_denominator(self):
        self.assertIn("九十・七", ve.kanji_variants(907))
        self.assertIn("六・二四", ve.kanji_variants(624))
        text = "…に百分の九十・七の税率を乗じて計算した金額とする。"
        from fractions import Fraction
        self.assertEqual(ve.parse_statutory_rate(text), Fraction(907, 1000))
        self.assertTrue(ve.source_literals_verified({907, 1000}, text))
        # tenfold/hundredfold denominator errors must not be treated as representational
        self.assertFalse(ve.source_literals_verified({907, 100}, text))
        self.assertFalse(ve.source_literals_verified({907, 10000}, text))
        self.assertFalse(ve.source_literals_verified({908, 1000}, text))
        self.assertFalse(ve.source_literals_verified({907, 1000}, "税率を乗じる。"))
        self.assertEqual(ve.matched_spellings({907}, text), {"907": ["九十・七"]})

    def test_spec_literals_exclude_examples(self):
        text = """
        def specFull : Nat := 2_900_000
        def specMonthly (m : Nat) : Nat := m * 2_900_000 / 12
        example : specMonthly 1 = 241_666 := by decide
        def agreeX : Bool := specFull == 99
        """
        self.assertEqual(ve.spec_literals(text), {2_900_000, 12})

    def test_proven_spec_cap_values_count_as_canonical_boundaries(self):
        spec = """
        def specFirstCap : Nat := 5 * 10 * 10 * 10 * 10 * 10
        def specSecondCap : Nat := 3 * 100 * 10 * 10 * 10 * 10
        theorem spec_caps_verified :
            specFirstCap = 500000 ∧ specSecondCap = 3000000 := by decide
        example : f 499999 = false := by decide
        """
        literals = ve.spec_literals(spec)
        self.assertEqual(literals, {3, 5, 10, 100, 500_000, 3_000_000})
        tests = """
        example : applies 2999999 = false := by decide
        example : applies 3000000 = false := by decide
        example : applies 3000001 = true := by decide
        example : applies 499999 = false := by decide
        example : applies 500000 = true := by decide
        example : applies 500001 = true := by decide
        """
        cats = ve.boundary_evidence_categories(tests, literals)
        self.assertTrue({"threshold_below", "threshold_at", "threshold_above"} <= cats)

    def test_bool_valued_spec_requires_both_cases_for_exhaustive_coverage(self):
        spec = "def specRate (reduced : Bool) : Nat := if reduced then 8 else 10"
        self.assertRegex(spec, r"\(\s*\w+\s*:\s*Bool\s*\)")
        complete = """
        example : rate false = 10 := by decide
        example : rate true = 8 := by decide
        """
        incomplete = "example : rate true = 8 := by decide"
        complete_cats = ve.boundary_evidence_categories(
            complete, {8, 10, 100}, boolean_domain_complete=True)
        incomplete_cats = ve.boundary_evidence_categories(
            incomplete, {8, 10, 100}, boolean_domain_complete=True)
        self.assertIn("boolean_exhaustive", complete_cats)
        self.assertNotIn("boolean_exhaustive", incomplete_cats)

    def test_closed_constant_spec_can_verify_literal_without_fake_boundary(self):
        fixed = """
        def specRateNum : Nat := 90
        def specRateDen : Nat := 100
        def specRate : Nat := specRateNum
        """
        dynamic = "def specRate (period : Nat) : Nat := period * 90 / 100"
        self.assertTrue(ve.closed_constant_spec(fixed))
        self.assertFalse(ve.closed_constant_spec(dynamic))
        tests = """
        example : statutoryRate = 90 := by decide
        example : statutoryRate * rateDen = 90 * 100 := by decide
        example : statutoryRate > 0 := by decide
        example : statutoryRate < rateDen := by decide
        example : statutoryRate + 10 = rateDen := by decide
        """
        cats = ve.boundary_evidence_categories(
            tests, {90, 100}, closed_constant_model=ve.closed_constant_spec(fixed))
        self.assertIn("constant_output", cats)
        self.assertNotIn(
            "constant_output",
            ve.boundary_evidence_categories(
                tests, {90, 100}, closed_constant_model=ve.closed_constant_spec(dynamic)))

    def test_independent_spec_accepts_both_naming_conventions(self):
        impl = "def full : Nat := 2_900_000\n"
        prefix = "def specFull : Nat := 2_900_000\n"
        suffix = "def fullSpec : Nat := 2_900_000\n"
        self.assertTrue(ve.independent_spec_ok(prefix, impl))
        self.assertTrue(ve.independent_spec_ok(suffix, impl))

    def test_agreement_helpers_may_reference_implementation(self):
        impl = "def full : Nat := 2_900_000\n"
        spec = ("def specFull : Nat := 2_900_000\n"
                "def agreeX : Bool := specFull == full\n"
                "example : specFull == full := by decide\n")
        self.assertTrue(ve.independent_spec_ok(spec, impl))

    def test_independent_spec_rejects_circular_definition(self):
        impl = "def full : Nat := 2_900_000\n"
        good = "def specFull : Nat := 2_900_000\ndef agreeX := specFull == full\n"
        bad = "def specFull : Nat := full\n"
        self.assertTrue(ve.independent_spec_ok(good, impl))
        self.assertFalse(ve.independent_spec_ok(bad, impl))

    def test_article_key_from_check_name(self):
        self.assertEqual(ve.article_from_name("地方税法 art. 72の49の14 ↔ X.lean"), "72_49_14")
        self.assertEqual(ve.article_from_name("相続税法 art. 21-5 ↔ Y.lean"), "21_5")


class ArticleResolutionTests(unittest.TestCase):
    def test_kanji_article_labels_become_egov_num_keys(self):
        self.assertEqual(ve.normalize_article("第九条の三の二"), "9_3_2")
        self.assertEqual(ve.normalize_article("第七十条の二の五"), "70_2_5")
        self.assertEqual(ve.normalize_article("第六十六条"), "66")

    def test_ascii_num_keys_are_preserved(self):
        self.assertEqual(ve.normalize_article("72_49_14"), "72_49_14")
        self.assertEqual(ve.normalize_article("21_5"), "21_5")

    def test_kanji_cited_checks_resolve_to_scoped_articles(self):
        mods = ve.checks_by_module()
        for base in ("ListedDividendWithholding", "SpecialGiftRate"):
            info = mods[base]
            self.assertRegex(info["article"], r"^[0-9_]+$", base)
            self.assertGreater(len(ve.scoped_article_text(info["law_id"], info["article"])), 50, base)


class NeedleScopeTests(unittest.TestCase):
    def test_multiple_article_checks_anchor_needles_to_pinned_law(self):
        mods = ve.checks_by_module()
        for base in ("LocalTaxOrderRate77", "LocalTaxInsuranceEstimate"):
            info = mods[base]
            law = ve.law_full_text(info["law_id"])
            self.assertTrue(law)
            self.assertTrue(all(n.replace(" ", "").replace("\u3000", "") in law
                                for n in info["needles"]), base)


class AdversarialReviewTests(unittest.TestCase):
    def test_parallel_review_files_recognise_modules(self):
        mods = ["DelinquencyTax", "UnreportedSurcharge", "GiftAddBack",
                "GiftSpecialDeduction", "GroupLossRatio", "CorporateGroupLossOffset",
                "CorporateLossCarryforward", "DisasterLossDeduction",
                "InheritanceSuccessiveDeduction", "SpousalGiftDeduction",
                "ConsumptionTaxImportBase", "LocalCorporationTaxRate", "LocalIncomeTax",
                "LocalInsuranceDeduction", "SocialInsuranceMutualAidDeduction",
                "LowAlcoholDutySpecialRate", "ResidentialTransferSpecialTax",
                "SpecialMeasuresCasinoRatio", "SpouseSpecialDeduction", "StampDutySpecial91"]
        for m in mods:
            self.assertTrue(ve.review_ok(m, ""), m + " must be recognised from docs/adversarial/")

    def test_individually_labelled_htcu_is_recognised(self):
        import tempfile
        from pathlib import Path
        with tempfile.TemporaryDirectory() as d:
            adv = Path(d) / "docs" / "adversarial" / "review.md"
            adv.parent.mkdir(parents=True, exist_ok=True)
            adv.write_text(
                "### Foo.lean — 法令 第一条\n"
                "独立抽出: 原文 literal.\n 照合 OK\n"
                "H（仮説）... T（検出）... D（判定）... C（解釈）... U（未解決）...\n",
                encoding="utf-8")
            orig = ve.REPO
            try:
                ve.REPO = Path(d)
                self.assertTrue(ve.review_ok("Foo", ""))
            finally:
                ve.REPO = orig

    def test_unrelated_module_is_not_recognised(self):
        self.assertFalse(ve.review_ok("NoSuchModuleEver", ""))


class AttestationTests(unittest.TestCase):
    def test_missing_module_hash_is_rejected(self):
        att = {
            "jobs": {"Build Lean project and check axioms": {"conclusion": "success"}},
            "modules": {},
        }
        self.assertFalse(ve.kernel_attested(att, "NoSuchModule"))

    def test_failed_ci_job_is_rejected(self):
        att = {
            "jobs": {"Build Lean project and check axioms": {"conclusion": "failure"}},
            "modules": {},
        }
        self.assertFalse(ve.kernel_attested(att, "BusinessOwnerDeduction"))

    def test_live_attestation_verifies_business_owner_deduction(self):
        att = ve.load_attestation()
        self.assertTrue(ve.kernel_attested(att, "BusinessOwnerDeduction"))


class LedgerTests(unittest.TestCase):
    def test_all_evidence_references_are_nonempty_and_traceable(self):
        import json
        ledger = json.loads((CI.parents[1] / "data" / "verification_evidence.json").read_text(encoding="utf-8"))
        self.assertTrue(ledger["units"])
        axes = set(next(iter(ledger["units"].values())).keys())
        owned = "scripts/ci/generate_verification_evidence.py:"
        for uid, ev in ledger["units"].items():
            self.assertTrue(uid.startswith("NORM|"))
            for axis in axes:
                self.assertIsInstance(ev.get(axis), str)
                if owned in str(ev.get("source_correspondence_audit", "")):
                    if axis == "adversarial_review" and not ev[axis]:
                        # Technical evidence without a separate reviewer is
                        # retained, but normative_core must cap it at PROVED_SCOPE.
                        import sys
                        sys.path.insert(0, str(CI))
                        import normative_core as core
                        unit = {"id": uid, "blockers": [], "unhandled_conditions": []}
                        status, _ = core.derive_status(unit, ev)
                        self.assertEqual(status, core.STATUS_PROVED_SCOPE)
                    else:
                        self.assertGreater(len(ev[axis]), 10, (uid, axis))


if __name__ == "__main__":
    unittest.main(verbosity=2)
