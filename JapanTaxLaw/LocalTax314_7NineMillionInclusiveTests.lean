import JapanTaxLaw.LocalTax314_7NineMillionInclusiveSpec

/- Kernel-decided boundary checks for 「円を超え九百万円以下の金額」. -/
namespace JapanTaxLaw.LocalTax314_7NineMillionInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 8_999_999 = true := by decide  -- threshold_below
example : inScopeBool 9_000_000 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 9_000_001 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 9_000_000 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 9_000_001 := by unfold inScope; decide  -- outside (Prop)
example : inScope 9_000_000 ↔ specInScope 9_000_000 := agree_scope 9_000_000
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax314_7NineMillionInclusive
