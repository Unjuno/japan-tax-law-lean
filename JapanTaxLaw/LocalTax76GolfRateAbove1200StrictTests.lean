import JapanTaxLaw.LocalTax76GolfRateAbove1200StrictSpec

/- Kernel-decided boundary checks for 地方税法 第七十六条 第二項 「千二百円を超える」.
Boundary grid: zero, small_input, threshold_below (L-1=1199), threshold_at (L=1200 NOT > strict),
threshold_above (L+1=1201), saturation, impl/spec agreement, universal bridge.
Pinned: law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002,
article 第七十六条 Num 76 Paragraph#2, needle 「千二百円を超える」. 超え = STRICT. -/

namespace JapanTaxLaw.LocalTax76GolfRateAbove1200Strict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide
example : inScopeBool 1 = false := by decide
example : inScopeBool 1199 = false := by decide
example : inScopeBool 1200 = false := by decide
example : inScopeBool 1201 = true := by decide
example : inScopeBool 1202 = true := by decide
example : inScopeBool 5000 = true := by decide

example : inScopeBool 0 = false := zero_out
example : inScopeBool 1 = false := one_out
example : inScopeBool 1199 = false := below_out
example : inScopeBool 1200 = false := at_out
example : inScopeBool 1201 = true := above_in

example (r : Nat) : inScopeBool r = true ↔ inScope r := inScopeBool_iff r

example : threshold = 1200 := by decide
example : 1200 - 1200 = 0 := by decide
example : ¬ inScope 1200 := by unfold inScope threshold; decide
example : inScope 1201 := by unfold inScope threshold; decide

example : inScope 1200 ↔ specInScope 1200 := agree_scope 1200
example : inScope 1201 ↔ specInScope 1201 := agree_scope 1201
example (r : Nat) : inScope r ↔ specInScope r := agree_scope r
example (r : Nat) : inScopeBool r = true ↔ specInScope r := by
  rw [inScopeBool_iff]; exact agree_scope r

end JapanTaxLaw.LocalTax76GolfRateAbove1200Strict
