"""Run the Python audit gates on this branch, honestly.

SKIP is never counted as PASS.  Every gate listed in REQUIRED_GATES must be
present and passing; a missing required gate is a FAILURE, not a silent hole.
Optional/phase-gated checks that are genuinely absent print SKIP with an
explicit reason and do not affect the exit status.

This distinction is required by the objective: "registered checks succeeded"
and "all target obligations are complete" are different claims, and a skipped
check must never be reported as a passed one.
"""
import json
import os
import subprocess
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
GATE_RESULTS = REPO / "build" / "gate_results.json"

GATES = [
    ("structural audit tests", ["python", "-m", "unittest", "scripts.tests.test_structural_audit", "-v"], ["scripts/tests/test_structural_audit.py"]),
    ("mutation injection tests", ["python", "-m", "unittest", "scripts.tests.test_mutation_injection", "-v"], ["scripts/tests/test_mutation_injection.py"]),
    ("inventory selection tests", ["python", "-m", "unittest", "scripts.tests.test_inventory_selection", "-v"], ["scripts/tests/test_inventory_selection.py"]),
    ("cross-law consistency tests", ["python", "-m", "unittest", "scripts.tests.test_cross_law", "-v"], ["scripts/tests/test_cross_law.py"]),
    ("revision impact tests", ["python", "-m", "unittest", "scripts.tests.test_revision_impact", "-v"], ["scripts/tests/test_revision_impact.py"]),
    ("normative core (queue/completion) tests", ["python", "-m", "unittest", "scripts.tests.test_normative_core", "-v"], ["scripts/tests/test_normative_core.py"]),
    ("completion gate adversary tests", ["python", "-m", "unittest", "scripts.tests.test_completion_gate_adversary", "-v"], ["scripts/tests/test_completion_gate_adversary.py"]),
    ("completion gate adversarial (full §1 rule set)", ["python", "scripts/ci/completion_gate_adversarial.py"], ["scripts/ci/completion_gate_adversarial.py", "docs/COMPLETION_GATE_ADVERSARIAL.md"]),
    ("task selector computable ranking tests", ["python", "-m", "unittest", "scripts.tests.test_task_selector", "-v"], ["scripts/tests/test_task_selector.py", "scripts/ci/task_selector.py"]),
    ("durable atomic claim tests (Sponsor Directive §3)", ["python", "-m", "unittest", "scripts.tests.test_claims", "-v"], ["scripts/tests/test_claims.py", "scripts/ci/claims.py"]),
    ("durable claim ledger integrity gate (Sponsor Directive §3)", ["python", "scripts/ci/claims.py", "check"], ["scripts/ci/claims.py", "data/CLAIMS.json"]),
    ("gate result provenance tests", ["python", "-m", "unittest", "scripts.tests.test_gate_provenance", "-v"], ["scripts/tests/test_gate_provenance.py", "scripts/ci/completion_gate.py"]),
    ("queue invariant gate regression tests", ["python", "-m", "unittest", "scripts.tests.test_queue_invariants", "-v"], ["scripts/tests/test_queue_invariants.py", "scripts/ci/verify_queue_invariants.py"]),
    ("multi-scoped attestation merge tests", ["python", "-m", "unittest", "scripts.tests.test_multi_scoped_attestation", "-v"], ["scripts/tests/test_multi_scoped_attestation.py"]),
    ("generated ledger input-guard tests", ["python", "-m", "unittest", "scripts.tests.test_generated_ledger_guards", "-v"], ["scripts/tests/test_generated_ledger_guards.py"]),
    ("article-scope D/C decision tests", ["python", "-m", "unittest", "scripts.tests.test_article_scope_decision", "-v"], ["scripts/tests/test_article_scope_decision.py"]),
    ("historical-discovery classification tests", ["python", "-m", "unittest", "scripts.tests.test_historical_discovery", "-v"], ["scripts/tests/test_historical_discovery.py"]),
    ("independent completion-mechanism audit", ["python", "scripts/ci/qa_completion_audit.py"], ["scripts/ci/qa_completion_audit.py"]),
    ("evidence reference resolution audit", ["python", "scripts/ci/audit_evidence_references.py"], ["scripts/ci/audit_evidence_references.py", "docs/EVIDENCE_REFERENCE_AUDIT.md", "data/EVIDENCE_REFERENCE_AUDIT.json"]),
    ("Phase A inventory integrity", ["python", "scripts/law_audit/inventory/validate_inventory.py"], ["scripts/law_audit/inventory/validate_inventory.py"]),
    ("Phase E cross-law pin consistency", ["python", "scripts/law_audit/phase_e/cross_law.py"], ["scripts/law_audit/phase_e/cross_law.py"]),
    ("Phase F revision impact integrity", ["python", "scripts/law_audit/phase_f/revision_impact.py"], ["scripts/law_audit/phase_f/revision_impact.py"]),
    ("Phase B full sweep (325 laws, verified-anomaly gate)", ["python", "scripts/ci/sweep_gate.py"], ["scripts/law_audit/inventory/sweep.py", "scripts/ci/sweep_gate.py"]),
    ("Reference-relation statistics regeneration (Objective §1)", ["python", "scripts/law_audit/inventory/collect_references.py"], ["scripts/law_audit/inventory/collect_references.py"]),
    ("Recursive discovery ledger regeneration gate (Objective §1)", ["python", "scripts/law_audit/inventory/recursive_discovery.py"], ["scripts/law_audit/inventory/recursive_discovery.py", "docs/RECURSIVE_DISCOVERY.md"]),
    ("Recursive discovery law-id resolution tests (Objective §2)", ["python", "-m", "unittest", "scripts.tests.test_recursive_discovery_resolve", "-v"], ["scripts/tests/test_recursive_discovery_resolve.py"]),
    ("Recursive discovery law-id resolution gate (Objective §2)", ["python", "scripts/law_audit/inventory/recursive_discovery_resolve.py"], ["scripts/law_audit/inventory/recursive_discovery_resolve.py", "docs/RECURSIVE_DISCOVERY_RESOLVED.md"]),
    ("Related-law separate-layer acquisition tests (Objective §2)", ["python", "-m", "unittest", "scripts.tests.test_related_law_acquisition", "-v"], ["scripts/tests/test_related_law_acquisition.py", "data/RELATED_LAW_LEDGER.json"]),
    ("Per-law status ledger regeneration gate (Objective §1/§6/§7)", ["python", "scripts/ci/law_status_ledger.py"], ["scripts/ci/law_status_ledger.py", "docs/LAW_STATUS.md"]),
    ("spec-scope mapping regression tests", ["python", "-m", "unittest", "scripts.tests.test_spec_scope_map", "-v"], ["scripts/tests/test_spec_scope_map.py"]),
    ("evidence scope/attestation fixes tests", ["python", "-m", "unittest", "scripts.tests.test_evidence_scope_fixes", "-v"], ["scripts/tests/test_evidence_scope_fixes.py"]),
    ("boundary evidence detector tests", ["python", "-m", "unittest", "scripts.tests.test_boundary_detector", "-v"], ["scripts/tests/test_boundary_detector.py", "scripts/ci/generate_verification_evidence.py"]),
    ("Explicit spec-scope mapping (Directive §1.5)", ["python", "scripts/ci/spec_scope_map.py"], ["scripts/ci/spec_scope_map.py", "data/SPEC_SCOPE_MAP.json"]),
    ("Verification evidence regeneration (Directive §1 evidences FULLY_VERIFIED)", ["python", "scripts/ci/generate_verification_evidence.py"], ["scripts/ci/generate_verification_evidence.py", "data/PROOF_ATTESTATION.json", "data/verification_evidence.json", "data/SPEC_SCOPE_MAP.json"]),
    # The queue must be regenerated BEFORE any gate that reads build/task_queue.json
    # (article_obligations.py reads it). Otherwise a stale or partially written
    # queue makes a correct obligations gate fail with a JSONDecodeError.
    ("Persistent task queue regeneration (Sponsor Directive §3)", ["python", "scripts/ci/task_queue.py"], ["scripts/ci/task_queue.py", "docs/TASK_QUEUE.md"]),
    ("Directive §2 eight-axis ledger tests", ["python", "-m", "unittest", "scripts.tests.test_directive_axes", "-v"], ["scripts/tests/test_directive_axes.py", "scripts/ci/directive_axes.py"]),
    ("Directive §2 eight-axis ledger regeneration", ["python", "scripts/ci/directive_axes.py"], ["scripts/ci/directive_axes.py", "data/DIRECTIVE_AXES.json", "docs/DIRECTIVE_AXES.md"]),
    ("Coordinator loop tests (Sponsor Directive §3)", ["python", "-m", "unittest", "scripts.tests.test_coordinator", "-v"], ["scripts/tests/test_coordinator.py", "scripts/ci/coordinator.py"]),
    ("Coordinator state regeneration gate (Sponsor Directive §3)", ["python", "scripts/ci/coordinator.py", "--check"], ["scripts/ci/coordinator.py", "data/COORDINATOR_STATE.json", "docs/COORDINATOR_STATE.md"]),
    ("normative queue invariants (unique ids, status vocabulary)", ["python", "scripts/ci/verify_queue_invariants.py"], ["scripts/ci/verify_queue_invariants.py"]),
    ("merged verified artifacts retained (no stale-base deletion)", ["python", "scripts/ci/verify_merged_artifacts.py"], ["scripts/ci/verify_merged_artifacts.py", "data/MERGED_ARTIFACT_MANIFEST.json"]),
    ("merged artifact guard tests", ["python", "-m", "unittest", "scripts.tests.test_merged_artifact_guard", "-v"], ["scripts/tests/test_merged_artifact_guard.py"]),
    ("Article verification obligations gate (Objective §4)", ["python", "scripts/ci/article_obligations.py"], ["scripts/ci/article_obligations.py", "docs/ARTICLE_OBLIGATIONS.md"]),
    ("Cross-article rate consistency gate (Objective §5)", ["python", "scripts/law_audit/phase_e/rate_consistency.py"], ["scripts/law_audit/phase_e/rate_consistency.py", "docs/RATE_CONSISTENCY.md"]),

    ("Article-scoped fidelity diagnostic (Sponsor Directive §4)", ["python", "scripts/law_audit/phase_e/article_scope.py"], ["scripts/law_audit/phase_e/article_scope.py", "docs/ARTICLE_SCOPE.md"]),
    # BLOCKED.md must be regenerated BEFORE source_layers.py, which parses its
    # reviewer/ordinance counts; the reverse order consumed a stale input.
    ("BLOCKED backlog ledger regeneration gate (Directive §1 non-blocking)", ["python", "scripts/ci/blocked_ledger.py"], ["scripts/ci/blocked_ledger.py", "docs/BLOCKED.md"]),
    ("Separate source-layer registry (Objective §2)", ["python", "scripts/ci/source_layers.py"], ["scripts/ci/source_layers.py", "docs/SOURCE_LAYERS.md"]),
    ("Source-layer management tests (Directive §1 in-scope backlogs)", ["python", "-m", "unittest", "scripts.tests.test_source_layers", "-v"], ["scripts/tests/test_source_layers.py", "scripts/ci/source_layers.py"]),
    ("In-scope source backlog tests (Directive §1/§5)", ["python", "-m", "unittest", "scripts.tests.test_source_backlog", "-v"], ["scripts/tests/test_source_backlog.py", "scripts/ci/source_backlog.py"]),
    ("In-scope source backlog regeneration gate", ["python", "scripts/ci/source_backlog.py"], ["scripts/ci/source_backlog.py", "data/SOURCE_BACKLOG.json", "docs/SOURCE_BACKLOG.md"]),
    ("Unverified reference candidate layer (Directive §5)", ["python", "scripts/ci/reference_candidates.py"], ["scripts/ci/reference_candidates.py", "data/REFERENCE_NAME_CANDIDATES.json", "docs/REFERENCE_NAME_CANDIDATES.md"]),
    ("Coverage ledger regeneration gate (Objective §4 machine-computed coverage)", ["python", "scripts/ci/coverage_ledger.py"], ["scripts/ci/coverage_ledger.py", "docs/COVERAGE.md"]),
    ("L7 ledger regeneration gate", ["python", "scripts/ci/l7_ledger.py"], ["scripts/ci/l7_ledger.py", "docs/L7_LEDGER.md"]),
    ("L7 per-candidate review-state regeneration gate", ["python", "scripts/ci/l7_candidates.py"], ["scripts/ci/l7_candidates.py", "docs/L7_CANDIDATES_UNREVIEWED.csv"]),
    ("L7 per-candidate H/T/D/C/U tests (Objective §5)", ["python", "-m", "unittest", "scripts.tests.test_l7_htcu", "-v"], ["scripts/tests/test_l7_htcu.py"]),
    ("Candidate H/T/D/C/U ledger gate (Sponsor Directive §5)", ["python", "scripts/ci/candidate_htdcu.py"], ["scripts/ci/candidate_htdcu.py", "docs/CANDIDATE_HTDCU.md"]),
    ("Progress ledger gate (Directive §5: count reductions, not models)", ["python", "scripts/ci/progress_ledger.py"], ["scripts/ci/progress_ledger.py", "docs/PROGRESS_DELTA.md", "data/PROGRESS_HISTORY.json"]),
    ("Gasoline return net quantity exact-unit source audit", ["python", "scripts/ci/source_audit_gasoline_return_net_quantity.py"], ["scripts/ci/source_audit_gasoline_return_net_quantity.py", "data/INVENTORY.json", "data/raw/332CO0000000057_20250401_507CO0000000006.law.json", "JapanTaxLaw/GasolineReturnNetQuantity.lean", "JapanTaxLaw/GasolineReturnNetQuantitySpec.lean", "JapanTaxLaw/GasolineReturnNetQuantityTests.lean", "scripts/ci/transcription_audit.py", "docs/UNIT_GASOLINE_RETURN_NET_QUANTITY.md"]),
    ("Gasoline return net quantity source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_gasoline_return_net_quantity", "-v"], ["scripts/tests/test_source_audit_gasoline_return_net_quantity.py", "scripts/ci/source_audit_gasoline_return_net_quantity.py", "data/INVENTORY.json", "data/raw/332CO0000000057_20250401_507CO0000000006.law.json"]),
    ("Petroleum gas partial refund exact-unit source audit", ["python", "scripts/ci/source_audit_petroleum_gas_partial_refund.py"], ["scripts/ci/source_audit_petroleum_gas_partial_refund.py", "data/INVENTORY.json", "data/raw/341CO0000000005_20250401_507CO0000000006.law.json", "JapanTaxLaw/PetroleumGasPartialRefund.lean", "JapanTaxLaw/PetroleumGasPartialRefundSpec.lean", "JapanTaxLaw/PetroleumGasPartialRefundTests.lean", "scripts/ci/transcription_audit.py", "docs/UNIT_PETROLEUM_GAS_PARTIAL_REFUND.md"]),
    ("Petroleum gas partial refund source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_petroleum_gas_partial_refund", "-v"], ["scripts/tests/test_source_audit_petroleum_gas_partial_refund.py", "scripts/ci/source_audit_petroleum_gas_partial_refund.py", "data/INVENTORY.json", "data/raw/341CO0000000005_20250401_507CO0000000006.law.json"]),
    ("FY8 earthquake special grant net amount exact-unit source audit", ["python", "scripts/ci/source_audit_earthquake_special_grant_fy8_net_amount.py"], ["scripts/ci/source_audit_earthquake_special_grant_fy8_net_amount.py", "data/INVENTORY.json", "data/raw/508M60000008066_20260427_000000000000000.law.json", "JapanTaxLaw/EarthquakeSpecialGrantFY8NetAmount.lean", "JapanTaxLaw/EarthquakeSpecialGrantFY8NetAmountSpec.lean", "JapanTaxLaw/EarthquakeSpecialGrantFY8NetAmountTests.lean", "scripts/ci/transcription_audit.py", "docs/UNIT_EARTHQUAKE_SPECIAL_GRANT_FY8_NET_AMOUNT.md"]),
    ("FY8 earthquake special grant net amount source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_earthquake_special_grant_fy8_net_amount", "-v"], ["scripts/tests/test_source_audit_earthquake_special_grant_fy8_net_amount.py", "scripts/ci/source_audit_earthquake_special_grant_fy8_net_amount.py", "data/INVENTORY.json", "data/raw/508M60000008066_20260427_000000000000000.law.json"]),
    ("Discount-bond refund residual exact-unit source audit", ["python", "scripts/ci/source_audit_discount_bond_refund_residual.py"], ["scripts/ci/source_audit_discount_bond_refund_residual.py", "data/INVENTORY.json", "data/raw/337CO0000000227_20260401_508CO0000000083.law.json", "JapanTaxLaw/DiscountBondRefundResidual.lean", "JapanTaxLaw/DiscountBondRefundResidualSpec.lean", "JapanTaxLaw/DiscountBondRefundResidualTests.lean", "scripts/ci/transcription_audit.py", "docs/UNIT_DISCOUNT_BOND_REFUND_RESIDUAL.md"]),
    ("Discount-bond refund residual source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_discount_bond_refund_residual", "-v"], ["scripts/tests/test_source_audit_discount_bond_refund_residual.py", "scripts/ci/source_audit_discount_bond_refund_residual.py", "data/INVENTORY.json", "data/raw/337CO0000000227_20260401_508CO0000000083.law.json"]),
    ("Tourist-tax taxable passengers exact-unit source audit", ["python", "scripts/ci/source_audit_tourist_tax_taxable_passengers_exact_unit.py"], ["scripts/ci/source_audit_tourist_tax_taxable_passengers_exact_unit.py", "data/INVENTORY.json", "data/raw/430M60000040039_20250401_507M60000040024.law.json", "JapanTaxLaw/TouristTaxTaxablePassengers.lean", "JapanTaxLaw/TouristTaxTaxablePassengersSpec.lean", "JapanTaxLaw/TouristTaxTaxablePassengersTests.lean", "scripts/ci/transcription_audit.py", "docs/UNIT_TOURIST_TAX_TAXABLE_PASSENGERS_3.md"]),
    ("Tourist-tax taxable passengers source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_tourist_tax_taxable_passengers_exact_unit", "-v"], ["scripts/tests/test_source_audit_tourist_tax_taxable_passengers_exact_unit.py", "scripts/ci/source_audit_tourist_tax_taxable_passengers_exact_unit.py", "data/INVENTORY.json", "data/raw/430M60000040039_20250401_507M60000040024.law.json"]),
    ("Fifth-wheel gross weight exact-unit source audit", ["python", "scripts/ci/source_audit_fifth_wheel_gross_weight_exact_unit.py"], ["scripts/ci/source_audit_fifth_wheel_gross_weight_exact_unit.py", "data/INVENTORY.json", "data/raw/346CO0000000275_20230101_504CO0000000195.law.json", "data/TRANSCRIPTION_PINS/FifthWheelGrossWeightExactUnit.json", "JapanTaxLaw/FifthWheelGrossWeight.lean", "JapanTaxLaw/FifthWheelGrossWeightSpec.lean", "JapanTaxLaw/FifthWheelGrossWeightTests.lean", "scripts/ci/transcription_audit.py", "docs/UNIT_FIFTH_WHEEL_GROSS_WEIGHT_5.md"]),
    ("Fifth-wheel gross weight exact-unit source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_fifth_wheel_gross_weight_exact_unit", "-v"], ["scripts/tests/test_source_audit_fifth_wheel_gross_weight_exact_unit.py", "scripts/ci/source_audit_fifth_wheel_gross_weight_exact_unit.py", "data/INVENTORY.json", "data/raw/346CO0000000275_20230101_504CO0000000195.law.json"]),
    ("Household correction 0.7 exact-unit source audit", ["python", "scripts/ci/source_audit_household_correction_floor07_exact_unit.py"], ["scripts/ci/source_audit_household_correction_floor07_exact_unit.py", "data/INVENTORY.json", "data/raw/347M50000008026_20250905_507M60000008091.law.json", "data/TRANSCRIPTION_PINS/HouseholdCorrectionFloor07ExactUnit.json", "JapanTaxLaw/HouseholdCorrectionFloor07.lean", "JapanTaxLaw/HouseholdCorrectionFloor07Spec.lean", "JapanTaxLaw/HouseholdCorrectionFloor07Tests.lean", "scripts/ci/transcription_audit.py", "docs/UNIT_HOUSEHOLD_CORRECTION_FLOOR07_4.md"]),
    ("Household correction 0.7 exact-unit source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_household_correction_floor07_exact_unit", "-v"], ["scripts/tests/test_source_audit_household_correction_floor07_exact_unit.py", "scripts/ci/source_audit_household_correction_floor07_exact_unit.py", "data/INVENTORY.json", "data/raw/347M50000008026_20250905_507M60000008091.law.json"]),
    ("Treaty member notice application exact-unit source audit", ["python", "scripts/ci/source_audit_treaty_member_notice_application.py"], ["scripts/ci/source_audit_treaty_member_notice_application.py", "data/INVENTORY.json", "data/raw/416M60000040025_20250401_507M60000040034.law.json", "data/TRANSCRIPTION_PINS/TreatyMemberNoticeApplication.json", "JapanTaxLaw/TreatyMemberNoticeApplication.lean", "JapanTaxLaw/TreatyMemberNoticeApplicationSpec.lean", "JapanTaxLaw/TreatyMemberNoticeApplicationTests.lean", "scripts/ci/transcription_audit.py", "docs/UNIT_TREATY_MEMBER_NOTICE_APPLICATION_2_4.md", "docs/ADVERSARIAL_TREATY_MEMBER_NOTICE_APPLICATION.md"]),
    ("Treaty member notice application source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_treaty_member_notice_application", "-v"], ["scripts/tests/test_source_audit_treaty_member_notice_application.py", "scripts/ci/source_audit_treaty_member_notice_application.py", "data/INVENTORY.json", "data/raw/416M60000040025_20250401_507M60000040034.law.json"]),
    ("Foreign-resident treaty exemption condition exact-unit source audit", ["python", "scripts/ci/source_audit_foreign_resident_reciprocity_treaty_exemption_condition.py"], ["scripts/ci/source_audit_foreign_resident_reciprocity_treaty_exemption_condition.py", "data/INVENTORY.json", "data/raw/428M60000048005_20260101_506M60000048004.law.json", "data/TRANSCRIPTION_PINS/ForeignResidentReciprocityTreatyExemptionCondition.json", "JapanTaxLaw/ForeignResidentReciprocityTreatyExemptionCondition.lean", "JapanTaxLaw/ForeignResidentReciprocityTreatyExemptionConditionSpec.lean", "JapanTaxLaw/ForeignResidentReciprocityTreatyExemptionConditionTests.lean", "scripts/ci/transcription_audit.py", "docs/adversarial/reviews-foreign-resident-reciprocity-treaty-exemption-condition.md"]),
    ("Foreign-resident treaty exemption condition source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_foreign_resident_reciprocity_treaty_exemption_condition", "-v"], ["scripts/tests/test_source_audit_foreign_resident_reciprocity_treaty_exemption_condition.py", "scripts/ci/source_audit_foreign_resident_reciprocity_treaty_exemption_condition.py", "data/INVENTORY.json", "data/raw/428M60000048005_20260101_506M60000048004.law.json"]),
    ("Nickel import document submission exact-unit source audit", ["python", "scripts/ci/source_audit_nickel_import_document_submission.py"], ["scripts/ci/source_audit_nickel_import_document_submission.py", "data/INVENTORY.json", "data/raw/508CO0000000224_20261031_508CO0000000340.law.json", "data/TRANSCRIPTION_PINS/NickelImportDocumentSubmission.json", "JapanTaxLaw/NickelImportDocumentSubmission.lean", "JapanTaxLaw/NickelImportDocumentSubmissionSpec.lean", "JapanTaxLaw/NickelImportDocumentSubmissionTests.lean", "scripts/ci/transcription_audit.py", "docs/adversarial/reviews-nickel-import-document-submission.md"]),
    ("Nickel import document submission source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_nickel_import_document_submission", "-v"], ["scripts/tests/test_source_audit_nickel_import_document_submission.py", "scripts/ci/source_audit_nickel_import_document_submission.py", "data/INVENTORY.json", "data/raw/508CO0000000224_20261031_508CO0000000340.law.json"]),
    ("COVID renovation net-cost threshold exact-unit source audit", ["python", "scripts/ci/source_audit_covid_renovation_net_cost_threshold1m.py"], ["scripts/ci/source_audit_covid_renovation_net_cost_threshold1m.py", "data/INVENTORY.json", "data/raw/502AC0000000025_20260401_508AC0000000012.law.json", "data/TRANSCRIPTION_PINS/CovidRenovationNetCostThreshold1M.json", "JapanTaxLaw/CovidRenovationNetCostThreshold1M.lean", "JapanTaxLaw/CovidRenovationNetCostThreshold1MSpec.lean", "JapanTaxLaw/CovidRenovationNetCostThreshold1MTests.lean", "scripts/ci/transcription_audit.py", "docs/adversarial/reviews-covid-renovation-net-cost-threshold1m.md"]),
    ("COVID renovation net-cost threshold source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_covid_renovation_net_cost_threshold1m", "-v"], ["scripts/tests/test_source_audit_covid_renovation_net_cost_threshold1m.py", "scripts/ci/source_audit_covid_renovation_net_cost_threshold1m.py", "data/INVENTORY.json", "data/raw/502AC0000000025_20260401_508AC0000000012.law.json"]),
    ("FY5 earthquake special grant row 49 exact-unit source audit", ["python", "scripts/ci/source_audit_earthquake_special_grant_fy5_row49_net.py"], ["scripts/ci/source_audit_earthquake_special_grant_fy5_row49_net.py", "data/INVENTORY.json", "data/raw/505M60000008043_20240426_506M60000008046.law.json", "data/TRANSCRIPTION_PINS/EarthquakeSpecialGrantFY5Row49NetAmount.json", "JapanTaxLaw/EarthquakeSpecialGrantFY5Row49NetAmount.lean", "JapanTaxLaw/EarthquakeSpecialGrantFY5Row49NetAmountSpec.lean", "JapanTaxLaw/EarthquakeSpecialGrantFY5Row49NetAmountTests.lean", "scripts/ci/transcription_audit.py", "docs/adversarial/reviews-earthquake-special-grant-fy5-row49-net.md"]),
    ("FY5 earthquake special grant row 49 source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_earthquake_special_grant_fy5_row49_net", "-v"], ["scripts/tests/test_source_audit_earthquake_special_grant_fy5_row49_net.py", "scripts/ci/source_audit_earthquake_special_grant_fy5_row49_net.py", "data/INVENTORY.json", "data/raw/505M60000008043_20240426_506M60000008046.law.json"]),
    ("Nickel non-cold-rolling certificate issuance exact-unit source audit", ["python", "scripts/ci/source_audit_nickel_non_cold_rolling_certificate_issuance.py"], ["scripts/ci/source_audit_nickel_non_cold_rolling_certificate_issuance.py", "data/INVENTORY.json", "data/raw/508M60000400060_20261031_508M60000400078.law.json", "data/TRANSCRIPTION_PINS/NickelNonColdRollingCertificateIssuance.json", "JapanTaxLaw/NickelNonColdRollingCertificateIssuance.lean", "JapanTaxLaw/NickelNonColdRollingCertificateIssuanceSpec.lean", "JapanTaxLaw/NickelNonColdRollingCertificateIssuanceTests.lean", "scripts/ci/transcription_audit.py", "docs/adversarial/reviews-nickel-non-cold-rolling-certificate-issuance.md"]),
    ("Nickel non-cold-rolling certificate issuance source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_nickel_non_cold_rolling_certificate_issuance", "-v"], ["scripts/tests/test_source_audit_nickel_non_cold_rolling_certificate_issuance.py", "scripts/ci/source_audit_nickel_non_cold_rolling_certificate_issuance.py", "data/INVENTORY.json", "data/raw/508M60000400060_20261031_508M60000400078.law.json"]),
    ("Hot-dip galvanized steel scope exact-unit source audit", ["python", "scripts/ci/source_audit_hot_dip_galvanized_steel_scope_exception.py"], ["scripts/ci/source_audit_hot_dip_galvanized_steel_scope_exception.py", "data/INVENTORY.json", "data/raw/508CO0000000254_20260808_000000000000000.law.json", "data/TRANSCRIPTION_PINS/HotDipGalvanizedSteelScopeException.json", "JapanTaxLaw/HotDipGalvanizedSteelScopeException.lean", "JapanTaxLaw/HotDipGalvanizedSteelScopeExceptionSpec.lean", "JapanTaxLaw/HotDipGalvanizedSteelScopeExceptionTests.lean", "scripts/ci/transcription_audit.py", "docs/adversarial/reviews-hot-dip-galvanized-steel-scope-exception.md"]),
    ("Hot-dip galvanized steel scope source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_hot_dip_galvanized_steel_scope_exception", "-v"], ["scripts/tests/test_source_audit_hot_dip_galvanized_steel_scope_exception.py", "scripts/ci/source_audit_hot_dip_galvanized_steel_scope_exception.py", "data/INVENTORY.json", "data/raw/508CO0000000254_20260808_000000000000000.law.json"]),
    ("Customs Tariff Act Article 9(8)(一) exact-unit source audit", ["python", "scripts/ci/source_audit_customs_tariff_art9_para8_additional_duty_cap.py"], ["scripts/ci/source_audit_customs_tariff_art9_para8_additional_duty_cap.py", "data/INVENTORY.json", "data/raw/143AC0000000054_20260601_508AC0000000005.law.json", "data/TRANSCRIPTION_PINS/CustomsTariffArt9Para8AdditionalDutyCap.json", "JapanTaxLaw/CustomsTariffArt9Para8AdditionalDutyCap.lean", "JapanTaxLaw/CustomsTariffArt9Para8AdditionalDutyCapSpec.lean", "JapanTaxLaw/CustomsTariffArt9Para8AdditionalDutyCapTests.lean", "scripts/ci/transcription_audit.py", "docs/adversarial/reviews-customs-tariff-art9-para8-additional-duty-cap.md"]),
    ("Customs Tariff Act Article 9(8)(一) source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_customs_tariff_art9_para8_additional_duty_cap", "-v"], ["scripts/tests/test_source_audit_customs_tariff_art9_para8_additional_duty_cap.py", "scripts/ci/source_audit_customs_tariff_art9_para8_additional_duty_cap.py", "data/INVENTORY.json", "data/raw/143AC0000000054_20260601_508AC0000000005.law.json"]),
    ("Customs Tariff Act Article 1(1) subject-anchor exact-unit source audit", ["python", "scripts/ci/source_audit_customs_tariff_art1_subject_matter.py"], ["scripts/ci/source_audit_customs_tariff_art1_subject_matter.py", "data/INVENTORY.json", "data/raw/143AC0000000054_20260601_508AC0000000005.law.json", "data/TRANSCRIPTION_PINS/CustomsTariffArt1SubjectMatter.json", "JapanTaxLaw/CustomsTariffArt1SubjectMatter.lean", "JapanTaxLaw/CustomsTariffArt1SubjectMatterSpec.lean", "JapanTaxLaw/CustomsTariffArt1SubjectMatterTests.lean", "scripts/ci/transcription_audit.py", "docs/adversarial/reviews-customs-tariff-art1-subject-matter.md"]),
    ("Customs Tariff Act Article 1(1) subject-anchor source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_customs_tariff_art1_subject_matter", "-v"], ["scripts/tests/test_source_audit_customs_tariff_art1_subject_matter.py", "scripts/ci/source_audit_customs_tariff_art1_subject_matter.py", "data/INVENTORY.json", "data/raw/143AC0000000054_20260601_508AC0000000005.law.json"]),
    ("Inheritance treaty Article 1 purpose-anchor exact-unit source audit", ["python", "scripts/ci/source_audit_inheritance_treaty_purpose_anchors.py"], ["scripts/ci/source_audit_inheritance_treaty_purpose_anchors.py", "data/INVENTORY.json", "data/raw/329AC0000000194_20010106_411AC0000000160.law.json", "data/TRANSCRIPTION_PINS/InheritanceTreatyPurposeAnchors.json", "JapanTaxLaw/InheritanceTreatyPurposeAnchors.lean", "JapanTaxLaw/InheritanceTreatyPurposeAnchorsSpec.lean", "JapanTaxLaw/InheritanceTreatyPurposeAnchorsTests.lean", "scripts/ci/transcription_audit.py", "docs/adversarial/reviews-InheritanceTreatyPurposeAnchors.md"]),
    ("Inheritance treaty Article 1 purpose-anchor source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_inheritance_treaty_purpose_anchors", "-v"], ["scripts/tests/test_source_audit_inheritance_treaty_purpose_anchors.py", "scripts/ci/source_audit_inheritance_treaty_purpose_anchors.py", "data/INVENTORY.json", "data/raw/329AC0000000194_20010106_411AC0000000160.law.json"]),
    ("Liquor Act supplementary article 1 delegated six-month exact-unit source audit", ["python", "scripts/ci/source_audit_liquor_act_suppl_art1_delegated_enforcement_6m.py"], ["scripts/ci/source_audit_liquor_act_suppl_art1_delegated_enforcement_6m.py", "data/INVENTORY.json", "data/raw/328AC0000000007_20250601_504AC0000000068.law.json", "data/TRANSCRIPTION_PINS/LiquorActSupplArt1DelegatedEnforcement6M.lean.json", "JapanTaxLaw/LiquorActSupplArt1DelegatedEnforcement6M.lean", "JapanTaxLaw/LiquorActSupplArt1DelegatedEnforcement6MSpec.lean", "JapanTaxLaw/LiquorActSupplArt1DelegatedEnforcement6MTests.lean", "scripts/ci/transcription_audit.py", "docs/UNIT_LIQUOR_ACT_SUPPL_ART1_DELEGATED_ENFORCEMENT_6M.md", "docs/adversarial/reviews-liquor-act-suppl-art1-delegated-enforcement-6m.md"]),
    ("Liquor Act supplementary article 1 delegated six-month source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_liquor_act_suppl_art1_delegated_enforcement_6m", "-v"], ["scripts/tests/test_source_audit_liquor_act_suppl_art1_delegated_enforcement_6m.py", "scripts/ci/source_audit_liquor_act_suppl_art1_delegated_enforcement_6m.py", "data/INVENTORY.json", "data/raw/328AC0000000007_20250601_504AC0000000068.law.json"]),
    ("Fixed-asset allocation rule commencement exact-unit source audit", ["python", "scripts/ci/source_audit_fixed_asset_eval_enforcement_date.py"], ["scripts/ci/source_audit_fixed_asset_eval_enforcement_date.py", "data/INVENTORY.json", "data/raw/328M50000002091_20240425_506M60000008045.law.json", "data/TRANSCRIPTION_PINS/FixedAssetEvalEnforcementDate.json", "JapanTaxLaw/FixedAssetEvalEnforcementDateExact.lean", "JapanTaxLaw/FixedAssetEvalEnforcementDateExactSpec.lean", "JapanTaxLaw/FixedAssetEvalEnforcementDateExactTests.lean", "scripts/ci/transcription_audit.py", "docs/INDEPENDENT_SOURCE_REVIEW.md", "docs/UNIT_FIXED_ASSET_EVAL_ENFORCEMENT_DATE.md", "docs/adversarial/reviews-fixed-asset-eval-enforcement-date.md"]),
    ("Fixed-asset allocation rule commencement source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_fixed_asset_eval_enforcement_date", "-v"], ["scripts/tests/test_source_audit_fixed_asset_eval_enforcement_date.py", "scripts/ci/source_audit_fixed_asset_eval_enforcement_date.py", "data/INVENTORY.json", "data/raw/328M50000002091_20240425_506M60000008045.law.json"]),
    ("Fixed-asset supplementary caption exact-unit source audit", ["python", "scripts/ci/source_audit_fixed_asset_supplementary_caption.py"], ["scripts/ci/source_audit_fixed_asset_supplementary_caption.py", "data/INVENTORY.json", "data/raw/328M50000002091_20240425_506M60000008045.law.json", "data/TRANSCRIPTION_PINS/FixedAssetEvalSupplementaryCaption.json", "JapanTaxLaw/FixedAssetEvalSupplementaryCaption.lean", "JapanTaxLaw/FixedAssetEvalSupplementaryCaptionSpec.lean", "JapanTaxLaw/FixedAssetEvalSupplementaryCaptionTests.lean", "scripts/ci/transcription_audit.py", "docs/adversarial/reviews-fixed-asset-supplementary-caption.md", "docs/UNIT_FIXED_ASSET_SUPPLEMENTARY_CAPTION.md"]),
    ("Fixed-asset supplementary caption source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_fixed_asset_supplementary_caption", "-v"], ["scripts/tests/test_source_audit_fixed_asset_supplementary_caption.py", "scripts/ci/source_audit_fixed_asset_supplementary_caption.py", "data/INVENTORY.json", "data/raw/328M50000002091_20240425_506M60000008045.law.json"]),
    ("Alcohol association residual-assets disclosure exact-unit source audit", ["python", "scripts/ci/source_audit_alcohol_association_residual_assets_disclosure.py"], ["scripts/ci/source_audit_alcohol_association_residual_assets_disclosure.py", "data/INVENTORY.json", "data/raw/328M50000040011_20260901_506M60000040032.law.json", "data/TRANSCRIPTION_PINS/AlcoholAssociationResidualAssetsDisclosure.json", "JapanTaxLaw/AlcoholAssociationResidualAssetsDisclosure.lean", "JapanTaxLaw/AlcoholAssociationResidualAssetsDisclosureSpec.lean", "JapanTaxLaw/AlcoholAssociationResidualAssetsDisclosureTests.lean", "scripts/ci/transcription_audit.py", "docs/adversarial/reviews-alcohol-association-residual-assets-disclosure.md"]),
    ("Alcohol association residual-assets disclosure source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_alcohol_association_residual_assets_disclosure", "-v"], ["scripts/tests/test_source_audit_alcohol_association_residual_assets_disclosure.py", "scripts/ci/source_audit_alcohol_association_residual_assets_disclosure.py", "data/INVENTORY.json", "data/raw/328M50000040011_20260901_506M60000040032.law.json"]),
    ("Consumption-tax reform fair-transfer exact-unit source audit", ["python", "scripts/ci/source_audit_consumption_tax_reform_fair_transfer.py"], ["scripts/ci/source_audit_consumption_tax_reform_fair_transfer.py", "data/INVENTORY.json", "data/raw/424AC0000000068_20250401_506AC0000000046.law.json", "data/TRANSCRIPTION_PINS/ConsumptionTaxReformFairTransfer.json", "JapanTaxLaw/ConsumptionTaxReformFairTransfer.lean", "JapanTaxLaw/ConsumptionTaxReformFairTransferSpec.lean", "JapanTaxLaw/ConsumptionTaxReformFairTransferTests.lean", "scripts/ci/transcription_audit.py", "docs/adversarial/reviews-consumption-tax-reform-fair-transfer.md"]),
    ("Consumption-tax reform fair-transfer source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_consumption_tax_reform_fair_transfer", "-v"], ["scripts/tests/test_source_audit_consumption_tax_reform_fair_transfer.py", "scripts/ci/source_audit_consumption_tax_reform_fair_transfer.py", "data/INVENTORY.json", "data/raw/424AC0000000068_20250401_506AC0000000046.law.json"]),
    ("Welded-joint document submission exact-unit source audit", ["python", "scripts/ci/source_audit_welded_joint_document_submission.py"], ["scripts/ci/source_audit_welded_joint_document_submission.py", "data/INVENTORY.json", "data/raw/429CO0000000324_20180331_430CO0000000121.law.json", "JapanTaxLaw/WeldedJointDocumentSubmission.lean", "JapanTaxLaw/WeldedJointDocumentSubmissionSpec.lean", "JapanTaxLaw/WeldedJointDocumentSubmissionTests.lean", "scripts/ci/transcription_audit.py", "docs/UNIT_WELDED_JOINT_DOCUMENT_SUBMISSION.md"]),
    ("Welded-joint document submission source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_welded_joint_document_submission", "-v"], ["scripts/tests/test_source_audit_welded_joint_document_submission.py", "scripts/ci/source_audit_welded_joint_document_submission.py", "data/INVENTORY.json", "data/raw/429CO0000000324_20180331_430CO0000000121.law.json"]),
    ("FY1995 bond amortization-effort exact-unit source audit", ["python", "scripts/ci/source_audit_fy1995_bond_amortization_effort.py"], ["scripts/ci/source_audit_fy1995_bond_amortization_effort.py", "data/INVENTORY.json", "data/raw/408AC0000000002_19960223_000000000000000.law.json", "data/TRANSCRIPTION_PINS/FY1995BondAmortizationEffort.json", "JapanTaxLaw/FY1995BondAmortizationEffort.lean", "JapanTaxLaw/FY1995BondAmortizationEffortSpec.lean", "JapanTaxLaw/FY1995BondAmortizationEffortTests.lean", "scripts/ci/transcription_audit.py", "docs/INDEPENDENT_SOURCE_REVIEW.md", "docs/UNIT_FY1995_BOND_AMORTIZATION_EFFORT.md", "docs/adversarial/reviews-fy1995-bond-amortization-effort.md"]),
    ("FY1995 bond amortization-effort source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_fy1995_bond_amortization_effort", "-v"], ["scripts/tests/test_source_audit_fy1995_bond_amortization_effort.py", "scripts/ci/source_audit_fy1995_bond_amortization_effort.py", "data/INVENTORY.json", "data/raw/408AC0000000002_19960223_000000000000000.law.json"]),
    ("FY1995 bond repayment-plan exact-unit source audit", ["python", "scripts/ci/source_audit_fy1995_bond_repayment_plan.py"], ["scripts/ci/source_audit_fy1995_bond_repayment_plan.py", "data/INVENTORY.json", "data/raw/408AC0000000002_19960223_000000000000000.law.json", "data/TRANSCRIPTION_PINS/FY1995BondRepaymentPlan.json", "JapanTaxLaw/FY1995BondRepaymentPlan.lean", "JapanTaxLaw/FY1995BondRepaymentPlanSpec.lean", "JapanTaxLaw/FY1995BondRepaymentPlanTests.lean", "scripts/ci/transcription_audit.py", "docs/INDEPENDENT_SOURCE_REVIEW.md", "docs/UNIT_FY1995_BOND_REPAYMENT_PLAN.md", "docs/adversarial/reviews-fy1995-bond-repayment-plan.md"]),
    ("FY1995 bond repayment-plan source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_fy1995_bond_repayment_plan", "-v"], ["scripts/tests/test_source_audit_fy1995_bond_repayment_plan.py", "scripts/ci/source_audit_fy1995_bond_repayment_plan.py", "data/INVENTORY.json", "data/raw/408AC0000000002_19960223_000000000000000.law.json"]),
    ("FY1995 bond repayment-plan caption exact-unit source audit", ["python", "scripts/ci/source_audit_fy1995_bond_repayment_plan_caption.py"], ["scripts/ci/source_audit_fy1995_bond_repayment_plan_caption.py", "data/INVENTORY.json", "data/raw/408AC0000000002_19960223_000000000000000.law.json", "data/TRANSCRIPTION_PINS/FY1995BondRepaymentPlanCaption.json", "JapanTaxLaw/FY1995BondRepaymentPlanCaption.lean", "JapanTaxLaw/FY1995BondRepaymentPlanCaptionSpec.lean", "JapanTaxLaw/FY1995BondRepaymentPlanCaptionTests.lean", "scripts/ci/transcription_audit.py", "docs/UNIT_FY1995_BOND_REPAYMENT_PLAN_CAPTION.md", "docs/adversarial/reviews-fy1995-bond-repayment-plan-caption.md"]),
    ("FY1995 bond repayment-plan caption source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_fy1995_bond_repayment_plan_caption", "-v"], ["scripts/tests/test_source_audit_fy1995_bond_repayment_plan_caption.py", "scripts/ci/source_audit_fy1995_bond_repayment_plan_caption.py", "data/INVENTORY.json", "data/raw/408AC0000000002_19960223_000000000000000.law.json"]),
    ("National tax funds year-end residual exact-unit source audit", ["python", "scripts/ci/source_audit_national_tax_funds_year_end_residual.py"], ["scripts/ci/source_audit_national_tax_funds_year_end_residual.py", "data/INVENTORY.json", "data/raw/329M50000040039_20260924_508M60000040059.law.json", "data/TRANSCRIPTION_PINS/NationalTaxFundsYearEndResidual.json", "JapanTaxLaw/NationalTaxFundsYearEndResidual.lean", "JapanTaxLaw/NationalTaxFundsYearEndResidualSpec.lean", "JapanTaxLaw/NationalTaxFundsYearEndResidualTests.lean", "scripts/ci/transcription_audit.py", "docs/UNIT_NATIONAL_TAX_FUNDS_YEAR_END_RESIDUAL.md", "docs/adversarial/reviews-national-tax-funds-year-end-residual.md"]),
    ("National tax funds year-end residual source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_national_tax_funds_year_end_residual", "-v"], ["scripts/tests/test_source_audit_national_tax_funds_year_end_residual.py", "scripts/ci/source_audit_national_tax_funds_year_end_residual.py", "data/INVENTORY.json", "data/raw/329M50000040039_20260924_508M60000040059.law.json"]),
    ("National tax funds supplementary Article 24 preserved-acts exact-unit source audit", ["python", "scripts/ci/source_audit_national_tax_funds_law_supplementary_art24_preserved_acts.py"], ["scripts/ci/source_audit_national_tax_funds_law_supplementary_art24_preserved_acts.py", "data/INVENTORY.json", "data/raw/329AC0000000036_20240101_431AC0000000003.law.json", "data/TRANSCRIPTION_PINS/NationalTaxFundsLawSupplementaryArt24PreservedActs.json", "JapanTaxLaw/NationalTaxFundsLawSupplementaryArt24PreservedActs.lean", "JapanTaxLaw/NationalTaxFundsLawSupplementaryArt24PreservedActsSpec.lean", "JapanTaxLaw/NationalTaxFundsLawSupplementaryArt24PreservedActsTests.lean", "scripts/ci/transcription_audit.py", "docs/UNIT_NATIONAL_TAX_FUNDS_LAW_SUPPLEMENTARY_ART24_PRESERVED_ACTS.md", "docs/adversarial/reviews-national-tax-funds-law-supplementary-art24-preserved-acts.md"]),
    ("National tax funds supplementary Article 24 preserved-acts source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_national_tax_funds_law_supplementary_art24_preserved_acts", "-v"], ["scripts/tests/test_source_audit_national_tax_funds_law_supplementary_art24_preserved_acts.py", "scripts/ci/source_audit_national_tax_funds_law_supplementary_art24_preserved_acts.py", "data/INVENTORY.json", "data/raw/329AC0000000036_20240101_431AC0000000003.law.json"]),
    ("Customs temporary special act supplementary Article 1 designated-date exact-unit source audit", ["python", "scripts/ci/source_audit_customs_law_temporary_special_act_supplementary_art1_purpose_date.py"], ["scripts/ci/source_audit_customs_law_temporary_special_act_supplementary_art1_purpose_date.py", "data/INVENTORY.json", "data/raw/329AC0000000112_20250601_504AC0000000068.law.json", "data/TRANSCRIPTION_PINS/CustomsLawTemporarySpecialActSupplementaryArt1PurposeDate.json", "JapanTaxLaw/CustomsLawTemporarySpecialActSupplementaryArt1PurposeDate.lean", "JapanTaxLaw/CustomsLawTemporarySpecialActSupplementaryArt1PurposeDateSpec.lean", "JapanTaxLaw/CustomsLawTemporarySpecialActSupplementaryArt1PurposeDateTests.lean", "scripts/ci/transcription_audit.py", "docs/UNIT_CUSTOMS_LAW_TEMPORARY_SPECIAL_ACT_SUPPLEMENTARY_ART1_PURPOSE_DATE.md", "docs/adversarial/reviews-customs-law-temporary-special-act-supplementary-art1-purpose-date.md"]),
    ("Customs temporary special act supplementary Article 1 designated-date source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_customs_law_temporary_special_act_supplementary_art1_purpose_date", "-v"], ["scripts/tests/test_source_audit_customs_law_temporary_special_act_supplementary_art1_purpose_date.py", "scripts/ci/source_audit_customs_law_temporary_special_act_supplementary_art1_purpose_date.py", "data/INVENTORY.json", "data/raw/329AC0000000112_20250601_504AC0000000068.law.json"]),
    ("Local volatile oil tax order supplementary Article 1 effective-date exact-unit source audit", ["python", "scripts/ci/source_audit_local_volatile_oil_tax_order_supplementary_art1_effective_date.py"], ["scripts/ci/source_audit_local_volatile_oil_tax_order_supplementary_art1_effective_date.py", "data/INVENTORY.json", "data/raw/330CO0000000151_20241001_506CO0000000148.law.json", "data/TRANSCRIPTION_PINS/LocalVolatileOilTaxOrderSupplementaryArt1EffectiveDate.json", "JapanTaxLaw/LocalVolatileOilTaxOrderSupplementaryArt1EffectiveDate.lean", "JapanTaxLaw/LocalVolatileOilTaxOrderSupplementaryArt1EffectiveDateSpec.lean", "JapanTaxLaw/LocalVolatileOilTaxOrderSupplementaryArt1EffectiveDateTests.lean", "scripts/ci/transcription_audit.py", "docs/UNIT_LOCAL_VOLATILE_OIL_TAX_ORDER_SUPPLEMENTARY_ART1_EFFECTIVE_DATE.md", "docs/adversarial/reviews-local-volatile-oil-tax-order-supplementary-art1-effective-date.md"]),
    ("Local volatile oil tax order supplementary Article 1 effective-date source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_local_volatile_oil_tax_order_supplementary_art1_effective_date", "-v"], ["scripts/tests/test_source_audit_local_volatile_oil_tax_order_supplementary_art1_effective_date.py", "scripts/ci/source_audit_local_volatile_oil_tax_order_supplementary_art1_effective_date.py", "data/INVENTORY.json", "data/raw/330CO0000000151_20241001_506CO0000000148.law.json"]),
    ("Customs benefit order supplementary Article 1 effective-date exact-unit source audit", ["python", "scripts/ci/source_audit_customs_benefit_order_supplementary_art1_effective_date.py"], ["scripts/ci/source_audit_customs_benefit_order_supplementary_art1_effective_date.py", "data/INVENTORY.json", "data/MODEL_DISAMBIGUATION.json", "data/raw/330CO0000000237_20250401_507CO0000000141.law.json", "data/TRANSCRIPTION_PINS/CustomsBenefitOrderSupplementaryArt1EffectiveDate.json", "JapanTaxLaw/CustomsBenefitOrderSupplementaryArt1EffectiveDate.lean", "JapanTaxLaw/CustomsBenefitOrderSupplementaryArt1EffectiveDateSpec.lean", "JapanTaxLaw/CustomsBenefitOrderSupplementaryArt1EffectiveDateTests.lean", "scripts/ci/transcription_audit.py", "docs/UNIT_CUSTOMS_BENEFIT_ORDER_SUPPLEMENTARY_ART1_EFFECTIVE_DATE.md", "docs/adversarial/reviews-customs-benefit-order-supplementary-art1-effective-date.md"]),
    ("Customs benefit order supplementary Article 1 effective-date source-audit tests", ["python", "-m", "unittest", "scripts.tests.test_source_audit_customs_benefit_order_supplementary_art1_effective_date", "-v"], ["scripts/tests/test_source_audit_customs_benefit_order_supplementary_art1_effective_date.py", "scripts/ci/source_audit_customs_benefit_order_supplementary_art1_effective_date.py", "data/INVENTORY.json", "data/raw/330CO0000000237_20250401_507CO0000000141.law.json"]),
    ("L1 transcription audit (pinned raw to model literals)", ["python", "scripts/ci/transcription_audit.py"], ["scripts/ci/transcription_audit.py"]),
    ("Run audit and verify hashes", ["python", "-m", "scripts.law_audit.audit", "--out", "build"], ["scripts/law_audit/audit.py"]),
    ("Generate audit report", ["python", "-m", "scripts.law_audit.report"], ["scripts/law_audit/report.py"]),
]

# SKIP is never PASS for these.  The queue/completion machinery is the first
# execution task of the directive and must exist on every branch.
REQUIRED_GATES = {
    "Treaty member notice application exact-unit source audit",
    "Treaty member notice application source-audit tests",
    "Foreign-resident treaty exemption condition exact-unit source audit",
    "Foreign-resident treaty exemption condition source-audit tests",
    "Nickel import document submission exact-unit source audit",
    "Nickel import document submission source-audit tests",
    "COVID renovation net-cost threshold exact-unit source audit",
    "COVID renovation net-cost threshold source-audit tests",
    "FY5 earthquake special grant row 49 exact-unit source audit",
    "FY5 earthquake special grant row 49 source-audit tests",
    "Nickel non-cold-rolling certificate issuance exact-unit source audit",
    "Nickel non-cold-rolling certificate issuance source-audit tests",
    "Hot-dip galvanized steel scope exact-unit source audit",
    "Hot-dip galvanized steel scope source-audit tests",
    "Customs Tariff Act Article 9(8)(一) exact-unit source audit",
    "Customs Tariff Act Article 9(8)(一) source-audit tests",
    "Customs Tariff Act Article 1(1) subject-anchor exact-unit source audit",
    "Customs Tariff Act Article 1(1) subject-anchor source-audit tests",
    "Liquor Act supplementary article 1 delegated six-month exact-unit source audit",
    "Liquor Act supplementary article 1 delegated six-month source-audit tests",
    "Alcohol association residual-assets disclosure exact-unit source audit",
    "Alcohol association residual-assets disclosure source-audit tests",
    "Consumption-tax reform fair-transfer exact-unit source audit",
    "Consumption-tax reform fair-transfer source-audit tests",
    "Household correction 0.7 exact-unit source audit",
    "Household correction 0.7 exact-unit source-audit tests",
    "Fifth-wheel gross weight exact-unit source audit",
    "Fifth-wheel gross weight exact-unit source-audit tests",
    "FY1995 bond repayment-plan caption exact-unit source audit",
    "FY1995 bond repayment-plan caption source-audit tests",
    "National tax funds year-end residual exact-unit source audit",
    "National tax funds year-end residual source-audit tests",
    "National tax funds supplementary Article 24 preserved-acts exact-unit source audit",
    "National tax funds supplementary Article 24 preserved-acts source-audit tests",
    "Customs temporary special act supplementary Article 1 designated-date exact-unit source audit",
    "Customs temporary special act supplementary Article 1 designated-date source-audit tests",
    "Local volatile oil tax order supplementary Article 1 effective-date exact-unit source audit",
    "Local volatile oil tax order supplementary Article 1 effective-date source-audit tests",
    "normative core (queue/completion) tests",
    "completion gate adversary tests",
    "completion gate adversarial (full §1 rule set)",
    "task selector computable ranking tests",
    "durable atomic claim tests (Sponsor Directive §3)",
    "durable claim ledger integrity gate (Sponsor Directive §3)",
    "gate result provenance tests",
    "queue invariant gate regression tests",
    "multi-scoped attestation merge tests",
    "generated ledger input-guard tests",
    "article-scope D/C decision tests",
    "independent completion-mechanism audit",
    "evidence reference resolution audit",
    "normative queue invariants (unique ids, status vocabulary)",
    "merged verified artifacts retained (no stale-base deletion)",
    "merged artifact guard tests",
    "spec-scope mapping regression tests",
    "Explicit spec-scope mapping (Directive §1.5)",
    "Verification evidence regeneration (Directive §1 evidences FULLY_VERIFIED)",
    "Persistent task queue regeneration (Sponsor Directive §3)",
    "Directive §2 eight-axis ledger tests",
    "Directive §2 eight-axis ledger regeneration",
    "Coordinator loop tests (Sponsor Directive §3)",
    "Coordinator state regeneration gate (Sponsor Directive §3)",
    "Source-layer management tests (Directive §1 in-scope backlogs)",
    "Separate source-layer registry (Objective §2)",
    "In-scope source backlog tests (Directive §1/§5)",
    "In-scope source backlog regeneration gate",
    "Unverified reference candidate layer (Directive §5)",
    "Article verification obligations gate (Objective §4)",
    "Article-scoped fidelity diagnostic (Sponsor Directive §4)",
    "L1 transcription audit (pinned raw to model literals)",
    "Gasoline return net quantity exact-unit source audit",
    "Gasoline return net quantity source-audit tests",
    "Petroleum gas partial refund exact-unit source audit",
    "Petroleum gas partial refund source-audit tests",
    "FY8 earthquake special grant net amount exact-unit source audit",
    "FY8 earthquake special grant net amount source-audit tests",
    "Discount-bond refund residual exact-unit source audit",
    "Discount-bond refund residual source-audit tests",
    "Tourist-tax taxable passengers exact-unit source audit",
    "Tourist-tax taxable passengers source-audit tests",
    "Welded-joint document submission exact-unit source audit",
    "Welded-joint document submission source-audit tests",
}

# All five verification states are distinct and must be represented.  A scoped
# proof (PROVED_SCOPE) is never an article proof (FULLY_VERIFIED), and a missing
# check is BLOCKED/NOT_STARTED rather than PASS.
STATUS_VOCABULARY = ("NOT_STARTED", "PARTIAL", "PROVED_SCOPE", "FULLY_VERIFIED", "BLOCKED")

fails = 0
ran = 0
skipped = 0
records = []
for name, cmd, paths in GATES:
    required = name in REQUIRED_GATES
    missing = [p for p in paths if not os.path.exists(p)]
    if missing:
        skipped += 1
        reason = "missing " + ", ".join(missing)
        records.append({"name": name, "verdict": "SKIP", "required": required,
                        "reason": reason})
        if required:
            print(f"FAIL {name}: REQUIRED gate skipped (missing {missing}); SKIP is never PASS")
            fails += 1
        else:
            print(f"SKIP {name}: missing {missing}")
        continue
    print(f"RUN  {name}: {' '.join(cmd)}")
    ran += 1
    r = subprocess.run(cmd)
    verdict = "PASS" if r.returncode == 0 else "FAIL"
    records.append({"name": name, "verdict": verdict, "required": required,
                    "reason": "exit 0" if r.returncode == 0 else f"exit {r.returncode}"})
    if r.returncode != 0:
        print(f"FAIL {name}: exit {r.returncode}")
        fails += 1
    else:
        print(f"PASS {name}")

# Machine-readable verdicts for the completion gate. This is the ONLY input to
# the "registered checks" axis; SKIP stays SKIP and is never merged into PASS.
# Bind the result to the immutable commit it was produced from: a result from a
# concurrently edited working tree must not be reported as green against HEAD.
try:
    _head = subprocess.run(["git", "rev-parse", "HEAD"], capture_output=True,
                           text=True, check=False)
    HEAD_SHA = _head.stdout.strip() if _head.returncode == 0 else ""
except (OSError, ValueError):
    HEAD_SHA = ""
payload = {
    "tool": "scripts/ci/run_python_gates.py",
    "commit_sha": HEAD_SHA,
    "gates": records,
    "summary": {"pass": ran - fails, "fail": fails, "skip": skipped},
}
blob = json.dumps(payload, ensure_ascii=False, indent=2)
GATE_RESULTS.parent.mkdir(parents=True, exist_ok=True)
GATE_RESULTS.write_text(blob, encoding="utf-8")
if HEAD_SHA:
    (GATE_RESULTS.parent / f"gate_results_{HEAD_SHA}.json").write_text(blob, encoding="utf-8")
if fails:
    print(f"{fails} gate(s) FAILED; {ran} ran, {skipped} skipped (SKIP is never PASS)")
    sys.exit(1)
print(f"all present gates passed ({ran} ran, {skipped} honestly skipped; SKIP is never PASS)")
