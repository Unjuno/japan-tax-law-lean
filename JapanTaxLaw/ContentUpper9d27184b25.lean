import JapanTaxLaw.TaxFinance

/-! Generated batch template for a strict upper bound (円未満). Unit: yen.
    The compared amount is caller-established. -/
namespace JapanTaxLaw.ContentUpper9d27184b25

/-- Strict upper bound (円未満), in yen. -/
def upperYen : Nat := 100

/-- True iff the amount is strictly below the bound. -/
def meets (x : Nat) : Bool := decide (x < upperYen)

theorem just_below : meets 99 = true := by decide
theorem at_bound : meets 100 = false := by decide
theorem above_bound : meets 101 = false := by decide

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [100, 150000]

end JapanTaxLaw.ContentUpper9d27184b25
