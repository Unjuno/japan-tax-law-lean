import JapanTaxLaw.WeldedJointAntidumpingRate

/-
# WeldedJointAntidumpingRateSpec — 炭素鋼溶接継手不当廉売関税政令 2(1) の独立定式

Pinned: law 429CO0000000324, revision 429CO0000000324_20180331_430CO0000000121,
Article 2 Paragraph 1; needle 「…六十九・二パーセント…四十一・八パーセント…
五十七・三パーセントとする」.

Independent restatement: the per-mille rate depends on origin and (for Korea)
producer. Definitions use independent numerals; agreement is a bridge.
-/

namespace JapanTaxLaw.WeldedJointAntidumpingRate

/-- 独立定式: 六十九・二 = 692/1000。 -/
def specKorea : Nat := 692

/-- 独立定式: 四十一・八 = 418/1000。 -/
def specTk : Nat := 418

/-- 独立定式: 五十七・三 = 573/1000。 -/
def specChina : Nat := 573

theorem agreeKorea : koreaRate = specKorea := by rfl
theorem agreeTk : tkRate = specTk := by rfl
theorem agreeChina : chinaRate = specChina := by rfl

example : specKorea = 692 := by decide
example : specTk = 418 := by decide
example : specChina = 573 := by decide

end JapanTaxLaw.WeldedJointAntidumpingRate
