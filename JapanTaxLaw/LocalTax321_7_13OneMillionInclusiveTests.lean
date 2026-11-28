import JapanTaxLaw.LocalTax321_7_13OneMillionInclusiveSpec

/- Kernel-decided boundary checks for 「その猶予に係る税額が百万円以下」. -/
namespace JapanTaxLaw.LocalTax321_7_13OneMillionInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 999_999 = true := by decide  -- threshold_below
example : inScopeBool 1_000_000 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 1_000_001 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 1_000_000 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 1_000_001 := by unfold inScope; decide  -- outside (Prop)
example : inScope 1_000_000 ↔ specInScope 1_000_000 := agree_scope 1_000_000
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax321_7_13OneMillionInclusive
