import Std
import JapanTaxLaw.TaxFinance

/-
# TonnageTaxFilingDeadlineFiveDays — とん税法施行規則 第五条
（外国貿易船の出港時まで、但し入港から五日以内に出港しない場合は五日経過日までに申告・納付）

Pinned sources:
  Law id: 332AC0000000037
  Revision: current enforced revision in data/INVENTORY.json
  Article 5, relevant provision.
  Normative unit: NORM|d01f5208a9071b66c1bf21acd2c04a9d930fcf99561a16bac96f06a44bd27bc5

Verbatim 原文 needle (scoped main Article 5, 546 chars):
  「…当該外国貿易船の出港の時（当該外国貿易船が入港の日から起算して五日以内に出港しない場合には、入港の日から起算して五日を経過する日）までに…申告書を税関に提出し…」

Variable contract (day indices; caller establishes the day count 五日):
  fiveDays = 五 = 5
  filingDeadline departureDay arrivalDay =
      if departureDay <= arrivalDay + fiveDays then departureDay
      else arrivalDay + fiveDays
    i.e. min(departureDay, arrivalDay + 5) — the earlier of actual departure
    and the five-day cap when departure does not happen within five days.

Out of scope: the declaration contents, tax computation, customs procedure,
other articles and legal effects. No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.TonnageTaxFilingDeadlineFiveDays

/-- 原文の「五」= 5（日）。 -/
def fiveDays : Nat := 5

/-- 出港時と五日経過日のうち早い方を期限とする。 -/
def filingDeadline (departureDay arrivalDay : Nat) : Nat :=
  if departureDay <= arrivalDay + fiveDays then departureDay
  else arrivalDay + fiveDays

theorem days_is_five : fiveDays = 5 := rfl

-- 境界（入港=10, cap=15）
theorem departs_within_five : filingDeadline 12 10 = 12 := by decide
theorem departs_at_cap : filingDeadline 15 10 = 15 := by decide
theorem departs_after_cap : filingDeadline 16 10 = 15 := by decide

end JapanTaxLaw.TonnageTaxFilingDeadlineFiveDays
