import JapanTaxLaw.NickelNonColdRollingCertificateIssuanceSpec

namespace JapanTaxLaw.NickelNonColdRollingCertificateIssuance

example : issuanceRequired ⟨true, true, true⟩ = true := by decide
example : issuanceRequired ⟨false, true, true⟩ = false := by decide
example : issuanceRequired ⟨true, false, true⟩ = false := by decide
example : issuanceRequired ⟨true, true, false⟩ = false := by decide
example (facts : CertificateFacts) :
    issuanceRequired facts = true ↔ specIssuanceRequired facts := agreesWithSpec facts

end JapanTaxLaw.NickelNonColdRollingCertificateIssuance
