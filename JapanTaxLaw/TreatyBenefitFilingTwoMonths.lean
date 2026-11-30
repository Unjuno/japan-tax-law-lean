import Std
import JapanTaxLaw.TaxFinance

/-
# TreatyBenefitFilingTwoMonths — 租税条約等特例法施行規則 第九条の二 第二項
（事業年度終了の日の翌日から二月以内に特例届出書等を提出）

Pinned sources:
  Law id: 344M50000048001
  Revision: current enforced revision in data/INVENTORY.json
  Article 9_2, relevant provision cell.
  Normative unit: NORM|9a0a073db98f3b07829f37c9fcc7c34fe1640447ab57e84f37548c07214e06d1

Verbatim 原文 needle (scoped main Article 9_2, 4466 chars):
  「…その事業年度終了の日の翌日から二月以内に、その者の法人税の納税地の
  所轄税務署長に提出しなければならない。」

Variable contract (month offsets; caller establishes month indices):
  monthLimit = 二 = 2
  within2 months = months <= monthLimit   （「以内」 inclusive）

Out of scope: the qualifying treaty-benefit conditions, the filing contents,
the exception for corporations that filed a final return, other articles and
legal effects. No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.TreatyBenefitFilingTwoMonths

/-- 原文の「二」= 2（月）。 -/
def monthLimit : Nat := 2

/-- 事業年度終了翌日から二月以内（上限 inclusive）。 -/
def within2 (months : Nat) : Bool :=
  months <= monthLimit

theorem limit_is_two : monthLimit = 2 := rfl

theorem zero_months : within2 0 = true := by decide
theorem one_month : within2 1 = true := by decide
theorem at_limit : within2 2 = true := by decide
theorem past_limit : within2 3 = false := by decide

end JapanTaxLaw.TreatyBenefitFilingTwoMonths
