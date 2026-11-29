import Std
import JapanTaxLaw.TaxFinance

/-
# TaxAffairsExperienceTwoYears — 税理士法 第三条 ただし書（三年? いいえ 二年以上）
（第一号・第二号該当者は租税又は会計事務従事期間が通算して二年以上必要）

Pinned sources:
  Law id: 326AC1000000237
  Revision: current enforced revision in data/INVENTORY.json
  Article 3, proviso (ただし書).
  Normative unit: NORM|a8a9c3684bd297480da9641d446dde059eea6ef0a317fa241654487010282185

Verbatim 原文 needle (scoped main Article 3, 394 chars):
  「ただし、第一号又は第二号に該当する者については、租税に関する事務又は会計に関する事務で政令で定めるものに従事した期間が通算して二年以上あることを必要とする。」

Variable contract:
  requiredYears = 二 = 2
  qualified years = requiredYears <= years   （「以上」 inclusive）
  The 第一号/第二号 references are not the operative numeral.

Out of scope: the item-1/2 classifications, the cabinet-order definition of
qualifying work, aggregation rules for periods, other articles and legal effects.
No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.TaxAffairsExperienceTwoYears

/-- 原文の「二」= 2（年）。 -/
def requiredYears : Nat := 2

/-- 通算二年以上（上限 inclusive）。 -/
def qualified (years : Nat) : Bool :=
  requiredYears <= years

theorem years_is_two : requiredYears = 2 := rfl

theorem one_year : qualified 1 = false := by decide
theorem at_two_years : qualified 2 = true := by decide
theorem three_years : qualified 3 = true := by decide
theorem zero_years : qualified 0 = false := by decide

end JapanTaxLaw.TaxAffairsExperienceTwoYears
