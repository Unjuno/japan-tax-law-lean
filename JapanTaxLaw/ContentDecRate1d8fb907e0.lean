import JapanTaxLaw.TaxFinance

/-! Generated template for a decimal 百分の rate with denominator 1000. -/
namespace JapanTaxLaw.ContentDecRate1d8fb907e0

open JapanTaxLaw.TaxFinance

def rate : TaxRate := ⟨675, 1000, by decide⟩

def amount (base : Nat) : Nat := rate.applyFloor base

theorem rate_components : TaxRate.numDen rate = (675, 1000) := by decide
theorem at_1000 : amount 1000 = 675 := by decide
theorem at_zero : amount 0 = 0 := by decide

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [67, 75, 100]

end JapanTaxLaw.ContentDecRate1d8fb907e0
