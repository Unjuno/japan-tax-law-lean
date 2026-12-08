import JapanTaxLaw.UsForcesTaxFreeLightOilWithdrawalProcedureEnforcementDate

/-!
# UsForcesTaxFreeLightOilWithdrawalProcedureEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 331M50000002047 / revision 331M50000002047_20090401_421M60000008036.
平成21年=2009、施行日 2009-04-01。
-/

namespace JapanTaxLaw.UsForcesTaxFreeLightOilWithdrawalProcedureEnforcementDate

example : heiseiToSeireki 21 = 2009 := by decide
example : enforcementDate = (2009, 4, 1) := by decide
example : inForce (2009, 3, 31) = false := by decide
example : inForce (2009, 4, 1) = true := by decide

end JapanTaxLaw.UsForcesTaxFreeLightOilWithdrawalProcedureEnforcementDate
