import JapanTaxLaw.LocalTax59AppealWithin30DaysSpec

/- Kernel-decided boundary checks for 地方税法 第五十九条 第六項 「三十日以内」.
Boundary grid: zero, small_input, threshold_below (L-1=29), threshold_at (L=30 inclusive),
threshold_above (L+1=31), saturation, impl/spec agreement, universal bridge.
Pinned: law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002,
article 第五十九条 Num 59 Paragraph#6, needle 「三十日以内」. -/

namespace JapanTaxLaw.LocalTax59AppealWithin30Days

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide
example : inScope 0 := by unfold inScope threshold; decide
example : inScopeBool 1 = true := by decide
example : inScopeBool 29 = true := by decide
example : inScopeBool 30 = true := by decide
example : inScopeBool 31 = false := by decide
example : inScopeBool 32 = false := by decide
example : inScopeBool 60 = false := by decide

example : inScopeBool 0 = true := zero_in
example : inScopeBool 1 = true := one_in
example : inScopeBool 29 = true := below_in
example : inScopeBool 30 = true := at_in
example : inScopeBool 31 = false := above_out

example (d : Nat) : inScopeBool d = true ↔ inScope d := inScopeBool_iff d

example : threshold = 30 := by decide
example : 30 - 30 = 0 := by decide
example : inScope 30 := by unfold inScope threshold; decide
example : ¬ inScope 31 := by unfold inScope threshold; decide

example : inScope 30 ↔ specInScope 30 := agree_scope 30
example : inScope 31 ↔ specInScope 31 := agree_scope 31
example (d : Nat) : inScope d ↔ specInScope d := agree_scope d
example (d : Nat) : inScopeBool d = true ↔ specInScope d := by
  rw [inScopeBool_iff]; exact agree_scope d

end JapanTaxLaw.LocalTax59AppealWithin30Days
