import JapanTaxLaw.TaxFinance

/-! Generated batch template for a statutory fraction threshold.
    Units: n and d are caller-established numerator/denominator (d > 0). -/
namespace JapanTaxLaw.ContentFrac21a7b63ced

/-- 原文 fraction: 10分の0. -/
def num : Nat := 0
def den : Nat := 10

/-- Threshold predicate via cross-multiplication (no division). -/
def meets (n d : Nat) : Bool := decide (den * n <= num * d)

theorem sample_true : meets 0 10 = true := by decide
theorem sample_false : meets 1 10 = false := by decide

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [0, 10, 388000, 2100000, 4100000]

end JapanTaxLaw.ContentFrac21a7b63ced
