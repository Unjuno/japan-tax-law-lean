import JapanTaxLaw.TaxFinance

/-!
# WeldedJointDocumentSubmission — antidumping duty order art.3(3)

Logical compliance slice for the document duty. Whether an import falls under
the covered-origin/product clause, which additional documents are required,
and the facts of submission are caller-established.
-/
namespace JapanTaxLaw.WeldedJointDocumentSubmission

/-- Covered importers satisfy the duty only when the producer certificate,
all other rate-application documents, and submission to the customs chief are
all present. -/
def compliant (coveredImport producerCertificate allOtherRateDocuments submittedToCustomsChief : Bool) : Bool :=
  !coveredImport || (producerCertificate && allOtherRateDocuments && submittedToCustomsChief)

theorem not_covered_is_not_triggered (producerCertificate allOtherRateDocuments submittedToCustomsChief : Bool) :
    compliant false producerCertificate allOtherRateDocuments submittedToCustomsChief = true := by
  simp [compliant]

theorem covered_compliance_requires_all_documents
    (producerCertificate allOtherRateDocuments submittedToCustomsChief : Bool)
    (h : compliant true producerCertificate allOtherRateDocuments submittedToCustomsChief = true) :
    producerCertificate = true ∧ allOtherRateDocuments = true ∧ submittedToCustomsChief = true := by
  simp [compliant] at h
  rcases h with ⟨⟨hProducer, hOthers⟩, hAuthority⟩
  exact ⟨hProducer, hOthers, hAuthority⟩

end JapanTaxLaw.WeldedJointDocumentSubmission
