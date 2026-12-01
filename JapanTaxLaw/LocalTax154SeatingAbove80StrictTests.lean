import JapanTaxLaw.LocalTax154SeatingAbove80StrictSpec

/- Kernel-decided boundary checks for 地方税法 第百五十四条 第一項 「乗車定員が八十人を超えるもの」.
Boundary grid: zero, small_input, threshold_below (L-1=79), threshold_at (L=80 NOT > strict),
threshold_above (L+1=81), saturation, impl/spec agreement, universal bridge.
Pinned: law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002,
article 第百五十四条 Num 154 Paragraph#1, needle 「乗車定員が八十人を超えるもの」. 超え = STRICT. -/

namespace JapanTaxLaw.LocalTax154SeatingAbove80Strict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide
example : inScopeBool 1 = false := by decide
example : inScopeBool 79 = false := by decide
example : inScopeBool 80 = false := by decide
example : inScopeBool 81 = true := by decide
example : inScopeBool 82 = true := by decide
example : inScopeBool 200 = true := by decide

example : inScopeBool 0 = false := zero_out
example : inScopeBool 1 = false := one_out
example : inScopeBool 79 = false := below_out
example : inScopeBool 80 = false := at_out
example : inScopeBool 81 = true := above_in

example (p : Nat) : inScopeBool p = true ↔ inScope p := inScopeBool_iff p

example : threshold = 80 := by decide
example : 80 - 80 = 0 := by decide
example : ¬ inScope 80 := by unfold inScope threshold; decide
example : inScope 81 := by unfold inScope threshold; decide

example : inScope 80 ↔ specInScope 80 := agree_scope 80
example : inScope 81 ↔ specInScope 81 := agree_scope 81
example (p : Nat) : inScope p ↔ specInScope p := agree_scope p
example (p : Nat) : inScopeBool p = true ↔ specInScope p := by
  rw [inScopeBool_iff]; exact agree_scope p

end JapanTaxLaw.LocalTax154SeatingAbove80Strict
