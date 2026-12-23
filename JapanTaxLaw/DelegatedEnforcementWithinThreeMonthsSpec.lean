import JapanTaxLaw.DelegatedEnforcementWithinThreeMonths

/-
# DelegatedEnforcementWithinThreeMonthsSpec — 附則第一条（公布後三月以内）の独立定式

Sources (pinned): law 422AC1000000050,
revision 422AC1000000050_20110701_423AC0000000016.
Only `spec*` definitions are used below; implementation constants are not
reused. The exact 政令 date and the calendar computation are NOT MODELLED.
-/

namespace JapanTaxLaw.DelegatedEnforcementWithinThreeMonths

/-- Independently typed statutory bound: 三 = 3 months. -/
def specMonths : Nat := 3

/-- Independently typed 三月を超えない test (INCLUSIVE at 3). -/
def specWithinMonths (elapsed : Nat) : Bool := decide (elapsed ≤ specMonths)

/-- Independently typed 政令で定める日 existence test. -/
def specEnforced (delegated : Option Nat) : Bool := !delegated.isNone

theorem agreeMonths : months = specMonths := by
  unfold months specMonths
  rfl

theorem agreeWithinMonths (elapsed : Nat) : withinMonths elapsed = specWithinMonths elapsed := by
  unfold withinMonths specWithinMonths months specMonths
  rfl

theorem agreeEnforced (delegated : Option Nat) : enforced delegated = specEnforced delegated := by
  unfold enforced specEnforced
  cases delegated <;> rfl

end JapanTaxLaw.DelegatedEnforcementWithinThreeMonths
