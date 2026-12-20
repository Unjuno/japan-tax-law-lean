import JapanTaxLaw.NuclearPowerSiteLocalTaxUnevenRule2025EnforcementDate

/-!
# NuclearPowerSiteLocalTaxUnevenRule2025EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 413M60000008054, revision 413M60000008054_20250401_507M60000008028.
-/

namespace JapanTaxLaw.NuclearPowerSiteLocalTaxUnevenRule2025EnforcementDate

def specDate : Nat × Nat × Nat := (2025, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2025) || (d.1 == 2025 && decide (d.2.1 > 4)) ||
  (d.1 == 2025 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2025, 4, 1) = true := by decide
example : specInForce (2025, 3, 31) = false := by decide

def agreeNuclearPowerSiteLocalTaxUnevenRule2025EnforcementDate : Bool :=
  [(1990,1,1),(2025,3,31),(2025,4,1),(2025,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeNuclearPowerSiteLocalTaxUnevenRule2025EnforcementDate = true := by decide

end JapanTaxLaw.NuclearPowerSiteLocalTaxUnevenRule2025EnforcementDate
