import JapanTaxLaw.TaxFinance

/-! Generated template for a single statutory deduction. Eligibility is
    caller-established (Bool) and is NOT resolved by this pipeline. -/
namespace JapanTaxLaw.DeductUnres0c9f517fb3

/-- Statutory deduction, in yen. -/
def deduction : Nat := 3600000

/-- Saturating deduction: the base never goes below zero. -/
def afterDeduction (eligible : Bool) (base : Nat) : Nat :=
  if eligible then base - Nat.min base deduction else base

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [20, 100, 1160000, 3600000]

end JapanTaxLaw.DeductUnres0c9f517fb3
