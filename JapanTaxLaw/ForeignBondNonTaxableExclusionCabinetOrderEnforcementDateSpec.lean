import JapanTaxLaw.ForeignBondNonTaxableExclusionCabinetOrderEnforcementDate

/-!
# ForeignBondNonTaxableExclusionCabinetOrderEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 338CO0000000122, revision 338CO0000000122_20171001_429CO0000000106.
-/

namespace JapanTaxLaw.ForeignBondNonTaxableExclusionCabinetOrderEnforcementDate

def specDate : Nat × Nat × Nat := (2015, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2015) || (d.1 == 2015 && decide (d.2.1 > 4)) ||
  (d.1 == 2015 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2015, 4, 1) = true := by decide
example : specInForce (2015, 3, 31) = false := by decide

def agreeForeignBondNonTaxableExclusionCabinetOrderEnforcementDate : Bool :=
  [(1990,1,1),(2015,3,31),(2015,4,1),(2015,4,2),(2020,1,1)].all fun d => inForce d == specInForce d

example : agreeForeignBondNonTaxableExclusionCabinetOrderEnforcementDate = true := by decide

end JapanTaxLaw.ForeignBondNonTaxableExclusionCabinetOrderEnforcementDate
