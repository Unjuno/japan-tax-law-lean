import JapanTaxLaw.TaxFinance

/-! Generated template for a single statutory threshold (le). -/
namespace JapanTaxLaw.ContentMiscThdc2a560c2e

def limit : Nat := 400000

def applies (x : Nat) : Bool := decide (x ≤ limit)

theorem boundary_true : applies 400000 = true := by
  unfold applies limit
  exact decide_eq_true_eq.mpr (Nat.le_refl 400000)

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [400000]

end JapanTaxLaw.ContentMiscThdc2a560c2e
