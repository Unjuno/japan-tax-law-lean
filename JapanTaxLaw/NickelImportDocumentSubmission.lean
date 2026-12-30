import JapanTaxLaw.TaxFinance

/-!
# NickelImportDocumentSubmission — 508CO0000000224 Article 3(2)

Pinned exact unit `NORM|0dd88ecea6b4e19dd85dd8b605964940759b99003e3f1d6947889914d13d9987`.
Revision `508CO0000000224_20261031_508CO0000000340`.

The composite `coveredGoods` input is caller-established and represents the
three source alternatives: covered nickel products of specified-country origin;
covered nickel products exported from a specified country; or foreign goods
manufactured in a bonded factory/area using such products as an input. The
predicate models the document-submission duty only. It does not determine
country of origin, export history, production facts, or rate eligibility.
-/

namespace JapanTaxLaw.NickelImportDocumentSubmission

structure ImportFacts where
  intendsToImport : Bool
  coveredGoods : Bool
  producerProductionEvidence : Bool
  otherRateApplicationDocuments : Bool
  deriving DecidableEq, Repr

/-- Article 3(2) duty trigger for the caller-established covered-goods fact. -/
def submissionRequired (facts : ImportFacts) : Bool :=
  facts.intendsToImport && facts.coveredGoods

/-- Recorded document bundle: producer evidence plus other rate-application documents. -/
def documentsComplete (facts : ImportFacts) : Bool :=
  facts.producerProductionEvidence && facts.otherRateApplicationDocuments

theorem covered_import_triggers_submission :
    submissionRequired ⟨true, true, false, false⟩ = true := by decide

theorem uncovered_or_no_intent_no_trigger :
    submissionRequired ⟨false, true, false, false⟩ = false ∧
    submissionRequired ⟨true, false, false, false⟩ = false := by decide

theorem both_document_categories_required :
    documentsComplete ⟨true, true, true, true⟩ = true ∧
    documentsComplete ⟨true, true, true, false⟩ = false ∧
    documentsComplete ⟨true, true, false, true⟩ = false := by decide

end JapanTaxLaw.NickelImportDocumentSubmission
