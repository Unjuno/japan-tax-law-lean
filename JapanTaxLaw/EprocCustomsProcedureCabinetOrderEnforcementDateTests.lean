import JapanTaxLaw.EprocCustomsProcedureCabinetOrderEnforcementDate

/-!
# EprocCustomsProcedureCabinetOrderEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 420CO0000000210 / revision 420CO0000000210_20081001_000000000000000.
平成20年=2008、施行日 2008-10-01。
-/

namespace JapanTaxLaw.EprocCustomsProcedureCabinetOrderEnforcementDate

example : heiseiToSeireki 20 = 2008 := by decide
example : enforcementDate = (2008, 10, 1) := by decide
example : inForce (2008, 9, 30) = false := by decide
example : inForce (2008, 10, 1) = true := by decide

end JapanTaxLaw.EprocCustomsProcedureCabinetOrderEnforcementDate
