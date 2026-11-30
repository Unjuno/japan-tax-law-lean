import Std
import JapanTaxLaw.TaxFinance

/-
# TaxAccountantDisqualificationThreeYears — 税理士法 第十条（三年以内の試験受験禁止期間）
（処分を受けた者に対し情状により三年以内の期間を定めて税理士試験を受けることができない）

Pinned sources:
  Law id: 326AC1000000237
  Revision: current enforced revision in data/INVENTORY.json
  Article 10, relevant provision cell.
  Normative unit: NORM|3114a98c6a1a24627ddc7f062687fa632ce921e183c6bdfa4b2e3702a09c174d

Verbatim 原文 needle (scoped main Article 10, 282 chars):
  「国税審議会は、第一項の規定による処分を受けた者に対し、情状により三年以内の期間を定めて税理士試験を受けることができないものとすることができる。」

Variable contract (year count; caller establishes the specified period):
  yearLimit = 三 = 3
  withinLimit years = years <= yearLimit   （「以内」 inclusive）

The period is set 「情状により」 within the three-year cap; the discretion
itself is out of scope — only the upper bound is modelled.

Out of scope: the disciplinary grounds, the circumstances assessment, the
examination procedure, other articles and legal effects.
No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.TaxAccountantDisqualificationThreeYears

/-- 原文の「三」= 3（年）。 -/
def yearLimit : Nat := 3

/-- 三年以内（上限 inclusive）。 -/
def withinLimit (years : Nat) : Bool :=
  years <= yearLimit

theorem limit_is_three : yearLimit = 3 := rfl

theorem zero_years : withinLimit 0 = true := by decide
theorem two_years : withinLimit 2 = true := by decide
theorem at_limit : withinLimit 3 = true := by decide
theorem past_limit : withinLimit 4 = false := by decide

end JapanTaxLaw.TaxAccountantDisqualificationThreeYears
