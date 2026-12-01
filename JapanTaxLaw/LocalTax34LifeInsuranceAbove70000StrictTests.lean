import JapanTaxLaw.LocalTax34LifeInsuranceAbove70000StrictSpec

/- Kernel-decided boundary checks for 地方税法 第三十四条 第一項 第五号 「七万円を超える」.
Boundary grid: zero, small_input, threshold_below (L-1=69999), threshold_at (L=70000 NOT > strict),
threshold_above (L+1=70001), saturation, impl/spec agreement, universal bridge.
Pinned: law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002,
article 第三十四条 Num 34 Paragraph#1 Item#5, needle 「七万円を超える」. 超え = STRICT. -/

namespace JapanTaxLaw.LocalTax34LifeInsuranceAbove70000Strict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide
example : inScopeBool 1 = false := by decide
example : inScopeBool 69999 = false := by decide
example : inScopeBool 70000 = false := by decide
example : inScopeBool 70001 = true := by decide
example : inScopeBool 70002 = true := by decide
example : inScopeBool 100000 = true := by decide

example : inScopeBool 0 = false := zero_out
example : inScopeBool 1 = false := one_out
example : inScopeBool 69999 = false := below_out
example : inScopeBool 70000 = false := at_out
example : inScopeBool 70001 = true := above_in

example (y : Nat) : inScopeBool y = true ↔ inScope y := inScopeBool_iff y

example : threshold = 70000 := by decide
example : 70000 - 70000 = 0 := by decide
example : ¬ inScope 70000 := by unfold inScope threshold; decide
example : inScope 70001 := by unfold inScope threshold; decide

example : inScope 70000 ↔ specInScope 70000 := agree_scope 70000
example : inScope 70001 ↔ specInScope 70001 := agree_scope 70001
example (y : Nat) : inScope y ↔ specInScope y := agree_scope y
example (y : Nat) : inScopeBool y = true ↔ specInScope y := by
  rw [inScopeBool_iff]; exact agree_scope y

end JapanTaxLaw.LocalTax34LifeInsuranceAbove70000Strict
