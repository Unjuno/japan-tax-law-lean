import Std
import JapanTaxLaw.TaxFinance

/-
# ShareholderOfficerOverlapHalf — 地方交付税法施行令 第三十一条
（株主法人の役員の二分の一以上、又は代表権限役員が特定法人の役員・使用人を兼務／曾任）

Pinned sources:
  Law id: 325CO0000000071
  Revision: current enforced revision in data/INVENTORY.json
  Article 31, relevant condition cell.
  Normative unit: NORM|9e0b323fe24f7ee45df324ef6be96f43c040d0c40336a4b13c61d75735dc6076

Verbatim 原文 needle (scoped main Article 31, 1988 chars):
  「当該株主法人の役員の二分の一以上又は代表する権限を有する役員が、当該特定法人の役員若しくは使用人を兼務している者又は…であつた者であること。」

Variable contract (cross-multiplied exact fraction; inputs caller-established):
  fractionDen = 二 = 2, fractionNum = 一 = 1（二分の一）
  overlapHalf officers overlapping =
      fractionDen * overlapping >= fractionNum * officers
      （overlapping / officers >= 1/2, 「以上」 inclusive）
  OR-branch: a representative-authority officer with overlap (current or past)
  is modelled as a separate Bool input `representativeOverlap`.

The "OR" combination is `overlapHalf || representativeOverlap`.

Out of scope: officer/employee classification, the representative-authority
determination, the special-relationship consequences, other articles and
legal effects. No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.ShareholderOfficerOverlapHalf

/-- 原文の「二」= 2（分母）。 -/
def fractionDenominator : Nat := 2

/-- 原文の「一」= 1（分子）。 -/
def fractionNumerator : Nat := 1

/-- 役員の二分の一以上が兼務・曾任。 -/
def overlapHalf (officers overlapping : Nat) : Bool :=
  fractionDenominator * overlapping >= fractionNumerator * officers

/-- 二分の一以上 又は 代表権限役員の兼務・曾任。 -/
def qualifies (officers overlapping : Nat) (representativeOverlap : Bool) : Bool :=
  overlapHalf officers overlapping || representativeOverlap

theorem den_is_two : fractionDenominator = 2 := rfl
theorem num_is_one : fractionNumerator = 1 := rfl

theorem one_of_two : overlapHalf 2 1 = true := by decide
theorem zero_of_two : overlapHalf 2 0 = false := by decide
theorem one_of_three : overlapHalf 3 1 = false := by decide
theorem two_of_three : overlapHalf 3 2 = true := by decide
theorem rep_branch : qualifies 2 0 true = true := by decide
theorem neither : qualifies 2 0 false = false := by decide

end JapanTaxLaw.ShareholderOfficerOverlapHalf
