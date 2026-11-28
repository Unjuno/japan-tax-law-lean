import JapanTaxLaw.LocalTax724WaterBenefitThreeYearsInclusiveSpec

/- Kernel-decided boundary checks for 「水利地益税等の全部又は一部を免れたときは、その違反行為をした者は、三年以下の拘禁刑若し」. -/
namespace JapanTaxLaw.LocalTax724WaterBenefitThreeYearsInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 2 = true := by decide  -- threshold_below
example : inScopeBool 3 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 4 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 3 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 4 := by unfold inScope; decide  -- outside (Prop)
example : inScope 3 ↔ specInScope 3 := agree_scope 3
example (years : Nat) : inScope years ↔ specInScope years := agree_scope years

end JapanTaxLaw.LocalTax724WaterBenefitThreeYearsInclusive
