import JapanTaxLaw.InheritanceTax38FiveTenthsInclusiveSpec

/- Kernel-decided boundary checks for 「五以上である場合には、延納税額を不動産等の価額」. -/
namespace JapanTaxLaw.InheritanceTax38FiveTenthsInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 4 = false := by decide  -- threshold_below
example : inScopeBool 5 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 6 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 5 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 4 := by unfold inScope; decide  -- outside (Prop)
example : inScope 5 ↔ specInScope 5 := agree_scope 5
example (tenths : Nat) : inScope tenths ↔ specInScope tenths := agree_scope tenths

end JapanTaxLaw.InheritanceTax38FiveTenthsInclusive
