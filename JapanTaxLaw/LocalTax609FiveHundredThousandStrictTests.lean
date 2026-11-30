import JapanTaxLaw.LocalTax609FiveHundredThousandStrictSpec

/- Kernel-decided boundary checks for 「加算した金額。次項において「加算後累積納付税額」という。）が五十万円を超えるときは、前項に規定する不申告加算金額は、同項の規定にかかわら」. -/
namespace JapanTaxLaw.LocalTax609FiveHundredThousandStrict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 499_999 = false := by decide  -- threshold_below
example : inScopeBool 500_000 = false := by decide  -- threshold_at (exclusive)
example : inScopeBool 500_001 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : ¬ inScope 500_000 := by unfold inScope; decide  -- threshold_at (exclusive, Prop)
example : inScope 500_001 := by unfold inScope; decide  -- outside (Prop, above)
example : inScope 500_001 ↔ specInScope 500_001 := agree_scope 500_001
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax609FiveHundredThousandStrict
