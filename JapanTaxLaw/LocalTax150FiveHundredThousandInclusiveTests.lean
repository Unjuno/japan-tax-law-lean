import JapanTaxLaw.LocalTax150FiveHundredThousandInclusiveSpec

/- Kernel-decided boundary checks for 「五十万円以下の罰金に処する。一前条第一項の規定による徴税吏員の帳簿書類その他の物件の検査を拒み、妨げ、」. -/
namespace JapanTaxLaw.LocalTax150FiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 499_999 = true := by decide  -- threshold_below
example : inScopeBool 500_000 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 500_001 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 500_000 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 500_001 := by unfold inScope; decide  -- outside (Prop)
example : inScope 500_000 ↔ specInScope 500_000 := agree_scope 500_000
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax150FiveHundredThousandInclusive
