import JapanTaxLaw.CustomsTariffArt7NinetyDayPeriod

/-!
# CustomsTariffArt7NinetyDayPeriodSpec — independent typed specification

Pinned source identical to the implementation module (関税定率法 art.7(3)(2)).
The 90-day offset is restated as a plain `Nat` literal read independently from
「九十日前」. The specification chooses the later start by an explicit
comparison rather than `max`, and expresses the period bounds in complementary
form, so it does not reuse the implementation's predicates.
-/

namespace JapanTaxLaw.CustomsTariffArt7NinetyDayPeriod

/-- Independent restatement of 「九十」 (days). -/
def specLookback : Nat := 90

/-- Independent later-start selection. -/
def specStart (provisionalDay violationDay : Nat) : Nat :=
  let p := provisionalDay - specLookback
  if p >= violationDay then p else violationDay

/-- Independent period: not (day < start) and not (designation <= day). -/
def specInPeriod (day provisionalDay violationDay designationDay : Nat) : Bool :=
  let s := specStart provisionalDay violationDay
  if day < s then false
  else if designationDay <= day then false
  else true

example : specLookback = 90 := by decide
example : specStart 100 50 = 10 := by decide
example : specStart 89 50 = 50 := by decide
example : specInPeriod 9 100 50 100 = false := by decide
example : specInPeriod 10 100 50 100 = true := by decide
example : specInPeriod 100 100 50 100 = false := by decide

/-- Kernel-decided agreement on an enumerated grid (finite, not universal). -/
def agreeCustomsTariffArt7NinetyDayPeriod : Bool :=
  let days := [0, 9, 10, 50, 99, 100, 101]
  let provisionals := [89, 90, 91, 100]
  let violations := [0, 50, 95]
  let designations := [100, 120]
  days.all fun d =>
    provisionals.all fun p =>
      violations.all fun v =>
        designations.all fun g =>
          inPeriod d p v g == specInPeriod d p v g

example : agreeCustomsTariffArt7NinetyDayPeriod = true := by decide

end JapanTaxLaw.CustomsTariffArt7NinetyDayPeriod
