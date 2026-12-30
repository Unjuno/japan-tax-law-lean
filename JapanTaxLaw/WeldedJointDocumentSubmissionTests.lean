import JapanTaxLaw.WeldedJointDocumentSubmissionSpec

/-! Kernel-decided obligations and submission-compliance boundaries. -/
namespace JapanTaxLaw.WeldedJointDocumentSubmission

example : compliant false false false false = true := by decide
example : compliant true true true true = true := by decide
example : compliant true false true true = false := by decide
example : compliant true true false true = false := by decide
example : compliant true true true false = false := by decide
example : specCompliant true true true true = true := by decide
example : compliant true true true true = specCompliant true true true true := agreeCompliant true true true true
example : compliant false false false false = specCompliant false false false false := agreeCompliant false false false false
example : (compliant true true true true = true) := by decide

end JapanTaxLaw.WeldedJointDocumentSubmission
