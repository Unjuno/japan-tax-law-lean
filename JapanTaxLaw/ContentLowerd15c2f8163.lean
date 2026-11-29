import JapanTaxLaw.TaxFinance

/-! Generated batch template for a single inclusive lower bound (円以上).
    The compared amount is caller-established; unit is yen. -/
namespace JapanTaxLaw.ContentLowerd15c2f8163

/-- Inclusive lower bound, in yen. -/
def lowerYen : Nat := 2000000

/-- True iff the amount is at least the statutory lower bound. -/
def meets (x : Nat) : Bool := decide (lowerYen <= x)

theorem at_lower : meets 2000000 = true := by decide
theorem below_lower : meets 1999999 = false := by decide
theorem far_above : meets 4000000 = true := by decide

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [2000000, 5000000]

end JapanTaxLaw.ContentLowerd15c2f8163
