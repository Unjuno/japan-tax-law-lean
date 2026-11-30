import JapanTaxLaw.TaxFinance

/-! DIMENSION: base in yen (Nat); rate dimensionless (num/100);
    result in yen (Nat). Domain: all Nat base amounts.
    Generated batch template for a single statutory 百分のX rate.
    Unit and source position are recorded in data/verification_evidence.json. -/
namespace JapanTaxLaw.ContentFormula614d3a3871

open JapanTaxLaw.TaxFinance

/-- 百分の26 as a fraction with a positivity-typed denominator. -/
def rate : TaxRate := ⟨26, 100, by decide⟩

/-- Amount obtained by applying the rate to a caller-established base. -/
def amount (base : Nat) : Nat := rate.applyFloor base

theorem rate_components : TaxRate.numDen rate = (26, 100) := by decide
theorem at_zero : amount 0 = 0 := by decide
theorem at_100 : amount 100 = 26 := by decide

/-! Statutory constants re-extracted from the pinned verbatim by the
    Lean-independent source audit. Only the threshold predicate above is
    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/
def statutoryConstants : List Nat := [26, 100]

end JapanTaxLaw.ContentFormula614d3a3871
