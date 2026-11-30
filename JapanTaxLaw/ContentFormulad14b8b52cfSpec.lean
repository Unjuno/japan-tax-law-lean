import JapanTaxLaw.ContentFormulad14b8b52cf

/-! Independent restatement using a plain (numerator, denominator) pair,
    without TaxRate. Agreement is universal over every base amount. -/
namespace JapanTaxLaw.ContentFormulad14b8b52cf

open JapanTaxLaw.TaxFinance

def specFraction : Nat × Nat := (75, 100)

def specAmount (base : Nat) : Nat :=
  base * specFraction.1 / specFraction.2

theorem agree_spec_impl (base : Nat) : specAmount base = amount base := by
  simp [specAmount, specFraction, amount, rate, TaxRate.applyFloor]

end JapanTaxLaw.ContentFormulad14b8b52cf
