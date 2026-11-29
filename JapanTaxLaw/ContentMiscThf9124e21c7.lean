import JapanTaxLaw.TaxFinance

/-! Generated template for a single statutory threshold (lt). -/
namespace JapanTaxLaw.ContentMiscThf9124e21c7

def limit : Nat := 1500000

def applies (x : Nat) : Bool := decide (x < limit)

theorem boundary_true : applies 1499999 = true := by
  unfold applies limit
  exact decide_eq_true_eq.mpr (Nat.lt.base 1499999)

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [200000, 300000, 1500000]

end JapanTaxLaw.ContentMiscThf9124e21c7
