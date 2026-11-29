import JapanTaxLaw.TaxFinance

/-! Generated batch template for a single inclusive lower bound (円以上).
    The compared amount is caller-established; unit is yen. -/
namespace JapanTaxLaw.ContentLower34d77bd140

/-- Inclusive lower bound, in yen. -/
def lowerYen : Nat := 840000

/-- True iff the amount is at least the statutory lower bound. -/
def meets (x : Nat) : Bool := decide (lowerYen <= x)

theorem at_lower : meets 840000 = true := by decide
theorem below_lower : meets 839999 = false := by decide
theorem far_above : meets 1680000 = true := by decide

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [180000, 840000]

end JapanTaxLaw.ContentLower34d77bd140
