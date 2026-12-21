import JapanTaxLaw.NationalTaxQuestionInspectionRules1999EnforcementDate

/-!
# NationalTaxQuestionInspectionRules1999EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 340M50000040049, revision 340M50000040049_20260101_506M60000040048.
-/

namespace JapanTaxLaw.NationalTaxQuestionInspectionRules1999EnforcementDate

def specDate : Nat × Nat × Nat := (1999, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 1999) || (d.1 == 1999 && decide (d.2.1 > 4)) ||
  (d.1 == 1999 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (1999, 4, 1) = true := by decide
example : specInForce (1999, 3, 31) = false := by decide

def agreeNationalTaxQuestionInspectionRules1999EnforcementDate : Bool :=
  [(1990,1,1),(1999,3,31),(1999,4,1),(1999,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeNationalTaxQuestionInspectionRules1999EnforcementDate = true := by decide

end JapanTaxLaw.NationalTaxQuestionInspectionRules1999EnforcementDate
