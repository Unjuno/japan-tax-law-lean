import Std
import JapanTaxLaw.TaxFinance

/-
# MissingPersonOneYear — law 325CO0000000245 第七条の二 第二号
（危難が去つた後一年以上その生死が明らかでないもの）

Pinned sources:
  Law id: 325CO0000000245
  Revision: current enforced revision in data/INVENTORY.json
  Article 7_2, relevant item.
  Normative unit: NORM|baf20fb105bdd7a0443bbbbdeb6a7e2cccc3ac1efa65cd7bb153740a1574ed1c

Verbatim 原文 needle (scoped main Article 7_2, 451 chars):
  「前号に掲げる者以外の者で、死亡の原因となるべき危難に遭遇した者のうちその危難が去つた後一年以上その生死が明らかでないもの」

Variable contract:
  requiredYears = 一 = 1
  qualified years = requiredYears <= years   （「以上」 inclusive）

Out of scope: item-1 classification, the disaster/peril definition, the
consequences of the status, other articles and legal effects.
No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.MissingPersonOneYear

/-- 原文の「一」= 1（年）。 -/
def requiredYears : Nat := 1

/-- 危難後一年以上生死が明らかでない。 -/
def qualified (years : Nat) : Bool :=
  requiredYears <= years

theorem years_is_one : requiredYears = 1 := rfl

theorem zero_years : qualified 0 = false := by decide
theorem at_one_year : qualified 1 = true := by decide
theorem two_years : qualified 2 = true := by decide

end JapanTaxLaw.MissingPersonOneYear
