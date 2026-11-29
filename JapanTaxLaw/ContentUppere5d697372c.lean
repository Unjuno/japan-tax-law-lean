import JapanTaxLaw.TaxFinance

/-! Generated batch template for a strict upper bound (円未満). Unit: yen.
    The compared amount is caller-established. -/
namespace JapanTaxLaw.ContentUppere5d697372c

/-- Strict upper bound (円未満), in yen. -/
def upperYen : Nat := 1000

/-- True iff the amount is strictly below the bound. -/
def meets (x : Nat) : Bool := decide (x < upperYen)

theorem just_below : meets 999 = true := by decide
theorem at_bound : meets 1000 = false := by decide
theorem above_bound : meets 1001 = false := by decide

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [1000]

end JapanTaxLaw.ContentUppere5d697372c
