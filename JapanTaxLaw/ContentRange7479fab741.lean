import JapanTaxLaw.TaxFinance

/-! Generated batch template for a statutory range: lower strict, upper inclusive.
    Units: yen. The amount is caller-established. -/
namespace JapanTaxLaw.ContentRange7479fab741

/-- Strict lower edge (円). -/
def lowerYen : Nat := 10000000
/-- Inclusive upper edge (円). -/
def upperYen : Nat := 20000000

/-- Membership in the range (lower < x ∧ x ≤ upper). -/
def inRange (x : Nat) : Bool := decide (lowerYen < x && x <= upperYen)

theorem at_lower : inRange 10000000 = false := by decide
theorem just_above_lower : inRange 10000001 = true := by decide
theorem at_upper : inRange 20000000 = true := by decide
theorem above_upper : inRange 20000001 = false := by decide

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [10000000, 20000000]

end JapanTaxLaw.ContentRange7479fab741
