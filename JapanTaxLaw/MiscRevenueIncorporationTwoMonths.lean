import Std
import JapanTaxLaw.TaxFinance

/-
# MiscRevenueIncorporationTwoMonths — 国庫納付法? (law 329CO0000000051) 第二条? ただし書
（支払を要しなくなつた日の属する月の末日から二月以内に雑収入として歳入に組み入れる）

Pinned sources:
  Law id: 329CO0000000051
  Revision: current enforced revision in data/INVENTORY.json
  Article 23, relevant condition cell.
  Normative unit: NORM|fcf9ce6f72aaf4079591c6b612caa7612a6841d4da2a89ef5c61c44aee102b90

Verbatim 原文 needle (scoped main Article 23, 233 chars):
  「…その支払を要しなくなつた日の属する月の末日から二月以内に、一般会計又は特別会計の雑収入として歳入に組み入れるものとする。」

Variable contract (month offsets; caller establishes the month index):
  monthLimit = 二 = 2
  within2 months = months <= monthLimit   （「以内」 inclusive）

Out of scope: the determination that payment is no longer required, the
account classification, the cabinet-office rule, other articles and effects.
No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.MiscRevenueIncorporationTwoMonths

/-- 原文の「二」= 2（月）。 -/
def monthLimit : Nat := 2

/-- 月末から二月以内（上限 inclusive）。 -/
def within2 (months : Nat) : Bool :=
  months <= monthLimit

theorem limit_is_two : monthLimit = 2 := rfl

theorem zero_months : within2 0 = true := by decide
theorem one_month : within2 1 = true := by decide
theorem at_limit : within2 2 = true := by decide
theorem past_limit : within2 3 = false := by decide

end JapanTaxLaw.MiscRevenueIncorporationTwoMonths
