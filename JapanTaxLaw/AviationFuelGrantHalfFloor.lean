import Std
import JapanTaxLaw.TaxFinance

/-
# AviationFuelGrantHalfFloor — 航空機燃料譲与税法施行規則 第一条 第二項
（按分重量が延べ重量の二分の一に満たないときは二分の一の重量とする）

Pinned sources:
  Law id: 347M50000008026 (航空機燃料譲与税法施行規則)
  Revision: 347M50000008026_20250905_507M60000008091 (enforced 2025-09-05)
  Raw snapshot: data/raw/347M50000008026_20250905_507M60000008091.law.json
  Article 1, Paragraph 2, ParagraphSentence, Sentence 1.
  Normative unit: NORM|fd3e5a47038324be12ab6555323e1b22b9a703acf0737e61e9f40c4934253900

Verbatim 原文 needle (scoped main Article 1, 1006 chars):
  「空港を設置している市町村に係る前項の規定により按分した重量が当該空港において国内航空に従事する航空機に係る延べ重量の二分の一の重量に満たないときは、同項の規定にかかわらず、当該延べ重量の二分の一の重量を当該空港を設置している市町村に係る按分延べ重量とする。」

Variable contract (weights in Nat units; caller establishes the inputs):
  denominator = 二 = 2（二分の一）
  apportioned = 前項の規定により按分した重量
  totalWeight = 国内航空に従事する航空機に係る延べ重量
  allocation apportioned totalWeight =
      if 2 * apportioned < totalWeight then totalWeight / 2
      else apportioned
    i.e. max(apportioned, totalWeight / 2) — an allocation FLOOR that overrides
    the default pro-rata result (「同項の規定にかかわらず」).

The comparison is cross-multiplied (2*p < T) to avoid fractional arithmetic;
odd T uses Nat floor division for the floor value, recorded explicitly.

Out of scope: paragraph 1's apportionment formula, the definition/measurement
of 延べ重量 and 国内航空, airport-location determination, paragraph 2's third
sentence (residual share), paragraph 4's passenger analogue, other laws and
legal effects. No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.AviationFuelGrantHalfFloor

/-- 原文の「二」= 2（二分の一の分母）。 -/
def halfDenominator : Nat := 2

/-- 二分の一の重量を下限とする按分延べ重量。 -/
def allocation (apportioned totalWeight : Nat) : Nat :=
  if halfDenominator * apportioned < totalWeight then totalWeight / halfDenominator
  else apportioned

theorem denominator_is_two : halfDenominator = 2 := rfl

-- 境界: 未満 / ちょうど / 超過 / 奇数 T / 零
theorem below_floor : allocation 4 10 = 5 := by decide
theorem at_floor : allocation 5 10 = 5 := by decide
theorem above_floor : allocation 6 10 = 6 := by decide
theorem odd_total_below : allocation 5 11 = 5 := by decide
theorem odd_total_above : allocation 6 11 = 6 := by decide
theorem zero_apportioned : allocation 0 10 = 5 := by decide

end JapanTaxLaw.AviationFuelGrantHalfFloor
