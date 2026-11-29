import JapanTaxLaw.TonnageTaxFilingDeadlineFiveDays

/-
# TonnageTaxFilingDeadlineFiveDaysSpec — とん税法施行規則 5 の独立定式

Pinned: law 332AC0000000037, Article 5; needle 「…五日以内に出港しない場合
には…五日を経過する日）までに…」.

Independent restatement: the deadline is the earlier of actual departure and
the five-day cap. Agreement is a separate bridge.
-/

namespace JapanTaxLaw.TonnageTaxFilingDeadlineFiveDays

/-- 独立定式: 五 = 5。 -/
def specDays : Nat := 5

/-- 独立定式: min(departure, arrival + 5)。 -/
def specDeadline (departureDay arrivalDay : Nat) : Nat :=
  if departureDay <= arrivalDay + specDays then departureDay
  else arrivalDay + specDays

theorem agreeDays : fiveDays = specDays := by rfl

theorem agreeDeadline (departureDay arrivalDay : Nat) :
    filingDeadline departureDay arrivalDay = specDeadline departureDay arrivalDay := by
  unfold filingDeadline specDeadline
  rw [agreeDays]

example : specDeadline 12 10 = 12 := by decide
example : specDeadline 16 10 = 15 := by decide

end JapanTaxLaw.TonnageTaxFilingDeadlineFiveDays
