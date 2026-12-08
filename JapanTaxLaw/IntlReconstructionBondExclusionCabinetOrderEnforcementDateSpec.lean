import JapanTaxLaw.IntlReconstructionBondExclusionCabinetOrderEnforcementDate

/-!
# IntlReconstructionBondExclusionCabinetOrderEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 340CO0000000084, revision 340CO0000000084_20171001_429CO0000000106.
-/

namespace JapanTaxLaw.IntlReconstructionBondExclusionCabinetOrderEnforcementDate

def specDate : Nat × Nat × Nat := (2015, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2015) || (d.1 == 2015 && decide (d.2.1 > 4)) ||
  (d.1 == 2015 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2015, 4, 1) = true := by decide
example : specInForce (2015, 3, 31) = false := by decide

def agreeIntlReconstructionBondExclusionCabinetOrderEnforcementDate : Bool :=
  [(1990,1,1),(2015,3,31),(2015,4,1),(2015,4,2),(2020,1,1)].all fun d => inForce d == specInForce d

example : agreeIntlReconstructionBondExclusionCabinetOrderEnforcementDate = true := by decide

end JapanTaxLaw.IntlReconstructionBondExclusionCabinetOrderEnforcementDate
