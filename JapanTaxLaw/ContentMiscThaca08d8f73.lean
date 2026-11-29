import JapanTaxLaw.TaxFinance

/-! Generated template for a single statutory threshold (lt). -/
namespace JapanTaxLaw.ContentMiscThaca08d8f73

def limit : Nat := 2000000

def applies (x : Nat) : Bool := decide (x < limit)

theorem boundary_true : applies 1999999 = true := by
  unfold applies limit
  exact decide_eq_true_eq.mpr (Nat.lt.base 1999999)

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [50, 100, 2000000]

end JapanTaxLaw.ContentMiscThaca08d8f73
