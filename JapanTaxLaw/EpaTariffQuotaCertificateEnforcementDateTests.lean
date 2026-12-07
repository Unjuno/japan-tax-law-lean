import JapanTaxLaw.EpaTariffQuotaCertificateEnforcementDate

/-!
# EpaTariffQuotaCertificateEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 417M60000400008 / revision 417M60000400008_20220523_504M60000400049.
平成24年=2012、施行日 2012-02-27。
-/

namespace JapanTaxLaw.EpaTariffQuotaCertificateEnforcementDate

example : heiseiToSeireki 24 = 2012 := by decide
example : enforcementDate = (2012, 2, 27) := by decide
example : inForce (2012, 2, 26) = false := by decide
example : inForce (2012, 2, 27) = true := by decide

end JapanTaxLaw.EpaTariffQuotaCertificateEnforcementDate
