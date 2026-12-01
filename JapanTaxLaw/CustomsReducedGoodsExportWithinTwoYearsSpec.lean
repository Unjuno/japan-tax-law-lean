import JapanTaxLaw.CustomsReducedGoodsExportWithinTwoYears

/-!
# CustomsReducedGoodsExportWithinTwoYearsSpec — independent typed specification

Pinned source identical to the implementation module (関税定率法 art.18(3),
「二年以内」). The threshold is restated from the 原文 as a plain `Nat` literal
read independently of the implementation, and the comparison is written in the
complementary strict form (`2 < years → false`) so this spec does not reuse the
implementation's `<=` predicate. 「以内」 is inclusive; the boundary 2 is true.
The negation is expressed as an `if` returning the complement, independently of
the implementation's boolean `!`. The agreement helper is finite test scaffolding,
not a universal proof. LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.CustomsReducedGoodsExportWithinTwoYears

/-- Independent restatement of 「二年」 (years since import permission). -/
def specLimit : Nat := 2

/-- Independent formulation: not (2 < years). -/
def specWithin (years : Nat) : Bool :=
  if 2 < years then false else true

/-- Independent formulation of the 徴収 trigger. -/
def specTriggered (years : Nat) : Bool :=
  if 2 < years then true else false

example : specLimit = 2 := by decide
example : specWithin 0 = true := by decide
example : specWithin 1 = true := by decide
example : specWithin 2 = true := by decide
example : specWithin 3 = false := by decide
example : specTriggered 2 = false := by decide
example : specTriggered 3 = true := by decide

/-- Kernel-decided agreement on an enumerated grid (finite, not universal). -/
def agreeCustomsReducedGoodsExportWithinTwoYears : Bool :=
  let years := [0, 1, 2, 3, 10]
  (limitYears == specLimit) &&
    years.all fun y =>
      (exportedWithinLimit y == specWithin y) &&
      (collectionTriggered y == specTriggered y)

example : agreeCustomsReducedGoodsExportWithinTwoYears = true := by decide

end JapanTaxLaw.CustomsReducedGoodsExportWithinTwoYears
