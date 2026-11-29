import JapanTaxLaw.LocalTax701_56OneMillionStrictSpec

/- Kernel-decided boundary checks for 「前項の免れた税額が百万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、百万円を超える」. -/
namespace JapanTaxLaw.LocalTax701_56OneMillionStrict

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

end JapanTaxLaw.LocalTax701_56OneMillionStrict
