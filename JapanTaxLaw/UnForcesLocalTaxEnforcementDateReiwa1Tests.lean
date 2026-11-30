import JapanTaxLaw.UnForcesLocalTaxEnforcementDateReiwa1Spec

/-
# UnForcesLocalTaxEnforcementDateReiwa1Tests — kernel-decided checks for 国連軍地位協定地方税法特例法 附則第一条

Closed Nat/Bool expressions discharged by `by decide`, or theorem applications.
-/

namespace JapanTaxLaw.UnForcesLocalTaxEnforcementDateReiwa1

example : enforcementEraYear = 1 := rfl
example : enforcementMonth = 10 := rfl
example : enforcementDay = 1 := rfl
example : isEnforcementDate 1 10 1 = true := by decide
example : isEnforcementDate 1 9 1 = false := by decide
example : isEnforcementDate 1 10 2 = false := by decide
example : isEnforcementDate 1 10 1 = specIsEnforcementDate 1 10 1 := by decide
example (y m d : Nat) : isEnforcementDate y m d = specIsEnforcementDate y m d := agree_enforcement_date y m d

end JapanTaxLaw.UnForcesLocalTaxEnforcementDateReiwa1
