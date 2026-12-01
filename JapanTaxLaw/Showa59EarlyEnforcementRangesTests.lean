import JapanTaxLaw.Showa59EarlyEnforcementRangesSpec

/-
# Showa59EarlyEnforcementRangesTests — kernel-decided boundary checks for 附則第一条ただし書

Closed Bool expressions decided by the kernel, plus the universal agreement
theorem. Covers each range boundary and the exact enforcement date.
-/

namespace JapanTaxLaw.Showa59EarlyEnforcementRanges

example : enforcementYear = 59 := rfl
example : enforcementMonth = 9 := rfl
example : inMainScope 2 = true := by decide
example : inMainScope 3 = false := by decide
example : inMainScope 4 = true := by decide
example : inMainScope 13 = true := by decide
example : inMainScope 14 = false := by decide
example : inMainScope 20 = true := by decide
example : inMainScope 21 = false := by decide
example : inSupplScope 4 = true := by decide
example : inSupplScope 9 = true := by decide
example : inSupplScope 10 = false := by decide
example : appliesEarly false 2 59 9 1 = true := by decide
example : appliesEarly true 9 59 9 1 = true := by decide
example : appliesEarly false 3 59 9 1 = false := by decide
example : appliesEarly false 2 59 9 2 = false := by decide
example (s : Bool) (n y m d : Nat) : appliesEarly s n y m d = specApplies s n y m d := agree_early_enforcement s n y m d

end JapanTaxLaw.Showa59EarlyEnforcementRanges
