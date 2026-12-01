import JapanTaxLaw.OkinawaFacilityCostExceeds50M
import JapanTaxLaw.OkinawaFacilityCostExceeds50MSpec

/-
# OkinawaFacilityCostExceeds50MTests — 沖縄振興不均一課税省令 3(2)(1)イ の kernel-decided 検証

Pinned: law 404M50000008008 / revision 404M50000008008_20020301_414M60000008019.
Coverage: 五千万=50000000, strict boundary (equal false / +1 true), impl/spec agreement.
-/

namespace JapanTaxLaw.OkinawaFacilityCostExceeds50M

example : costThreshold = 50000000 := by decide
example : exceeds50M 49999999 = false := by decide
example : exceeds50M 50000000 = false := by decide
example : exceeds50M 50000001 = true := by decide
example : exceeds50M 100000000 = true := by decide

example : costThreshold = specThreshold := by decide
example : exceeds50M 49999999 = specExceeds 49999999 := by decide
example : exceeds50M 50000000 = specExceeds 50000000 := by decide
example : exceeds50M 50000001 = specExceeds 50000001 := by decide

end JapanTaxLaw.OkinawaFacilityCostExceeds50M
