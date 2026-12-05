import JapanTaxLaw.AntidumpingProducerDocumentDutyArt3P3Spec

namespace JapanTaxLaw.AntidumpingProducerDocumentDutyArt3P3

example : compliant ⟨false, false, false⟩ = true := by decide
example : compliant ⟨true, false, true⟩ = false := by decide
example : compliant ⟨true, true, false⟩ = false := by decide
example : compliant ⟨true, true, true⟩ = true := by decide
example (f : FilingFacts) : compliant f = specCompliant f := implementation_agrees_spec f

end JapanTaxLaw.AntidumpingProducerDocumentDutyArt3P3
