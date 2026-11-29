import Std
import JapanTaxLaw.TaxFinance

/-
# CoopEstablishmentTwoThirds — 酒販組合設立 組合員数の三分の二以上要件
（酒販組合は組合員の総数が資格者総数の三分の二以上でなければ設立できない）

Pinned sources:
  Law id: 328AC0000000007
  Revision: current enforced revision in data/INVENTORY.json
  Article 14, relevant paragraph.
  Normative unit: NORM|9f0ad0b93b9268bf747d9a2568492ce6c05b2327b959084472d963aee815e348

Verbatim 原文 needle (scoped main Article 14, 502 chars):
  「酒販組合は、その組合員の総数が当該酒販組合の組合員たる資格を有する者の総数の三分の二以上でなければ、設立することができない。」

Variable contract (cross-multiplied exact fraction; inputs caller-established):
  numerator = 二 = 2, denominator = 三 = 3（三分の二）
  qualifies members eligible = denominator * members >= numerator * eligible
      （members / eligible >= 2/3, 「以上」 inclusive）

Out of scope: eligibility determination, cooperative formation procedure,
other articles and legal effects. No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.CoopEstablishmentTwoThirds

/-- 原文の「三」= 3（分母）。 -/
def fractionDenominator : Nat := 3

/-- 原文の「二」= 2（分子）。 -/
def fractionNumerator : Nat := 2

/-- 三分の二以上（交差乗算、上限 inclusive）。 -/
def qualifies (members eligible : Nat) : Bool :=
  fractionDenominator * members >= fractionNumerator * eligible

theorem denominator_is_three : fractionDenominator = 3 := rfl
theorem numerator_is_two : fractionNumerator = 2 := rfl

-- 境界: eligible=3 -> members=2 true, members=1 false; eligible=6 -> 4 true
theorem two_of_three : qualifies 2 3 = true := by decide
theorem one_of_three : qualifies 1 3 = false := by decide
theorem four_of_six : qualifies 4 6 = true := by decide
theorem three_of_six : qualifies 3 6 = false := by decide
theorem all_members : qualifies 5 5 = true := by decide

end JapanTaxLaw.CoopEstablishmentTwoThirds
