import Std
import JapanTaxLaw.TaxFinance

/-
# ExpenseEffectOneYear — 法人税法施行令 第二条（支出の効果が一年以上に及ぶ費用）
（法人が支出する費用のうち支出の効果がその支出の日以後一年以上に及ぶもので政令で定めるもの）

Pinned sources:
  Law id: 340AC0000000034
  Revision: current enforced revision in data/INVENTORY.json
  Article 2, relevant definition cell.
  Normative unit: NORM|872e06d63fcaf156c55e9a3079ac829afb242436b1a4c35120a29f8d9d43ae31

Verbatim 原文 needle (scoped main Article 2, 15427 chars, cell-unique):
  「法人が支出する費用のうち支出の効果がその支出の日以後一年以上に及ぶもので政令で定めるものをいう。」

Variable contract:
  requiredYears = 一 = 1
  qualifies years = requiredYears <= years   （「以上」 inclusive）

Out of scope: the cabinet-order list of qualifying expenses, capitalization
treatment, other articles and legal effects. No human legal review;
LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.ExpenseEffectOneYear

/-- 原文の「一」= 1（年）。 -/
def requiredYears : Nat := 1

/-- 支出の効果が一年以上に及ぶ。 -/
def qualifies (years : Nat) : Bool :=
  requiredYears <= years

theorem years_is_one : requiredYears = 1 := rfl

theorem zero_years : qualifies 0 = false := by decide
theorem at_one_year : qualifies 1 = true := by decide
theorem two_years : qualifies 2 = true := by decide

end JapanTaxLaw.ExpenseEffectOneYear
