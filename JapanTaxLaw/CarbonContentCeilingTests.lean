import JapanTaxLaw.CarbonContentCeilingSpec

/-! Kernel-decided boundary examples for 不当廉売関税政令 art.1 炭素含有量. -/
namespace JapanTaxLaw.CarbonContentCeiling

example : belowCarbonCeiling 24 := by decide
example : ¬ belowCarbonCeiling 25 := by decide
example : ¬ belowCarbonCeiling 26 := by decide
example : belowCarbonCeiling 0 := by decide
example : specBelowCeiling 24 := by decide
example : specBelowCeiling 24 ↔ belowCarbonCeiling 24 := agreeBelowCeiling 24
example : specBelowCeiling 25 ↔ belowCarbonCeiling 25 := agreeBelowCeiling 25

end JapanTaxLaw.CarbonContentCeiling
