import JapanTaxLaw.WeldedJointAntidumpingRate
import JapanTaxLaw.WeldedJointAntidumpingRateSpec

/-
# WeldedJointAntidumpingRateTests — 炭素鋼溶接継手不当廉売関税政令 2(1) の kernel-decided 検証

Pinned: law 429CO0000000324 / revision 429CO0000000324_20180331_430CO0000000121.
Coverage: 69.2/41.8/57.3 literals, origin+producer selection, impl/spec agreement.
-/

namespace JapanTaxLaw.WeldedJointAntidumpingRate

example : koreaRate = 692 := by decide
example : tkRate = 418 := by decide
example : chinaRate = 573 := by decide
example : rate Origin.korea false = some 692 := by decide
example : rate Origin.korea true = some 418 := by decide
example : rate Origin.china false = some 573 := by decide
example : rate Origin.china true = some 573 := by decide

example : koreaRate = specKorea := by decide
example : tkRate = specTk := by decide
example : chinaRate = specChina := by decide
example : specKorea = 692 := by decide
example : specTk = 418 := by decide
example : specChina = 573 := by decide

end JapanTaxLaw.WeldedJointAntidumpingRate
