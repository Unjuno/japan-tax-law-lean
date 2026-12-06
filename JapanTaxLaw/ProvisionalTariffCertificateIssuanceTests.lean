import JapanTaxLaw.ProvisionalTariffCertificateIssuanceSpec

/-! Regression tests for exact unit NORM|3ab526d4718ab399dc3e742e9523bde07939aa331b959f07fbe56cfb940377e1. -/

namespace JapanTaxLaw.ProvisionalTariffCertificateIssuance

example (copy : Fin 2) :
    issuanceComplies true (some ⟨copy, true, true⟩) = true := by simp [issuanceComplies]
example (copy : Fin 2) :
    issuanceComplies true (some ⟨copy, false, true⟩) = false := by simp [issuanceComplies]
example (copy : Fin 2) :
    issuanceComplies true (some ⟨copy, true, false⟩) = false := by simp [issuanceComplies]
example : issuanceComplies true none = false := by simp [issuanceComplies]
example (result) : issuanceComplies false result = true := by
  cases result <;> rfl
example (appropriate result) :
    issuanceComplies appropriate result = specIssuanceComplies appropriate result :=
  issuance_agrees_with_independent_spec appropriate result

end JapanTaxLaw.ProvisionalTariffCertificateIssuance
