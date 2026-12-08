import JapanTaxLaw.NationalTaxQuestionInspectionRulesEnforcementDate

/-!
# NationalTaxQuestionInspectionRulesEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 340M50000040049, revision 340M50000040049_20260101_506M60000040048.
-/

namespace JapanTaxLaw.NationalTaxQuestionInspectionRulesEnforcementDate

def specDate : Nat × Nat × Nat := (1990, 10, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 1990) || (d.1 == 1990 && decide (d.2.1 > 10)) ||
  (d.1 == 1990 && d.2.1 == 10 && decide (d.2.2 >= 1))

example : specInForce (1990, 10, 1) = true := by decide
example : specInForce (1990, 9, 31) = false := by decide

def agreeNationalTaxQuestionInspectionRulesEnforcementDate : Bool :=
  [(1990,1,1),(1990,9,31),(1990,10,1),(1990,10,2),(2020,1,1)].all fun d => inForce d == specInForce d

example : agreeNationalTaxQuestionInspectionRulesEnforcementDate = true := by decide

end JapanTaxLaw.NationalTaxQuestionInspectionRulesEnforcementDate
