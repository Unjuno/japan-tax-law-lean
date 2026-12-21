import JapanTaxLaw.NationalTaxQuestionInspectionRules2008EnforcementDate

/-!
# NationalTaxQuestionInspectionRules2008EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 340M50000040049, revision 340M50000040049_20260101_506M60000040048.
-/

namespace JapanTaxLaw.NationalTaxQuestionInspectionRules2008EnforcementDate

def specDate : Nat × Nat × Nat := (2008, 1, 4)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2008) || (d.1 == 2008 && decide (d.2.1 > 1)) ||
  (d.1 == 2008 && d.2.1 == 1 && decide (d.2.2 >= 4))

example : specInForce (2008, 1, 4) = true := by decide
example : specInForce (2008, 1, 3) = false := by decide

def agreeNationalTaxQuestionInspectionRules2008EnforcementDate : Bool :=
  [(1990,1,1),(2008,3,31),(2008,4,1),(2008,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeNationalTaxQuestionInspectionRules2008EnforcementDate = true := by decide

end JapanTaxLaw.NationalTaxQuestionInspectionRules2008EnforcementDate
