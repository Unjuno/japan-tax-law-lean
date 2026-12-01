import JapanTaxLaw.LocalTax72_48_2TwoMonthsWithinSpec

/- Kernel-decided boundary checks for 地方税法 第七十二条の四十八の二 第二項 「二月以内」.

Boundary grid: zero, small_input, threshold_below (L-1=1), threshold_at (L=2 inclusive),
threshold_above (L+1=3), saturation, impl/spec agreement, universal bridge.
Pinned: law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002,
article 第七十二条の四十八の二 Num 72_48_2 Paragraph#2 Sentence#2, needle 「二月以内」.
-/

namespace JapanTaxLaw.LocalTax72_48_2TwoMonthsWithin

open JapanTaxLaw.TaxFinance

-- (a) zero.
example : inScopeBool 0 = true := by decide
example : inScope 0 := by unfold inScope threshold; decide

-- (b) small positive inputs and threshold neighbourhood.
example : inScopeBool 1 = true := by decide
example : inScopeBool 2 = true := by decide
example : inScopeBool 3 = false := by decide
example : inScopeBool 4 = false := by decide
example : inScopeBool 10 = false := by decide

-- (c) named impl theorems at boundary points.
example : inScopeBool 0 = true := zero_in
example : inScopeBool 1 = true := one_in
example : inScopeBool 1 = true := below_in
example : inScopeBool 2 = true := at_in
example : inScopeBool 3 = false := above_out

-- (d) Bool true iff Prop, universal.
example (m : Nat) : inScopeBool m = true ↔ inScope m := inScopeBool_iff m

-- (e) saturation / identity at statutory floor.
example : threshold = 2 := by decide
example : 2 - 2 = 0 := by decide
example : inScope 2 := by unfold inScope threshold; decide
example : ¬ inScope 3 := by unfold inScope threshold; decide

-- (f) impl/spec agreement on boundary grid + universal axiom-free bridge.
example : inScope 2 ↔ specInScope 2 := agree_scope 2
example : inScope 3 ↔ specInScope 3 := agree_scope 3
example (m : Nat) : inScope m ↔ specInScope m := agree_scope m
example (m : Nat) : inScopeBool m = true ↔ specInScope m := by
  rw [inScopeBool_iff]; exact agree_scope m

end JapanTaxLaw.LocalTax72_48_2TwoMonthsWithin
