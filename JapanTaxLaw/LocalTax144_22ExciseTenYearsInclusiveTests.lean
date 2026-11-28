import JapanTaxLaw.LocalTax144_22ExciseTenYearsInclusiveSpec

/- Kernel-decided boundary checks for 「免税証の交付を受け、免税軽油の引取りを行つたときは、その違反行為をした者は、十年以下の拘禁刑若し」. -/
namespace JapanTaxLaw.LocalTax144_22ExciseTenYearsInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 9 = true := by decide  -- threshold_below
example : inScopeBool 10 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 11 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 10 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 11 := by unfold inScope; decide  -- outside (Prop)
example : inScope 10 ↔ specInScope 10 := agree_scope 10
example (years : Nat) : inScope years ↔ specInScope years := agree_scope years

end JapanTaxLaw.LocalTax144_22ExciseTenYearsInclusive
