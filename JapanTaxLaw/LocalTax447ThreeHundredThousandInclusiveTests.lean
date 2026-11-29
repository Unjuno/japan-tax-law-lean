import JapanTaxLaw.LocalTax447ThreeHundredThousandInclusiveSpec

/- Kernel-decided boundary checks for 「違反行為をした者は、三十万円以下の罰金に処する。一前条第一項の規定による徴税吏員の帳簿書類そ」. -/
namespace JapanTaxLaw.LocalTax447ThreeHundredThousandInclusive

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

end JapanTaxLaw.LocalTax447ThreeHundredThousandInclusive
