import JapanTaxLaw.CustomsTariffArt9DietReport

/-!
# CustomsTariffArt9DietReportSpec — independent typed specification

Pinned source identical to the implementation module (関税定率法 art.9(14)).
The triggering paragraphs are restated as plain `Nat` literals read
independently from 「第一項、第三項又は第四項」. The specification uses explicit
equality disjunction rather than list membership, so it does not reuse the
implementation's predicate.
-/

namespace JapanTaxLaw.CustomsTariffArt9DietReport

/-- Independent restatement of the triggering paragraphs. -/
def specFirst : Nat := 1
def specThird : Nat := 3
def specFourth : Nat := 4

/-- Independent disjunctive formulation. -/
def specReport (paragraph : Nat) : Bool :=
  if paragraph == specFirst then true
  else if paragraph == specThird then true
  else if paragraph == specFourth then true
  else false

example : specFirst = 1 := by decide
example : specThird = 3 := by decide
example : specFourth = 4 := by decide
example : specReport 0 = false := by decide
example : specReport 1 = true := by decide
example : specReport 2 = false := by decide
example : specReport 3 = true := by decide
example : specReport 4 = true := by decide

/-- Kernel-decided agreement on an enumerated grid (finite, not universal). -/
def agreeCustomsTariffArt9DietReport : Bool :=
  let paragraphs := [0, 1, 2, 3, 4, 5, 6, 14]
  paragraphs.all fun p => reportRequired p == specReport p

example : agreeCustomsTariffArt9DietReport = true := by decide

end JapanTaxLaw.CustomsTariffArt9DietReport
