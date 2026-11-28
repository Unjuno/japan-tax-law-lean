import JapanTaxLaw.LocalTax321_8OneHundredMillionStrictSpec

/- Kernel-decided boundary checks for 「）現在における資本金の額又は出資金の額が一億円を超える」. -/
namespace JapanTaxLaw.LocalTax321_8OneHundredMillionStrict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 99_999_999 = false := by decide  -- threshold_below
example : inScopeBool 100_000_000 = false := by decide  -- threshold_at (exclusive)
example : inScopeBool 100_000_001 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : ¬ inScope 100_000_000 := by unfold inScope; decide  -- threshold_at (exclusive, Prop)
example : inScope 100_000_001 := by unfold inScope; decide  -- outside (Prop, above)
example : inScope 100_000_001 ↔ specInScope 100_000_001 := agree_scope 100_000_001
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax321_8OneHundredMillionStrict
