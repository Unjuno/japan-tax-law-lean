import JapanTaxLaw.TaxFinance

/-! Generated batch template for a single statutory 百分のX rate.
    Unit and source position are recorded in data/verification_evidence.json. -/
namespace JapanTaxLaw.ContentRate7e1ceec8cb

open JapanTaxLaw.TaxFinance

/-- 百分の70 as a fraction with a positivity-typed denominator. -/
def rate : TaxRate := ⟨70, 100, by decide⟩

/-- Amount obtained by applying the rate to a caller-established base. -/
def amount (base : Nat) : Nat := rate.applyFloor base

theorem rate_components : TaxRate.numDen rate = (70, 100) := by decide
theorem at_zero : amount 0 = 0 := by decide
theorem at_100 : amount 100 = 70 := by decide

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [3, 70, 100]

end JapanTaxLaw.ContentRate7e1ceec8cb
