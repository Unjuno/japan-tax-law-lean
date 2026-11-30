import JapanTaxLaw.LocalTaxArt20_3CompensationWithinThirtyDays

/-!
# LocalTaxArt20_3CompensationWithinThirtyDaysSpec — independent typed specification

Pinned source identical to the implementation module (地方税法 art.20の3(3),
「三十日以内にしなければならない」). The threshold is restated from the 原文 as a plain
`Nat` literal read independently of the implementation, and the comparison uses the
complementary strict form (`30 < elapsed → false`) so this spec does not reuse the
implementation's `<=` predicate. 「以内」 is inclusive: the boundary 30 is true.
The `agree*` helper is finite test scaffolding, not a universal proof.
LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.LocalTaxArt20_3CompensationWithinThirtyDays

/-- Independent restatement of 「三十日」 (elapsed days). -/
def specElapsedDayLimit : Nat := 30

/-- Independent formulation: not (30 < elapsed). -/
def specDeadlineSatisfied (elapsed : Nat) : Bool :=
  if 30 < elapsed then false else true

example : specElapsedDayLimit = 30 := by decide
example : specDeadlineSatisfied 0 = true := by decide
example : specDeadlineSatisfied 29 = true := by decide
example : specDeadlineSatisfied 30 = true := by decide
example : specDeadlineSatisfied 31 = false := by decide

/-- Kernel-decided agreement on an enumerated grid (finite, not universal). -/
def agreeLocalTaxArt20_3CompensationWithinThirtyDays : Bool :=
  let days := [0, 1, 2, 29, 30, 31, 60]
  (deadlineDays == specElapsedDayLimit) &&
    days.all fun d => withinDeadline d == specDeadlineSatisfied d

example : agreeLocalTaxArt20_3CompensationWithinThirtyDays = true := by decide

end JapanTaxLaw.LocalTaxArt20_3CompensationWithinThirtyDays
