import JapanTaxLaw.NationalTaxQuestionInspectionRules2003EnforcementDate

/-!
# NationalTaxQuestionInspectionRules2003EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 340M50000040049, revision 340M50000040049_20260101_506M60000040048.
-/

namespace JapanTaxLaw.NationalTaxQuestionInspectionRules2003EnforcementDate

def specDate : Nat × Nat × Nat := (2003, 1, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2003) || (d.1 == 2003 && decide (d.2.1 > 1)) ||
  (d.1 == 2003 && d.2.1 == 1 && decide (d.2.2 >= 1))

example : specInForce (2003, 1, 1) = true := by decide
example : specInForce (2002, 12, 31) = false := by decide

def agreeNationalTaxQuestionInspectionRules2003EnforcementDate : Bool :=
  [(1990,1,1),(2003,3,31),(2003,4,1),(2003,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeNationalTaxQuestionInspectionRules2003EnforcementDate = true := by decide

end JapanTaxLaw.NationalTaxQuestionInspectionRules2003EnforcementDate
