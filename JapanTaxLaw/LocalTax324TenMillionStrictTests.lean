import JapanTaxLaw.LocalTax324TenMillionStrictSpec

/- Kernel-decided boundary checks for 「は、同項の規定にかかわらず、千万円を超える額でそ」. -/
namespace JapanTaxLaw.LocalTax324TenMillionStrict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 9_999_999 = false := by decide  -- threshold_below
example : inScopeBool 10_000_000 = false := by decide  -- threshold_at (exclusive)
example : inScopeBool 10_000_001 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : ¬ inScope 10_000_000 := by unfold inScope; decide  -- threshold_at (exclusive, Prop)
example : inScope 10_000_001 := by unfold inScope; decide  -- outside (Prop, above)
example : inScope 10_000_001 ↔ specInScope 10_000_001 := agree_scope 10_000_001
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax324TenMillionStrict
