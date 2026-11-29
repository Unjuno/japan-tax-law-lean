import JapanTaxLaw.LocalTax292FiveMillionInclusiveSpec

/- Kernel-decided boundary checks for 「金額が五百万円以下であること。」. -/
namespace JapanTaxLaw.LocalTax292FiveMillionInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 4_999_999 = true := by decide  -- threshold_below
example : inScopeBool 5_000_000 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 5_000_001 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 5_000_000 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 5_000_001 := by unfold inScope; decide  -- outside (Prop)
example : inScope 5_000_000 ↔ specInScope 5_000_000 := agree_scope 5_000_000
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax292FiveMillionInclusive
