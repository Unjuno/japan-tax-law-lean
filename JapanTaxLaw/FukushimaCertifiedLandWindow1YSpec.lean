import JapanTaxLaw.FukushimaCertifiedLandWindow1Y

/-
# FukushimaCertifiedLandWindow1YSpec — 福島復興不均一課税省令 1(1)(2) の独立定式

Pinned: law 425M60000008049, revision 425M60000008049_20260401_508M60000008052,
Article 1 Paragraph 1 Item 2; needle = full cell text.

Independent restatement: acquisition must be on/after submission, and
construction must start strictly after acquisition but within one year.
Agreement is a separate bridge.
-/

namespace JapanTaxLaw.FukushimaCertifiedLandWindow1Y

/-- 独立定式: 一 = 1。 -/
def specYear : Nat := 1

/-- 独立定式: submit <= acq < start <= acq + oneYear。 -/
def specEligible (submitDay acqDay startDay oneYearDays : Nat) : Bool :=
  submitDay <= acqDay && acqDay < startDay && startDay <= acqDay + oneYearDays

theorem agreeYear : yearCount = specYear := by rfl

theorem agreeEligible (s a st d : Nat) :
    eligibleLand s a st d = specEligible s a st d := by
  unfold eligibleLand specEligible
  rfl

example : specEligible 0 10 11 365 = true := by decide
example : specEligible 0 10 10 365 = false := by decide

end JapanTaxLaw.FukushimaCertifiedLandWindow1Y
