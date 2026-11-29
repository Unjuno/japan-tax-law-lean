import JapanTaxLaw.TaxFinance

/-! Generated template for a single-unit truncation norm.
    The amount to be rounded is caller-established (Nat). -/
namespace JapanTaxLaw.ContentRounddc05dff9d1

/-- Rounding unit, in yen. -/
def unit : Nat := 1000

/-- Statutory truncation: discard the remainder below `unit`. -/
def truncateAmount (x : Nat) : Nat := x / unit * unit

theorem below_unit_zero (x : Nat) (h : x < unit) : truncateAmount x = 0 := by
  unfold truncateAmount
  have hdiv : x / unit = 0 := Nat.div_eq_of_lt h
  rw [hdiv]
  simp

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [2, 3, 1000]

end JapanTaxLaw.ContentRounddc05dff9d1
