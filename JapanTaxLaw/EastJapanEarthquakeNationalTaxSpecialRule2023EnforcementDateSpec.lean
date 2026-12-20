import JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRule2023EnforcementDate

/-!
# EastJapanEarthquakeNationalTaxSpecialRule2023EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 423M60000040020, revision 423M60000040020_20260414_508M60000040039.
-/

namespace JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRule2023EnforcementDate

def specDate : Nat × Nat × Nat := (2023, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2023) || (d.1 == 2023 && decide (d.2.1 > 4)) ||
  (d.1 == 2023 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2023, 4, 1) = true := by decide
example : specInForce (2023, 3, 31) = false := by decide

def agreeEastJapanEarthquakeNationalTaxSpecialRule2023EnforcementDate : Bool :=
  [(1990,1,1),(2023,3,31),(2023,4,1),(2023,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeEastJapanEarthquakeNationalTaxSpecialRule2023EnforcementDate = true := by decide

end JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRule2023EnforcementDate
