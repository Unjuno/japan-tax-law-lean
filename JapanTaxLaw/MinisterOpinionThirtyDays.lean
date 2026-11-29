import Std
import JapanTaxLaw.TaxFinance

/-
# MinisterOpinionThirtyDays — law 335AC0000000036 第七条の七 第二項
（意見を求められた日から起算して三十日以内に書面で意見を述べる）

Pinned sources:
  Law id: 335AC0000000036
  Revision: current enforced revision in data/INVENTORY.json
  Article 7_7, Paragraph 2.
  Normative unit: NORM|d3d1c9f0f98de38d63abf295cb83356204c505a4b109b8a7162ebde118da02c2

Verbatim 原文 needle (scoped main Article 7_7, 2259 chars):
  「…正当な理由がある場合を除き、その求めがあつた日から起算して三十日以内に、書面により意見を述べなければならない。」

Variable contract (elapsed whole days; caller establishes day indices):
  dayLimit = 三十 = 30
  within30 days = days <= dayLimit   （「以内」 inclusive）

The 正当な理由 carve-out is recorded, not modelled.

Out of scope: the opinion's subject matter, ministries' identities, the
carve-out determination, other articles and legal effects.
No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.MinisterOpinionThirtyDays

/-- 原文の「三十」= 30（日）。 -/
def dayLimit : Nat := 30

/-- 求められた日から三十日以内（上限 inclusive）。 -/
def within30 (days : Nat) : Bool :=
  days <= dayLimit

theorem limit_is_30 : dayLimit = 30 := rfl

theorem zero_days : within30 0 = true := by decide
theorem twenty_nine_days : within30 29 = true := by decide
theorem at_limit : within30 30 = true := by decide
theorem past_limit : within30 31 = false := by decide

end JapanTaxLaw.MinisterOpinionThirtyDays
