"""Regression tests for honest scope/evidence attestation fixes (§1.5, §3, §5)."""
from __future__ import annotations

import importlib.util
import unittest
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]


def load(name: str, rel: str):
    spec = importlib.util.spec_from_file_location(name, REPO / rel)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


SSM = load("ssm_under_test", "scripts/ci/spec_scope_map.py")
VE = load("ve_under_test", "scripts/ci/generate_verification_evidence.py")


class MultiBranchArticleTests(unittest.TestCase):
    def test_article_key_keeps_all_branches(self):
        self.assertEqual(SSM.article_key("72の49の14"), "72_49_14")
        self.assertEqual(SSM.article_key("21-7"), "21_7")
        self.assertEqual(SSM.article_key("第三十一条の四"), SSM.core.article_key("第三十一条の四"))

    def test_declared_scope_parses_multiple_branches(self):
        src = "/-!\nSource: 地方税法 art. 72の49の14 and 第21条の3の2\n-/"
        scope = SSM.declared_scope(src)
        self.assertIn("72_49_14", scope["articles"])
        self.assertIn("21_3_2", scope["articles"])


class EvidenceReviewTests(unittest.TestCase):
    def test_universal_agreement_covers_opaque_input_domain(self):
        impl = "def orderCommencementDate (day : DateToken) : DateToken := day"
        spec = "def specOrderCommencementDate (day : DateToken) : DateToken := match day with | x => x"
        tests = ("theorem implementation_agrees_with_spec (day : DateToken) : "
                 "orderCommencementDate day = specOrderCommencementDate day := by\n  rfl")
        result = VE.universal_agreement_coverage(impl, spec, tests)
        self.assertIsNotNone(result)
        self.assertIn("every input", result)

    def test_universal_agreement_requires_both_defined_functions(self):
        impl = "def orderCommencementDate (day : DateToken) : DateToken := day"
        spec = "def specOrderCommencementDate (day : DateToken) : DateToken := day"
        tests = ("theorem bad (day : DateToken) : "
                 "orderCommencementDate day = unpinnedFunction day := by\n  rfl")
        self.assertIsNone(VE.universal_agreement_coverage(impl, spec, tests))

    def test_review_in_independent_doc_is_accepted(self):
        adv = (REPO / "docs/ADVERSARIAL_REVIEW.md").read_text(encoding="utf-8")
        self.assertTrue(
            VE.review_ok("DeemedCapitalGainsCost", adv),
            "a module-specific review in INDEPENDENT_SOURCE_REVIEW.md must count",
        )

    def test_unreviewed_module_is_not_accepted(self):
        adv = (REPO / "docs/ADVERSARIAL_REVIEW.md").read_text(encoding="utf-8")
        self.assertFalse(VE.review_ok("NoSuchModuleEver", adv))

    def test_checks_by_module_uses_canonical_article_keys(self):
        mods = VE.checks_by_module()
        info = mods.get("DeemedCapitalGainsCost")
        self.assertIsNotNone(info)
        self.assertEqual(info["article"], "31_4")

    def test_single_unit_pin_prevents_sibling_paragraph_pollution(self):
        mods = VE.checks_by_module()
        info = mods.get("InterestSplitRate5Pct")
        self.assertIsNotNone(info)
        self.assertEqual(info["normative_id"],
                         "NORM|7e5f5d2a586ff79c2ee3e9c86d120d3180ba67a3d00fd8a4dba9ab376ba02b5a")
        self.assertEqual(info["article"], "71_6")

    def test_pin_named_by_module_without_suffix_is_attestation_mapped(self):
        info = VE.checks_by_module().get("CustomsTariffArt9Para8AdditionalDutyCap")
        self.assertIsNotNone(info)
        self.assertEqual(info["normative_id"],
                         "NORM|c3f5d22aad5ef36addde222444b779649034e7378ed223b90f1f1ce23e523e8a")
        self.assertEqual(info["article"], "9")

    def test_covid_renovation_pin_maps_to_its_module(self):
        info = VE.checks_by_module().get("CovidRenovationNetCostThreshold1M")
        self.assertIsNotNone(info)
        self.assertEqual(info["normative_id"],
                         "NORM|b1fcb66c364f1c254becd34724574c57df6639895e68f044335021589552d4b0")
        self.assertEqual(info["article"], "6_2")

    def test_alcohol_residual_assets_pin_and_review_map_to_module(self):
        info = VE.checks_by_module().get("AlcoholAssociationResidualAssetsDisclosure")
        self.assertIsNotNone(info)
        self.assertEqual(info["normative_id"],
                         "NORM|ab14b30d5118739e78715eaf67f3e0efc869fbae7ef42ecbfccb14370e013833")
        self.assertEqual(info["article"], "10_3")
        review = (REPO / "docs/ADVERSARIAL_REVIEW.md").read_text(encoding="utf-8")
        self.assertTrue(VE.review_ok("AlcoholAssociationResidualAssetsDisclosure", review))


    def test_canonical_module_owns_the_clause(self):
        canonical = VE.canonical_modules()
        uid = ("NORM|7e5f5d2a586ff79c2ee3e9c86d120d3180ba67a3d00fd8a4dba9ab"
               "376ba02b5a")
        self.assertEqual(canonical[uid], "InterestSplitRate5Pct")
        # A less faithful duplicate must not claim this unit.
        self.assertNotEqual(canonical[uid], "LocalInterestTaxRate5")

    def test_tax_savings_penalty_unit_uses_independently_attested_canonical(self):
        uid = "NORM|91349ec2d835e0fe4fdd63ea17f15c1ce9a98c22d91c36f03bea07410596f64e"
        self.assertEqual(VE.canonical_modules()[uid], "TaxSavingsPenaltyCap")
        spec = (REPO / "JapanTaxLaw/TaxSavingsPenaltyCapSpec.lean").read_text(encoding="utf-8")
        self.assertIn("def specPenaltyCap : Nat := 100_000", spec)
        self.assertIn("def specWithin (amount : Nat) : Bool := amount <= specPenaltyCap", spec)

    def test_unfiled_return_surtax_spec_literals_cover_statutory_boundaries(self):
        spec = (REPO / "JapanTaxLaw/UnfiledReturnSurtaxArt66Para3Spec.lean").read_text(encoding="utf-8")
        tests = (REPO / "JapanTaxLaw/UnfiledReturnSurtaxArt66Para3Tests.lean").read_text(encoding="utf-8")
        literals = VE.spec_literals(spec)
        self.assertIn(500_000, literals)
        self.assertIn(3_000_000, literals)
        categories = VE.boundary_evidence_categories(tests, literals)
        self.assertTrue({"threshold_below", "threshold_at", "threshold_above"} <= categories)

    def test_boron_decimal_percent_source_matches_independent_scaled_interval(self):
        pin = __import__("json").loads(
            (REPO / "data/TRANSCRIPTION_PINS/BoronContentInterval.json").read_text(encoding="utf-8"))
        spec = (REPO / "JapanTaxLaw/BoronContentIntervalSpec.lean").read_text(encoding="utf-8")
        bounds = VE.scaled_percentage_bounds(pin["source_text"], pin["source_scale_factor"])
        self.assertEqual(bounds, tuple(pin["source_scaled_bounds"]))
        self.assertEqual(VE.strict_nat_interval_bounds(spec), bounds)
        ok, basis = VE.clause_correspondence(
            VE.spec_literals(spec), pin["source_text"], pin["needles"],
            spec_text=spec, source_scale_factor=pin["source_scale_factor"],
            expected_source_bounds=tuple(pin["source_scaled_bounds"]))
        self.assertTrue(ok)
        self.assertIn("scaled exactly", basis)
        wrong_scale = VE.scaled_percentage_bounds(pin["source_text"], 1_000_000)
        self.assertNotEqual(wrong_scale, bounds)
        self.assertFalse(VE.clause_correspondence(
            VE.spec_literals(spec), pin["source_text"], pin["needles"],
            spec_text=spec, source_scale_factor=1_000_000)[0])
        self.assertFalse(VE.clause_correspondence(
            VE.spec_literals(spec), pin["source_text"], pin["needles"],
            spec_text=spec, source_scale_factor=pin["source_scale_factor"],
            expected_source_bounds=(79, 701))[0])

    def test_boron_proposition_examples_count_as_kernel_boundaries(self):
        spec = (REPO / "JapanTaxLaw/BoronContentIntervalSpec.lean").read_text(encoding="utf-8")
        tests = (REPO / "JapanTaxLaw/BoronContentIntervalTests.lean").read_text(encoding="utf-8")
        categories = VE.boundary_evidence_categories(tests, VE.spec_literals(spec))
        self.assertTrue({"threshold_below", "threshold_at", "threshold_above"} <= categories)

    def test_boron_pin_binds_the_existing_module_to_one_normative_unit(self):
        info = VE.checks_by_module().get("BoronContentInterval")
        self.assertIsNotNone(info)
        self.assertEqual(
            info["normative_id"],
            "NORM|c5eaa95521d1c30970948f12d64e2d1fa30a46cc28bcab61dde374fc8d885b98")
        self.assertEqual(info["source_scale_factor"], 10_000_000)

    def test_petroleum_partial_refund_pin_binds_item_two_exactly(self):
        info = VE.checks_by_module().get("PetroleumGasPartialRefund")
        self.assertIsNotNone(info)
        self.assertEqual(info["article"], "12")
        self.assertEqual(
            info["normative_id"],
            "NORM|fe2d863b549f87eb767896cdecbc67afc5002c4320b6ec8838c6c9b94b25c16b")
        self.assertEqual(
            VE.boundary_evidence_categories(
                (REPO / "JapanTaxLaw/PetroleumGasPartialRefundTests.lean").read_text(encoding="utf-8"),
                VE.spec_literals((REPO / "JapanTaxLaw/PetroleumGasPartialRefundSpec.lean").read_text(encoding="utf-8"))),
            {"zero", "small_input", "saturation"})

    def test_source_snapshot_reads_are_cached_per_law_and_article(self):
        info = VE.checks_by_module()["PetroleumGasPartialRefund"]
        VE._raw_law_snapshot.cache_clear()
        VE._scoped_article_text_cached.cache_clear()
        VE._raw_law_snapshot(info["law_id"])
        VE._raw_law_snapshot(info["law_id"])
        a = VE.scoped_article_text(info["law_id"], info["article"], info["needles"])
        b = VE.scoped_article_text(info["law_id"], info["article"], info["needles"])
        self.assertEqual(a, b)
        self.assertIn(info["needles"][0], a)
        self.assertGreaterEqual(VE._raw_law_snapshot.cache_info().hits, 1)
        self.assertGreaterEqual(VE._scoped_article_text_cached.cache_info().hits, 1)

    def test_source_numeral_match_does_not_use_digits_inside_cross_law_citations(self):
        self.assertFalse(VE.source_literals_verified({6}, "第六十一条の規定"))
        self.assertTrue(VE.source_literals_verified({6}, "六以下のもの"))
        self.assertEqual(VE.matched_spellings({6}, "第六十一条の規定"), {"6": []})

    def test_half_ton_clause_cannot_borrow_six_from_road_vehicle_law_citation(self):
        spec = (REPO / "JapanTaxLaw/HalfTonPassengerCarClassSpec.lean").read_text(encoding="utf-8")
        needle = "車両重量が〇・五トン以下のもの"
        ok, _ = VE.clause_correspondence(
            VE.spec_literals(spec), needle, [needle],
            scoped="車両重量が〇・五トン以下のもの。道路運送車両法第六十一条第三項の規定。")
        self.assertFalse(ok)

    def test_attested_count_increased(self):
        # The dedicated generator gate rebuilds this payload. This regression
        # checks the durable result without redundantly rescanning every law.
        import json
        d = json.loads((REPO / "data/EVIDENCE_GENERATION_AUDIT.json").read_text(encoding="utf-8"))
        self.assertGreaterEqual(len(d["units"]), 9)


if __name__ == "__main__":
    unittest.main()
