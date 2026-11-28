import JapanTaxLaw.LocalTax317_7FalseStatementFineUpTo500KInclusiveSpec

/- Kernel-decided boundary checks for 「前条第一項から第四項までの規定により提出すべき給与支払報告書、届出書若しくは公的年金等支払報告書を提出しなかつたとき、又は虚偽の記載をした給与支払報告書、届出書若しくは公的年金等支払報告書を提出したときは、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。」. -/
namespace JapanTaxLaw.LocalTax317_7FalseStatementFineUpTo500KInclusive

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

end JapanTaxLaw.LocalTax317_7FalseStatementFineUpTo500KInclusive
