import JapanTaxLaw.SteelCertificateAttachment

/-!
# Independent spec — 特定国等証明書発給省令 art. 1(2)

Pinned source:
Law id: 508M60000400060
Revision: 508M60000400060_20261031_508M60000400078
Statutory article: art. 1(2)
Normative unit ID: NORM|309d8bbee5f9ed5d2d0b0e3c237cd377e4f34f76bab7996d12d6de1385b0b9b4

This independent Boolean case split states only the attachment duty. The
classification of goods, application eligibility, and proof sufficiency are
outside scope. Legal review is pending.
-/

namespace JapanTaxLaw.SteelCertificateAttachment

/-- Independent restatement: no filing is vacuously compliant; a filing
    requires the written proof. -/
def specApplicationComplies : Bool → Bool → Bool
  | false, _ => true
  | true, false => false
  | true, true => true

/-- The executable model agrees with the independent restatement in every case. -/
theorem application_compliance_agrees_with_spec :
    ∀ filed proof, applicationComplies filed proof = specApplicationComplies filed proof := by
  intro filed proof
  cases filed <;> cases proof <;> rfl

end JapanTaxLaw.SteelCertificateAttachment
