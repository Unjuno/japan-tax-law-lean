import JapanTaxLaw.WeldedJointDocumentSubmission

/-! Independent branch-based specification of the document-submission duty. -/
namespace JapanTaxLaw.WeldedJointDocumentSubmission

def specCompliant (coveredImport producerCertificate allOtherRateDocuments submittedToCustomsChief : Bool) : Bool :=
  if coveredImport then producerCertificate && allOtherRateDocuments && submittedToCustomsChief else true

theorem agreeCompliant (coveredImport producerCertificate allOtherRateDocuments submittedToCustomsChief : Bool) :
    compliant coveredImport producerCertificate allOtherRateDocuments submittedToCustomsChief =
      specCompliant coveredImport producerCertificate allOtherRateDocuments submittedToCustomsChief := by
  cases coveredImport <;> rfl

end JapanTaxLaw.WeldedJointDocumentSubmission
