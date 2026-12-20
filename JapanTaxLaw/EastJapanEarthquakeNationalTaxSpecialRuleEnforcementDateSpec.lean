import JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRuleEnforcementDate

/-!
# EastJapanEarthquakeNationalTaxSpecialRuleEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 423M60000040020, revision 423M60000040020_20260414_508M60000040039.
-/

namespace JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRuleEnforcementDate

def specDate : Nat × Nat × Nat := (2020, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2020) || (d.1 == 2020 && decide (d.2.1 > 4)) ||
  (d.1 == 2020 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2020, 4, 1) = true := by decide
example : specInForce (2020, 3, 31) = false := by decide

def agreeEastJapanEarthquakeNationalTaxSpecialRuleEnforcementDate : Bool :=
  [(1990,1,1),(2020,3,31),(2020,4,1),(2020,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeEastJapanEarthquakeNationalTaxSpecialRuleEnforcementDate = true := by decide

end JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRuleEnforcementDate
