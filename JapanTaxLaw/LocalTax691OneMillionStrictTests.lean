import JapanTaxLaw.LocalTax691OneMillionStrictSpec

/- Kernel-decided boundary checks for 「百万円を超える場合には、情状により、当該各項の罰金の額は、当該各項の規定にかかわらず、百万円を超える額でその免れた税額又は納入しなかつた金額に相当する額以下の額とするこ」. -/
namespace JapanTaxLaw.LocalTax691OneMillionStrict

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

end JapanTaxLaw.LocalTax691OneMillionStrict
