import Std
import JapanTaxLaw.TaxFinance

/-
# PublicCorpFiscalYearTwoMonths — 消費税法施行令? (law 363CO0000000360) 第三条
（会計年度等を定めない公共法人等は事業開始日以後二月以内に会計年度等を届け出る）

Pinned sources:
  Law id: 363CO0000000360
  Revision: current enforced revision in data/INVENTORY.json
  Article 3, relevant condition cell.
  Normative unit: NORM|b1397c12956244591fa1c27a4162e0cf66de46f9e0d9c8fda650895dd6c14cc3

Verbatim 原文 needle (scoped main Article 3, 1105 chars):
  「…課税資産の譲渡等…に係る事業を開始した日以後二月以内に、会計年度等を定めてこれを納税地を所轄する税務署長に届け出なければならない。」

Variable contract (month offsets; caller establishes month indices):
  monthLimit = 二 = 2
  within2 months = months <= monthLimit   （「以内」 inclusive）

Out of scope: the public-corp classification, taxable-transfer definition,
the filing mechanics, other articles and legal effects.
No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.PublicCorpFiscalYearTwoMonths

/-- 原文の「二」= 2（月）。 -/
def monthLimit : Nat := 2

/-- 事業開始日から二月以内（上限 inclusive）。 -/
def within2 (months : Nat) : Bool :=
  months <= monthLimit

theorem limit_is_two : monthLimit = 2 := rfl

theorem zero_months : within2 0 = true := by decide
theorem one_month : within2 1 = true := by decide
theorem at_limit : within2 2 = true := by decide
theorem past_limit : within2 3 = false := by decide

end JapanTaxLaw.PublicCorpFiscalYearTwoMonths
