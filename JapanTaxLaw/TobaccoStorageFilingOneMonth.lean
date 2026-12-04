import Std
import JapanTaxLaw.TaxFinance

/-
# TobaccoStorageFilingOneMonth — たばこ税法施行令? (law 359AC0000000072) 第七条
（施行日から起算して一月以内に貯蔵場所ごとの申告書を提出）

Pinned sources:
  Law id: 359AC0000000072
  Revision: current enforced revision in data/INVENTORY.json
  Article 7, relevant provision.
  Normative unit: NORM|e7fb13b9a8fed2a6c14def4c6241a70264c1dd20e6d5ed0fa38bea8515bd1270

Verbatim 原文 needle (scoped main Article 7, 860 chars):
  「…申告書を、施行日から起算して一月以内に、その貯蔵場所の所在地を所轄する税務署長に提出しなければならない。」

Variable contract (month offsets; caller establishes month indices):
  monthLimit = 一 = 1
  within1 months = months <= monthLimit   （「以内」 inclusive）

Out of scope: the tobacco classification, declaration contents, the
enforcement-date determination, other articles and legal effects.
No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.TobaccoStorageFilingOneMonth

/-- 原文の「一」= 1（月）。 -/
def monthLimit : Nat := 1

/-- 施行日から一月以内（上限 inclusive）。 -/
def within1 (months : Nat) : Bool :=
  months <= monthLimit

theorem limit_is_one : monthLimit = 1 := rfl

theorem zero_months : within1 0 = true := by decide
theorem at_limit : within1 1 = true := by decide
theorem past_limit : within1 2 = false := by decide

end JapanTaxLaw.TobaccoStorageFilingOneMonth
