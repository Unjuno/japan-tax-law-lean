import JapanTaxLaw.OriginDelegationTargetSpec

/-
# OriginDelegationTargetTests — kernel-decided checks for 第一条第三項（原産地の委任先）

Closed Bool/Nat expressions decided by the kernel, plus the universal theorem.
-/

namespace JapanTaxLaw.OriginDelegationTarget

example : targetYear = 29 := rfl
example : targetOrder = 150 := rfl
example : targetArticle = 4 := rfl
example : targetSubArticle = 2 := rfl
example : targetParagraph = 4 := rfl
example : isDelegationTarget 29 150 4 2 4 = true := by decide
example : isDelegationTarget 29 150 4 2 3 = false := by decide
example : isDelegationTarget 29 150 4 1 4 = false := by decide
example : isDelegationTarget 29 150 3 2 4 = false := by decide
example : isDelegationTarget 29 151 4 2 4 = false := by decide
example : isDelegationTarget 30 150 4 2 4 = false := by decide
example : specIsTarget 29 150 4 2 4 = true := by decide
example (y o a s p : Nat) : isDelegationTarget y o a s p = specIsTarget y o a s p := agree_delegation_target y o a s p

end JapanTaxLaw.OriginDelegationTarget
