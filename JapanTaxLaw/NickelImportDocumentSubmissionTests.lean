import JapanTaxLaw.NickelImportDocumentSubmissionSpec

namespace JapanTaxLaw.NickelImportDocumentSubmission

example : submissionRequired ⟨true, true, false, false⟩ = true := by decide
example : submissionRequired ⟨false, true, false, false⟩ = false := by decide
example : submissionRequired ⟨true, false, false, false⟩ = false := by decide
example : documentsComplete ⟨true, true, true, true⟩ = true := by decide
example : documentsComplete ⟨true, true, true, false⟩ = false := by decide
example : documentsComplete ⟨true, true, false, true⟩ = false := by decide
example (facts : ImportFacts) : submissionRequired facts = true ↔ specSubmissionRequired facts :=
  agreeSubmissionRequired facts
example (facts : ImportFacts) : documentsComplete facts = true ↔ specDocumentsComplete facts :=
  agreeDocumentsComplete facts

end JapanTaxLaw.NickelImportDocumentSubmission
