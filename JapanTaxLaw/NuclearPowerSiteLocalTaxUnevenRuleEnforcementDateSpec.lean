import JapanTaxLaw.NuclearPowerSiteLocalTaxUnevenRuleEnforcementDate

/-!
# NuclearPowerSiteLocalTaxUnevenRuleEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 413M60000008054, revision 413M60000008054_20250401_507M60000008028.
-/

namespace JapanTaxLaw.NuclearPowerSiteLocalTaxUnevenRuleEnforcementDate

def specDate : Nat × Nat × Nat := (2021, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2021) || (d.1 == 2021 && decide (d.2.1 > 4)) ||
  (d.1 == 2021 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2021, 4, 1) = true := by decide
example : specInForce (2021, 3, 31) = false := by decide

def agreeNuclearPowerSiteLocalTaxUnevenRuleEnforcementDate : Bool :=
  [(1990,1,1),(2021,3,31),(2021,4,1),(2021,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeNuclearPowerSiteLocalTaxUnevenRuleEnforcementDate = true := by decide

end JapanTaxLaw.NuclearPowerSiteLocalTaxUnevenRuleEnforcementDate
