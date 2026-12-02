import JapanTaxLaw.CapitalHundredMillionThresholdSpec

/-
# CapitalHundredMillionThresholdTests — kernel-decided boundary checks for 第五条

Closed Bool/Nat expressions decided by the kernel, plus the universal theorem.
-/

namespace JapanTaxLaw.CapitalHundredMillionThreshold

example : capitalThreshold = 100_000_000 := rfl
example : exceedsThreshold 99_999_999 false = false := by decide
example : exceedsThreshold 100_000_000 false = false := by decide
example : exceedsThreshold 100_000_001 false = true := by decide
example : exceedsThreshold 100_000_001 true = false := by decide
example : exceedsThreshold 0 false = false := by decide
example : specExceeds 100_000_000 false = false := by decide
example : specExceeds 100_000_001 false = true := by decide
example (c : Nat) (p : Bool) : exceedsThreshold c p = specExceeds c p := agree_capital_threshold c p

end JapanTaxLaw.CapitalHundredMillionThreshold
