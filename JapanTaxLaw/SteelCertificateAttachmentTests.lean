import JapanTaxLaw.SteelCertificateAttachmentSpec

/-!
# Regression tests — SteelCertificateAttachment

Pinned to law 508M60000400060, current enforced revision
508M60000400060_20261031_508M60000400078, art. 1(2), exact unit
NORM|309d8bbee5f9ed5d2d0b0e3c237cd377e4f34f76bab7996d12d6de1385b0b9b4.
-/

namespace JapanTaxLaw.SteelCertificateAttachment

example : applicationComplies false false = true := by decide
example : applicationComplies false true = true := by decide
example : applicationComplies true false = false := by decide
example : applicationComplies true true = true := by decide
example (filed proof) :
    applicationComplies filed proof = specApplicationComplies filed proof :=
  application_compliance_agrees_with_spec filed proof

end JapanTaxLaw.SteelCertificateAttachment
