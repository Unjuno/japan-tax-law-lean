import JapanTaxLaw.NickelImportDocumentSubmission

/-! Independent Prop specification of Article 3(2)'s duty trigger and document bundle. -/

namespace JapanTaxLaw.NickelImportDocumentSubmission

def specSubmissionRequired (facts : ImportFacts) : Prop :=
  facts.intendsToImport = true ∧ facts.coveredGoods = true

def specDocumentsComplete (facts : ImportFacts) : Prop :=
  facts.producerProductionEvidence = true ∧ facts.otherRateApplicationDocuments = true

theorem agreeSubmissionRequired (facts : ImportFacts) :
    submissionRequired facts = true ↔ specSubmissionRequired facts := by
  cases facts with
  | mk a b c d => cases a <;> cases b <;> simp [submissionRequired, specSubmissionRequired]

theorem agreeDocumentsComplete (facts : ImportFacts) :
    documentsComplete facts = true ↔ specDocumentsComplete facts := by
  cases facts with
  | mk a b c d => cases c <;> cases d <;> simp [documentsComplete, specDocumentsComplete]

end JapanTaxLaw.NickelImportDocumentSubmission
