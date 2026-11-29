import JapanTaxLaw.TaxFinance

/-! Generated batch template for a single statutory monetary threshold.
    Unit and source position are recorded in data/verification_evidence.json. -/
namespace JapanTaxLaw.ContentThGTab9fc6c1fa

/-- Statutory threshold, in yen. -/
def limit : Nat := 10000000
/-- Threshold predicate. Caller supplies the amount in yen. -/
def meets (x : Nat) : Bool := decide (limit < x)

theorem at_limit : meets 10000000 = false := by decide
theorem beyond_limit : meets 10000001 = true := by decide
theorem below_limit : meets 0 = false := by decide

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [200000, 10000000]

end JapanTaxLaw.ContentThGTab9fc6c1fa
