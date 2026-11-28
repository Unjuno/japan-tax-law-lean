import JapanTaxLaw.LocalTax724OneMillionStrictSpec

/- Kernel-decided boundary checks for 「第一項の免れた税額又は前項の納入しなかつた金額が百万円を超える場合には」. -/
namespace JapanTaxLaw.LocalTax724OneMillionStrict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 999_999 = false := by decide  -- threshold_below
example : inScopeBool 1_000_000 = false := by decide  -- threshold_at (exclusive)
example : inScopeBool 1_000_001 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : ¬ inScope 1_000_000 := by unfold inScope; decide  -- threshold_at (exclusive, Prop)
example : inScope 1_000_001 := by unfold inScope; decide  -- outside (Prop, above)
example : inScope 1_000_001 ↔ specInScope 1_000_001 := agree_scope 1_000_001
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax724OneMillionStrict
