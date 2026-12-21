import JapanTaxLaw.FukushimaRevivalLocalTaxExemptionRule2026EnforcementDate

/-!
# FukushimaRevivalLocalTaxExemptionRule2026EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 425M60000008049, revision 425M60000008049_20260401_508M60000008052.
-/

namespace JapanTaxLaw.FukushimaRevivalLocalTaxExemptionRule2026EnforcementDate

def specDate : Nat × Nat × Nat := (2026, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2026) || (d.1 == 2026 && decide (d.2.1 > 4)) ||
  (d.1 == 2026 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2026, 4, 1) = true := by decide
example : specInForce (2026, 3, 31) = false := by decide

def agreeFukushimaRevivalLocalTaxExemptionRule2026EnforcementDate : Bool :=
  [(1990,1,1),(2026,3,31),(2026,4,1),(2026,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeFukushimaRevivalLocalTaxExemptionRule2026EnforcementDate = true := by decide

end JapanTaxLaw.FukushimaRevivalLocalTaxExemptionRule2026EnforcementDate
