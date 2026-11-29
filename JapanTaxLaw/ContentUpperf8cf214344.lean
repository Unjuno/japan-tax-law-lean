import JapanTaxLaw.TaxFinance

/-! Generated batch template for a strict upper bound (円未満). Unit: yen.
    The compared amount is caller-established. -/
namespace JapanTaxLaw.ContentUpperf8cf214344

/-- Strict upper bound (円未満), in yen. -/
def upperYen : Nat := 1

/-- True iff the amount is strictly below the bound. -/
def meets (x : Nat) : Bool := decide (x < upperYen)

theorem just_below : meets 0 = true := by decide
theorem at_bound : meets 1 = false := by decide
theorem above_bound : meets 2 = false := by decide

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [1]

end JapanTaxLaw.ContentUpperf8cf214344
