import JapanTaxLaw.TaxFinance

/-! Generated template for a single statutory threshold (lt). -/
namespace JapanTaxLaw.ContentMiscThf4f1872b3c

def limit : Nat := 500000

def applies (x : Nat) : Bool := decide (x < limit)

theorem boundary_true : applies 499999 = true := by
  unfold applies limit
  exact decide_eq_true_eq.mpr (Nat.lt.base 499999)

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [500000]

end JapanTaxLaw.ContentMiscThf4f1872b3c
