import JapanTaxLaw.AlcoholSalesCessationTwoYears
import JapanTaxLaw.AlcoholSalesCessationTwoYearsSpec

/-
# AlcoholSalesCessationTwoYearsTests — 酒税法 14 の kernel-decided 検証

Pinned: law 328AC0000000006 / Article 14.
Coverage: 二=2, inclusive boundary 1/2/3, impl/spec agreement.
-/

namespace JapanTaxLaw.AlcoholSalesCessationTwoYears

example : requiredYears = 2 := by decide
example : ceasedTwoYears 1 = false := by decide
example : ceasedTwoYears 2 = true := by decide
example : ceasedTwoYears 3 = true := by decide

example : requiredYears = specYears := by decide
example : ceasedTwoYears 1 = specCeased 1 := by decide
example : ceasedTwoYears 2 = specCeased 2 := by decide
example : ceasedTwoYears 3 = specCeased 3 := by decide

end JapanTaxLaw.AlcoholSalesCessationTwoYears
