import JapanTaxLaw.LocalTax72_49FalseReturnFineUpTo500KInclusiveSpec

/- Kernel-decided boundary checks for 「前条第五項に規定する更正請求書に偽りの記載をして関係道府県知事に提出したときは、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。」. -/
namespace JapanTaxLaw.LocalTax72_49FalseReturnFineUpTo500KInclusive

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
example (fine : Nat) : inScope fine ↔ specInScope fine := agree_scope fine

end JapanTaxLaw.LocalTax72_49FalseReturnFineUpTo500KInclusive
