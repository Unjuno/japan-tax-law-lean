import JapanTaxLaw.LocalTax314_7EighteenMillionInclusiveSpec

/- Kernel-decided boundary checks for 「超え千八百万円以下の金額」. -/
namespace JapanTaxLaw.LocalTax314_7EighteenMillionInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 17_999_999 = true := by decide  -- threshold_below
example : inScopeBool 18_000_000 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 18_000_001 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 18_000_000 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 18_000_001 := by unfold inScope; decide  -- outside (Prop)
example : inScope 18_000_000 ↔ specInScope 18_000_000 := agree_scope 18_000_000
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax314_7EighteenMillionInclusive
