import JapanTaxLaw.TaxFinance

/-! Generated batch template for a single statutory 百分のX rate.
    Unit and source position are recorded in data/verification_evidence.json. -/
namespace JapanTaxLaw.ContentRate4e6c2f451a

open JapanTaxLaw.TaxFinance

/-- 百分の1 as a fraction with a positivity-typed denominator. -/
def rate : TaxRate := ⟨1, 100, by decide⟩

/-- Amount obtained by applying the rate to a caller-established base. -/
def amount (base : Nat) : Nat := rate.applyFloor base

theorem rate_components : TaxRate.numDen rate = (1, 100) := by decide
theorem at_zero : amount 0 = 0 := by decide
theorem at_100 : amount 100 = 1 := by decide

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [1, 7, 100, 1000]

end JapanTaxLaw.ContentRate4e6c2f451a
