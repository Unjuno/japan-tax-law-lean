import JapanTaxLaw.NationalTaxQuestionInspectionRules1992EnforcementDate

/-!
# NationalTaxQuestionInspectionRules1992EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 340M50000040049, revision 340M50000040049_20260101_506M60000040048.
-/

namespace JapanTaxLaw.NationalTaxQuestionInspectionRules1992EnforcementDate

def specDate : Nat × Nat × Nat := (1992, 1, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 1992) || (d.1 == 1992 && decide (d.2.1 > 1)) ||
  (d.1 == 1992 && d.2.1 == 1 && decide (d.2.2 >= 1))

example : specInForce (1992, 1, 1) = true := by decide
example : specInForce (1991, 12, 31) = false := by decide

def agreeNationalTaxQuestionInspectionRules1992EnforcementDate : Bool :=
  [(1990,1,1),(1992,3,31),(1992,4,1),(1992,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeNationalTaxQuestionInspectionRules1992EnforcementDate = true := by decide

end JapanTaxLaw.NationalTaxQuestionInspectionRules1992EnforcementDate
