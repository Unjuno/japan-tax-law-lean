import JapanTaxLaw.ResidualPeriodUpToTen

/-!
# ResidualPeriodUpToTenSpec — independent typed specification

Pinned source identical to the implementation module (相続税法 art.23,
「残存期間が十年以下のもの」). The threshold is restated from the 原文 as a plain
`Nat` literal read independently of the implementation, and the comparison is
written in the complementary strict form (`10 < years → false`) so this spec
does not reuse the implementation's `<=` predicate. 「以下」 is inclusive; the
boundary 10 is true. The agreement helper is finite test scaffolding, not a
universal proof. LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.ResidualPeriodUpToTen

/-- Independent restatement of 「十年」 (residual years). -/
def specLimit : Nat := 10

/-- Independent formulation: not (10 < years). -/
def specWithin (years : Nat) : Bool :=
  if 10 < years then false else true

example : specLimit = 10 := by decide
example : specWithin 0 = true := by decide
example : specWithin 9 = true := by decide
example : specWithin 10 = true := by decide
example : specWithin 11 = false := by decide

/-- Kernel-decided agreement on an enumerated grid (finite, not universal). -/
def agreeResidualPeriodUpToTen : Bool :=
  let years := [0, 1, 9, 10, 11, 20]
  (limitYears == specLimit) &&
    years.all fun y => withinLimit y == specWithin y

example : agreeResidualPeriodUpToTen = true := by decide

end JapanTaxLaw.ResidualPeriodUpToTen
