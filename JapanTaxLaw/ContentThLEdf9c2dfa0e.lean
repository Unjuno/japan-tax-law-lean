import JapanTaxLaw.TaxFinance

/-! Generated batch template for a single statutory monetary threshold.
    Unit and source position are recorded in data/verification_evidence.json. -/
namespace JapanTaxLaw.ContentThLEdf9c2dfa0e

/-- Statutory threshold, in yen. -/
def limit : Nat := 2500000
/-- Threshold predicate. Caller supplies the amount in yen. -/
def meets (x : Nat) : Bool := decide (x <= limit)

theorem at_limit : meets 2500000 = true := by decide
theorem beyond_limit : meets 2500001 = false := by decide
theorem below_limit : meets 0 = true := by decide

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [3, 2500000]

end JapanTaxLaw.ContentThLEdf9c2dfa0e
