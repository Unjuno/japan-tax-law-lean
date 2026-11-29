import JapanTaxLaw.LocalTax700_57ThreeHundredThousandInclusiveSpec

/- Kernel-decided boundary checks for 「について虚偽の申告又は報告をしたときは、その違反行為をした者は、三十万円以下」. -/
namespace JapanTaxLaw.LocalTax700_57ThreeHundredThousandInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 299_999 = true := by decide  -- threshold_below
example : inScopeBool 300_000 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 300_001 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 300_000 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 300_001 := by unfold inScope; decide  -- outside (Prop)
example : inScope 300_000 ↔ specInScope 300_000 := agree_scope 300_000
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax700_57ThreeHundredThousandInclusive
