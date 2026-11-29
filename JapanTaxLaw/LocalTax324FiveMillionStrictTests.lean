import JapanTaxLaw.LocalTax324FiveMillionStrictSpec

/- Kernel-decided boundary checks for 「らず、五百万円を超える額でその免れ」. -/
namespace JapanTaxLaw.LocalTax324FiveMillionStrict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 4_999_999 = false := by decide  -- threshold_below
example : inScopeBool 5_000_000 = false := by decide  -- threshold_at (exclusive)
example : inScopeBool 5_000_001 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : ¬ inScope 5_000_000 := by unfold inScope; decide  -- threshold_at (exclusive, Prop)
example : inScope 5_000_001 := by unfold inScope; decide  -- outside (Prop, above)
example : inScope 5_000_001 ↔ specInScope 5_000_001 := agree_scope 5_000_001
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax324FiveMillionStrict
