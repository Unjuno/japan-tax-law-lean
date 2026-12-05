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
    def test_evidence_requires_exact_in_scope_map_decision(self):
        uid = "NORM|" + "a" * 64
        unit = {"normative_id": uid, "law_id": "325AC0000000073",
                "article": "21_7", "kind": "EFFECT"}
        scope_map = {"schema": 2, "decisions": {"RateUnit": [{
            "normative_id": uid, "law_id": "325AC0000000073",
            "article": "21_7", "kind": "EFFECT", "in_scope": True,
            "reason": "EXPLICIT_NORMATIVE_ID_MATCH",
        }]}}
        self.assertEqual(ve.scope_map_allows(scope_map, "RateUnit", unit),
                         (True, "EXPLICIT_NORMATIVE_ID_MATCH"))

    def test_evidence_rejects_out_of_scope_sibling_even_same_article(self):
        allowed = "NORM|" + "a" * 64
        sibling = "NORM|" + "b" * 64
        unit = {"normative_id": sibling, "law_id": "325AC0000000073",
                "article": "21_7", "kind": "EFFECT"}
        scope_map = {"schema": 2, "decisions": {"RateUnit": [{
            "normative_id": allowed, "law_id": "325AC0000000073",
            "article": "21_7", "kind": "EFFECT", "in_scope": True,
        }, {
            "normative_id": sibling, "law_id": "325AC0000000073",
            "article": "21_7", "kind": "EFFECT", "in_scope": False,
            "reason": "NORMATIVE_ID_NOT_DECLARED",
        }]}}
        ok, reason = ve.scope_map_allows(scope_map, "RateUnit", unit)
        self.assertFalse(ok)
        self.assertEqual(reason, "NORMATIVE_ID_NOT_DECLARED")

    def test_evidence_rejects_missing_or_stale_scope_decisions(self):
        uid = "NORM|" + "a" * 64
        unit = {"normative_id": uid, "law_id": "325AC0000000073",
                "article": "21_7", "kind": "EFFECT"}
        self.assertFalse(ve.scope_map_allows(
            {"schema": 2, "decisions": {}}, "RateUnit", unit)[0])
        stale = {"schema": 2, "decisions": {"RateUnit": [{
            "normative_id": uid, "law_id": "325AC0000000073",
            "article": "99", "kind": "EFFECT", "in_scope": True,
        }]}}
        self.assertEqual(ve.scope_map_allows(stale, "RateUnit", unit),
                         (False, "SPEC_SCOPE_MAP_COORDINATE_MISMATCH"))
        self.assertEqual(ve.scope_map_allows(
            {"schema": 1, "decisions": {"RateUnit": []}}, "RateUnit", unit),
            (False, "SPEC_SCOPE_MAP_SCHEMA_UNSUPPORTED"))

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
                    self.assertGreater(len(ev[axis]), 10, (uid, axis))


if __name__ == "__main__":
    unittest.main(verbosity=2)
