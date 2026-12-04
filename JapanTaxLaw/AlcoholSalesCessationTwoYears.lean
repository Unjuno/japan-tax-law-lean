import Std
import JapanTaxLaw.TaxFinance

/-
# AlcoholSalesCessationTwoYears — 酒税法 第十四条（二年以上引き続き酒類の販売業をしない場合）

Pinned sources:
  Law id: 328AC0000000006
  Revision: current enforced revision in data/INVENTORY.json
  Article 14, relevant condition cell.
  Normative unit: NORM|8061053b897649c33cb7199be05c6cc7393bb6512a7cc85b18d7b82926fc93cb

Verbatim 原文 needle (scoped main Article 14, 235 chars):
  「二年以上引き続き酒類の販売業をしない場合」

Variable contract:
  requiredYears = 二 = 2
  ceasedTwoYears years = requiredYears <= years   （「以上」 inclusive）

Out of scope: licence/permit consequences, what counts as 販売業, continuity
determination, other articles and legal effects.
No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.AlcoholSalesCessationTwoYears

/-- 原文の「二」= 2（年）。 -/
def requiredYears : Nat := 2

/-- 二年以上引き続き販売業をしない。 -/
def ceasedTwoYears (years : Nat) : Bool :=
  requiredYears <= years

theorem years_is_two : requiredYears = 2 := rfl

theorem one_year : ceasedTwoYears 1 = false := by decide
theorem at_two_years : ceasedTwoYears 2 = true := by decide
theorem three_years : ceasedTwoYears 3 = true := by decide

end JapanTaxLaw.AlcoholSalesCessationTwoYears
