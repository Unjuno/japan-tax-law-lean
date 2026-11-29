import JapanTaxLaw.TaxFinance

/-! Generated batch template for a single inclusive lower bound (円以上).
    The compared amount is caller-established; unit is yen. -/
namespace JapanTaxLaw.ContentLowercbc27d829a

/-- Inclusive lower bound, in yen. -/
def lowerYen : Nat := 500000

/-- True iff the amount is at least the statutory lower bound. -/
def meets (x : Nat) : Bool := decide (lowerYen <= x)

theorem at_lower : meets 500000 = true := by decide
theorem below_lower : meets 499999 = false := by decide
theorem far_above : meets 1000000 = true := by decide

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [10000, 20000, 30000, 500000, 550000, 9000000, 9500000, 10000000]

end JapanTaxLaw.ContentLowercbc27d829a
