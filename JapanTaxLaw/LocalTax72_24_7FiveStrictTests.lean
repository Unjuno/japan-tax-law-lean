import JapanTaxLaw.LocalTax72_24_7FiveStrictSpec

/- Kernel-decided boundary checks for 「五項までに規定する標準税率を超える税率で事業税」. -/
namespace JapanTaxLaw.LocalTax72_24_7FiveStrict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 4 = false := by decide  -- threshold_below
example : inScopeBool 5 = false := by decide  -- threshold_at (exclusive)
example : inScopeBool 6 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : ¬ inScope 5 := by unfold inScope; decide  -- threshold_at (exclusive, Prop)
example : inScope 6 := by unfold inScope; decide  -- outside (Prop, above)
example : inScope 6 ↔ specInScope 6 := agree_scope 6
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax72_24_7FiveStrict
