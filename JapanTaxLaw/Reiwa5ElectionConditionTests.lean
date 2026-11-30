import JapanTaxLaw.Reiwa5ElectionConditionSpec

/-
# Reiwa5ElectionConditionTests — kernel-decided checks for 第三条第二項

Closed Bool expressions decided by the kernel, plus the universal agreement theorem.
-/

namespace JapanTaxLaw.Reiwa5ElectionCondition

example : eligibleYear = 5 := rfl
example : applies 5 true = true := by decide
example : applies 5 false = false := by decide
example : applies 4 true = false := by decide
example : applies 6 true = false := by decide
example : applies 4 false = false := by decide
example : specApplies 5 true = true := by decide
example : specApplies 5 false = false := by decide
example : applies 5 true = specApplies 5 true := by decide
example (y : Nat) (e : Bool) : applies y e = specApplies y e := agree_election_condition y e

end JapanTaxLaw.Reiwa5ElectionCondition
