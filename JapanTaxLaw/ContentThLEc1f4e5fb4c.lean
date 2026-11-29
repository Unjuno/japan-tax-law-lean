import JapanTaxLaw.TaxFinance

/-! Generated batch template for a single statutory monetary threshold.
    Unit and source position are recorded in data/verification_evidence.json. -/
namespace JapanTaxLaw.ContentThLEc1f4e5fb4c

/-- Statutory threshold, in yen. -/
def limit : Nat := 30000
/-- Threshold predicate. Caller supplies the amount in yen. -/
def meets (x : Nat) : Bool := decide (x <= limit)

theorem at_limit : meets 30000 = true := by decide
theorem beyond_limit : meets 30001 = false := by decide
theorem below_limit : meets 0 = true := by decide

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [2, 30000]

end JapanTaxLaw.ContentThLEc1f4e5fb4c
