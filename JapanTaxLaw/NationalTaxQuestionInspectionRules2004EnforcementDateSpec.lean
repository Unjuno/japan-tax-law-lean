import JapanTaxLaw.NationalTaxQuestionInspectionRules2004EnforcementDate

/-!
# NationalTaxQuestionInspectionRules2004EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 340M50000040049, revision 340M50000040049_20260101_506M60000040048.
-/

namespace JapanTaxLaw.NationalTaxQuestionInspectionRules2004EnforcementDate

def specDate : Nat × Nat × Nat := (2004, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2004) || (d.1 == 2004 && decide (d.2.1 > 4)) ||
  (d.1 == 2004 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2004, 4, 1) = true := by decide
example : specInForce (2004, 3, 31) = false := by decide

def agreeNationalTaxQuestionInspectionRules2004EnforcementDate : Bool :=
  [(1990,1,1),(2004,3,31),(2004,4,1),(2004,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeNationalTaxQuestionInspectionRules2004EnforcementDate = true := by decide

end JapanTaxLaw.NationalTaxQuestionInspectionRules2004EnforcementDate
