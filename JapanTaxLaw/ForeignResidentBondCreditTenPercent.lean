/-!
# ForeignResidentBondCreditTenPercent — law 337CO0000000227 art.17(1) 10% fixed-rate slice

Pinned sources:
  Law id: 337CO0000000227
  Revision: 337CO0000000227_20260401_508CO0000000083
  Article 17, Paragraph 1, Item 1, Column 2, Sentence 1
  Normative unit: NORM|2da7e4fb2bc943689c28e2f220e798466cdf59910d2731aab504db45eaf69a68

Verbatim 原文 needle (scoped Article 17, 2229 chars, unique):
  「当該償還差益に対する源泉徴収による所得税の額に当該外国居住者等の当該割引債に係る所有期間割合を乗じて計算した金額から期間対応差益（当該割引債の償還差益に当該外国居住者等の当該割引債に係る所有期間割合を乗じて計算した金額をいう。）に百分の十の税率を乗じて計算した金額を控除した残額に相当する金額」

Variable contract (the ratio and gain are inputs; the 10% rate is pinned):
  statutoryRateNum = 十 = 10, statutoryRateDen = 百 = 100 (百分の十 = 1/10)
  ownership ratio num/den is an input; den = 0 yields 0 (unspecified state, isolated)
  integer division floors; subtraction saturates at 0

Out of scope: computing the ownership ratio, other items of art.17, the
redemption-gain derivation, other articles, and all legal effects.
No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.ForeignResidentBondCreditTenPercent

/-- 原文の「百分の十」= 10/100。 -/
def statutoryRateNum : Nat := 10
def statutoryRateDen : Nat := 100

theorem rate_is_ten_percent : statutoryRateNum = 10 := rfl
theorem rate_den_is_hundred : statutoryRateDen = 100 := rfl

/-- 所有期間割合を乗じて計算した金額（分母 0 は未定義状態として 0）。 -/
def ratioApplied (amount : Nat) (num : Nat) (den : Nat) : Nat :=
  if den = 0 then 0 else amount * num / den

/-- 期間対応差益に百分の十の税率を乗じて計算した金額。 -/
def periodTax (gain : Nat) (num : Nat) (den : Nat) : Nat :=
  ratioApplied gain num den * statutoryRateNum / statutoryRateDen

/-- 控除後の残額（Nat の saturation 減算）。 -/
def credit (withheld : Nat) (gain : Nat) (num : Nat) (den : Nat) : Nat :=
  ratioApplied withheld num den - periodTax gain num den

example : statutoryRateNum = 10 := by decide
example : statutoryRateDen = 100 := by decide
example : ratioApplied 100 1 2 = 50 := by decide
example : periodTax 100 1 2 = 5 := by decide
example : credit 100 100 1 2 = 45 := by decide
example : credit 100 100 2 2 = 90 := by decide
example : credit 100 100 0 2 = 0 := by decide
example : credit 100 100 1 0 = 0 := by decide

end JapanTaxLaw.ForeignResidentBondCreditTenPercent
