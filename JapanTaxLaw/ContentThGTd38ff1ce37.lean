import JapanTaxLaw.TaxFinance

/-! Generated batch template for a single statutory monetary threshold.
    Unit and source position are recorded in data/verification_evidence.json. -/
namespace JapanTaxLaw.ContentThGTd38ff1ce37

/-- Statutory threshold, in yen. -/
def limit : Nat := 3000000
/-- Threshold predicate. Caller supplies the amount in yen. -/
def meets (x : Nat) : Bool := decide (limit < x)

theorem at_limit : meets 3000000 = false := by decide
theorem beyond_limit : meets 3000001 = true := by decide
theorem below_limit : meets 0 = false := by decide

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [2, 20, 100, 3000000]

end JapanTaxLaw.ContentThGTd38ff1ce37
